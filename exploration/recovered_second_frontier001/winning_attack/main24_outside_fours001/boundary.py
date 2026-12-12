"""Pinned I/O and fresh actual-board checks for an isolated candidate pilot."""
if not __debug__:
    raise RuntimeError("Assertions required")
from contextlib import contextmanager
import gc
import hashlib
import importlib
import json
import os
from pathlib import Path
import signal
import sys
import geometry as g

HERE=Path(__file__).resolve().parent
ROOT=next(p for p in HERE.parents if (p/"ordinary-5x5x5/FiveCube/Board.lean").is_file())
PREFIX="exploration/recovered_second_frontier001/"
OLD=ROOT/PREFIX/"adversarial/generic_early91_001/recovery_candidate001"
CANDIDATE=OLD/"candidate"
SOURCE_PACKAGE="exploration.recovered_second_frontier001.adversarial.generic_early91_001.source_proof.source"
EXPECTED={"covered":7075726,"retained_originals":36207,
          "remaining_by_flag":{"0":62486,"1":123,"2":2867,"3":59,"4":18984}}

def encoded(value):
    return (json.dumps(value,sort_keys=True,separators=(",",":"),allow_nan=False)+"\n").encode()

def read(raw):
    def unique(pairs):
        out=dict(pairs);assert len(out)==len(pairs),"Duplicate JSON key"
        return out
    def bad(value):
        raise ValueError(value)
    return json.loads(raw,object_pairs_hook=unique,parse_constant=bad)

def load(path,limit=32<<20):
    path=Path(path);assert path.is_file() and not path.is_symlink()
    assert path.stat().st_size<=limit
    return read(path.read_bytes())

def part(pin):
    return {k:pin[k] for k in ("bytes","sha256")}

def meta(path):
    path=Path(path);assert path.is_file() and not path.is_symlink()
    h=hashlib.sha256();size=0
    with path.open("rb") as f:
        for block in iter(lambda:f.read(1<<20),b""):
            h.update(block);size+=len(block)
    return {"bytes":size,"sha256":h.hexdigest()}

def safe(name):
    assert isinstance(name,str) and name and not Path(name).is_absolute()
    path=ROOT/name
    assert path.resolve()==path and path.is_file() and not path.is_symlink()
    return path

def exact(path,raw):
    path=Path(path);assert path.resolve().is_relative_to(ROOT)
    path.parent.mkdir(parents=True,exist_ok=True)
    with path.open("xb") as f:
        assert f.write(raw)==len(raw);f.flush();os.fsync(f.fileno())

def atomic(path,value):
    path=Path(path);assert path.resolve().is_relative_to(ROOT)
    path.parent.mkdir(parents=True,exist_ok=True)
    temporary=path.with_name(path.name+".next");raw=encoded(value)
    with temporary.open("wb") as f:
        assert f.write(raw)==len(raw);f.flush();os.fsync(f.fileno())
    os.replace(temporary,path)

def authenticate(expected,*,generated=False):
    raw=(HERE/"authority.json").read_bytes()
    assert hashlib.sha256(raw).hexdigest()==expected
    spec=read(raw)
    assert spec["format"]=="MAIN24-OUTSIDE-FOUR-AUTHORITY-V1"
    assert spec["candidate_only"] is True and spec["complete_source"] is False
    assert spec["source_head"]=="582ea8666a0eba520686a3aecda086b8b9e355af"
    assert spec["base_x"]==sorted(g.BASE) and spec["before_o6"]==sorted(g.BEFORE)
    assert spec["expected_reconstruction"]==EXPECTED
    assert spec["baseline"]["originals"]==17283
    assert [p["records"] for p in spec["journals"]]==[16005,3051]
    assert spec["maximum_selected_parents"]==128 and spec["batch_count"]==23
    for name,pin in spec["files"].items():
        assert meta(safe(name))==part(pin),name
    for name in spec["absent_initializers"]:
        path=ROOT/name;assert path.resolve()==path and not path.exists(),name
    if generated:
        for name,pin in spec["generated"].items():
            assert meta(safe(name))==part(pin),name
    return spec

def inputs(spec,*,generated=False):
    pins={n:part(p) for n,p in spec["files"].items()}
    if generated:
        for n,p in spec["generated"].items():
            if n in pins:
                assert pins[n]==part(p)
            pins[n]=part(p)
    pins[str((HERE/"authority.json").relative_to(ROOT))]=meta(HERE/"authority.json")
    return dict(sorted(pins.items()))

def recheck(pins):
    for n,p in pins.items():
        assert meta(safe(n))==p,n

def loaded_bound(pins):
    paths=set()
    for module in tuple(sys.modules.values()):
        raw=getattr(module,"__file__",None)
        if not raw:
            continue
        path=Path(raw).resolve()
        if path.is_relative_to(ROOT) and path.suffix==".py":
            name=str(path.relative_to(ROOT))
            assert pins.get(name)==meta(path),("Unbound imported code",name)
            paths.add(name)
    return sorted(paths)

def import_runtime(spec):
    assert all(n not in sys.modules for n in ("domains","common","marking"))
    sys.dont_write_bytecode=True
    sys.path.insert(0,str(CANDIDATE))
    import common as r
    import marking as marking
    assert Path(r.__file__).resolve()==CANDIDATE/"common.py"
    assert Path(r.d.__file__).resolve()==CANDIDATE/"domains.py"
    assert Path(marking.__file__).resolve()==CANDIDATE/"marking.py"
    assert r.d.BASE==g.BASE and r.d.BEFORE==g.BEFORE and r.d.TOTAL==g.TOTAL
    assert tuple(r.d.counts())==g.COUNTS and set(r.d.LINES)==set(g.LINES)
    pins=inputs(spec,generated=True)
    for n,p in {**r.inputs(),**marking.native_inputs()}.items():
        assert pins.get(n)==p,("Unbound public/native input",n)
    loaded_bound(pins)
    return r,marking

def import_carriers(spec,r,pins):
    sys.path.insert(0,str(ROOT))
    source=importlib.import_module(SOURCE_PACKAGE)
    assert source.runtime is r.runtime and source.v is r.v
    families={}
    for h in sorted(g.CARRIER):
        name="force"+str(h)
        family=source.Family(name)
        assert family.BASE==g.BASE|(g.CARRIER-{h})
        assert family.BEFORE==g.BEFORE|{h}
        assert 0<=family.max_reply_remaining<=1
        for n,p in family.proof_inputs().items():
            assert pins.get(n)==p,("Unbound completed carrier",n)
        families[h]=family
    loaded_bound(pins)
    return families

class BudgetStop(Exception):
    pass

class RequestedStop(Exception):
    pass

@contextmanager
def protected():
    old=signal.pthread_sigmask(signal.SIG_BLOCK,{signal.SIGALRM,signal.SIGTERM,signal.SIGINT})
    try:
        yield
    finally:
        signal.pthread_sigmask(signal.SIG_SETMASK,old)

@contextmanager
def deadline(seconds):
    assert 0<seconds<=900
    old=signal.getsignal(signal.SIGALRM)
    assert signal.getitimer(signal.ITIMER_REAL)==(0.0,0.0)
    def stop(*_):
        raise BudgetStop()
    signal.signal(signal.SIGALRM,stop);signal.setitimer(signal.ITIMER_REAL,seconds)
    try:
        yield
    finally:
        signal.setitimer(signal.ITIMER_REAL,0);signal.signal(signal.SIGALRM,old)

def actual_child(r,child,x,o,stats,*,maximum=1):
    """Fresh public checks, exact recursive exhaustion, no OWIN shortcut."""
    x,o=g.cells(x),g.cells(o)
    assert len(x)==len(o) and not x&o and not g.won(x)
    if r.flat(child):
        r.v.check_cert(set(x),set(o),child)
        stats["actual_terminal_checks"]+=1
        return [child[0],list(child[1])],0
    assert maximum>0 and isinstance(child,dict)
    assert set(child)=={"x","o","book","unknown"}
    assert child["x"]==sorted(x) and child["o"]==sorted(o) and child["unknown"]==[]
    assert len(x)<62 and isinstance(child["book"],dict)
    legal=g.BOARD-x-o
    assert set(child["book"])=={str(p) for p in legal}
    book={};depth=1
    for xp in sorted(legal):
        entry=child["book"][str(xp)]
        assert isinstance(entry,list) and len(entry)==2
        q,nxt=entry;assert type(q) is int and q in g.BOARD-x-o-{xp}
        xx,oo=x|{xp},o|{q}
        assert not g.won(xx)
        hs=g.holes(xx,o);assert len(hs)<=1 and (not hs or hs=={q})
        normalized,remaining=actual_child(r,nxt,xx,oo,stats,maximum=maximum-1)
        book[str(xp)]=[q,normalized];depth=max(depth,1+remaining)
    assert depth<=maximum
    return {"x":sorted(x),"o":sorted(o),"book":book,"unknown":[]},depth

def carrier_child(r,family,policy,x,o):
    """Unfold only a completed provider's opaque finite policy at this board."""
    x,o=g.cells(x),g.cells(o)
    assert policy["x"]==sorted(x) and policy["o"]==sorted(o)
    assert type(policy["remaining"]) is int and 0<=policy["remaining"]<=1
    if policy["mode"]=="pure":
        assert policy["remaining"]==0 and r.flat(policy["certificate"])
        return [policy["certificate"][0],list(policy["certificate"][1])]
    assert policy["mode"]=="book" and policy["remaining"]==1
    result={"x":sorted(x),"o":sorted(o),"book":{},"unknown":[]}
    for xp in sorted(g.BOARD-x-o):
        q,nxt=family.step(policy,xp)
        assert type(q) is int and q in g.BOARD-x-o-{xp}
        assert nxt["remaining"]<policy["remaining"]
        result["book"][str(xp)]=[q,carrier_child(r,family,nxt,x|{xp},o|{q})]
    return result

def collect(r):
    gc.collect()
    return r.runtime.collect_and_check()
