"""Fresh main24 selector byte/count/RSS/runtime regression before bounded search.

The historical baseline is independently authenticated, not relabelled fresh.
All rows remain candidates; no local-game or source-completion claim is made.
"""
if not __debug__:
    raise RuntimeError("Assertions required")
from collections import Counter
from contextlib import contextmanager
from pathlib import Path
import argparse
import fcntl
import gc
import hashlib
import json
import os
import signal
import sys
import time

HERE=Path(__file__).resolve().parent
ROOT=next(p for p in HERE.parents if (p/"ordinary-5x5x5/FiveCube/Board.lean").is_file())
OLD=HERE.parent/"recovery_candidate001"
CANDIDATE=OLD/"candidate"
HISTORICAL=ROOT/"exploration/recovery_checkpoint/progress044/main24_remote_preflight.json"
HISTORICAL_PIN={"bytes":7143,"sha256":"e727ee9b373ad6d45f9e9cb324e35e56c0906616d076648dde250cdf5cf36914"}
FLAGS=(7136248,123,4770,120,18984)

def encoded(value):
    return (json.dumps(value,sort_keys=True,separators=(",",":"),allow_nan=False)+"\n").encode()

def read(path):
    raw=Path(path).read_bytes()
    assert len(raw)<=64<<20
    def unique(pairs):
        value=dict(pairs)
        assert len(value)==len(pairs)
        return value
    def bad(value):
        raise ValueError(value)
    return json.loads(raw,object_pairs_hook=unique,parse_constant=bad)

def meta(path):
    path=Path(path)
    assert path.is_file() and not path.is_symlink()
    h=hashlib.sha256()
    with path.open("rb") as stream:
        for block in iter(lambda:stream.read(1<<20),b""):
            h.update(block)
    return {"bytes":path.stat().st_size,"sha256":h.hexdigest()}

def check_pins(inputs):
    assert all(meta(ROOT/name)==pin for name,pin in inputs.items())
    for module in tuple(sys.modules.values()):
        name=getattr(module,"__file__",None)
        if name:
            path=Path(name).resolve()
            if path.suffix==".py" and path.is_relative_to(ROOT):
                assert inputs.get(str(path.relative_to(ROOT)))==meta(path),str(path)

@contextmanager
def deadline(seconds):
    previous=signal.getsignal(signal.SIGALRM)
    assert signal.getitimer(signal.ITIMER_REAL)==(0.0,0.0)
    def stop(*_):
        raise TimeoutError("Bounded main24 stream regression")
    signal.signal(signal.SIGALRM,stop)
    signal.setitimer(signal.ITIMER_REAL,seconds)
    try:
        yield
    finally:
        signal.setitimer(signal.ITIMER_REAL,0)
        signal.signal(signal.SIGALRM,previous)

def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--output",type=Path,required=True)
    parser.add_argument("--report",type=Path,required=True)
    parser.add_argument("--manifest-sha256",required=True)
    args=parser.parse_args()
    output=args.output.resolve()
    report_path=args.report.resolve()
    assert output.is_relative_to(HERE/"actions_runs") and output.name=="candidate"
    assert report_path.parent==output.parent and not report_path.exists()
    manifest_path=HERE/"stream_manifest.json"
    assert meta(manifest_path)["sha256"]==args.manifest_sha256
    manifest=read(manifest_path)
    assert manifest["format"]=="MAIN24-PRIVATE-SNAPSHOT-STREAM-V1"
    assert manifest["candidate_only"] is True and manifest["complete_source"] is False
    assert manifest["excluded_flags"]==[1,4]
    assert set(manifest["files"])=={
        "worker_snapshot_v4.py","snapshot_stream001.py","stream_preflight.py","run_bounded_stream.py"}
    for name,pin in manifest["files"].items():
        assert meta(HERE/name)=={k:pin[k] for k in ("bytes","sha256")}
    assert meta(CANDIDATE/"worker.py")==manifest["frozen_worker"]
    for name in ("worker_snapshot_v4.py","snapshot_stream001.py"):
        assert meta(CANDIDATE/name)==meta(HERE/name)
    assert meta(HISTORICAL)==HISTORICAL_PIN
    historical=read(HISTORICAL)
    assert historical["format"]=="SHARED91-RECOVERY-CANDIDATE-PREFLIGHT-V1"
    assert historical["freshly_rebuilt_candidate_coverage"]==6555318
    assert historical["old_boolean_coverage_equivalent"] is True
    assert historical["candidate_only"] is True and historical["complete_source"] is False
    inputs=dict(historical["inputs"])
    assert len(inputs)==34
    for name,pin in inputs.items():
        assert meta(ROOT/name)==pin
    assert all(name not in sys.modules for name in ("domains","common","marking","snapshot_stream001"))
    sys.path.insert(0,str(CANDIDATE))
    import common as r
    import marking as m
    import snapshot_stream001 as helper
    for module,name in ((r,"common.py"),(m,"marking.py"),(helper,"snapshot_stream001.py")):
        assert Path(module.__file__).resolve()==CANDIDATE/name
    assert r.d.BASE=={1,91,93} and r.d.BEFORE=={0,24,31,33,62,124}
    assert r.d.TOTAL==7160245 and r.d.frame()["required"]==7141138
    inputs.update(r.inputs());inputs.update(m.native_inputs())
    for path in (Path(__file__),manifest_path,HISTORICAL,
                 *(HERE/name for name in manifest["files"]),
                 CANDIDATE/"worker_snapshot_v4.py",CANDIDATE/"snapshot_stream001.py"):
        inputs[str(path.relative_to(ROOT))]=meta(path)
    with (output/"writer.lock").open("a+b") as lock:
        fcntl.flock(lock,fcntl.LOCK_EX|fcntl.LOCK_NB)
        latest=read(output/"latest.json")
        snapshot=(ROOT/latest["snapshot"]).resolve()
        assert snapshot.parent==output/"snapshots"
        assert meta(snapshot/"manifest.json")==latest["manifest"]
        record=read(snapshot/"manifest.json")
        assert record["candidate_only"] is True and record["complete_source"] is False
        assert set(record["files"])=={"table.json","table.coverage","classification.bin","report.json"}
        for name,pin in record["files"].items():
            assert meta(snapshot/name)==pin
        lease=read(output/"inputs.json")
        table=read(snapshot/"table.json")
        prior=read(snapshot/"report.json")
        assert table["candidate_only"] is prior["candidate_only"] is True
        assert table["complete_source"] is prior["complete_source"] is False
        assert table["frame"]==lease["frame"]==r.d.frame()
        assert table["inputs"]==lease["inputs"]
        assert table["saved_selectors_used"] is False
        assert prior["queries"]==prior["positive_queries"]==prior["new_originals"]==0
        assert prior["before"]==prior["covered"]==table["covered"]
        assert prior["imports_done"] is True
        assert prior["import_cursor"]==prior["import_rows"]==table["import_cursor"]==0
        inputs.update(lease["inputs"])
        for name in ("worker_snapshot_v4.py","snapshot_stream001.py"):
            assert inputs[str((CANDIDATE/name).relative_to(ROOT))]==meta(CANDIDATE/name)
        for path in (output/"inputs.json",output/"latest.json",snapshot/"manifest.json",
                     *(snapshot/name for name in record["files"])):
            inputs[str(path.relative_to(ROOT))]=meta(path)
        rows=[r.normalize(row) for row in table["supports"]]
        expected_retained=len(rows)
        assert expected_retained==prior["retained_originals"]==len({r.encoded(row) for row in rows})
        expected_count=table["covered"]
        assert 6555318<=expected_count<=7141138
        expected_remaining={int(k):v for k,v in prior["remaining_by_flag"].items()}
        table=None;gc.collect()
        check_pins(inputs)
        before=r.runtime.state()
        folder=output.parent/"stream_equivalence"
        folder.mkdir()
        started=time.monotonic()
        with r.runtime.bounded_runtime():
            with m.Coverage() as cover:
                assert tuple(cover.flags.count(k) for k in range(5))==FLAGS
                assert (snapshot/"classification.bin").read_bytes()==cover.flags
                with deadline(600):
                    retained=cover.reconstruct(rows,fresh=False)
                assert cover.statistics["probes"]==expected_retained
                assert retained==rows and len(retained)==expected_retained
                rows.clear();retained.clear();gc.collect()
                reference,covered=cover.copy()
                assert covered==expected_count
                expected_gaps=Counter(int(flag) for token,flag in zip(reference,cover.flags) if not token)
                assert dict(expected_gaps)==expected_remaining
                assert expected_gaps[1]==123 and expected_gaps[4]==18984
                if sys.byteorder!="little":
                    reference.byteswap()
                raw=memoryview(reference).cast("B")
                try:
                    reference_live=r.runtime.collect_and_check()
                    with (folder/"reference.coverage").open("xb") as stream:
                        assert stream.write(raw)==raw.nbytes==4*r.d.TOTAL
                        stream.flush();os.fsync(stream.fileno())
                finally:
                    raw.release()
                del reference;gc.collect()
                statistics=dict(cover.statistics)
                scan_started=time.monotonic()
                with deadline(90):
                    actual,gaps,streaming=helper.write_selector(
                        folder/"streamed.coverage",cover,covered,r.runtime.collect_and_check,
                        excluded_flags=(1,4))
                scan_seconds=time.monotonic()-scan_started
                assert scan_seconds<=60,("Streaming scan exceeded60seconds",scan_seconds)
                assert actual==covered and gaps==expected_gaps and cover.statistics==statistics
                expected_pin=meta(folder/"reference.coverage")
                assert expected_pin==meta(folder/"streamed.coverage")==meta(snapshot/"table.coverage")
                with (folder/"reference.coverage").open("rb") as a, \
                     (folder/"streamed.coverage").open("rb") as b, \
                     (snapshot/"table.coverage").open("rb") as c:
                    while True:
                        left,mid,right=a.read(1<<20),b.read(1<<20),c.read(1<<20)
                        assert left==mid==right
                        if not left:
                            break
                performance=r.runtime.collect_and_check()
        assert r.runtime.state()==before
        check_pins(inputs)
        result={"format":"MAIN24-SNAPSHOT-STREAM-EQUIVALENCE-V1",
                "candidate_only":True,"complete_source":False,
                "historical_baseline_preserved":True,"historical_preflight_reused":True,
                "new_full_historical_preflight_executed":False,
                "fresh_private_zero_query_snapshot_checked":True,
                "replayed_candidate_originals":expected_retained,"covered":covered,
                "remaining_by_flag":dict(expected_gaps),"excluded_flags":[1,4],
                "reference_copy":expected_pin,"streamed":meta(folder/"streamed.coverage"),
                "private_worker_snapshot":meta(snapshot/"table.coverage"),
                "all_bytes_compared":True,"reference_live_buffer":reference_live,
                "stream_scan_seconds":scan_seconds,"stream_scan_limit_seconds":60,
                "streaming":streaming,"performance":performance,
                "rss_limit_mib":240,"runtime_restored":True,
                "native_and_admission_code_unchanged":True,"finder_queries":0,
                "source_certificate_replay_performed":False,"seconds":time.monotonic()-started,
                "inputs":dict(sorted(inputs.items()))}
        with report_path.open("xb") as stream:
            data=encoded(result)
            assert stream.write(data)==len(data);stream.flush();os.fsync(stream.fileno())
        fcntl.flock(lock,fcntl.LOCK_UN)
    print("MAIN24_SNAPSHOT_STREAM_PREFLIGHT "+encoded(result).decode().rstrip(),flush=True)

if __name__=="__main__":
    main()
