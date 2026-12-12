"""Restore one exact fanout journal from lossless ranges; no proof validity claim."""
import argparse
import hashlib
import json
import os
from pathlib import Path

def pin(path):
    raw=path.read_bytes()
    return raw,{"bytes":len(raw),"sha256":hashlib.sha256(raw).hexdigest(),
                "git_blob":hashlib.sha1(b"blob "+str(len(raw)).encode()+b"\0"+raw).hexdigest()}

def main():
    p=argparse.ArgumentParser()
    p.add_argument("--repo",required=True)
    p.add_argument("--manifest",required=True)
    a=p.parse_args()
    root=Path(a.repo).resolve()
    manifest=Path(a.manifest).resolve()
    value=json.loads(manifest.read_bytes())
    assert value["format"]=="MAIN60-FORCING-FANOUT-JOURNAL-RANGES-V1"
    assert value["single_blob_created"] is False
    def path(name):
        q=Path(name)
        assert not q.is_absolute() and all(x not in ("",".","..") for x in q.parts)
        out=root/q
        assert out.resolve()==out and root in out.parents
        return out
    target=path(value["original_path"])
    assert str(target).endswith("/materialized/positive.jsonl")
    total=value["original"]["bytes"]
    expected={"bytes":total,"sha256":value["original"]["sha256"],
              "git_blob":value["original"]["computed_git_blob"]}
    if target.exists():
        assert target.is_file() and not target.is_symlink() and pin(target)[1]==expected
        return
    assert target.parent.is_dir()
    temp=target.with_name(target.name+".restore-next")
    offset=0
    with temp.open("xb") as stream:
        for part in value["parts"]:
            assert part["offset"]==offset
            source=path(part["path"])
            assert source.is_file() and not source.is_symlink()
            raw,actual=pin(source)
            assert actual=={k:part[k] for k in ("bytes","sha256","git_blob")}
            assert 0<len(raw)<=value["range_bytes"] and offset+len(raw)<=total
            assert stream.write(raw)==len(raw)
            offset+=len(raw)
        assert offset==total
        stream.flush()
        os.fsync(stream.fileno())
    assert pin(temp)[1]==expected
    os.replace(temp,target)

if __name__=="__main__":
    main()
