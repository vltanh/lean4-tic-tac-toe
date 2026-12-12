"""Continue main60 candidates from exact Actions originals with two bounded profiles.

The worker, source proof and actual-board acceptance remain unchanged. The
historical candidate preflight is explicit; native coverage is freshly rebuilt.
Every candidate, including a fully marked bitmap, still requires the cold gate.
"""
if not __debug__:
    raise RuntimeError("Assertions required")
from pathlib import Path
from collections import Counter
from contextlib import contextmanager
import argparse
import ast
import base64
import gc
import fcntl
import gzip
import hashlib
import io
import json
import os
import signal
import subprocess
import sys
import tarfile
import time
import traceback

HERE=Path(__file__).resolve().parent
ROOT=next(p for p in HERE.parents if (p/"ordinary-5x5x5/FiveCube/Board.lean").is_file())
MAIN=ROOT/"exploration/recovered_second_frontier001/root_shared_early0_001/main60"
OUT=HERE/"output"
EXPORT=HERE/"export"
POSITIVE=ROOT/"exploration/recovery_checkpoint/progress041/main60_positive_prefix001.jsonl"
ATTEMPTS=ROOT/"exploration/recovery_checkpoint/progress041/main60_attempts_prefix001.jsonl"
BASELINE="5279888b1570ea6da9961609257b2dcfebdc423f"
CONTINUATION="b0e2c64be5a6921c3cdcffbdfc80ebdbce0a9fe8"
EXPECTED_ORIGINALS=15137
EXPECTED_ATTEMPTS=8854
EXPECTED_COVERAGE=6672833
EXPECTED_REMAINING={0:483123,1:11,2:4240,3:38}
JOURNAL_EXPORTS=HERE/"journal_exports"

_STOP_REQUEST = None
_LAUNCHING = False
_CLEANING = False

class Termination(BaseException):
    pass

def request_stop(signum, frame):
    global _STOP_REQUEST
    _STOP_REQUEST = signum
    # Popen must finish returning its handle before cleanup can reap the child.
    # Final exports run only after all managed children have been stopped.
    if not _LAUNCHING and not _CLEANING:
        raise Termination("Termination signal " + str(signum))


def emit(tag,value):
    print(tag+" "+encoded(value).decode().rstrip("\n"),flush=True)

def raw_meta(raw):
    return {"bytes":len(raw),"sha256":hashlib.sha256(raw).hexdigest()}

def read_json(raw):
    def pairs(items):
        out=dict(items)
        assert len(out)==len(items),"Duplicate JSON keys"
        return out
    def bad(value):raise ValueError(value)
    return json.loads(raw,object_pairs_hook=pairs,parse_constant=bad)

def stop(proc):
    # The group can outlive its leader; stop descendants before exporting.
    try:os.killpg(proc.pid,signal.SIGKILL)
    except ProcessLookupError:pass
    try:proc.wait(timeout=20)
    except subprocess.TimeoutExpired:pass
@contextmanager
def managed_process(argv, **kwargs):
    global _LAUNCHING, _CLEANING
    assert not _LAUNCHING
    proc = None
    try:
        _LAUNCHING = True
        try:
            kwargs["start_new_session"] = True
            proc = subprocess.Popen(argv, **kwargs)
        finally:
            _LAUNCHING = False
        if _STOP_REQUEST is not None:
            raise Termination("Deferred termination signal " + str(_STOP_REQUEST))
        yield proc
    finally:
        previous_cleanup = _CLEANING
        _CLEANING = True
        try:
            if proc is not None:
                stop(proc)
        finally:
            _CLEANING = previous_cleanup
        if _STOP_REQUEST is not None and not previous_cleanup:
            raise Termination("Termination signal " + str(_STOP_REQUEST))

def termination_preflight():
    """Isolated real-signal regression; no candidate files or source premises."""
    global _STOP_REQUEST, _CLEANING, _LAUNCHING
    assert _STOP_REQUEST is None and not _CLEANING and not _LAUNCHING
    handlers = {s: signal.getsignal(s) for s in (signal.SIGTERM, signal.SIGINT)}
    real_popen = subprocess.Popen
    passed = []
    try:
        for sig in handlers:
            signal.signal(sig, request_stop)
        for phase in ("registration", "wait"):
            spawned = []
            def interrupted_popen(*args, **kwargs):
                proc = real_popen(*args, **kwargs)
                spawned.append(proc)
                if phase == "registration":
                    os.kill(os.getpid(), signal.SIGTERM)
                return proc
            subprocess.Popen = interrupted_popen
            try:
                with managed_process(
                    [sys.executable, "-c", "import time; time.sleep(30)"],
                    stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL
                ) as proc:
                    assert phase == "wait", "Deferred signal was not raised"
                    os.kill(os.getpid(), signal.SIGTERM)
                    raise AssertionError("Signal did not interrupt wait")
            except Termination:
                assert _STOP_REQUEST == signal.SIGTERM
            finally:
                subprocess.Popen = real_popen
            assert len(spawned) == 1 and spawned[0].poll() is not None
            assert not _LAUNCHING
            passed.append(phase)
            _STOP_REQUEST = None
    finally:
        subprocess.Popen = real_popen
        for sig, handler in handlers.items():
            signal.signal(sig, handler)
        _STOP_REQUEST = None
        _LAUNCHING = False
        _CLEANING = False
    emit("MAIN60_TERMINATION_PREFLIGHT",
         {"candidate_only": True, "complete_source": False,
          "real_SIGTERM_cases": passed, "all_children_reaped": True})

def encoded(v):
    return (json.dumps(v,sort_keys=True,separators=(",",":"),allow_nan=False)+"\n").encode()

def meta(path):
    raw=Path(path).read_bytes()
    return {"bytes":len(raw),"sha256":hashlib.sha256(raw).hexdigest()}

def exact(path,raw):
    path=Path(path)
    assert path.resolve().is_relative_to(ROOT)
    path.parent.mkdir(parents=True,exist_ok=True)
    if path.exists():
        assert path.is_file() and not path.is_symlink() and path.read_bytes()==raw
    else:
        with path.open("xb") as stream:
            assert stream.write(raw)==len(raw)
            stream.flush()
            os.fsync(stream.fileno())

def load_baseline():
    record=read_json((HERE/"baseline_inputs.json").read_bytes())
    assert record["format"]=="MAIN60-ACTIONS-CANDIDATE-BASELINE-V2"
    assert record["checkpoint"]==BASELINE and record["continuation_checkpoint"]==CONTINUATION
    assert record["candidate_only"] is True and record["complete_source"] is False
    for name,pin in record["files"].items():
        path=(ROOT/name).resolve()
        assert path.is_relative_to(ROOT) and path.is_file() and not path.is_symlink()
        assert meta(path)=={k:pin[k] for k in ("bytes","sha256")}
        raw=path.read_bytes()
        assert hashlib.sha1(b"blob "+str(len(raw)).encode()+b"\0"+raw).hexdigest()==pin["git_blob"]
        if path.suffix==".py":ast.parse(raw,filename=name)
    return record

def positive_seed():
    record=load_baseline()
    assert record["seed_positive_records"]==EXPECTED_ORIGINALS
    assert record["seed_candidate_coverage"]==EXPECTED_COVERAGE
    parts=[POSITIVE.read_bytes()]
    for name in record["additional_positive_journals"]:
        assert name in record["files"]
        parts.append((ROOT/name).read_bytes())
    assert all(part.endswith(b"\n") for part in parts)
    raw=b"".join(parts)
    assert len(raw.splitlines())==EXPECTED_ORIGINALS
    assert raw_meta(raw)==record["seed_complete_positive"]
    return raw

def attempt_seed():
    record=load_baseline()
    assert record["seed_attempt_records"]==EXPECTED_ATTEMPTS
    parts=[ATTEMPTS.read_bytes()]
    for name in record["additional_attempt_journals"]:
        assert name in record["files"]
        parts.append((ROOT/name).read_bytes())
    assert all(part.endswith(b"\n") for part in parts)
    raw=b"".join(parts)
    assert len(raw.splitlines())==EXPECTED_ATTEMPTS
    assert raw_meta(raw)==record["seed_complete_attempts"]
    return raw

def historical_preflight():
    baseline=load_baseline()
    path=ROOT/baseline["historical_preflight"]
    old=read_json(path.read_bytes())
    assert old["format"]=="MAIN60-ACTIONS-CANDIDATE-PREFLIGHT-V1"
    assert old["candidate_only"] is True and old["complete_source"] is False
    assert old["original_journal_records"]==old["retained_originals"]==11724
    assert old["freshly_rebuilt_candidate_coverage"]==6286837
    assert old["runtime_restored"] is True and old["saved_selectors_used"] is False
    assert old["historical_local_games_replayed"] is False
    assert {row["kind"] for row in old["fresh_public_admission_smoke"]}=={0,2,3}
    prior=read_json((MAIN/"remote_candidate002/baseline_inputs.json").read_bytes())
    reconstructed=encoded({
        "format":"MAIN60-REMOTE-CANDIDATE-INPUTS-V1","candidate_only":True,"complete_source":False,
        "checkpoint":BASELINE,"files":prior["files"],"original_metadata_recovery_claim":False,
        "note":"New provenance record for unchanged durable worker and original journals."})
    copied=str((MAIN/"copied_inputs.json").relative_to(ROOT))
    assert raw_meta(reconstructed)==old["inputs"][copied]
    geometry=baseline["historical_geometry_file"]
    geometry_name=geometry["path"]
    assert old["inputs"][geometry_name]=={k:geometry[k] for k in ("bytes","sha256")}
    checked_inputs={}
    for name,pin in old["inputs"].items():
        candidate=(ROOT/name).resolve()
        assert candidate.is_relative_to(ROOT)
        if name in (copied,geometry_name):continue
        assert candidate.is_file() and not candidate.is_symlink()
        assert meta(candidate)==pin
        checked_inputs[name]=pin
    geometry_present=(ROOT/geometry_name).is_file()
    if geometry_present:assert meta(ROOT/geometry_name)==old["inputs"][geometry_name]
    latest=read_json((ROOT/baseline["historical_latest_report"]).read_bytes())
    assert latest["candidate_only"] is True and latest["complete_source"] is False
    assert latest["retained_originals"]==EXPECTED_ORIGINALS and latest["covered"]==EXPECTED_COVERAGE
    assert {int(k):v for k,v in latest["remaining_by_flag"].items()}==EXPECTED_REMAINING
    return {
        "preflight_path":baseline["historical_preflight"],"preflight_pin":meta(path),
        "all_immutable_historical_inputs_checked":checked_inputs,
        "old_provenance_reconstructed":{copied:raw_meta(reconstructed)},
        "historical_geometry_output":{**geometry,"bytes_reloaded":geometry_present},
        "fresh_full_source_geometry_replayed_here":False,
        "scope":"Authenticated candidate preflight only; fresh native reconstruction remains mandatory."}


def bounded(command,seconds):
    print(json.dumps({"candidate_command":list(map(str,command)),"timeout_seconds":seconds}),flush=True)
    with managed_process(list(map(str,command)),cwd=ROOT) as process:
        result=process.wait(timeout=seconds)
        if result:raise subprocess.CalledProcessError(result,command)

def prepare():
    record=load_baseline()
    historical_preflight()
    assert not OUT.exists()
    exact(MAIN/"copied_inputs.json",encoded({
        "format":"MAIN60-REMOTE-CANDIDATE-INPUTS-V1","candidate_only":True,"complete_source":False,
        "checkpoint":BASELINE,"files":record["files"],
        "original_metadata_recovery_claim":False,
        "note":"New provenance record for unchanged durable worker and original journals."}))
    recovery=ROOT/"exploration/recovery_checkpoint/progress042/main60_exact"
    bounded([sys.executable,"-B",recovery/"restore.py","--root",ROOT,"--bundle",recovery/"bundle.json"],120)
    OUT.mkdir()
    exact(OUT/"positive.jsonl",positive_seed())
    exact(OUT/"attempts.jsonl",attempt_seed())
    assert len((OUT/"positive.jsonl").read_bytes().splitlines())==EXPECTED_ORIGINALS
    assert len((OUT/"attempts.jsonl").read_bytes().splitlines())==EXPECTED_ATTEMPTS
    print(json.dumps({"phase":"prepared","candidate_only":True,"recovered_positive_records":EXPECTED_ORIGINALS}),flush=True)

def preflight():
    load_baseline()
    history=historical_preflight()
    exact(HERE/"historical_preflight_checked.json",encoded(history))
    sys.path.insert(0,str(MAIN))
    import common as r
    from marking_v2 import Coverage,native_inputs
    d=r.d
    frame_hash=r.digest(r.encoded(d.frame()))
    rows=[]
    seen=set()
    assert (OUT/"positive.jsonl").read_bytes()==positive_seed()
    for raw in positive_seed().splitlines():
        item=json.loads(raw,object_pairs_hook=r.v.unique_object)
        assert item["candidate_only"] is True and item["public_checked"] is True
        assert item["frame_sha256"]==frame_hash
        assert item["witness_x"]==sorted(d.decode(item["witness"]))
        row=r.normalize(item["row"])
        key=r.encoded(row)
        if key not in seen:rows.append(row);seen.add(key)
    assert len(rows)==EXPECTED_ORIGINALS
    assert (OUT/"attempts.jsonl").read_bytes()==attempt_seed()
    for raw in attempt_seed().splitlines():
        item=read_json(raw)
        assert item["frame_sha256"]==frame_hash and item["x"]==sorted(d.decode(item["index"]))
        assert item["result"] in ("UNKNOWN","POSITIVE")
    pins=r.inputs()
    pins.update(native_inputs())
    baseline=load_baseline()
    pins.update({name:{k:pin[k] for k in ("bytes","sha256")}
                 for name,pin in baseline["files"].items()})
    for path in (Path(__file__),HERE/"baseline_inputs.json",HERE/"historical_preflight_checked.json",
                 HERE/"README.md",HERE/"proposal_manifest.json",
                 MAIN/"worker_v3.py",MAIN/"copied_inputs.json",POSITIVE,ATTEMPTS):
        pins[r.relative(path)]=r.meta(path)
    saved=r.runtime.state()
    with Coverage() as cover:
        with r.runtime.bounded_runtime():
            retained=cover.reconstruct(rows,fresh=False)
            values,covered=cover.copy()
            assert covered==EXPECTED_COVERAGE and len(retained)==EXPECTED_ORIGINALS
            assert tuple(cover.flags.count(k) for k in range(4))==(7154957,11,5223,54)
            assert set(i for i,flag in enumerate(cover.flags) if flag==1)==set(d.WINS)
            remaining=dict(Counter(int(flag) for token,flag in zip(values,cover.flags) if not token))
            assert remaining==EXPECTED_REMAINING
            samples=[]
            for kind in (0,2,3):
                index=next((i for i,(token,flag) in enumerate(zip(values,cover.flags)) if token and flag==kind),None)
                if index is None:continue
                row=retained[values[index]-1]
                x=d.decode(index)
                q,=set(row[0])-d.BEFORE
                assert q in d.BOARD-x-d.BEFORE
                holes=d.holes(x)
                assert not holes or holes=={q}
                r.check_certificate(x,row[0],row[1:])
                samples.append({"index":index,"kind":kind,"reply":q})
            assert {item["kind"] for item in samples}=={0,2,3}
            del values
            rows.clear()
            seen.clear()
            gc.collect()
            performance=r.runtime.collect_and_check()
    assert r.runtime.state()==saved
    assert all(r.meta(ROOT/name)==pin for name,pin in pins.items())
    record={"format":"MAIN60-ACTIONS-CANDIDATE-PREFLIGHT-V1","candidate_only":True,"complete_source":False,
            "original_journal_records":EXPECTED_ORIGINALS,"attempt_journal_records":EXPECTED_ATTEMPTS,
            "retained_originals":len(retained),"historical_preflight":history,
            "fresh_full_source_geometry_replayed_here":False,
            "freshly_rebuilt_candidate_coverage":covered,"remaining_by_flag":remaining,
            "saved_selectors_used":False,"historical_local_games_replayed":False,
            "fresh_public_admission_smoke":samples,"inputs":pins,"runtime_restored":True}
    exact(HERE/"preflight.json",encoded(record))
    print(json.dumps({"phase":"preflight",**record,**performance}),flush=True)

@contextmanager
def stopped_writer():
    assert OUT.is_dir()
    with (OUT/"writer.lock").open("a+b") as stream:
        fcntl.flock(stream.fileno(),fcntl.LOCK_EX|fcntl.LOCK_NB)
        try:yield
        finally:fcntl.flock(stream.fileno(),fcntl.LOCK_UN)

def journal_content(kind):
    assert kind in ("positive","attempts")
    seed=positive_seed() if kind=="positive" else attempt_seed()
    path=OUT/(kind+".jsonl")
    raw=path.read_bytes() if path.is_file() else b""
    if not raw:return seed,b"",b""
    assert raw.startswith(seed)
    end=raw.rfind(b"\n")+1
    complete,partial=raw[:end],raw[end:]
    for line in complete.splitlines():
        item=read_json(line)
        if kind=="positive":
            assert item["public_checked"] is True and item["candidate_only"] is True
        else:
            assert item["result"] in ("UNKNOWN","POSITIVE")
    return seed,complete,partial

def emit_base64(begin,end,record,packed):
    print(begin,flush=True)
    print(json.dumps(record,sort_keys=True),flush=True)
    payload=base64.b64encode(packed).decode()
    for start in range(0,len(payload),16384):print(payload[start:start+16384],flush=True)
    print(end,flush=True)

def journal_checkpoint(label,cursor):
    assert label.replace("_","").isalnum()
    folder=JOURNAL_EXPORTS/label
    result={"format":"MAIN60-ACTIONS-JOURNAL-CHECKPOINT-V1",
            "candidate_only":True,"complete_source":False,"label":label,"journals":{}}
    next_cursor={}
    with stopped_writer():
        for kind in ("positive","attempts"):
            seed,complete,partial=journal_content(kind)
            before=cursor.get(kind,raw_meta(seed))
            assert len(complete)>=before["bytes"]
            assert raw_meta(complete[:before["bytes"]])==before
            interval=complete[before["bytes"]:]
            packed=gzip.compress(interval,mtime=0)
            exact(folder/(kind+".jsonl.gz"),packed)
            if partial:exact(folder/(kind+".partial"),partial)
            item={"kind":kind,"previous_complete_prefix":before,
                  "complete_prefix":raw_meta(complete),"complete_records":len(complete.splitlines()),
                  "interval":raw_meta(interval),"interval_records":len(interval.splitlines()),
                  "compressed":meta(folder/(kind+".jsonl.gz")),
                  "partial_final_bytes":len(partial),
                  "partial_final_base64":base64.b64encode(partial).decode()}
            result["journals"][kind]=item
            next_cursor[kind]=raw_meta(complete)
            if interval or partial:
                emit_base64("BEGIN_MAIN60_JOURNAL_INCREMENT_BASE64",
                            "END_MAIN60_JOURNAL_INCREMENT_BASE64",
                            {"label":label,"candidate_only":True,"complete_source":False,**item},packed)
        exact(folder/"manifest.json",encoded(result))
    print(json.dumps({"phase":"journal_checkpoint",**result},sort_keys=True),flush=True)
    return next_cursor

def run(rounds,seed,axes,budget_seconds):
    global _CLEANING
    load_baseline()
    record=read_json((HERE/"preflight.json").read_bytes())
    assert record["format"]=="MAIN60-ACTIONS-CANDIDATE-PREFLIGHT-V1"
    assert record["candidate_only"] is True and record["complete_source"] is False
    assert record["original_journal_records"]==EXPECTED_ORIGINALS
    assert record["freshly_rebuilt_candidate_coverage"]==EXPECTED_COVERAGE
    assert len(axes)==3 and set(axes)=={0,1,2}
    for name,pin in record["inputs"].items():assert meta(ROOT/name)==pin
    exact(HERE/"run_lease.json",encoded({
        "candidate_only":True,"complete_source":False,"preflight":meta(HERE/"preflight.json"),
        "rounds_requested":rounds,"seed":seed,"axes":axes,
        "search_seconds_per_round":170,"queries_per_round":1024,
        "reconstruction_seconds_per_round":600,"worker_outer_timeout_seconds":900,
        "run_budget_seconds":budget_seconds}))
    started=time.monotonic()
    cursor={}
    passed=0
    budget_stopped=False
    error=None
    try:
        for number in range(rounds):
            # Reserve enough for the entire bounded worker and checkpoint/cleanup.
            if budget_seconds-(time.monotonic()-started)<990:
                budget_stopped=True
                break
            command=[sys.executable,"-B","-u",MAIN/"worker_v3.py","--output",OUT,
                     "--imports",MAIN/"recovered_originals001.json","--seconds",170,
                     "--reconstruct-seconds",600,"--queries",1024,"--seed",seed+number,
                     "--per-query",1,"--growth",8,"--options",256,"--local-calls",300000,
                     "--axes",*axes]
            bounded(command,900)
            load_baseline()
            for name,pin in record["inputs"].items():assert meta(ROOT/name)==pin
            ref=read_json((OUT/"latest.json").read_bytes())
            folder=(ROOT/ref["snapshot"]).resolve()
            assert folder.parent==OUT/"snapshots" and meta(folder/"manifest.json")==ref["manifest"]
            manifest=read_json((folder/"manifest.json").read_bytes())
            assert meta(folder/"report.json")==manifest["files"]["report.json"]
            report=read_json((folder/"report.json").read_bytes())
            assert report["candidate_only"] is True and report["complete_source"] is False
            assert report["covered"]>=EXPECTED_COVERAGE
            assert report["parameters"]["axes"]==axes
            passed=number+1
            print(json.dumps({"phase":"candidate_round","round":passed,"elapsed":time.monotonic()-started,
                              **{k:report[k] for k in ("covered","retained_originals","queries","remaining_by_flag")}}),flush=True)
            cursor=journal_checkpoint("round_%02d"%passed,cursor)
            if report["covered"]==7160234:break
    except BaseException as exc:
        error=repr(exc)
        raise
    finally:
        previous=_CLEANING
        _CLEANING=True
        try:
            journal_checkpoint("stopped",cursor)
            exact(HERE/"run_result.json",encoded({
                "candidate_only":True,"complete_source":False,"rounds_requested":rounds,
                "rounds_passed":passed,"budget_stopped":budget_stopped,"error":error,
                "elapsed_seconds":time.monotonic()-started,"axes":axes}))
        finally:_CLEANING=previous


def export(emit):
    assert not EXPORT.exists()
    EXPORT.mkdir()
    files={}
    for path in (Path(__file__),HERE/"baseline_inputs.json",HERE/"historical_preflight_checked.json",
                 HERE/"README.md",HERE/"proposal_manifest.json",HERE/"run_lease.json",HERE/"run_result.json",
                 HERE/"preflight.json",MAIN/"copied_inputs.json",
                 OUT/"inputs.json",OUT/"positive.jsonl",OUT/"attempts.jsonl",OUT/"latest.json"):
        if path.is_file():files[str(path.relative_to(ROOT))]=path
    if JOURNAL_EXPORTS.is_dir():
        for path in sorted(JOURNAL_EXPORTS.rglob("*")):
            if path.is_file() and not path.is_symlink():files[str(path.relative_to(ROOT))]=path
    latest=OUT/"latest.json"
    if latest.is_file():
        ref=json.loads(latest.read_bytes())
        folder=(ROOT/ref["snapshot"]).resolve()
        assert folder.parent==OUT/"snapshots"
        assert meta(folder/"manifest.json")==ref["manifest"]
        manifest=json.loads((folder/"manifest.json").read_bytes())
        assert set(manifest["files"])=={"table.json","table.coverage","classification.bin","report.json"}
        for name,pin in manifest["files"].items():
            path=folder/name
            assert meta(path)==pin
            files[str(path.relative_to(ROOT))]=path
        files[str((folder/"manifest.json").relative_to(ROOT))]=folder/"manifest.json"
    pins={}
    archive=EXPORT/"candidates.tar.gz"
    with archive.open("xb") as raw:
        with gzip.GzipFile(filename="",mode="wb",fileobj=raw,mtime=0,compresslevel=6) as zipped:
            with tarfile.open(fileobj=zipped,mode="w|") as tar:
                for name,path in sorted(files.items()):
                    assert path.is_file() and not path.is_symlink()
                    content=path.read_bytes()
                    pins[name]={"bytes":len(content),"sha256":hashlib.sha256(content).hexdigest()}
                    entry=tarfile.TarInfo(name)
                    entry.size=len(content)
                    entry.mode=0o644
                    tar.addfile(entry,io.BytesIO(content))
    raw=(OUT/"positive.jsonl").read_bytes() if (OUT/"positive.jsonl").is_file() else b""
    baseline=positive_seed()
    if raw:
        assert raw.startswith(baseline)
        extra=raw[len(baseline):]
    else:extra=b""
    end=extra.rfind(b"\n")+1
    complete=extra[:end]
    records=[json.loads(line) for line in complete.splitlines()]
    assert all(item["public_checked"] is True and item["candidate_only"] is True for item in records)
    packed=gzip.compress(complete,mtime=0)
    exact(EXPORT/"new_positive.jsonl.gz",packed)
    attempts_raw=(OUT/"attempts.jsonl").read_bytes() if (OUT/"attempts.jsonl").is_file() else b""
    attempts_base=attempt_seed()
    if attempts_raw:
        assert attempts_raw.startswith(attempts_base)
        attempt_extra=attempts_raw[len(attempts_base):]
    else:attempt_extra=b""
    attempt_end=attempt_extra.rfind(b"\n")+1
    attempt_complete=attempt_extra[:attempt_end]
    attempt_records=[json.loads(line) for line in attempt_complete.splitlines()]
    assert all(item["result"] in ("UNKNOWN","POSITIVE") for item in attempt_records)
    attempt_packed=gzip.compress(attempt_complete,mtime=0)
    exact(EXPORT/"new_attempts.jsonl.gz",attempt_packed)
    attempt_pin={"format":"MAIN60-ACTIONS-CANDIDATE-ATTEMPT-SUFFIX-V1",
                 "candidate_only":True,"complete_source":False,"baseline_attempt_records":EXPECTED_ATTEMPTS,
                 "new_attempt_records":len(attempt_records),
                 "partial_final_bytes":len(attempt_extra)-attempt_end,
                 "compressed":meta(EXPORT/"new_attempts.jsonl.gz"),
                 "uncompressed_bytes":len(attempt_complete),
                 "uncompressed_sha256":hashlib.sha256(attempt_complete).hexdigest()}
    record={"format":"MAIN60-ACTIONS-CANDIDATE-EXPORT-V1","candidate_only":True,"complete_source":False,
            "baseline_checkpoint":BASELINE,"baseline_positive_records":EXPECTED_ORIGINALS,
            "new_original_records":len(records),"partial_final_record_bytes":len(extra)-end,
            "files":pins,"archive":meta(archive),"new_originals":meta(EXPORT/"new_positive.jsonl.gz"),
            "attempt_suffix":attempt_pin,
            "uncompressed_bytes":len(complete),"uncompressed_sha256":hashlib.sha256(complete).hexdigest()}
    full_journals={}
    for kind in ("positive","attempts"):
        _,full,partial=journal_content(kind)
        full_packed=gzip.compress(full,mtime=0)
        exact(EXPORT/("full_"+kind+".jsonl.gz"),full_packed)
        full_record={"kind":kind,"candidate_only":True,"complete_source":False,
                     "complete_records":len(full.splitlines()),"uncompressed":raw_meta(full),
                     "compressed":meta(EXPORT/("full_"+kind+".jsonl.gz")),
                     "partial_final_bytes":len(partial),
                     "partial_final_base64":base64.b64encode(partial).decode()}
        full_journals[kind]=full_record
        if emit:
            emit_base64("BEGIN_MAIN60_FULL_JOURNAL_BASE64","END_MAIN60_FULL_JOURNAL_BASE64",
                        full_record,full_packed)
    record["full_journals"]=full_journals
    record["continuation_checkpoint"]=CONTINUATION
    exact(EXPORT/"manifest.json",encoded(record))
    print(json.dumps({"phase":"export",**record},sort_keys=True),flush=True)
    if emit:
        payload=base64.b64encode(packed).decode()
        print("BEGIN_MAIN60_CANDIDATE_ORIGINALS_BASE64",flush=True)
        print(json.dumps(record,sort_keys=True),flush=True)
        for start in range(0,len(payload),16384):print(payload[start:start+16384],flush=True)
        print("END_MAIN60_CANDIDATE_ORIGINALS_BASE64",flush=True)
        attempt_payload=base64.b64encode(attempt_packed).decode()
        print("BEGIN_MAIN60_CANDIDATE_ATTEMPTS_BASE64",flush=True)
        print(json.dumps(attempt_pin,sort_keys=True),flush=True)
        for start in range(0,len(attempt_payload),16384):print(attempt_payload[start:start+16384],flush=True)
        print("END_MAIN60_CANDIDATE_ATTEMPTS_BASE64",flush=True)

def main():
    global _CLEANING
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument("mode",choices=("prepare","preflight","run","export","termination-preflight"))
    parser.add_argument("--rounds",type=int,default=16)
    parser.add_argument("--seed",type=int,default=608000)
    parser.add_argument("--axes",type=int,nargs=3,default=[0,2,1])
    parser.add_argument("--budget-seconds",type=int,default=5100)
    parser.add_argument("--emit-originals",action="store_true")
    args=parser.parse_args()
    assert 1<=args.rounds<=16 and 990<=args.budget_seconds<=5100
    assert set(args.axes)=={0,1,2}
    if args.mode=="termination-preflight":
        termination_preflight()
        return
    handlers={sig:signal.getsignal(sig) for sig in (signal.SIGTERM,signal.SIGINT)}
    for sig in handlers:signal.signal(sig,request_stop)
    try:
        if args.mode=="prepare":prepare()
        elif args.mode=="preflight":preflight()
        elif args.mode=="run":run(args.rounds,args.seed,args.axes,args.budget_seconds)
        else:
            _CLEANING=True
            if OUT.is_dir():
                with stopped_writer():export(args.emit_originals)
            else:export(args.emit_originals)
    finally:
        for sig,handler in handlers.items():signal.signal(sig,handler)
        _CLEANING=False
    if _STOP_REQUEST is not None:raise Termination("Stopped after cleanup/export")

if __name__=="__main__":
    main()
