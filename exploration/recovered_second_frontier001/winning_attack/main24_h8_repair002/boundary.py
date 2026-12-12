"""Pinned per-batch data, exact actual boards and public admission helpers."""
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
BATCHES=tuple(i for i in range(23) if i!=19)
PROFILES=[
 {"axes":[1,0,2],"growth":0,"options":256,"per_query":1.0,"local_calls":300000,"nodes":300000,"seed":190001},
 {"axes":[2,1,0],"growth":16,"options":512,"per_query":1.5,"local_calls":300000,"nodes":300000,"seed":290001},
 {"axes":[0,2,1],"growth":16,"options":512,"per_query":1.5,"local_calls":300000,"nodes":300000,"seed":390001}]
LIMITS={"rss_kib":245760,"setup_seconds":600,"search_seconds":170,
        "queries_per_round":128,"replies_per_board_per_round":8,
        "round_process_seconds":900,"maximum_rounds":3,"H9_queries":False}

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

def authenticate(expected,batch):
    assert type(batch) is int and batch in BATCHES
    raw=(HERE/"authority.json").read_bytes()
    assert hashlib.sha256(raw).hexdigest()==expected
    authority=read(raw)
    assert authority["format"]=="MAIN24-H8-FANOUT-AUTHORITY-V1"
    assert authority["candidate_only"] is True and authority["complete_source"] is False
    assert authority["source_head"]=="6e5e0eda9cad27a3b1ca6cc3d50f9456f3c7ffa0"
    assert authority["batches"]==list(BATCHES) and set(authority["seeds"])==set(map(str,BATCHES))
    assert authority["base_x"]==sorted(g.BASE) and authority["before_o6"]==sorted(g.BEFORE)
    assert authority["profiles"]==PROFILES and authority["limits"]==LIMITS
    assert authority["new_H9_expansion"] is False
    row=authority["seeds"][str(batch)]
    assert row["source_batch"]==batch and row["source_run"]==(48988879432 if batch==0 else 48991559481)
    assert not set(authority["files"])&set(row["files"])
    spec={**authority,**row,"files":{**authority["files"],**row["files"]}}
    for name,pin in spec["files"].items():
        assert meta(safe(name))==part(pin),name
    for name in spec["absent_initializers"]:
        path=ROOT/name;assert path.resolve()==path and not path.exists(),name
    assert len(spec["public_files"])==17 and len(spec["native_files"])==2
    assert all(n in spec["files"] for n in spec["public_files"]+spec["native_files"])
    assert set(spec["seed_files"])=={"candidate","receipt","targets","zeros","recovery","authority"}
    assert all(n in spec["files"] for n in spec["seed_files"].values())
    assert spec["assessment"] in spec["files"]
    return spec

def inputs(spec):
    return dict(sorted({**{n:part(p) for n,p in spec["files"].items()},
               str((HERE/"authority.json").relative_to(ROOT)):meta(HERE/"authority.json")}.items()))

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
                name=str(path.relative_to(ROOT))
                assert pins.get(name)==meta(path),("Unbound Python",name)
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

def shape(child,x,o,budget=None,stats=None):
    x,o=g.cells(x),g.cells(o)
    assert len(x)==len(o) and not x&o and not g.won(x)
    if budget is None:budget=len(g.BOARD-x-o)//2
    assert type(budget) is int and 0<=budget<=len(g.BOARD-x-o)//2
    if flat(child):
        if stats is not None:stats["terminals"]+=1
        return 0
    assert budget>0 and isinstance(child,dict) and set(child)=={"x","o","book","unknown"}
    assert child["x"]==sorted(x) and child["o"]==sorted(o) and child["unknown"]==[]
    legal=g.BOARD-x-o
    assert isinstance(child["book"],dict) and set(child["book"])=={str(p) for p in legal}
    remaining=1
    for xp in sorted(legal):
        value=child["book"][str(xp)]
        assert isinstance(value,list) and len(value)==2
        q,nxt=value;xx=x|{xp}
        assert type(q) is int and q in g.safe_replies(xx,o)
        if stats is not None:stats["callbacks"]+=1
        remaining=max(remaining,1+shape(nxt,xx,o|{q},budget-1,stats))
    assert remaining<=budget
    return remaining

def seed(spec):
    expected=spec["expected"];batch=spec["source_batch"]
    catalog=load(safe(spec["seed_files"]["candidate"]))
    old=load(safe(spec["seed_files"]["authority"]))
    receipt=load(safe(spec["seed_files"]["receipt"]))
    recovery=load(safe(spec["seed_files"]["recovery"]))
    targets=load(safe(spec["seed_files"]["targets"]))
    zeros=load(safe(spec["seed_files"]["zeros"]))
    assert old["format"]=="MAIN24-OUTSIDE-FOUR-AUTHORITY-V1"
    assert old["completed64_indices"]==sorted(set(old["completed64_indices"]))
    domain={t["index"]:t for t in g.four_tasks()}
    assert len(domain)==4770
    assert zeros["format"]=="MAIN24-FOUR-CANDIDATE-ZEROS-V1"
    zz=zeros["targets"];assert len(zz)==2867
    assert zz==sorted(zz,key=lambda t:t["index"]) and len({t["index"] for t in zz})==2867
    assert all(domain[t["index"]]==t for t in zz)
    assert len(set(old["completed64_indices"])&set(t["index"] for t in zz))==64
    eligible=[t for t in zz if t["index"] not in old["completed64_indices"]]
    assert len(eligible)==2803 and targets["batch"]==batch and targets["batch_count"]==23
    assert targets["targets"]==eligible[batch::23]
    chosen=targets["targets"];indices=[t["index"] for t in chosen]
    assert len(indices)==expected["parents"] and catalog["target_indices"]==indices
    assert catalog["format"]=="MAIN24-FOUR-FINITE-CANDIDATES-V1"
    assert catalog["candidate_only"] is True and catalog["complete_source"] is False
    assert catalog["complete_candidate"] is False
    assert catalog["base_x"]==sorted(g.BASE) and catalog["before_o6"]==sorted(g.BEFORE)
    assert set(catalog["entries"])==set(map(str,indices))
    groups={};known=[];complete=[];partial=[];finite=0;maximum=0
    measured={"terminals":0,"callbacks":0};remaining_by_root={}
    for task in chosen:
        i=task["index"];x=g.cells(task["x7"]);q=task["reply"];o=g.BEFORE|{q}
        entry=catalog["entries"][str(i)]
        assert set(entry)=={"reply","node"} and entry["reply"]==q and type(q) is int
        assert g.index_of(x)==i and g.holes(x,g.BEFORE)=={q}
        assert len(x&g.CARRIER)!=2,"Required root was incorrectly delegated"
        node=entry["node"]
        assert set(node)=={"x","o","book","unknown"}
        assert node["x"]==sorted(x) and node["o"]==sorted(o)
        legal=g.BOARD-x-o;assert len(legal)==111 and isinstance(node["book"],dict)
        assert isinstance(node["unknown"],list) and all(type(p) is int for p in node["unknown"])
        assert node["unknown"]==sorted(set(node["unknown"]))
        assert {str(p) for p in legal}==set(node["book"])|{str(p) for p in node["unknown"]}
        assert not set(node["book"])&{str(p) for p in node["unknown"]}
        (partial if node["unknown"] else complete).append(i)
        root_remaining=1
        for xp in sorted(legal):
            xx=x|{xp}
            if str(xp) in node["book"]:
                value=node["book"][str(xp)]
                assert isinstance(value,list) and len(value)==2
                q8,child=value
                assert type(q8) is int and q8 in g.safe_replies(xx,o)
                depth=shape(child,xx,o|{q8},stats=measured)
                maximum=max(maximum,depth);root_remaining=max(root_remaining,1+depth)
                finite+=not flat(child)
                known.append((i,xp,q8,child))
            else:
                key=g.group_key(xx,o)
                rec=groups.setdefault(key,{"key":key,"x8":sorted(xx),"before_o7":sorted(o),"bindings":[]})
                rec["bindings"].append([i,xp])
        remaining_by_root[str(i)]=root_remaining
    for rec in groups.values():
        rec["bindings"].sort()
        xx,oo=g.cells(rec["x8"]),g.cells(rec["before_o7"])
        rec["tactics"]={"xwin":g.won(xx),"forced_replies":sorted(g.holes(xx,oo)),
                       "quiet_fork_moves":sorted({next(iter(a&b)) for a,b in g.tail_pairs(xx,oo)})}
    assessment=load(safe(spec["assessment"]))
    assert assessment["format"]=="MAIN24-H8-FANOUT-SEED-INVENTORY-V1"
    a=assessment["batches"][str(batch)]
    assert a["targets"]==sorted(groups.values(),key=lambda v:v["bindings"][0])
    assert a["complete"]==complete and a["partial"]==partial
    assert a["known_remaining_by_root"]==remaining_by_root
    actual={"parents":len(indices),"complete_parents":len(complete),"known_bindings":len(known),
       "finite_H8_children":finite,"unknown_bindings":sum(len(v["bindings"]) for v in groups.values()),
       "unknown_boards":len(groups),"quiet_unknown":sum(not v["tactics"]["forced_replies"] for v in groups.values()),
       "forced_unknown":sum(bool(v["tactics"]["forced_replies"]) for v in groups.values()),
       "known_terminal_occurrences":measured["terminals"],"known_finite_callbacks":measured["callbacks"],
       "max_known_child_remaining":maximum}
    assert actual==expected==a["expected"]
    assert len(partial)==expected["parents"]-expected["complete_parents"]
    assert all(not v["tactics"]["xwin"] and not v["tactics"]["quiet_fork_moves"]
               and len(v["tactics"]["forced_replies"])<=1 for v in groups.values())
    assert receipt["format"]=="MAIN24-FOUR-COLD-SUBSET-V1"
    assert receipt["complete_exact_subset"] is True and receipt["complete_indices"]==complete
    assert receipt["unknown_indices"]==partial and receipt["root_count"]==len(complete)
    assert receipt["actual_callbacks"]==spec["old_cold"]["callbacks"]
    assert receipt["actual_terminal_occurrences"]==spec["old_cold"]["terminals"]
    assert receipt["max_reply_remaining"]==spec["old_cold"]["max_remaining"]
    assert receipt["whole_main24_complete"] is False
    cpath=spec["seed_files"]["candidate"]
    assert receipt["proof_inputs"][cpath]==meta(safe(cpath))
    assert recovery["checks"]["batch"]==batch
    assert recovery["checks"]["unknown_H8_bindings"]==expected["unknown_bindings"]
    recovered=recovery["files"]
    if isinstance(recovered,list):
        recovered={row["path"]:row for row in recovered}
        assert len(recovered)==len(recovery["files"])
        candidate_pin=recovered[cpath]
    else:candidate_pin=recovered["materialized/candidate.json"]
    assert part(candidate_pin)==part(spec["files"][cpath])
    return catalog,groups,known

def retained(seed,current):
    assert set(current)==set(seed)
    for name in set(seed)-{"entries","complete_candidate"}:
        assert current[name]==seed[name],("Changed seed metadata",name)
    assert set(current["entries"])==set(seed["entries"])
    for i,old in seed["entries"].items():
        new=current["entries"][i]
        assert set(new)=={"reply","node"} and new["reply"]==old["reply"]
        a,b=old["node"],new["node"]
        assert set(b)==set(a) and b["x"]==a["x"] and b["o"]==a["o"]
        assert all(b["book"].get(k)==v for k,v in a["book"].items()),("Changed old child",i)
        added=set(b["book"])-set(a["book"])
        assert added<={str(p) for p in a["unknown"]}
        assert b["unknown"]==[p for p in a["unknown"] if str(p) not in added]
        for key in added:
            q,child=b["book"][key]
            assert type(q) is int and flat(child),"New H9 expansion is forbidden"
    assert current["complete_candidate"]==all(not e["node"]["unknown"] for e in current["entries"].values())

def runtime(spec,*,native=True):
    sys.dont_write_bytecode=True
    sys.path[:0]=[str(CASE),str(CASE/"strategy_extensions")]
    from last4_early104_guards import runtime as r
    assert set(map(frozenset,r.proof.v.LINES))==set(g.LINES)
    engine=None
    if native:
        path=HERE/"engine/engine.py"
        ms=importlib.util.spec_from_file_location("main24_fanout_native_engine",path)
        engine=importlib.util.module_from_spec(ms)
        sys.modules[ms.name]=engine;ms.loader.exec_module(engine)
        assert engine.v is r.proof.v and engine.CASE==CASE
    loaded_bound(inputs(spec))
    return r,engine

def actual_child(v,child,x,o,stats,*,budget=None,visit=None):
    x,o=g.cells(x),g.cells(o)
    assert len(x)==len(o) and not x&o and not g.won(x)
    if flat(child):
        v.check_cert(set(x),set(o),child)
        stats["actual_terminal_checks"]+=1
        if visit is not None:visit(x,o,child)
        return 0
    if budget is None:budget=len(g.BOARD-x-o)//2
    shape(child,x,o,budget)
    remaining=1
    for xp in sorted(g.BOARD-x-o):
        q,nxt=child["book"][str(xp)]
        stats["finite_callbacks"]+=1
        remaining=max(remaining,1+actual_child(v,nxt,x|{xp},o|{q},stats,budget=budget-1,visit=visit))
    return remaining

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
