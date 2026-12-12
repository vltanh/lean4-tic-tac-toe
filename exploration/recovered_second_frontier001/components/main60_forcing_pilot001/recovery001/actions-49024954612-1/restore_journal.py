#!/usr/bin/env python3
"""Restore the exact pilot journal from authenticated contiguous byte ranges."""
import argparse, hashlib, json, os, pathlib, tempfile
def meta(data):
    return {"bytes": len(data), "sha256": hashlib.sha256(data).hexdigest(),
            "git_blob": hashlib.sha1(b"blob "+str(len(data)).encode()+b"\0"+data).hexdigest()}
def main():
    ap=argparse.ArgumentParser(); ap.add_argument("--manifest", required=True); ap.add_argument("--output", required=True)
    ns=ap.parse_args(); mp=pathlib.Path(ns.manifest).resolve(); m=json.loads(mp.read_text())
    assert m["format"]=="MAIN60-PILOT-LOSSLESS-JOURNAL-RANGES-V1"
    target=pathlib.Path(ns.output); target.parent.mkdir(parents=True,exist_ok=True)
    fd,tmp=tempfile.mkstemp(prefix=target.name+".restore-",dir=target.parent)
    try:
        offset=0
        with os.fdopen(fd,"wb") as f:
            for i,p in enumerate(m["parts"]):
                assert p["part"]==i and p["offset"]==offset
                q=(mp.parent/p["path"]).resolve(); assert q.is_relative_to(mp.parent)
                data=q.read_bytes(); assert meta(data)=={k:p[k] for k in ("bytes","sha256","git_blob")}
                f.write(data); offset+=len(data)
            f.flush(); os.fsync(f.fileno())
        assert meta(pathlib.Path(tmp).read_bytes())==m["original"]
        if target.exists():
            assert meta(target.read_bytes())==m["original"]; os.unlink(tmp)
        else: os.replace(tmp,target)
        print(json.dumps({"restored":str(target),"original":m["original"]},sort_keys=True))
    finally:
        if os.path.exists(tmp): os.unlink(tmp)
if __name__=="__main__": main()
