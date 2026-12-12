#!/usr/bin/env python3
"""Restore the exact stopped shadow64 payload; no certificate is adopted as proof."""
if not __debug__:
    raise RuntimeError("Assertions required")
import argparse
import base64
import gzip
import hashlib
import io
import json
import os
from pathlib import Path, PurePosixPath

HERE=Path(__file__).resolve().parent
ROOT=next(p for p in HERE.parents if (p/"ordinary-5x5x5/FiveCube/Board.lean").is_file())

def read(raw):
    def pairs(items):
        value=dict(items)
        assert len(value)==len(items),"Duplicate JSON keys"
        return value
    def bad(value):raise ValueError(value)
    return json.loads(raw,object_pairs_hook=pairs,parse_constant=bad)

def encoded(value):
    return (json.dumps(value,sort_keys=True,separators=(",",":"),allow_nan=False)+"\n").encode()

def meta(raw):
    return {"bytes":len(raw),"sha256":hashlib.sha256(raw).hexdigest(),
            "git_blob":hashlib.sha1(b"blob "+str(len(raw)).encode()+b"\0"+raw).hexdigest()}

def checked(raw,pin):
    actual=meta(raw)
    for key in ("bytes","sha256","git_blob"):
        if key in pin:assert actual[key]==pin[key],(key,actual[key],pin[key])
    return raw

def local(name):
    rel=PurePosixPath(name)
    assert str(rel)==name and not rel.is_absolute() and ".." not in rel.parts
    path=ROOT.joinpath(*rel.parts)
    for parent in (path,*path.parents):
        if parent==ROOT:break
        assert not parent.is_symlink(),str(parent)
    assert path.resolve().is_relative_to(ROOT)
    return path

def exact(path,raw):
    assert path.resolve().is_relative_to(ROOT) and not path.is_symlink()
    path.parent.mkdir(parents=True,exist_ok=True)
    if path.exists():assert path.is_file() and path.read_bytes()==raw
    else:
        with path.open("xb") as stream:
            assert stream.write(raw)==len(raw)
            stream.flush()
            os.fsync(stream.fileno())

def restore(report_path):
    config=read((HERE/"config.json").read_bytes())
    assert config["format"]=="SHARED91-SHADOW17-CONTINUATION-V1"
    assert config["candidate_only"] is True and config["complete_source"] is False
    assert config["checkpoint"]=="ca5f4e1035a1e90b63aef933835c6f62bf39add3"
    for name,pin in config["input_pins"].items():
        checked(local(name).read_bytes(),pin)
    for name,pin in config["old_code_pins"].items():
        path=local(name)
        if path.is_file():checked(path.read_bytes(),pin)
    bundle_name=next(name for name in config["input_pins"] if name.endswith("shadow_repair001_bundle.json.gz"))
    with gzip.GzipFile(fileobj=io.BytesIO(local(bundle_name).read_bytes()),mode="rb") as stream:
        raw=stream.read(config["raw_bundle"]["bytes"]+1)
    checked(raw,config["raw_bundle"])
    bundle=read(raw)
    assert bundle["format"]=="SHARED91-FOUR-BOOK-RECOVERY-EXPORT-V1"
    assert bundle["candidate_only"] is True and bundle["complete_source"] is False
    assert bundle["lost_later_55_of_64_payload_recovered"] is False
    assert bundle["all_finite_payloads_and_unknowns_preserved"] is True
    assert bundle["output"]==config["old_output"]
    assert len(bundle["files"])==config["expected"]["files"]==546
    decoded={}
    output_prefix=config["old_output"]+"/"
    for name,item in bundle["files"].items():
        path=local(name)
        assert name.startswith(output_prefix) or name in config["old_code_pins"]
        assert set(item)=={"bytes","sha256","encoding","content"} and item["encoding"]=="base64"
        content=checked(base64.b64decode(item["content"],validate=True),item)
        assert len(content)<=64<<20
        if name in config["old_code_pins"]:checked(content,config["old_code_pins"][name])
        decoded[name]=content
    assert set(config["old_code_pins"])<=set(decoded)
    assert sum(map(len,decoded.values()))<=64<<20
    report_name=config["source_report"]
    assert report_name.startswith(output_prefix)
    independent_report=next(name for name in config["input_pins"] if name.endswith("shadow_repair001_latest_report.json"))
    independent_missing=next(name for name in config["input_pins"] if name.endswith("shadow_repair001_missing.json"))
    assert decoded[report_name]==local(independent_report).read_bytes()
    frame_report=read(decoded[report_name])
    assert frame_report["candidate_only"] is True and frame_report["complete_source"] is False
    assert len(frame_report["root_files"])==config["expected"]["parents"]==64
    assert len(frame_report["complete_indices"])==config["expected"]["complete_candidate_parents"]==54
    assert frame_report["unknown_children"]==frame_report["distinct_unknown_actual_boards"]==17
    folder=PurePosixPath(report_name).parent
    for index,pin in frame_report["root_files"].items():
        assert str(int(index))==index
        checked(decoded[str(folder/"roots"/(index+".json"))],pin)
    checked(decoded[str(folder/"catalog.json")],frame_report["catalog"])
    checked(decoded[str(folder/"missing.json")],frame_report["missing"])
    assert decoded[str(folder/"missing.json")]==local(independent_missing).read_bytes()
    missing=read(decoded[str(folder/"missing.json")])
    assert len(missing)==17 and len({item["actual_key"] for item in missing})==17
    attempts_name=config["prior_attempts"]
    assert attempts_name in config["input_pins"]
    prior=read(local(attempts_name).read_bytes())
    assert prior["candidate_only"] is True and prior["complete_source"] is False
    boards={item["actual_key"]:item for item in prior["boards"]}
    assert len(boards)==17 and set(boards)=={item["actual_key"] for item in missing}
    for item in missing:
        old=boards[item["actual_key"]]
        for field in ("x","before_o7","bindings","result"):assert old[field]==item[field]
        assert old["result"]=="UNKNOWN"
        assert len(old["attempts"])==2 and all(a["result"]=="UNKNOWN" for a in old["attempts"])
        tried={a["reply"] for a in old["attempts"]}
        free=set(range(125))-set(item["x"])-set(item["before_o7"])
        proposed=[q for q in config["preferred"] if q in free]
        assert len(proposed)>=6 and not set(proposed[:6])&tried
    # Authenticate every member and report binding before installing any byte.
    for name,raw_file in sorted(decoded.items()):exact(local(name),raw_file)
    after={name:{k:meta(local(name).read_bytes())[k] for k in ("bytes","sha256")}
           for name in decoded}
    assert after=={name:{k:item[k] for k in ("bytes","sha256")} for name,item in bundle["files"].items()}
    result={"format":"SHARED91-SHADOW17-RESTORE-REPORT-V1","candidate_only":True,"complete_source":False,
            "inputs":config["input_pins"],"restored_files":len(decoded),"source_report":report_name,
            "parents":64,"complete_candidate_parents":54,"unknown_actual_boards":17,
            "old_positive_and_attempt_journals_preserved":True,
            "old_journal_input_lease_adopted":False,"old_preflight_receipt_adopted":False,
            "fresh_preflight_required":True,"source_cold_gate_required":True,
            "config":meta((HERE/"config.json").read_bytes()),"restore_code":meta(Path(__file__).read_bytes())}
    exact(report_path,encoded(result))
    print(json.dumps({"phase":"shadow17_restored",**result},sort_keys=True),flush=True)

if __name__=="__main__":
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument("--report",type=Path,required=True)
    args=p.parse_args()
    destination=args.report.resolve()
    assert destination.is_relative_to(HERE) and not destination.exists()
    restore(destination)
