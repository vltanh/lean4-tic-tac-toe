"""Bounded discovery supervisor with lossless candidate-only artifact export."""
if not __debug__:
    raise RuntimeError("Assertions required")
from pathlib import Path
import argparse
import base64
import gzip
import hashlib
import io
import json
import os
import subprocess
import sys
import tarfile
import time

HERE=Path(__file__).resolve().parent
OLD=HERE.parent/"recovery_candidate001"
ROOT=next(p for p in HERE.parents if (p/"ordinary-5x5x5/FiveCube/Board.lean").is_file())

def encoded(value):
    return (json.dumps(value,sort_keys=True,separators=(",",":"),allow_nan=False)+"\n").encode()

def meta(path):
    raw=Path(path).read_bytes()
    return {"bytes":len(raw),"sha256":hashlib.sha256(raw).hexdigest()}

def exact(path,raw):
    path.parent.mkdir(parents=True,exist_ok=True)
    if path.exists():assert path.read_bytes()==raw
    else:
        with path.open("xb") as stream:
            assert stream.write(raw)==len(raw)
            stream.flush()
            os.fsync(stream.fileno())

def export(output,destination,emit):
    assert not destination.exists()
    destination.mkdir(parents=True)
    files={}
    for name in ("inputs.json","positive.jsonl","attempts.jsonl","latest.json"):
        path=output/name
        if path.is_file():files[path]=str(path.relative_to(ROOT))
    latest=output/"latest.json"
    if latest.is_file():
        reference=json.loads(latest.read_bytes())
        snapshot=(ROOT/reference["snapshot"]).resolve()
        assert snapshot.parent==output/"snapshots"
        assert meta(snapshot/"manifest.json")==reference["manifest"]
        manifest=json.loads((snapshot/"manifest.json").read_bytes())
        assert set(manifest["files"])=={"table.json","table.coverage","classification.bin","report.json"}
        for name,pin in manifest["files"].items():
            path=snapshot/name
            assert meta(path)==pin
            files[path]=str(path.relative_to(ROOT))
        files[snapshot/"manifest.json"]=str((snapshot/"manifest.json").relative_to(ROOT))
    archive=destination/"candidates.tar.gz"
    pins={}
    with archive.open("xb") as raw:
        with gzip.GzipFile(filename="",mode="wb",fileobj=raw,mtime=0,compresslevel=6) as zipped:
            with tarfile.open(fileobj=zipped,mode="w|") as tar:
                for path,name in sorted(files.items(),key=lambda item:item[1]):
                    assert path.is_file() and not path.is_symlink()
                    content=path.read_bytes()
                    pins[name]={"bytes":len(content),"sha256":hashlib.sha256(content).hexdigest()}
                    entry=tarfile.TarInfo(name)
                    entry.size=len(content)
                    entry.mode=0o644
                    tar.addfile(entry,io.BytesIO(content))
    positives=output/"positive.jsonl"
    raw_all=positives.read_bytes() if positives.exists() else b""
    # A killed bounded worker may leave a partial final record. Preserve its
    # complete raw journal in the archive, and export only complete lines.
    end=raw_all.rfind(b"\n")+1
    raw=raw_all[:end]
    records=[json.loads(line) for line in raw.splitlines()]
    assert all(item["candidate_only"] is True and item["public_checked"] is True for item in records)
    buffer=io.BytesIO()
    with gzip.GzipFile(filename="",mode="wb",fileobj=buffer,mtime=0,compresslevel=6) as zipped:zipped.write(raw)
    compressed=buffer.getvalue()
    exact(destination/"positive.jsonl.gz",compressed)
    record={"format":"SHARED91-REMOTE-CANDIDATE-EXPORT-V1","candidate_only":True,
        "complete_source":False,"baseline_checkpoint":"5279888b1570ea6da9961609257b2dcfebdc423f",
        "new_original_records":len(records),"files":pins,
        "partial_final_journal_bytes_omitted_from_text":len(raw_all)-len(raw),
        "archive":{"path":str(archive.relative_to(ROOT)),**meta(archive)},
        "original_journal":{"path":str((destination/"positive.jsonl.gz").relative_to(ROOT)),
            **meta(destination/"positive.jsonl.gz"),"uncompressed_bytes":len(raw),
            "uncompressed_sha256":hashlib.sha256(raw).hexdigest()},
        "completed_source_or_strategy_claim":False}
    exact(destination/"manifest.json",encoded(record))
    print(json.dumps({"candidate_export":str(destination.relative_to(ROOT)),
        "new_original_records":len(records),"manifest":meta(destination/"manifest.json"),
        "archive":record["archive"],"original_journal":record["original_journal"]},sort_keys=True),flush=True)
    if emit:
        payload=base64.b64encode(compressed).decode()
        print("BEGIN_SHARED91_CANDIDATE_ORIGINALS_BASE64",flush=True)
        print(json.dumps(record["original_journal"],sort_keys=True),flush=True)
        for start in range(0,len(payload),16384):print(payload[start:start+16384],flush=True)
        print("END_SHARED91_CANDIDATE_ORIGINALS_BASE64",flush=True)

def private_inputs(expected_sha):
    path=HERE/"stream_manifest.json"
    assert meta(path)["sha256"]==expected_sha
    manifest=json.loads(path.read_bytes())
    assert manifest["format"]=="MAIN24-PRIVATE-SNAPSHOT-STREAM-V1"
    assert manifest["candidate_only"] is True and manifest["complete_source"] is False
    assert manifest["excluded_flags"]==[1,4]
    assert set(manifest["files"])=={
        "worker_snapshot_v4.py","snapshot_stream001.py","stream_preflight.py","run_bounded_stream.py"}
    pins={str(path.relative_to(ROOT)):meta(path)}
    for name,pin in manifest["files"].items():
        source=HERE/name
        assert source.is_file() and not source.is_symlink()
        assert meta(source)=={k:pin[k] for k in ("bytes","sha256")}
        pins[str(source.relative_to(ROOT))]=meta(source)
    assert meta(OLD/"candidate/worker.py")==manifest["frozen_worker"]
    for name in ("worker_snapshot_v4.py","snapshot_stream001.py"):
        target=OLD/"candidate"/name
        assert target.is_file() and not target.is_symlink() and meta(target)==meta(HERE/name)
        pins[str(target.relative_to(ROOT))]=meta(target)
    return pins

def checked_stream_report(a):
    path=a.stream_report.resolve()
    assert path.parent==a.output.resolve().parent and path.is_file() and not path.is_symlink()
    report=json.loads(path.read_bytes())
    assert report["format"]=="MAIN24-SNAPSHOT-STREAM-EQUIVALENCE-V1"
    assert report["candidate_only"] is True and report["complete_source"] is False
    assert report["fresh_private_zero_query_snapshot_checked"] is True
    assert report["all_bytes_compared"] is True and report["runtime_restored"] is True
    assert report["native_and_admission_code_unchanged"] is True
    assert report["excluded_flags"]==[1,4] and report["rss_limit_mib"]==240
    assert report["reference_copy"]==report["streamed"]==report["private_worker_snapshot"]
    assert report["reference_copy"]["bytes"]==28640980
    assert 0<=report["stream_scan_seconds"]<=report["stream_scan_limit_seconds"]==60
    assert report["finder_queries"]==0 and report["source_certificate_replay_performed"] is False
    samples=report["streaming"]["live_chunk_rss_samples"]
    assert len(samples)>=8 and all(0<item["current_rss_kib"]<=240*1024 for item in samples)
    assert report["remaining_by_flag"]["1"]==123 and report["remaining_by_flag"]["4"]==18984
    for name,pin in report["inputs"].items():
        assert meta(ROOT/name)==pin
    return {str(path.relative_to(ROOT)):meta(path)}

def run(a):
    private=private_inputs(a.private_manifest_sha256)
    stream_receipt=checked_stream_report(a)
    preflight=json.loads(a.preflight.read_bytes())
    assert preflight["format"]=="SHARED91-RECOVERY-CANDIDATE-PREFLIGHT-V1"
    assert preflight["candidate_only"] is True and preflight["complete_source"] is False
    assert preflight["freshly_rebuilt_candidate_coverage"]==6555318
    assert preflight["old_boolean_coverage_equivalent"] is True
    for name,pin in preflight["inputs"].items():assert meta(ROOT/name)==pin
    output=a.output.resolve()
    output.relative_to(ROOT)
    output.mkdir(parents=True,exist_ok=True)
    export_path=a.export.resolve()
    export_path.relative_to(ROOT)
    assert not export_path.exists()
    code_pins={**private,**stream_receipt,**{str(p.relative_to(ROOT)):meta(p) for p in (Path(__file__),a.preflight)}}
    started=time.monotonic()
    exitcode=0
    try:
        for number in range(a.rounds):
            command=[sys.executable,"-B","-u",str(OLD/"candidate/worker_snapshot_v4.py"),
                "--output",str(output),"--kind",a.kind,"--seconds","170","--queries",str(a.queries),
                "--reconstruct-seconds","600","--per-query",str(a.per_query),
                "--options",str(a.options),"--growth",str(a.growth),
                "--local-calls",str(a.local_calls),"--seed",str(a.seed+number),
                "--axes",*[str(v) for v in a.axes],"--preferred",*[str(v) for v in a.preferred]]
            print(json.dumps({"round":number+1,"command":command,"candidate_only":True}),flush=True)
            subprocess.run(command,cwd=ROOT,check=True,timeout=900)
            for name,pin in preflight["inputs"].items():assert meta(ROOT/name)==pin
            for name,pin in code_pins.items():assert meta(ROOT/name)==pin
    except subprocess.CalledProcessError as error:
        exitcode=error.returncode or 1
    except subprocess.TimeoutExpired:
        exitcode=124
    except BaseException:
        exitcode=1
        raise
    finally:
        # A failed search may still have fsynced useful original candidates.
        export(output,export_path,a.emit_originals)
        print(json.dumps({"exitcode":exitcode,"seconds":time.monotonic()-started,
            "candidate_only":True,"complete_source":False},sort_keys=True),flush=True)
    if exitcode:raise SystemExit(exitcode)

if __name__=="__main__":
    p=argparse.ArgumentParser()
    p.add_argument("--preflight",type=Path,required=True)
    p.add_argument("--private-manifest-sha256",required=True)
    p.add_argument("--stream-report",type=Path,required=True)
    p.add_argument("--output",type=Path,required=True)
    p.add_argument("--export",type=Path,required=True)
    p.add_argument("--rounds",type=int,default=3)
    p.add_argument("--queries",type=int,default=1024)
    p.add_argument("--kind",choices=("quiet","four","fork","all"),default="quiet")
    p.add_argument("--seed",type=int,default=9101)
    p.add_argument("--axes",type=int,nargs="+",default=[1,0,2])
    p.add_argument("--preferred",type=int,nargs="*",default=[83,43,41,81,119,40,87,120])
    p.add_argument("--per-query",type=float,default=0.75)
    p.add_argument("--options",type=int,default=128)
    p.add_argument("--growth",type=int,default=0)
    p.add_argument("--local-calls",type=int,default=500000)
    p.add_argument("--emit-originals",action="store_true")
    a=p.parse_args()
    assert 1<=a.rounds<=12 and 0<=a.queries<=1024 and 0<a.per_query<=12
    assert a.options>0 and a.growth>=0 and a.local_calls>0
    assert a.axes and set(a.axes)<=set(range(3))
    assert len(a.preferred)==len(set(a.preferred)) and set(a.preferred)<=set(range(125))
    a.preflight=a.preflight.resolve()
    run(a)
