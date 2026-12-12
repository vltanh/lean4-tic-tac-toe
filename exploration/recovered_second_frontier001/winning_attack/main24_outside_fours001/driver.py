"""Authenticate and recover an isolated main24 four-book candidate pilot."""
if not __debug__:
    raise RuntimeError("Assertions required")
import argparse
import base64
import fcntl
import gzip
import hashlib
import os
from pathlib import Path
import boundary as b

def raw_meta(raw):
    return {"bytes":len(raw),"sha256":hashlib.sha256(raw).hexdigest()}

def immutable(path,raw):
    if path.exists():
        assert path.is_file() and not path.is_symlink() and path.read_bytes()==raw
        return
    temp=path.with_name(path.name+".pending")
    assert not temp.is_symlink()
    with temp.open("wb") as stream:
        assert stream.write(raw)==len(raw);stream.flush();os.fsync(stream.fileno())
    os.replace(temp,path)

def export(spec,out):
    pins=b.inputs(spec,generated=True);b.recheck(pins)
    manifest=b.load(out/"preparation_manifest.json")
    assert manifest["format"]=="MAIN24-FOUR-PREPARATION-V1"
    assert manifest["candidate_only"] is True and manifest["complete_source"] is False
    assert manifest["inputs"]==pins
    for name,pin in manifest["files"].items():
        assert "/" not in name and b.meta(out/name)==pin
    names=("preflight.json","targets.json","all_zero_fours.json","reconstruction.json",
           "preparation_manifest.json","materialized/inputs.json","materialized/positive.jsonl",
           "materialized/candidate.json","materialized/report.json","materialized/verified.json",
           "materialized/verification_performance.json")
    files={};total=0
    for name in names:
        path=out/name
        if not path.exists():
            continue
        assert path.resolve()==path and path.is_file() and not path.is_symlink()
        assert path.stat().st_size<=16<<20
        raw=path.read_bytes();total+=len(raw);assert total<=32<<20
        files[name]={**raw_meta(raw),"encoding":"base64","content":base64.b64encode(raw).decode()}
    assert {"targets.json","all_zero_fours.json","reconstruction.json","preparation_manifest.json"}<=set(files)
    if (out/"preflight.json").exists():
        pre=b.load(out/"preflight.json")
        assert pre["format"]=="MAIN24-FOUR-PREFLIGHT-V1" and pre["inputs"]==pins
        assert pre["runtime_restored"] is True and pre["all_native_python_flags_match"] is True
    candidate_path=out/"materialized/candidate.json"
    candidate_complete=False;completed_roots=0
    if candidate_path.exists():
        candidate=b.load(candidate_path)
        assert candidate["format"]=="MAIN24-FOUR-FINITE-CANDIDATES-V1"
        assert candidate["candidate_only"] is True and candidate["complete_source"] is False
        completed_roots=sum(not entry["node"]["unknown"] for entry in candidate["entries"].values())
        candidate_complete=candidate["complete_candidate"]
        assert candidate_complete==(completed_roots==len(candidate["entries"]))
    checked_indices=[]
    if (out/"materialized/verified.json").exists():
        receipt=b.load(out/"materialized/verified.json")
        assert receipt["format"]=="MAIN24-FOUR-COLD-SUBSET-V1"
        assert receipt["complete_exact_subset"] is True
        assert receipt["whole_main24_complete"] is False and receipt["new_opening_claimed"] is False
        assert receipt["fresh_every_actual_terminal"] is True and receipt["all_legal_X_children_checked"] is True
        assert receipt["proof_inputs"][str(candidate_path.relative_to(b.ROOT))]==b.meta(candidate_path)
        b.recheck(receipt["proof_inputs"])
        checked_indices=receipt["complete_indices"]
    reproducible={name:pin for name,pin in manifest["files"].items()
                  if name not in files}
    value={"format":"MAIN24-FOUR-PILOT-EXPORT-V1","candidate_only":True,"complete_source":False,
           "complete_candidate_subset":candidate_complete,"candidate_complete_roots":completed_roots,
           "cold_checked_indices":checked_indices,"whole_main24_complete":False,
           "source_head":os.environ.get("GITHUB_SHA"),"source_run":os.environ.get("GITHUB_RUN_ID"),
           "source_attempt":os.environ.get("GITHUB_RUN_ATTEMPT"),"authority":b.meta(b.HERE/"authority.json"),
           "output":str(out.relative_to(b.ROOT)),"inputs":pins,"files":files,
           "artifact_only_reproducible_preparation_files":reproducible,
           "preparation_recovery":"Fresh deterministic native reconstruction from the pinned durable original pool; these omitted bytes remain in the full artifact.",
           "new_irreproducible_candidate_files_all_included":True}
    raw=b.encoded(value);packed=gzip.compress(raw,compresslevel=9,mtime=0)
    assert len(raw)<=48<<20 and len(packed)<=6<<20,"Use full artifact; oversized log export is rejected"
    header={"format":"MAIN24-FOUR-LOG-ENVELOPE-V1","gzip":raw_meta(packed),"json":raw_meta(raw),
            "members":len(files),"candidate_only":True,"complete_source":False,
            "candidate_complete_roots":completed_roots,"cold_checked_roots":len(checked_indices)}
    folder=out/"exports";folder.mkdir(exist_ok=True)
    immutable(folder/"bundle.json.gz",packed);immutable(folder/"manifest.json",b.encoded(header))
    text=base64.b64encode(packed).decode();chunks=(len(text)+4095)//4096
    print("MAIN24_FOURS_BUNDLE_BEGIN "+b.encoded({**header,"chunks":chunks}).decode().strip(),flush=True)
    for i in range(chunks):
        print("MAIN24_FOURS_BUNDLE_CHUNK "+str(i)+" "+text[4096*i:4096*(i+1)],flush=True)
    print("MAIN24_FOURS_BUNDLE_END "+header["gzip"]["sha256"],flush=True)
    immutable(folder/"log_complete.json",b.encoded(header))

def main():
    p=argparse.ArgumentParser()
    p.add_argument("mode",choices=("authenticate","export"))
    p.add_argument("--authority-sha256",required=True)
    p.add_argument("--output",type=Path,required=True)
    a=p.parse_args();spec=b.authenticate(a.authority_sha256,generated=a.mode=="export")
    out=a.output.resolve();assert out==a.output.absolute()
    assert out.is_relative_to(b.HERE/"runs") and out!=b.HERE/"runs"
    if a.mode=="authenticate":
        assert not out.exists()
        print("Pinned main24 candidate pilot authenticated; no complete source claim.",flush=True)
        return
    lock=None
    try:
        if (out/"materialized").exists():
            lock=(out/"materialized/writer.lock").open("a")
            fcntl.flock(lock,fcntl.LOCK_EX|fcntl.LOCK_NB)
        export(spec,out)
    finally:
        if lock is not None:
            fcntl.flock(lock,fcntl.LOCK_UN);lock.close()

if __name__=="__main__":
    main()
