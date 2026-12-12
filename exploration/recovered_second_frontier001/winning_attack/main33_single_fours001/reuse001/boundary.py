"""Authenticated, bounded I/O for an isolated main33 finite-book replay."""
if not __debug__:
    raise RuntimeError("Assertions required")
from contextlib import contextmanager
import fcntl
import hashlib
import json
import os
from pathlib import Path
import signal
import sys

HERE=Path(__file__).resolve().parent
ROOT=next(p for p in HERE.parents if (p/"ordinary-5x5x5/FiveCube/Board.lean").is_file())
FORMAT="MAIN33-FOUR88-REUSE-AUTHORITY-V1"
SOURCE_HEAD="4792208b0355b8487b38dbe05830397c007a681e"
EXPECTED={"covered":7027207,"retained_originals":26008,
          "remaining_by_flag":{"0":129685,"1":11,"2":3342,"3":0}}

def encoded(value):
    return (json.dumps(value,sort_keys=True,separators=(",",":"),allow_nan=False)+"\n").encode()

def read(raw):
    def unique(items):
        value=dict(items);assert len(value)==len(items),"Duplicate JSON key"
        return value
    def bad(value):
        raise ValueError(value)
    return json.loads(raw,object_pairs_hook=unique,parse_constant=bad)

def load(path,limit=32<<20):
    path=Path(path)
    assert path.is_file() and not path.is_symlink() and path.stat().st_size<=limit
    return read(path.read_bytes())

def meta(path):
    path=Path(path);assert path.is_file() and not path.is_symlink()
    h=hashlib.sha256();size=0
    with path.open("rb") as stream:
        for block in iter(lambda:stream.read(1<<20),b""):
            h.update(block);size+=len(block)
    return {"bytes":size,"sha256":h.hexdigest()}

def part(pin):
    return {k:pin[k] for k in ("bytes","sha256")}

def safe(name):
    assert isinstance(name,str) and name and not Path(name).is_absolute()
    path=ROOT/name
    assert path.resolve()==path and path.is_file() and not path.is_symlink()
    return path

def exact(path,raw):
    path=Path(path)
    assert path.resolve()==path and path.is_relative_to(ROOT)
    path.parent.mkdir(parents=True,exist_ok=True)
    with path.open("xb") as stream:
        assert stream.write(raw)==len(raw)
        stream.flush();os.fsync(stream.fileno())

def out_path(raw):
    path=Path(raw)
    out=path.resolve()
    assert out==path.absolute() and out.is_relative_to(HERE/"runs") and out!=HERE/"runs"
    return out

@contextmanager
def locked(out):
    assert out.is_dir() and out.resolve()==out
    with (out/"writer.lock").open("a") as stream:
        fcntl.flock(stream,fcntl.LOCK_EX|fcntl.LOCK_NB)
        yield

def authenticate(expected):
    raw=(HERE/"authority.json").read_bytes()
    assert hashlib.sha256(raw).hexdigest()==expected
    spec=read(raw)
    assert spec["format"]==FORMAT and spec["source_checkpoint"]==SOURCE_HEAD
    assert spec["candidate_only"] is True and spec["complete_source"] is False
    assert spec["prefix"]==str(HERE.relative_to(ROOT))
    assert spec["expected_reconstruction"]==EXPECTED
    assert spec["successful_pool"]["seed_records"]==23586
    assert spec["successful_pool"]["suffix_records"]==2434
    assert spec["successful_pool"]["total_records"]==26020
    assert set(spec["kernel_members"])=={"main/domains.py","main/common.py","main/marking.py","main/coverage.cpp"}
    for name,pin in spec["files"].items():
        assert meta(safe(name))==part(pin),name
    required=[spec["kernel_bundle"],spec["seed_bundle"],spec["new_suffix"],
              spec["book_candidate"],spec["book_inventory"],spec["geometry_reference"],
              *spec["old_book_files"].values()]
    assert all(name in spec["files"] for name in required)
    for path in (HERE,*HERE.parents):
        if path==ROOT:
            break
        assert not (path/"__init__.py").exists(),"Namespace ancestor presence changed"
    return spec

def inputs(spec):
    return dict(sorted({**{n:part(p) for n,p in spec["files"].items()},
        str((HERE/"authority.json").relative_to(ROOT)):meta(HERE/"authority.json")}.items()))

def recheck(pins):
    for name,pin in pins.items():
        assert meta(safe(name))==pin,name

def loaded_bound(pins):
    found=[]
    for module in tuple(sys.modules.values()):
        name=getattr(module,"__file__",None)
        if name:
            path=Path(name).resolve()
            if path.is_relative_to(ROOT) and path.suffix==".py":
                key=str(path.relative_to(ROOT))
                assert pins.get(key)==meta(path),("Unbound loaded code",key)
                found.append(key)
    return sorted(set(found))

@contextmanager
def deadline(seconds):
    assert type(seconds) is int and 0<seconds<=1800
    prior=signal.getsignal(signal.SIGALRM)
    assert signal.getitimer(signal.ITIMER_REAL)==(0.0,0.0)
    def stop(*_):
        raise TimeoutError("Bounded main33 reuse phase")
    signal.signal(signal.SIGALRM,stop);signal.setitimer(signal.ITIMER_REAL,seconds)
    try:
        yield
    finally:
        signal.setitimer(signal.ITIMER_REAL,0);signal.signal(signal.SIGALRM,prior)
