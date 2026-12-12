"""Exact full-frame stream/copy/RSS/time regression for quiet33 main.

No search query is issued. The frozen prepare/preflight and old input lease
remain intact; only original rows seed the separate private candidate lease.
"""
if not __debug__:
    raise RuntimeError("Assertions required")
from collections import Counter
from contextlib import contextmanager
from pathlib import Path
import argparse
import gc
import fcntl
import hashlib
import importlib.util
import json
import os
import signal
import struct
import sys
import tempfile
import time

HERE=Path(__file__).resolve().parent
ROOT=next(p for p in HERE.parents if (p/"ordinary-5x5x5/FiveCube/Board.lean").is_file())
OLD=ROOT/"exploration/recovered_second_frontier001/winning_attack/shared_early33_001/recovery_candidate001"
OLD_MAIN=OLD/"candidate/main"
PRIVATE=HERE/"candidate/main"
SEED=HERE/"seed"
HELPER=PRIVATE/"snapshot_stream001.py"
WORKER=PRIVATE/"worker_stream.py"
EXPECTED_ORIGINALS=23586
EXPECTED_ATTEMPTS=12684
EXPECTED_FLAGS=(7154975,11,5223,36)
REQUIRED=7160234
MIN_COVERAGE=6982618
SOURCE_BUNDLE={"bytes":13999567,"sha256":"31396fbdcb10299e0ec96cb7129befbf55f31b51925b0286bdd96f2fad9a98ea"}
OLD_WORKER={"bytes":16732,"sha256":"aff5978ecaba06c3156906c742e93e294e51ef9cde30c910b4ef463fb8394d79"}
PRIVATE_PINS={
    "common.py": {
        "bytes": 3915,
        "sha256": "748fbb347aab0ab105ab1ebf52d125e899597391a8b0e4409c6994eaec46bf0b"
    },
    "domains.py": {
        "bytes": 7264,
        "sha256": "e707644ed6262d85eec8873f0251bf0c206601fbf255982be3d64e81d1a9a6af"
    },
    "marking.py": {
        "bytes": 7313,
        "sha256": "22f847e3b23c8e0f938d2b115153db6e0b06faffb7edaead51d1afaa66874d05"
    },
    "coverage.cpp": {
        "bytes": 9528,
        "sha256": "3c98e351829b12ae823c4c0dd73eab0112249b362282825ee6e5329c39206dc7"
    },
    "engine/engine.py": {
        "bytes": 5752,
        "sha256": "177edddacd2e7be800efb85621c6ddcf49e67c0559cbad1ca12b7c584afb4024"
    },
    "engine/native_finder.cpp": {
        "bytes": 15868,
        "sha256": "06dd238b3bcd17b3454ad1df74b89653ce5c1c7761ecf4dd0855dfc5fb4801b2"
    },
    "worker_stream.py": {
        "bytes": 16881,
        "sha256": "9838dd3908f5043ac65f0bc8c63ae4c23e336c8c9d7311406e5e3ad181147715"
    },
    "snapshot_stream001.py": {
        "bytes": 2918,
        "sha256": "5115e325b58d4fc9c1138954006182ae9fa445e36c71d8b5d075aa84e2fc2917"
    }
}
def meta(path):
    path = Path(path)
    assert path.is_file() and not path.is_symlink()
    h = hashlib.sha256()
    with path.open("rb") as stream:
        for raw in iter(lambda: stream.read(1 << 20), b""):
            h.update(raw)
    return {"bytes": path.stat().st_size, "sha256": h.hexdigest()}


def load(name, path):
    spec = importlib.util.spec_from_file_location(name, path)
    module = importlib.util.module_from_spec(spec)
    sys.modules[name] = module
    spec.loader.exec_module(module)
    return module


def exact(path, value):
    raw = (json.dumps(value, sort_keys=True, separators=(",", ":"), allow_nan=False)+"\n").encode()
    with path.open("xb") as stream:
        assert stream.write(raw) == len(raw)
        stream.flush()
        os.fsync(stream.fileno())


@contextmanager
def deadline(seconds):
    previous = signal.getsignal(signal.SIGALRM)
    assert signal.getitimer(signal.ITIMER_REAL) == (0.0, 0.0)
    def stop(*_):
        raise TimeoutError("Bounded streaming regression deadline")
    signal.signal(signal.SIGALRM, stop)
    signal.setitimer(signal.ITIMER_REAL, seconds)
    try:
        yield
    finally:
        signal.setitimer(signal.ITIMER_REAL, 0)
        signal.signal(signal.SIGALRM, previous)


def synthetic_checks(helper):
    class Fake:
        def __init__(self, values, flags, next_token=7):
            self.values, self.flags, self.next_token = values, bytes(flags), next_token
        def get(self, index):
            return self.values[index]
    def rss():
        return {"current_rss_kib": 0, "synthetic_callback": True}
    passed = []
    with tempfile.TemporaryDirectory(prefix="quiet33-stream-regression-") as temp:
        folder = Path(temp)
        values = [0, 1, 6, 0, 2] * 14000  # More than four complete chunks.
        flags = [1, 0, 2, 4, 3] * 14000
        obj = Fake(values, flags)
        count, gaps, info = helper.write_selector(folder/"good", obj, 42000, rss,
                                                  excluded_flags=(1, 4))
        assert count == 42000 and gaps == {1: 14000, 4: 14000}
        expected = b"".join(struct.pack("<I", token) for token in values)
        assert (folder/"good").read_bytes() == expected
        assert info["max_buffer_bytes"] == 65536 and len(info["live_chunk_rss_samples"]) >= 2
        passed.append("exact_multichunk_little_endian_bytes_and_flag4")
        bad = (
            ("token_limit", Fake([7], [0]), 1, (1,)),
            ("win_token", Fake([1], [1]), 1, (1,)),
            ("delegated_token", Fake([1], [4]), 1, (1, 4)),
            ("wrong_count", Fake([1], [0]), 0, (1,)),
        )
        for name, obj, expected_count, excluded in bad:
            try:
                helper.write_selector(folder/name, obj, expected_count, rss, excluded_flags=excluded)
            except AssertionError:
                passed.append(name+"_rejected")
            else:
                raise AssertionError(name)
        class Changed(Fake):
            def get(self, index):
                self.next_token = 8
                return super().get(index)
        try:
            helper.write_selector(folder/"changed", Changed([1], [0]), 1, rss)
        except AssertionError:
            passed.append("concurrent_token_change_rejected")
        else:
            raise AssertionError("Changed source accepted")
        def reject_rss():
            raise AssertionError("Synthetic RSS failure")
        try:
            helper.write_selector(folder/"rss", Fake([1], [0]), 1, reject_rss)
        except AssertionError as exc:
            assert str(exc) == "Synthetic RSS failure"
            passed.append("live_chunk_RSS_failure_propagates")
        else:
            raise AssertionError("RSS failure swallowed")
    return passed


def encoded(value):
    return (json.dumps(value,sort_keys=True,separators=(",",":"),allow_nan=False)+"\n").encode()

def read(raw):
    def unique(pairs):
        out=dict(pairs);assert len(out)==len(pairs),"Duplicate JSON keys"
        return out
    def bad(value):
        raise ValueError(value)
    return json.loads(raw,object_pairs_hook=unique,parse_constant=bad)

def relative(path):
    return str(Path(path).resolve().relative_to(ROOT))

def checked_inputs(pins):
    for name,pin in pins.items():
        path=(ROOT/name).resolve()
        assert path.is_relative_to(ROOT) and meta(path)==pin,name

def checked_original_authority():
    prepared=read((HERE/"prepared_stream.json").read_bytes())
    assert prepared["format"]=="QUIET33-MAIN-STREAM-PREPARED-V1"
    assert prepared["candidate_only"] is True and prepared["complete_source"] is False
    assert prepared["original_records"]==EXPECTED_ORIGINALS and prepared["attempt_records"]==EXPECTED_ATTEMPTS
    checked_inputs(prepared["inputs"])
    assert meta(SEED/"source_bundle.json")==SOURCE_BUNDLE
    source=read((SEED/"source_bundle.json").read_bytes())
    assert source["format"]=="QUIET33-CANDIDATE-RECOVERY-BUNDLE-V1"
    assert source["candidate_only"] is True and source["complete_source"] is False
    assert source["frame"]=="main" and source["checkpoint"]=="5279888b1570ea6da9961609257b2dcfebdc423f"
    assert set(source["files"])=={"inputs.json","positive.jsonl","attempts.jsonl","restart.json"}
    assert source["prepared"]=={
        "copied_inputs":meta(OLD_MAIN/"copied_inputs.json"),
        "catalog":meta(OLD_MAIN/"catalog001.json")}
    for name,item in source["files"].items():
        assert item["encoding"]=="utf-8"
        raw=item["content"].encode()
        pin={"bytes":len(raw),"sha256":hashlib.sha256(raw).hexdigest()}
        assert pin=={k:item[k] for k in ("bytes","sha256")}
        assert meta(SEED/name)==pin and (SEED/name).read_bytes()==raw
        assert (OLD/"discovery/main"/name).read_bytes()==raw
    old_identity=read((SEED/"inputs.json").read_bytes())
    cursor=read((SEED/"restart.json").read_bytes())
    assert cursor["format"]=="QUIET33-CANDIDATE-RESTART-V1"
    assert cursor["candidate_only"] is True and cursor["complete_source"] is False
    assert cursor["inputs_sha256"]==hashlib.sha256(encoded(old_identity)).hexdigest()
    assert cursor["positive_prefix"]==meta(SEED/"positive.jsonl")
    checked_inputs(old_identity["inputs"])
    old_preflight=read((OLD/"preflight/main.json").read_bytes())
    assert old_preflight["format"]=="QUIET33-CANDIDATE-PREFLIGHT-V1"
    assert old_preflight["candidate_only"] is True and old_preflight["complete_source"] is False
    assert old_preflight["frame"]=="main" and old_preflight["native_python_flags_identical"] is True
    assert old_preflight["runtime_restored"] is True
    assert old_preflight["resume_regression"]["invalid_cases_rejected"]==5
    checked_inputs(old_preflight["inputs"])
    assert meta(OLD_MAIN/"worker.py")==OLD_WORKER
    for name,pin in PRIVATE_PINS.items():
        assert meta(PRIVATE/name)==pin
        if name not in ("worker_stream.py","snapshot_stream001.py"):
            assert meta(OLD_MAIN/name)==pin
    for name in ("catalog001.json","copied_inputs.json","worker.py"):
        assert (PRIVATE/name).read_bytes()==(OLD_MAIN/name).read_bytes()
    pins={**prepared["inputs"],**old_preflight["inputs"],**old_identity["inputs"]}
    for path in (Path(__file__),HERE/"prepared_stream.json",SEED/"source_bundle.json",
                 *(SEED/name for name in source["files"]),HELPER,WORKER):
        pins[relative(path)]=meta(path)
    del source,prepared,cursor
    gc.collect()
    return old_identity,dict(sorted(pins.items()))

def private_snapshot_authority(old_identity):
    output=HERE/"discovery/main"
    lease=read((output/"inputs.json").read_bytes())
    expected=dict(old_identity);expected_inputs={}
    old_prefix=relative(OLD_MAIN)+"/";private_prefix=relative(PRIVATE)+"/"
    for name,pin in old_identity["inputs"].items():
        if name==old_prefix+"worker.py":
            name=private_prefix+"worker_stream.py";pin=PRIVATE_PINS["worker_stream.py"]
        elif name.startswith(old_prefix):
            name=private_prefix+name[len(old_prefix):]
        expected_inputs[name]=pin
    expected_inputs[private_prefix+"snapshot_stream001.py"]=PRIVATE_PINS["snapshot_stream001.py"]
    expected["inputs"]=expected_inputs
    assert lease==expected,"Fresh private input lease does not bind exact copied code"
    assert lease!=old_identity
    checked_inputs(expected_inputs)
    latest=read((output/"latest.json").read_bytes())
    folder=(ROOT/latest["snapshot"]).resolve()
    assert folder.parent==output/"snapshots"
    assert meta(folder/"manifest.json")==latest["manifest"]
    manifest=read((folder/"manifest.json").read_bytes())
    assert manifest["candidate_only"] is True and manifest["complete_source"] is False
    assert set(manifest["files"])=={"table.json","table.coverage","classification.bin","report.json"}
    for name,pin in manifest["files"].items():assert meta(folder/name)==pin
    table=read((folder/"table.json").read_bytes())
    report=read((folder/"report.json").read_bytes())
    assert table["candidate_only"] is report["candidate_only"] is True
    assert table["complete_source"] is report["complete_source"] is False
    assert table["saved_selectors_used"] is False
    assert table["frame"]==lease["frame"] and table["inputs"]==lease["inputs"]
    assert table["import_pool_sha256"]==lease["import_pool_sha256"]
    assert table["covered"]==report["covered"] and MIN_COVERAGE<=table["covered"]<=REQUIRED
    assert report["queries"]==report["positive_queries"]==0
    assert MIN_COVERAGE<=report["before"]<=report["covered"]
    assert report["parameters"]["search_budget_seconds"]==1
    assert table["import_cursor"]==report["import_cursor"]
    assert 0<=table["import_cursor"]<=report["import_rows"]
    assert manifest["files"]["table.coverage"]["bytes"]==4*7160245
    assert manifest["files"]["classification.bin"]["bytes"]==7160245
    assert report["retained_originals"]==len(table["supports"])
    assert (output/"attempts.jsonl").read_bytes()==(SEED/"attempts.jsonl").read_bytes()
    before=(SEED/"positive.jsonl").read_bytes();current=(output/"positive.jsonl").read_bytes()
    assert current.startswith(before) and current.endswith(b"\n")
    suffix=current[len(before):]
    additions=[read(line) for line in suffix.splitlines()]
    assert len(additions)==report["new_originals"]
    for item in additions:
        assert item["candidate_only"] is True and item["public_checked"] is True
        assert item["origin"]["kind"]=="original_hint"
    support_pin={"records":len(table["supports"]),"sha256":hashlib.sha256(encoded(table["supports"])).hexdigest()}
    pins={relative(output/name):meta(output/name) for name in ("inputs.json","latest.json","positive.jsonl","attempts.jsonl")}
    pins[relative(folder/"manifest.json")]=meta(folder/"manifest.json")
    for name,pin in manifest["files"].items():pins[relative(folder/name)]=pin
    del table,before,current,suffix;gc.collect()
    return folder,report,support_pin,additions,pins

def validate_journals(r,old_identity):
    d=r.d
    assert d.TOTAL==7160245 and d.COUNTS==EXPECTED_FLAGS
    assert old_identity["format"]=="QUIET33-RECOVERY-MAIN-DISCOVERY-INPUTS-V1"
    assert old_identity["frame"]==d.frame()
    frame=hashlib.sha256(encoded(d.frame())).hexdigest()
    catalog=r.read(PRIVATE/"catalog001.json")
    assert catalog["frame"]==d.frame() and catalog["candidate_only"] is True
    assert catalog["source_claim"] is False and catalog["complete_source"] is False
    imports=[r.normalize(row) for row in catalog["supports"]]
    imports=list({encoded(row):row for row in imports}.values())
    imports.sort(key=lambda row:(sum(h.bit_count() for h in row[2]),row[0],row[1],row[2]))
    assert old_identity["import_pool_sha256"]==hashlib.sha256(encoded(imports)).hexdigest()
    assert old_identity["mask_pool_sha256"]==hashlib.sha256(encoded(sorted(set(catalog["masks"])))).hexdigest()
    del imports,catalog
    rows=[];seen=set()
    with (SEED/"positive.jsonl").open("rb") as stream:
        for line in stream:
            assert line.endswith(b"\n") and len(line)<=65536
            item=read(line)
            assert item["candidate_only"] is True and item["public_checked"] is True
            assert item["frame_sha256"]==frame
            x=d.decode(item["witness"])
            assert item["witness_x"]==sorted(x)
            row=r.normalize(item["row"])
            assert not x&frozenset(row[0])
            key=encoded(row)
            assert key not in seen
            seen.add(key);rows.append(row)
    assert len(rows)==EXPECTED_ORIGINALS
    count=0
    with (SEED/"attempts.jsonl").open("rb") as stream:
        for line in stream:
            assert line.endswith(b"\n") and len(line)<=65536
            item=read(line)
            assert item["frame_sha256"]==frame
            assert item["x"]==sorted(d.decode(item["index"]))
            assert item["result"] in ("POSITIVE","UNKNOWN")
            count+=1
    assert count==EXPECTED_ATTEMPTS
    del seen,item
    gc.collect()
    return rows

def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--report",type=Path,required=True)
    args=parser.parse_args()
    report_path=args.report.resolve()
    assert report_path.is_relative_to(HERE) and not report_path.exists()
    report_path.parent.mkdir(parents=True,exist_ok=True)
    lock=(HERE/'discovery/main/writer.lock').open('a')
    fcntl.flock(lock,fcntl.LOCK_EX|fcntl.LOCK_NB)
    identity,pins=checked_original_authority()
    private_folder,private_report,support_pin,additions,snapshot_pins=private_snapshot_authority(identity)
    pins.update(snapshot_pins)
    helper=load("quiet33_private_snapshot_stream",HELPER)
    sys.path.insert(0,str(PRIVATE))
    import common as r
    from marking import Coverage,native_inputs
    current_inputs={**r.inputs(),**native_inputs()}
    frozen_expected={}
    for name,pin in current_inputs.items():
        old_name=name.replace(relative(PRIVATE)+"/",relative(OLD_MAIN)+"/")
        frozen_expected[old_name]=pin
    for path in (OLD_MAIN/"worker.py",OLD_MAIN/"marking.py",OLD_MAIN/"copied_inputs.json",
                 OLD_MAIN/"engine/engine.py",OLD_MAIN/"engine/native_finder.cpp",OLD_MAIN/"catalog001.json"):
        frozen_expected[relative(path)]=meta(path)
    assert identity["inputs"]==frozen_expected,"Old complete lease must match the unchanged prepared source"
    rows=validate_journals(r,identity)
    seen={encoded(row) for row in rows}
    frame_hash=hashlib.sha256(encoded(r.d.frame())).hexdigest()
    for item in additions:
        assert item["frame_sha256"]==frame_hash
        x=r.d.decode(item["witness"])
        assert item["witness_x"]==sorted(x)
        row=r.normalize(item["row"])
        assert not x&frozenset(row[0]) and encoded(row) not in seen
        seen.add(encoded(row));rows.append(row)
    del seen;gc.collect()
    pins.update(current_inputs)
    for name in PRIVATE_PINS:
        pins[relative(PRIVATE/name)]=meta(PRIVATE/name)
    pins=dict(sorted(pins.items()))
    checked_inputs(pins)
    unit=synthetic_checks(helper)
    saved=r.runtime.state()
    output=HERE/"snapshot_equivalence";output.mkdir()
    started=time.monotonic()
    with Coverage() as cover:
        with r.runtime.bounded_runtime():
            with deadline(600):
                retained=cover.reconstruct(rows,fresh=False)
            assert cover.statistics["probes"]==EXPECTED_ORIGINALS+len(additions)
            assert 1<=len(retained)<=EXPECTED_ORIGINALS+len(additions)
            assert support_pin=={"records":len(retained),"sha256":hashlib.sha256(encoded(retained)).hexdigest()}
            for item in additions:
                r.check_certificate(r.d.decode(item["witness"]),item["row"][0],item["row"][1:])
            assert meta(private_folder/"classification.bin")=={
                "bytes":len(cover.flags),"sha256":hashlib.sha256(cover.flags).hexdigest()}
            assert tuple(cover.flags.count(k) for k in range(4))==EXPECTED_FLAGS
            assert {i for i,flag in enumerate(cover.flags) if flag==1}==r.d.WINS
            reference,covered=cover.copy()
            assert MIN_COVERAGE<=covered<=REQUIRED
            assert covered==private_report['covered']
            expected_gaps=Counter(int(flag) for token,flag in zip(reference,cover.flags) if not token)
            assert expected_gaps[1]==11 and sum(expected_gaps.values())+covered==r.d.TOTAL
            assert {str(k):v for k,v in expected_gaps.items()}==private_report['remaining_by_flag']
            actual_samples=[]
            for index,token in enumerate(reference):
                if token:
                    row=retained[token-1]
                    x=r.d.decode(index)
                    r.check_certificate(x,row[0],row[1:])
                    actual_samples.append({"index":index,"row":row,"x":sorted(x),"fresh_public_checked":True})
                    if len(actual_samples)==3:
                        break
            assert len(actual_samples)==3
            retained_count=len(retained)
            if sys.byteorder!="little":
                reference.byteswap()
            raw=memoryview(reference).cast("B")
            try:
                reference_live=r.runtime.collect_and_check()
                with (output/"reference.coverage").open("xb") as stream:
                    assert stream.write(raw)==raw.nbytes==4*r.d.TOTAL
                    stream.flush();os.fsync(stream.fileno())
            finally:
                raw.release()
            del reference
            rows.clear();retained.clear();gc.collect()
            before=dict(cover.statistics)
            scan_started=time.monotonic()
            with deadline(90):
                actual,gaps,streaming=helper.write_selector(
                    output/"streamed.coverage",cover,covered,r.runtime.collect_and_check,
                    excluded_flags=(1,))
            scan_seconds=time.monotonic()-scan_started
            assert scan_seconds<=60,("Scalar streaming too slow",scan_seconds)
            assert actual==covered and gaps==expected_gaps
            assert streaming["max_buffer_bytes"]==65536
            assert len(streaming["live_chunk_rss_samples"])==8
            assert all(sample["current_rss_kib"]<=240*1024 for sample in streaming["live_chunk_rss_samples"])
            assert cover.statistics==before
            assert meta(output/"reference.coverage")==meta(output/"streamed.coverage")==meta(private_folder/"table.coverage")
            with (output/"reference.coverage").open("rb") as a,(output/"streamed.coverage").open("rb") as b,(private_folder/"table.coverage").open("rb") as c:
                while True:
                    left,right,worker=a.read(1<<20),b.read(1<<20),c.read(1<<20)
                    assert left==right==worker
                    if not left:break
            performance=r.runtime.collect_and_check()
    assert r.runtime.state()==saved
    checked_inputs(pins)
    result={"format":"QUIET33-MAIN-SNAPSHOT-STREAM-EQUIVALENCE-V1",
            "candidate_only":True,"complete_source":False,"frame":r.d.frame(),
            "source_bundle":SOURCE_BUNDLE,"consumed_originals":EXPECTED_ORIGINALS,
            "attempt_records":EXPECTED_ATTEMPTS,"retained_originals":retained_count,
            "fresh_catalog_originals":len(additions),
            "fresh_catalog_originals_rechecked":len(additions),
            "total_originals_reconstructed":EXPECTED_ORIGINALS+len(additions),
            "private_worker_snapshot":meta(private_folder/"table.coverage"),
            "private_input_lease":meta(HERE/"discovery/main/inputs.json"),
            "private_zero_query_report":private_report,
            "covered":covered,"remaining_by_flag":dict(expected_gaps),
            "classification_counts":list(EXPECTED_FLAGS),"excluded_flags":[1],
            "reference_copy":meta(output/"reference.coverage"),
            "streamed":meta(output/"streamed.coverage"),"all_bytes_compared":True,
            "native_and_admission_code_unchanged":True,"synthetic_checks":unit,
            "stream_scan_seconds":scan_seconds,"stream_scan_limit_seconds":60,
            "streaming":streaming,"reference_live_buffer":reference_live,
            "performance":performance,"seconds":time.monotonic()-started,
            "runtime_restored":True,"finder_queries":0,"all_original_local_games_replayed":False,
            "fresh_actual_admission_samples":actual_samples,"inputs":pins}
    exact(report_path,result)
    print("QUIET33_MAIN_STREAM_PREFLIGHT "+json.dumps(result,sort_keys=True),flush=True)
    fcntl.flock(lock,fcntl.LOCK_UN);lock.close()

if __name__=="__main__":
    main()
