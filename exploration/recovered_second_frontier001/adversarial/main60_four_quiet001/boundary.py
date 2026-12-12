"""Literal-board authority and unchanged public/native dependency boundary."""
if not __debug__:
    raise RuntimeError("Assertions required")
from contextlib import contextmanager
import gc
import hashlib
import importlib.util
import json
import os
from pathlib import Path
import signal
import sys
import geometry as g

HERE=Path(__file__).resolve().parent
ROOT=next(p for p in HERE.parents if (p/"ordinary-5x5x5/FiveCube/Board.lean").is_file())
MAIN=ROOT/"exploration/recovered_second_frontier001/root_shared_early0_001/main60"
FRAME="960fe8dbe1d9d637abd6f27e9c6e95fef6d6dd7af25a18130d3e410852c05e31"
LIMITS={"rss_kib":245760,"setup_seconds":600,"profile_seconds":170,
        "profiles":3,"queries_per_profile":32,"queries_per_root_per_profile":8,
        "maximum_native_queries":96,"cold_seconds":600}
PROFILES=[
 {"axes":[1,0,2],"growth":0,"options":512,"local_calls":500000,"nodes":500000,"per_query":1.5,"seed":604001},
 {"axes":[2,0,1],"growth":8,"options":512,"local_calls":500000,"nodes":500000,"per_query":2.0,"seed":604019},
 {"axes":[0,1,2],"growth":16,"options":512,"local_calls":1000000,"nodes":1000000,"per_query":3.0,"seed":604037}]

def encoded(value):
    return (json.dumps(value,sort_keys=True,separators=(",",":"),allow_nan=False)+"\n").encode()

def read(raw):
    def unique(pairs):
        out=dict(pairs);assert len(out)==len(pairs),"Duplicate JSON key"
        return out
    def bad(value):raise ValueError(value)
    return json.loads(raw,object_pairs_hook=unique,parse_constant=bad)

def load(path,limit=32<<20):
    path=Path(path);assert path.is_file() and not path.is_symlink() and path.stat().st_size<=limit
    return read(path.read_bytes())

def meta(path):
    path=Path(path);assert path.is_file() and not path.is_symlink()
    h=hashlib.sha256();size=0
    with path.open("rb") as f:
        for block in iter(lambda:f.read(1<<20),b""):h.update(block);size+=len(block)
    return {"bytes":size,"sha256":h.hexdigest()}

def part(pin):return {k:pin[k] for k in ("bytes","sha256")}

def safe(name):
    assert isinstance(name,str) and name and not Path(name).is_absolute()
    assert str(Path(name))==name and ".." not in Path(name).parts
    path=ROOT/name;assert path.resolve()==path and path.is_file() and not path.is_symlink()
    return path

def exact(path,raw):
    path=Path(path);assert path.resolve().is_relative_to(ROOT)
    path.parent.mkdir(parents=True,exist_ok=True)
    with path.open("xb") as f:assert f.write(raw)==len(raw);f.flush();os.fsync(f.fileno())

def atomic(path,value):
    path=Path(path);temp=path.with_name(path.name+".next")
    assert not path.is_symlink() and not temp.is_symlink()
    with temp.open("wb") as f:
        raw=encoded(value);assert f.write(raw)==len(raw);f.flush();os.fsync(f.fileno())
    os.replace(temp,path)

def authenticate(expected):
    raw=(HERE/"authority.json").read_bytes();assert hashlib.sha256(raw).hexdigest()==expected
    spec=read(raw)
    assert spec["format"]=="MAIN60-FOUR-QUIET-AUTHORITY-V1"
    assert spec["candidate_only"] is True and spec["complete_source"] is False
    assert spec["basis"]=="12a41752e3cb5d1d96acf943a3686fe8bae5d62b"
    assert spec["prefix"]==str(HERE.relative_to(ROOT))
    assert spec["targets"]==g.tasks() and spec["limits"]==LIMITS and spec["profiles"]==PROFILES
    assert spec["positive_records"]==35137 and spec["positive_bytes"]==11242455
    assert spec["positive_sha256"]=="2153c6ab1b12484a9be400519d50066cdf0c636a28a839e22e45f99364e088f5"
    assert len(spec["positive_pieces"])==len(set(spec["positive_pieces"]))==13
    assert set(spec["positive_pieces"])<=set(spec["files"])
    for name,pin in spec["files"].items():
        assert set(pin) in ({"bytes","sha256"},{"bytes","sha256","git_blob"})
        path=safe(name);assert meta(path)==part(pin),name
        if "git_blob" in pin:
            data=path.read_bytes()
            assert hashlib.sha1(b"blob "+str(len(data)).encode()+b"\0"+data).hexdigest()==pin["git_blob"],name
    for name in spec["absent_initializers"]:
        assert not (ROOT/name).exists(),name
    return spec

def inputs(spec):
    return dict(sorted({**{n:part(p) for n,p in spec["files"].items()},
                         str((HERE/"authority.json").relative_to(ROOT)):meta(HERE/"authority.json")}.items()))

def recheck(pins):
    for name,pin in pins.items():assert meta(safe(name))==pin,name

def output(path):
    path=Path(path);assert path.resolve()==path and path.is_relative_to(HERE/"runs")
    tail=path.relative_to(HERE/"runs").parts
    assert len(tail)==1 and tail[0].startswith("actions-")
    pieces=tail[0].split("-");assert len(pieces)==3 and all(p.isdigit() and int(p)>0 for p in pieces[1:])
    return path

def loaded(pins):
    result=[]
    for module in tuple(sys.modules.values()):
        raw=getattr(module,"__file__",None)
        if raw:
            path=Path(raw).resolve()
            if path.is_relative_to(ROOT) and path.suffix==".py":
                name=str(path.relative_to(ROOT));assert pins.get(name)==meta(path),("Unbound loaded module",name)
                result.append(name)
    return sorted(set(result))

def runtime(spec,*,native=False):
    assert all(name not in sys.modules for name in ("domains","common","marking_v2"))
    sys.dont_write_bytecode=True;sys.path.insert(0,str(MAIN))
    import common as r
    assert Path(r.__file__).resolve()==MAIN/"common.py" and Path(r.d.__file__).resolve()==MAIN/"domains.py"
    assert r.d.BASE==g.BASE and r.d.BEFORE==g.BEFORE and set(r.d.LINES)==set(g.LINES)
    pins=inputs(spec);assert all(pins.get(n)==v for n,v in r.inputs().items())
    engine=None
    if native:
        name="main60_four_quiet_frozen_engine";assert name not in sys.modules
        specmod=importlib.util.spec_from_file_location(name,MAIN/"engine/engine.py")
        engine=importlib.util.module_from_spec(specmod);sys.modules[name]=engine;specmod.loader.exec_module(engine)
        assert engine.CASE==r.d.CASE and engine.v is r.v
    loaded(pins)
    return r,engine

class BudgetStop(Exception):pass
class RequestedStop(Exception):pass

@contextmanager
def protected():
    old=signal.pthread_sigmask(signal.SIG_BLOCK,{signal.SIGALRM,signal.SIGTERM,signal.SIGINT})
    try:yield
    finally:signal.pthread_sigmask(signal.SIG_SETMASK,old)

@contextmanager
def deadline(seconds):
    assert 0<seconds<=600 and signal.getitimer(signal.ITIMER_REAL)==(0.0,0.0)
    old=signal.getsignal(signal.SIGALRM)
    def stop(*_):raise BudgetStop()
    signal.signal(signal.SIGALRM,stop);signal.setitimer(signal.ITIMER_REAL,seconds)
    try:yield
    finally:signal.setitimer(signal.ITIMER_REAL,0);signal.signal(signal.SIGALRM,old)

def mask_pool(spec,r):
    """Extract masks only. Historical certificate labels grant no actual-board validity."""
    masks=set();seen=set();records=size=0;h=hashlib.sha256();pieces=[];smoke=None
    try:
        for name in spec["positive_pieces"]:
            count=0
            with safe(name).open("rb") as f:
                for line in f:
                    assert line.endswith(b"\n") and len(line)<=65536
                    row=read(line)
                    assert row["candidate_only"] is True and row["public_checked"] is True
                    assert row["frame_sha256"]==FRAME and type(row["witness"]) is int
                    x=g.decode(row["witness"]);assert row["witness_x"]==sorted(x)
                    original=r.normalize(row["row"]);key=encoded(original)
                    assert original==row["row"] and key not in seen and not x&frozenset(original[0])
                    seen.add(key);masks.update(original[2]);records+=1;count+=1;size+=len(line);h.update(line)
                    if smoke is None:smoke={"x":sorted(x),"o":original[0],"cert":original[1:]}
                    if records%128==0:r.runtime.collect_and_check()
            pieces.append({"path":name,"records":count,"pin":meta(safe(name))})
        assert records==spec["positive_records"] and size==spec["positive_bytes"]
        assert h.hexdigest()==spec["positive_sha256"]
        assert len(seen)==records and masks and all(type(m) is int and 0<=m<1<<25 for m in masks)
        source_masks=len(masks)
        def transpose(mask):
            return sum(1<<(5*c+r) for r in range(5) for c in range(5) if mask&(1<<(5*r+c)))
        masks.update(transpose(mask) for mask in tuple(masks))
        assert all(transpose(transpose(mask))==mask for mask in masks)
        return sorted(masks),{"records":records,"distinct_rows":len(seen),"bytes":size,
               "ordered_journal_sha256":h.hexdigest(),"pieces":pieces,"source_masks":source_masks,
               "masks":len(masks),"transpose_hints_added":len(masks)-source_masks,
               "transpose_hints_only":True},smoke
    finally:seen.clear();gc.collect()
