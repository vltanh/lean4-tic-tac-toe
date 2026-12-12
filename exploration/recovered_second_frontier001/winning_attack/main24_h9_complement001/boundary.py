"""Pinned source bytes, exact residual aliases and fresh actual admission."""
if not __debug__:
    raise RuntimeError("Assertions required")
from collections import Counter
from contextlib import contextmanager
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
CASE=ROOT/"ordinary-5x5x5"
PROFILES=[
 {"axes":[1,0,2],"growth":0,"options":256,"per_query":1.0,"local_calls":300000,"nodes":300000,"seed":910001},
 {"axes":[2,1,0],"growth":16,"options":512,"per_query":1.5,"local_calls":300000,"nodes":300000,"seed":1010001},
 {"axes":[0,2,1],"growth":16,"options":512,"per_query":1.5,"local_calls":300000,"nodes":300000,"seed":1110001}]
LIMITS={"rss_kib":245760,"setup_seconds":600,"shadow_seconds":900,
        "search_seconds":170,"queries_per_round":128,"replies_per_board_per_round":8,
        "round_process_seconds":900,"maximum_rounds":3,"maximum_native_queries":384,
        "maximum_root_remaining":2,"H10_expansion":False}
EXPECTED={"parents":33,"known_H8_bindings":3612,"missing_H8_bindings":51,
          "pre_O8_boards":27,"post_O8_boards":15,"flat_graft_poststates":3,
          "finite_poststates":12,"H9_physical_children":1308,
          "retained_finite_children":0}

def encoded(value):
    return (json.dumps(value,sort_keys=True,separators=(",",":"),allow_nan=False)+"\n").encode()

def read(raw):
    def unique(pairs):
        out=dict(pairs);assert len(out)==len(pairs),"Duplicate JSON key"
        return out
    def bad(value):
        raise ValueError(value)
    return json.loads(raw,object_pairs_hook=unique,parse_constant=bad)

def load(path,limit=16<<20):
    path=Path(path);assert path.is_file() and not path.is_symlink()
    assert path.stat().st_size<=limit
    return read(path.read_bytes())

def meta(path):
    path=Path(path);assert path.is_file() and not path.is_symlink()
    h=hashlib.sha256();size=0
    with path.open("rb") as stream:
        for raw in iter(lambda:stream.read(1<<20),b""):
            h.update(raw);size+=len(raw)
    return {"bytes":size,"sha256":h.hexdigest()}

def part(pin):
    return {k:pin[k] for k in ("bytes","sha256")}

def safe(name):
    assert isinstance(name,str) and name and not Path(name).is_absolute()
    assert str(Path(name))==name and ".." not in Path(name).parts
    path=ROOT/name
    assert path.resolve()==path and path.is_file() and not path.is_symlink()
    return path

def authenticate(expected,*,generated=False):
    raw=(HERE/"authority.json").read_bytes()
    assert hashlib.sha256(raw).hexdigest()==expected
    spec=read(raw)
    assert spec["format"]=="MAIN24-H9-COMPLEMENT-AUTHORITY-V1"
    assert spec["candidate_only"] is True and spec["complete_source"] is False
    assert spec["source_run"]==49006650322 and spec["source_attempt"]==1
    assert spec["source_head"]=="5b03ac0a40b94fb4e6076db4bced7c2a2094015d"
    assert spec["prefix"]==str(HERE.relative_to(ROOT))
    assert spec["base_x"]==sorted(g.BASE) and spec["before_o6"]==sorted(g.BEFORE)
    assert spec["expected"]==EXPECTED and spec["limits"]==LIMITS and spec["profiles"]==PROFILES
    assert spec["new_H10_expansion"] is False
    for name,pin in spec["files"].items():
        path=safe(name);assert meta(path)==part(pin),name
        if "git_blob" in pin:
            data=path.read_bytes()
            assert hashlib.sha1(b"blob "+str(len(data)).encode()+b"\0"+data).hexdigest()==pin["git_blob"]
    for name in spec["absent_initializers"]:
        path=ROOT/name;assert path.resolve()==path and not path.exists(),name
    if generated:
        for name,pin in spec["generated"].items():
            assert meta(safe(name))==part(pin),name
    assert len(spec["public_files"])==17 and len(spec["native_files"])==2
    assert all(n in spec["files"] for n in spec["public_files"]+spec["native_files"])
    return spec

def inputs(spec,*,generated=False):
    pins={n:part(p) for n,p in spec["files"].items()}
    if generated:
        for n,p in spec["generated"].items():
            assert n not in pins or pins[n]==part(p)
            pins[n]=part(p)
    pins[str((HERE/"authority.json").relative_to(ROOT))]=meta(HERE/"authority.json")
    return dict(sorted(pins.items()))

def recheck(pins):
    for name,pin in pins.items():
        assert meta(safe(name))==pin,name

def loaded_bound(pins):
    result=[]
    for module in tuple(sys.modules.values()):
        raw=getattr(module,"__file__",None)
        if raw:
            path=Path(raw).resolve()
            if path.is_relative_to(ROOT) and path.suffix==".py":
                name=str(path.relative_to(ROOT));assert pins.get(name)==meta(path),("Unbound Python",name)
                result.append(name)
    return sorted(set(result))

def exact(path,raw):
    path=Path(path);assert path.resolve().is_relative_to(HERE/"runs")
    path.parent.mkdir(parents=True,exist_ok=True)
    with path.open("xb") as stream:
        assert stream.write(raw)==len(raw);stream.flush();os.fsync(stream.fileno())

def atomic(path,value):
    path=Path(path);assert path.resolve().is_relative_to(HERE/"runs")
    temp=path.with_name(path.name+".next")
    assert not path.is_symlink() and not temp.is_symlink()
    raw=encoded(value)
    with temp.open("wb") as stream:
        assert stream.write(raw)==len(raw);stream.flush();os.fsync(stream.fileno())
    os.replace(temp,path)

def flat(value):
    return (isinstance(value,list) and len(value)==2 and type(value[0]) is int
            and value[0] in range(3) and isinstance(value[1],list) and len(value[1])==5
            and all(type(h) is int and 0<=h<1<<25 for h in value[1]))

def shape_partial(child,x,o,budget=2):
    x,o=g.cells(x),g.cells(o)
    assert len(x)==len(o) and not x&o and not g.won(x)
    if flat(child):
        return True,0,1,0
    assert budget>0 and isinstance(child,dict) and set(child)=={"x","o","book","unknown"}
    assert child["x"]==sorted(x) and child["o"]==sorted(o)
    assert isinstance(child["book"],dict) and isinstance(child["unknown"],list)
    legal=g.BOARD-x-o;unknown=child["unknown"]
    assert unknown==sorted(set(unknown)) and all(type(p) is int and p in legal for p in unknown)
    assert set(child["book"])|{str(p) for p in unknown}=={str(p) for p in legal}
    assert not set(child["book"])&{str(p) for p in unknown}
    ready=not unknown;depth=1;terminals=0;missing=len(unknown)
    for key,value in child["book"].items():
        assert str(int(key))==key and int(key) in legal
        assert isinstance(value,list) and len(value)==2
        xp=int(key);q,nxt=value;xx=x|{xp}
        assert type(q) is int and q in g.safe_replies(xx,o)
        done,left,leaves,gaps=shape_partial(nxt,xx,o|{q},budget-1)
        ready=ready and done;depth=max(depth,1+left);terminals+=leaves;missing+=gaps
    assert depth<=budget
    return ready,depth,terminals,missing

def seed(spec):
    seed=load(safe(spec["seed_path"]));structure=g.obligations(seed)
    assert seed["source_run"]==spec["source_run"] and seed["source_head"]==spec["source_head"]
    assert seed["expected"]==EXPECTED
    assert sorted(map(int,seed["sources"]))==spec["seed_batches"]
    seen=known=finite=0
    for batch_text,source in seed["sources"].items():
        batch=int(batch_text)
        for role in ("candidate","receipt","recovery"):
            item=source[role];assert part(spec["files"][item["path"]])==part(item)
        cat=load(safe(source["candidate"]["path"]))
        receipt=load(safe(source["receipt"]["path"]))
        assert cat["format"]=="MAIN24-FOUR-FINITE-CANDIDATES-V1"
        assert cat["candidate_only"] is True and cat["complete_source"] is False
        assert cat["base_x"]==sorted(g.BASE) and cat["before_o6"]==sorted(g.BEFORE)
        assert receipt["format"]=="MAIN24-H8-FANOUT-COLD-SUBSET-V1"
        assert receipt["source_batch"]==batch and receipt["complete_exact_subset"] is True
        assert receipt["whole_main24_complete"] is False
        assert receipt["proof_inputs"][source["candidate"]["path"]]==meta(safe(source["candidate"]["path"]))
        for index,parent in seed["parent_sources"].items():
            if parent["batch"]!=batch:
                continue
            assert parent["candidate"]==source["candidate"]["path"]
            assert parent["receipt"]==source["receipt"]["path"] and parent["recovery"]==source["recovery"]["path"]
            assert int(index) in receipt["unknown_indices"]
            entry=seed["entries"][index]
            assert entry==cat["entries"][index];seen+=1
            x,o=g.cells(entry["node"]["x"]),g.cells(entry["node"]["o"])
            for xp_text,payload in entry["node"]["book"].items():
                xp=int(xp_text);q,child=payload
                assert type(q) is int and q in g.safe_replies(x|{xp},o)
                ready,depth,leaves,gaps=shape_partial(child,x|{xp},o|{q},1)
                assert ready and gaps==0
                known+=1;finite+=not flat(child)
        for pk,donor in seed["flat_donors"].items():
            if donor["batch"]!=batch:
                continue
            assert donor["candidate"]==source["candidate"]["path"] and donor["receipt"]==source["receipt"]["path"]
            assert donor["parent"] in receipt["complete_indices"]
            entry=cat["entries"][str(donor["parent"])]
            value=entry["node"]["book"][str(donor["arrival"])]
            assert value==donor["payload"] and flat(value[1])
            x=g.cells(entry["node"]["x"])|{donor["arrival"]}
            o=g.cells(entry["node"]["o"])|{value[0]}
            assert g.board_key(x,o)==pk
    assert seen==33 and known==3612 and finite==0
    return seed,structure

def retained(seed,current):
    assert current["format"]=="MAIN24-H9-COMPLEMENT-CANDIDATES-V1"
    assert current["candidate_only"] is True and current["complete_source"] is False
    assert current["base_x"]==seed["base_x"] and current["before_o6"]==seed["before_o6"]
    assert current["target_indices"]==seed["target_indices"]
    assert set(current["entries"])==set(seed["entries"])
    complete=[]
    for index,old in seed["entries"].items():
        entry=current["entries"][index]
        assert set(entry)=={"reply","node"} and entry["reply"]==old["reply"]
        previous,node=old["node"],entry["node"]
        assert node["x"]==previous["x"] and node["o"]==previous["o"]
        assert all(node["book"].get(k)==v for k,v in previous["book"].items()),("Changed original child",index)
        added=set(node["book"])-set(previous["book"])
        assert added<={str(xp) for xp in previous["unknown"]}
        assert node["unknown"]==[xp for xp in previous["unknown"] if str(xp) not in added]
        ready,_,_,_=shape_partial(node,g.cells(node["x"]),g.cells(node["o"]),2)
        if ready:complete.append(int(index))
    assert current["complete_indices"]==sorted(complete)
    assert current["complete_candidate"]==(len(complete)==33)

def runtime(spec,*,native=False):
    from types import SimpleNamespace
    sys.dont_write_bytecode=True
    sys.path[:0]=[str(CASE),str(CASE/"strategy_extensions")]
    from last4_early104_guards import runtime as rt
    v=rt.proof.v
    assert set(map(frozenset,v.LINES))==set(g.LINES)
    def check(x,o,cert):
        x,o=g.cells(x),g.cells(o)
        assert len(x)==len(o)==7 and not x&o and not g.won(x) and flat(cert)
        v.check_cert(set(x),set(o),cert)
    r=SimpleNamespace(runtime=rt,proof=rt.proof,v=v,flat=flat,encoded=encoded,
                      digest=lambda raw:hashlib.sha256(raw).hexdigest(),check_certificate=check)
    engine=None
    if native:
        path=HERE/"engine/engine.py"
        ms=importlib.util.spec_from_file_location("main24_h9_native_engine",path)
        engine=importlib.util.module_from_spec(ms);sys.modules[ms.name]=engine;ms.loader.exec_module(engine)
        assert engine.v is v and engine.CASE==CASE
    loaded_bound(inputs(spec))
    return r,engine

def actual_flat(r,certificate,x,o):
    x,o=g.cells(x),g.cells(o)
    assert len(x)==len(o) and len(x) in (8,9) and not x&o and not g.won(x) and flat(certificate)
    r.v.check_cert(set(x),set(o),certificate)
    return [certificate[0],list(certificate[1])]

class BudgetStop(Exception):pass
class RequestedStop(Exception):pass

@contextmanager
def protected():
    old=signal.pthread_sigmask(signal.SIG_BLOCK,{signal.SIGALRM,signal.SIGTERM,signal.SIGINT})
    try:yield
    finally:signal.pthread_sigmask(signal.SIG_SETMASK,old)

@contextmanager
def deadline(seconds):
    assert 0<seconds<=900
    old=signal.getsignal(signal.SIGALRM)
    assert signal.getitimer(signal.ITIMER_REAL)==(0.0,0.0)
    def stop(*_):raise BudgetStop()
    signal.signal(signal.SIGALRM,stop);signal.setitimer(signal.ITIMER_REAL,seconds)
    try:yield
    finally:
        signal.setitimer(signal.ITIMER_REAL,0);signal.signal(signal.SIGALRM,old)
