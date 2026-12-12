"""Recover early0/main60 candidates from immutable originals and bound every run.

No candidate count, restored journal, or geometry check is a complete source
receipt. New positives retain the unchanged worker's actual-board acceptance.
"""
if not __debug__:
    raise RuntimeError("Assertions required")
from pathlib import Path
from collections import Counter
import argparse
import ast
import base64
import gc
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

HERE=Path(__file__).resolve().parent
ROOT=next(p for p in HERE.parents if (p/"ordinary-5x5x5/FiveCube/Board.lean").is_file())
MAIN=ROOT/"exploration/recovered_second_frontier001/root_shared_early0_001/main60"
OUT=HERE/"output"
EXPORT=HERE/"export"
POSITIVE=ROOT/"exploration/recovery_checkpoint/progress041/main60_positive_prefix001.jsonl"
ATTEMPTS=ROOT/"exploration/recovery_checkpoint/progress041/main60_attempts_prefix001.jsonl"
BASELINE="5279888b1570ea6da9961609257b2dcfebdc423f"
EXPECTED_ORIGINALS=11724
EXPECTED_COVERAGE=6286837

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
    record=json.loads((HERE/"baseline_inputs.json").read_bytes())
    assert record["format"]=="MAIN60-ACTIONS-CANDIDATE-BASELINE-V1"
    assert record["checkpoint"]==BASELINE and record["candidate_only"] is True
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
    return raw

def bounded(command,seconds):
    print(json.dumps({"candidate_command":list(map(str,command)),"timeout_seconds":seconds}),flush=True)
    process=subprocess.Popen(list(map(str,command)),cwd=ROOT,start_new_session=True)
    try:
        result=process.wait(timeout=seconds)
        if result:raise subprocess.CalledProcessError(result,command)
    except BaseException:
        if process.poll() is None:
            os.killpg(process.pid,signal.SIGKILL)
            process.wait()
        raise

def prepare():
    record=load_baseline()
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
    exact(OUT/"attempts.jsonl",ATTEMPTS.read_bytes())
    assert len((OUT/"positive.jsonl").read_bytes().splitlines())==EXPECTED_ORIGINALS
    assert len(ATTEMPTS.read_bytes().splitlines())==5026
    print(json.dumps({"phase":"prepared","candidate_only":True,"recovered_positive_records":EXPECTED_ORIGINALS}),flush=True)

def preflight():
    load_baseline()
    bounded([sys.executable,"-B","-u",MAIN/"source_proof/verify.py",
             "--geometry-only","--report",HERE/"fresh_geometry.json"],600)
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
    pins=r.inputs()
    pins.update(native_inputs())
    baseline=load_baseline()
    pins.update({name:{k:pin[k] for k in ("bytes","sha256")}
                 for name,pin in baseline["files"].items()})
    for path in (Path(__file__),HERE/"baseline_inputs.json",HERE/"fresh_geometry.json",
                 MAIN/"worker_v3.py",MAIN/"copied_inputs.json",POSITIVE,ATTEMPTS):
        pins[r.relative(path)]=r.meta(path)
    saved=r.runtime.state()
    with Coverage() as cover:
        with r.runtime.bounded_runtime():
            retained=cover.reconstruct(rows,fresh=False)
            values,covered=cover.copy()
            assert covered==EXPECTED_COVERAGE
            assert tuple(cover.flags.count(k) for k in range(4))==(7154957,11,5223,54)
            assert set(i for i,flag in enumerate(cover.flags) if flag==1)==set(d.WINS)
            remaining=dict(Counter(int(flag) for token,flag in zip(values,cover.flags) if not token))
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
            "original_journal_records":EXPECTED_ORIGINALS,"retained_originals":len(retained),
            "freshly_rebuilt_candidate_coverage":covered,"remaining_by_flag":remaining,
            "saved_selectors_used":False,"historical_local_games_replayed":False,
            "fresh_public_admission_smoke":samples,"inputs":pins,"runtime_restored":True}
    exact(HERE/"preflight.json",encoded(record))
    print(json.dumps({"phase":"preflight",**record,**performance}),flush=True)

def run(rounds,seed):
    load_baseline()
    record=json.loads((HERE/"preflight.json").read_bytes())
    assert record["format"]=="MAIN60-ACTIONS-CANDIDATE-PREFLIGHT-V1"
    assert record["candidate_only"] is True and record["complete_source"] is False
    for name,pin in record["inputs"].items():assert meta(ROOT/name)==pin
    started=time.monotonic()
    for number in range(rounds):
        command=[sys.executable,"-B","-u",MAIN/"worker_v3.py","--output",OUT,
                 "--imports",MAIN/"recovered_originals001.json","--seconds",170,
                 "--reconstruct-seconds",600,"--queries",1024,"--seed",seed+number,
                 "--per-query",1,"--growth",8,"--options",256,"--local-calls",300000,
                 "--axes",1,0,2]
        bounded(command,900)
        load_baseline()
        for name,pin in record["inputs"].items():assert meta(ROOT/name)==pin
        ref=json.loads((OUT/"latest.json").read_bytes())
        folder=(ROOT/ref["snapshot"]).resolve()
        assert folder.parent==OUT/"snapshots" and meta(folder/"manifest.json")==ref["manifest"]
        report=json.loads((folder/"report.json").read_bytes())
        print(json.dumps({"phase":"candidate_round","round":number+1,"elapsed":time.monotonic()-started,
                          **{k:report[k] for k in ("covered","retained_originals","queries","remaining_by_flag")}}),flush=True)
        assert report["candidate_only"] is True and report["complete_source"] is False
        if report["covered"]==7160234:break

def export(emit):
    assert not EXPORT.exists()
    EXPORT.mkdir()
    files={}
    for path in (Path(__file__),HERE/"baseline_inputs.json",HERE/"fresh_geometry.json",
                 HERE/"preflight.json",MAIN/"copied_inputs.json",
                 OUT/"inputs.json",OUT/"positive.jsonl",OUT/"attempts.jsonl",OUT/"latest.json"):
        if path.is_file():files[str(path.relative_to(ROOT))]=path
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
    attempts_base=ATTEMPTS.read_bytes()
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
                 "candidate_only":True,"complete_source":False,"baseline_attempt_records":5026,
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

if __name__=="__main__":
    parser=argparse.ArgumentParser()
    parser.add_argument("mode",choices=("prepare","preflight","run","export"))
    parser.add_argument("--rounds",type=int,default=6)
    parser.add_argument("--seed",type=int,default=607000)
    parser.add_argument("--emit-originals",action="store_true")
    args=parser.parse_args()
    assert 1<=args.rounds<=6
    if args.mode=="prepare":prepare()
    elif args.mode=="preflight":preflight()
    elif args.mode=="run":run(args.rounds,args.seed)
    else:export(args.emit_originals)
