"""Authentication and candidate I/O for a new45-book reuse pilot."""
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
import geometry as g
HERE=Path(__file__).resolve().parent
ROOT=next(p for p in HERE.parents if (p/"ordinary-5x5x5/FiveCube/Board.lean").is_file())
MAIN=ROOT/"exploration/recovered_second_frontier001/root_shared_early0_001/main60"

def encoded(v):
    return (json.dumps(v,sort_keys=True,separators=(",",":"),allow_nan=False)+"\n").encode()

def read(raw):
    def unique(pairs):
        out=dict(pairs);assert len(out)==len(pairs),"Duplicate JSON keys"
        return out
    def bad(value):
        raise ValueError(value)
    return json.loads(raw,object_pairs_hook=unique,parse_constant=bad)

def load(path,limit=32<<20):
    path=Path(path);assert path.is_file() and not path.is_symlink() and path.stat().st_size<=limit
    return read(path.read_bytes())

def meta(path):
    path=Path(path);assert path.is_file() and not path.is_symlink()
    size=0;h=hashlib.sha256()
    with path.open("rb") as stream:
        for block in iter(lambda:stream.read(1<<20),b""):
            size+=len(block);h.update(block)
    return {"bytes":size,"sha256":h.hexdigest()}

def part(pin):
    return {k:pin[k] for k in ("bytes","sha256")}

def safe(name):
    assert isinstance(name,str) and name and not Path(name).is_absolute()
    path=ROOT/name
    assert path.resolve()==path and path.is_file() and not path.is_symlink()
    return path

def exact(path,raw):
    path=Path(path);assert path.resolve()==path and path.is_relative_to(ROOT)
    path.parent.mkdir(parents=True,exist_ok=True)
    with path.open("xb") as f:
        assert f.write(raw)==len(raw);f.flush();os.fsync(f.fileno())

def out_path(path):
    out=Path(path).resolve()
    assert out==Path(path).absolute() and out.is_relative_to(HERE/"runs") and out!=HERE/"runs"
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
    assert spec["format"]=="MAIN60-FOUR45-REUSE-AUTHORITY-V1"
    assert spec["complete_source"] is False
    assert spec["seed_checkpoint"]=="265c30242e6dd09daaae26bd44108872a3692a27"
    assert spec["positive_union"]=={"bytes":9508126,
        "sha256":"52dec1dfcebf9817718d52637fcb29ca0206357d8aec52265718b03bf0981e61","records":29709}
    assert spec["expected_reconstruction"]=={"covered":7062174,"retained_originals":29539,
        "remaining_by_flag":{"0":94719,"1":11,"2":3331,"3":10}}
    assert len(spec["positive_pieces"])==8
    for name,pin in spec["files"].items():
        assert meta(safe(name))==part(pin),name
    assert all(name in spec["files"] for name in spec["positive_pieces"])
    assert spec["donor_late"] in spec["files"] and spec["donor_receipt"] in spec["files"]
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
        raw=getattr(module,"__file__",None)
        if raw:
            path=Path(raw).resolve()
            if path.is_relative_to(ROOT) and path.suffix==".py":
                name=str(path.relative_to(ROOT));assert pins.get(name)==meta(path),name
                found.append(name)
    return sorted(set(found))

@contextmanager
def deadline(seconds):
    assert 0<seconds<=1200
    prior=signal.getsignal(signal.SIGALRM)
    assert signal.getitimer(signal.ITIMER_REAL)==(0.0,0.0)
    def stop(*_):
        raise TimeoutError("Bounded reuse phase")
    signal.signal(signal.SIGALRM,stop);signal.setitimer(signal.ITIMER_REAL,seconds)
    try:
        yield
    finally:
        signal.setitimer(signal.ITIMER_REAL,0);signal.signal(signal.SIGALRM,prior)
