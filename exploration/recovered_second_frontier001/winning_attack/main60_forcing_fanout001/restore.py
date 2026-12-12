"""Restore only authenticated missing copies from the accepted 002 run.

Historical arrays are not restored or used. This helper makes no query and
never changes an existing byte. The 31 old001 members are restored first by
the separately pinned fresh-check bootstrap.
"""
if not __debug__:
    raise RuntimeError("Assertions required")
import argparse
import hashlib
import json
import os
from pathlib import Path

HERE=Path(__file__).resolve().parent
ROOT=next(p for p in HERE.parents if (p/"ordinary-5x5x5/FiveCube/Board.lean").is_file())

def encoded(v):
    return (json.dumps(v,sort_keys=True,separators=(",",":"),allow_nan=False)+"\n").encode()

def read(path):
    path=Path(path);assert path.resolve()==path and path.is_file() and not path.is_symlink()
    def unique(pairs):
        out=dict(pairs);assert len(out)==len(pairs)
        return out
    def bad(value):raise ValueError(value)
    return json.loads(path.read_bytes(),object_pairs_hook=unique,parse_constant=bad)

def part(pin):
    return {k:pin[k] for k in ("bytes","sha256")}

def meta(raw):
    return {"bytes":len(raw),"sha256":hashlib.sha256(raw).hexdigest()}

def checked(path,pin):
    assert set(pin) in ({"bytes","sha256"},{"bytes","sha256","git_blob"})
    assert path.resolve()==path and path.is_file() and not path.is_symlink()
    h=hashlib.sha256();size=0
    with path.open("rb") as stream:
        for raw in iter(lambda:stream.read(1<<20),b""):
            h.update(raw);size+=len(raw)
    assert {"bytes":size,"sha256":h.hexdigest()}==part(pin),str(path)
    if "git_blob" in pin:
        raw=path.read_bytes()
        assert hashlib.sha1(b"blob "+str(len(raw)).encode()+b"\0"+raw).hexdigest()==pin["git_blob"]

def main():
    p=argparse.ArgumentParser();p.add_argument("--authority-sha256",required=True)
    a=p.parse_args();authority=HERE/"authority.json"
    assert hashlib.sha256(authority.read_bytes()).hexdigest()==a.authority_sha256
    spec=read(authority)
    assert spec["format"]=="MAIN60-FORCING-SEED-FANOUT-AUTHORITY-V1" and spec["bound"] is True
    assert spec["planning_checkpoint"]=="12a41752e3cb5d1d96acf943a3686fe8bae5d62b"
    assert spec["prefix"]==str(HERE.relative_to(ROOT))
    pool=spec["pool"];restore=pool["restored_latest"]
    assert len(restore)==13 and set(restore)<=set(spec["files"])
    for name,pin in spec["files"].items():
        assert not Path(name).is_absolute() and ".." not in Path(name).parts
        if name not in restore:checked(ROOT/name,pin)
    old=read(ROOT/pool["authority"])
    assert old["format"]=="MAIN60-XY002-ENRICHMENT-AUTHORITY-V1"
    assert len(old["files"])==129 and len(old["runtime_copies"])==11
    fixed={n:part(pin) for n,pin in old["files"].items()}
    fixed[pool["authority"]]=meta((ROOT/pool["authority"]).read_bytes())
    assert all(part(spec["files"][n])==pin for n,pin in fixed.items())
    run=ROOT/pool["run_prefix"]
    assert run.resolve()==run and run.is_relative_to(ROOT/old["prefix"]/"runs")
    outputs={}
    for name,source in old["runtime_copies"].items():
        relative=Path(name);assert not relative.is_absolute() and ".." not in relative.parts
        checked(ROOT/source,old["files"][source])
        outputs[str((run/"runtime"/relative).relative_to(ROOT))]=(ROOT/source).read_bytes()
    provenance={"format":"MAIN60-XY002-PRIVATE-COPIES-V1","candidate_only":True,
        "complete_source":False,"mapping":old["runtime_copies"],"source_inputs":fixed,
        "old_runtime_or_lease_reused":False,"Finder_is_not_instantiated":True}
    outputs[str((run/"runtime/copied_inputs.json").relative_to(ROOT))]=encoded(provenance)
    original_boot=ROOT/old["prior_xy"]["bootstrap"]
    checked(original_boot,spec["files"][old["prior_xy"]["bootstrap"]])
    outputs[str((run/"historical_bootstrap/bootstrap.json").relative_to(ROOT))]=original_boot.read_bytes()
    derived={n:meta(raw) for n,raw in outputs.items()}
    prep=read(ROOT/pool["preparation"])
    assert prep["format"]=="MAIN60-XY002-PREPARATION-V1" and prep["inputs"]==fixed
    assert derived=={**prep["copies"],**prep["history_bootstrap"]}==restore
    for name,raw in outputs.items():
        assert part(spec["files"][name])==derived[name]
        path=ROOT/name;assert path.resolve()==path and not path.is_symlink()
        if path.exists():
            assert path.is_file() and path.read_bytes()==raw
        else:
            path.parent.mkdir(parents=True,exist_ok=True)
            assert path.parent.resolve()==path.parent
            with path.open("xb") as stream:
                assert stream.write(raw)==len(raw);stream.flush();os.fsync(stream.fileno())
    for name,pin in spec["files"].items():checked(ROOT/name,pin)
    print(encoded({"restored_exact_002_copies":13,"candidate_only":True,
        "complete_source":False,"saved_arrays_used":False,"native_queries":0}).decode(),end="",flush=True)

if __name__=="__main__":
    main()
