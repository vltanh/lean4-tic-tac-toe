"""Authenticate and losslessly export the isolated main60 fork candidates."""
if not __debug__:
    raise RuntimeError("Assertions required")
import argparse
import base64
import fcntl
import gzip
import hashlib
import os
from pathlib import Path
import reconstruct as b

def raw_meta(raw):
    return {"bytes":len(raw),"sha256":hashlib.sha256(raw).hexdigest()}

def exact(path,raw):
    if path.exists():
        assert path.read_bytes()==raw
        return
    temp=path.with_name(path.name+".pending")
    with temp.open("wb") as f:
        assert f.write(raw)==len(raw);f.flush();os.fsync(f.fileno())
    os.replace(temp,path)

def export(spec,out):
    assert out.is_relative_to(b.HERE/"runs") and out!=b.HERE/"runs"
    pins=b.inputs(spec);b.recheck(pins)
    names=["geometry.json","targets.json","shadow_hints.json","reconstruction.json",
           "preparation_manifest.json","materialized/inputs.json","materialized/positive.jsonl",
           "materialized/candidate.json","materialized/report.json"]
    files={};total=0
    for name in names:
        path=out/name
        if not path.exists():
            continue
        assert path.is_file() and not path.is_symlink()
        raw=path.read_bytes();total+=len(raw)
        assert len(raw)<=4<<20 and total<=12<<20
        files[name]={**raw_meta(raw),"encoding":"base64","content":base64.b64encode(raw).decode()}
    assert "preparation_manifest.json" in files
    if (out/"materialized/candidate.json").exists():
        candidate=b.read((out/"materialized/candidate.json").read_bytes())
        assert candidate["format"]=="MAIN60-FORK-FINITE-CANDIDATES-V1"
        assert candidate["candidate_only"] is True and candidate["complete_source"] is False
        complete=candidate["complete_candidate"]
    else:
        complete=False
    value={"format":"MAIN60-FORK-SHADOW-EXPORT-V1","candidate_only":True,"complete_source":False,
           "complete_candidate":complete,"source_head":os.environ.get("GITHUB_SHA"),
           "source_run":os.environ.get("GITHUB_RUN_ID"),"source_attempt":os.environ.get("GITHUB_RUN_ATTEMPT"),
           "authority":b.meta(b.HERE/"authority.json"),"inputs":pins,
           "output":str(out.relative_to(b.ROOT)),"files":files}
    raw=b.encoded(value);packed=gzip.compress(raw,compresslevel=9,mtime=0)
    header={"gzip":raw_meta(packed),"json":raw_meta(raw),"members":len(files),
            "candidate_only":True,"complete_source":False,"complete_candidate":complete}
    folder=out/"exports";folder.mkdir(exist_ok=True)
    exact(folder/"bundle.json.gz",packed);exact(folder/"manifest.json",b.encoded(header))
    print("MAIN60_FORK_SHADOW_BEGIN "+b.encoded(header).decode().strip(),flush=True)
    text=base64.b64encode(packed).decode()
    for i in range(0,len(text),4096):
        print(text[i:i+4096],flush=True)
    print("MAIN60_FORK_SHADOW_END",flush=True)
    exact(folder/"log_complete.json",b.encoded(header))

def main():
    p=argparse.ArgumentParser()
    p.add_argument("mode",choices=("authenticate","export"))
    p.add_argument("--authority-sha256",required=True)
    p.add_argument("--output",type=Path,required=True)
    a=p.parse_args();spec=b.authenticate(a.authority_sha256)
    out=a.output.resolve();assert out==a.output.absolute()
    assert out.is_relative_to(b.HERE/"runs") and out!=b.HERE/"runs"
    if a.mode=="authenticate":
        assert not out.exists()
        print("Exact candidate inputs authenticated; no completed source premise.",flush=True)
    else:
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
