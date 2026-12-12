"""Pinned main60 batch0 residuals, exact actual H8 boards and public admission."""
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
EXPECTED={"parents":128,"complete_parents":122,"known_bindings":14202,
          "finite_H8_children":0,"unknown_bindings":6,"unknown_boards":4,
          "quiet_unknown":4,"forced_unknown":0,"repair_parents":6,
          "selected_old_siblings":660}
REPAIR_PARENTS=(2459,2817,2903,2908,6478,6480)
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

def authenticate(expected):
    raw=(HERE/"authority.json").read_bytes()
    assert hashlib.sha256(raw).hexdigest()==expected
    spec=read(raw)
    assert spec["format"]=="MAIN60-FANOUT-H8-REPAIR-AUTHORITY-V1"
    assert spec["candidate_only"] is True and spec["complete_source"] is False
    assert spec["basis"]=="e918598d8c4b35ef1049cf05f257120f97d1ab13"
    assert spec["source_head"]=="65c3b3f51ff6d101e1ced6532d15b6993b129ddb"
    assert spec["source_run"]==49033182951 and spec["source_job"]==150821770573
    assert spec["source_batch"]==0 and spec["source_attempt"]==1
    assert spec["prefix"]==str(HERE.relative_to(ROOT))
    assert spec["repair_parent_indices"]==list(REPAIR_PARENTS)
    assert spec["base_x"]==sorted(g.BASE) and spec["before_o6"]==sorted(g.BEFORE)
    assert spec["expected"]==EXPECTED and spec["profiles"]==PROFILES and spec["limits"]==LIMITS
    assert spec["new_H9_expansion"] is False
    for name,pin in spec["files"].items():
        assert meta(safe(name))==part(pin),name
    for name in spec["absent_initializers"]:
        path=ROOT/name;assert path.resolve()==path and not path.exists(),name
    assert len(spec["public_files"])==17 and len(spec["native_files"])==2
    assert all(n in spec["files"] for n in spec["public_files"]+spec["native_files"])
    assert set(spec["seed_files"])=={"candidate","receipt","targets","report","missing",
                                    "recovery","structural","seed_map"}
    assert spec["old_receipts_are_not_mathematical_premises"] is True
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

def shape(child,x,o,budget=1):
    x,o=g.cells(x),g.cells(o)
    assert len(x)==len(o) and not x&o and not g.won(x)
    if flat(child):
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
        remaining=max(remaining,1+shape(nxt,xx,o|{q},budget-1))
    assert remaining<=budget
    return remaining

def seed(spec):
    catalog=load(safe(spec["seed_files"]["candidate"]))
    receipt=load(safe(spec["seed_files"]["receipt"]))
    targets=load(safe(spec["seed_files"]["targets"]))
    report=load(safe(spec["seed_files"]["report"]))
    missing=load(safe(spec["seed_files"]["missing"]))
    recovery=load(safe(spec["seed_files"]["recovery"]))
    structural=load(safe(spec["seed_files"]["structural"]))
    source_map=load(safe(spec["seed_files"]["seed_map"]))
    source={"run":49033182951,"job":150821770573,
            "head":"65c3b3f51ff6d101e1ced6532d15b6993b129ddb",
            "attempt":1,"batch":0,"job_conclusion":"success"}
    assert recovery["source"]==structural["source"]==source_map["source"]==source
    assert recovery["format"]=="MAIN60-FORCING-FANOUT-LOSSLESS-RECOVERY-V1"
    assert structural["format"]=="MAIN60-FORCING-FANOUT-STRUCTURAL-RECOVERY-V1"
    assert structural["status"]=="PASS" and structural["complete_source"] is False
    historical={"candidate":"materialized/candidate.json","receipt":"materialized/verified.json",
                "targets":"targets.json","report":"materialized/report.json",
                "missing":"materialized/missing.json"}
    for label,name in historical.items():
        current=meta(safe(spec["seed_files"][label]))
        assert part(recovery["exported_members"][name])==current
        assert part(source_map["files"][name])==current
    assert structural["candidate"]==meta(safe(spec["seed_files"]["candidate"]))
    assert structural["cold_receipt"]==meta(safe(spec["seed_files"]["receipt"]))
    domain={t["index"]:t for t in g.four_tasks()}
    assert len(domain)==5223
    assert targets["format"]=="MAIN60-FORCING-FANOUT-TARGETS-V1"
    assert targets["batch"]==0 and targets["all_batch_count"]==24
    chosen=targets["targets"];indices=[t["index"] for t in chosen]
    assert indices==sorted(set(indices)) and len(indices)==128
    assert all(domain[t["index"]]==t for t in chosen)
    assert catalog["format"]=="MAIN60-FORCING-FANOUT-CANDIDATES-V1"
    assert catalog["candidate_only"] is True and catalog["complete_source"] is False
    assert catalog["complete_candidate"] is False and catalog["target_indices"]==indices
    assert catalog["base_x"]==sorted(g.BASE) and catalog["before_o6"]==sorted(g.BEFORE)
    assert set(catalog["entries"])==set(map(str,indices))
    groups={};known=[];complete=[];partial=[];finite=0;all_boards=set()
    for task in chosen:
        i=task["index"];x=g.cells(task["x7"]);q=task["reply"];o=g.BEFORE|{q}
        entry=catalog["entries"][str(i)]
        assert set(entry)=={"reply","node"} and entry["reply"]==q and type(q) is int
        assert g.index_of(x)==i and not g.won(x) and g.holes(x,g.BEFORE)=={q}
        node=entry["node"]
        assert set(node)=={"x","o","book","unknown"}
        assert node["x"]==sorted(x) and node["o"]==sorted(o)
        legal=g.BOARD-x-o;assert len(legal)==111 and isinstance(node["book"],dict)
        assert isinstance(node["unknown"],list) and all(type(p) is int for p in node["unknown"])
        assert node["unknown"]==sorted(set(node["unknown"]))
        assert {str(p) for p in legal}==set(node["book"])|{str(p) for p in node["unknown"]}
        assert not set(node["book"])&{str(p) for p in node["unknown"]}
        (partial if node["unknown"] else complete).append(i)
        for xp in sorted(legal):
            xx=x|{xp};key=g.group_key(xx,o);all_boards.add(key)
            assert g.classify(xx,o)==("quiet",frozenset())
            if str(xp) in node["book"]:
                value=node["book"][str(xp)]
                assert isinstance(value,list) and len(value)==2
                q8,child=value
                assert type(q8) is int and q8 in g.safe_replies(xx,o)
                assert flat(child),"This fixed seed has no finite H8 children"
                known.append((i,xp,q8,child))
            else:
                rec=groups.setdefault(key,{"key":key,"x8":sorted(xx),"before_o7":sorted(o),"bindings":[]})
                rec["bindings"].append([i,xp])
    for rec in groups.values():
        rec["bindings"].sort()
        xx,oo=g.cells(rec["x8"]),g.cells(rec["before_o7"])
        rec["tactics"]={"xwin":g.won(xx),"forced_replies":sorted(g.holes(xx,oo)),
                       "quiet_fork_moves":sorted({next(iter(a&b)) for a,b in g.tail_pairs(xx,oo)})}
    assessment=load(safe(spec["assessment"]))
    assert assessment["format"]=="MAIN60-FANOUT-H8-REPAIR-GEOMETRY-V1"
    assert assessment["targets"]==sorted(groups.values(),key=lambda v:v["bindings"][0])
    assert assessment["complete_seed_parents"]==complete
    assert assessment["partial_seed_parents"]==partial==list(REPAIR_PARENTS)
    assert len(complete)==122 and len(known)==14202 and len(all_boards)==13529
    assert len(groups)==4 and sum(len(v["bindings"]) for v in groups.values())==6
    assert sum(i in REPAIR_PARENTS for i,xp,q,c in known)==660
    assert all(not v["tactics"]["xwin"] and not v["tactics"]["quiet_fork_moves"]
               and not v["tactics"]["forced_replies"] for v in groups.values())
    literal=[{"group_key":v["key"],"x8":v["x8"],"before_o7":v["before_o7"],"bindings":v["bindings"]}
             for key,v in sorted(groups.items())]
    assert literal==source_map["actual_missing_groups"]==structural["remaining_H8_groups"]
    assert missing["format"]=="MAIN60-FORCING-FANOUT-UNKNOWN-V1"
    assert missing["unresolved_H8_bindings"]==6 and missing["unknown_H9_groups"]==[]
    assert missing["unresolved_H8_groups"]==sorted(groups)
    assert report["format"]=="MAIN60-FORCING-FANOUT-MATERIALIZER-REPORT-V1"
    assert report["complete_indices"]==complete and report["complete_H8_bindings"]==14202
    assert report["unresolved_H8_bindings"]==6 and report["distinct_unresolved_H8"]==4
    assert report["runtime_restored"] is True and report["budget_stopped"] is False
    assert report["error"] is None and report["native_game_queries"]==0
    assert receipt["format"]=="MAIN60-FORCING-FANOUT-COLD-SUBSET-V1"
    assert receipt["complete_exact_subset"] is True and receipt["complete_indices"]==complete
    assert receipt["unknown_indices"]==partial and receipt["root_count"]==122
    assert receipt["actual_callbacks"]==receipt["actual_terminal_occurrences"]==13542
    assert receipt["max_reply_remaining"]==1 and receipt["whole_main60_complete"] is False
    cpath=spec["original_output"]+"/materialized/candidate.json"
    assert receipt["proof_inputs"][cpath]==meta(safe(spec["seed_files"]["candidate"]))
    # Historical receipts bind provenance only. The new cold gate independently
    # rechecks all 111 actual children of each newly completed repair parent.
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
    alias={}
    for i,entry in seed["entries"].items():
        old=entry["node"];new=current["entries"][i]["node"]
        for xp in old["unknown"]:
            key=g.group_key(g.cells(old["x"])|{xp},g.cells(old["o"]))
            value=new["book"].get(str(xp))
            if key in alias:assert alias[key]==value,("Partial or unequal alias installation",key)
            else:alias[key]=value
            if value is not None:
                q,child=value
                assert q in g.safe_replies(g.cells(old["x"])|{xp},g.cells(old["o"]))
    assert current["complete_candidate"]==all(not e["node"]["unknown"] for e in current["entries"].values())

def runtime(spec,*,native=True):
    sys.dont_write_bytecode=True
    sys.path[:0]=[str(CASE),str(CASE/"strategy_extensions")]
    from last4_early104_guards import runtime as r
    assert set(map(frozenset,r.proof.v.LINES))==set(g.LINES)
    engine=None
    if native:
        path=HERE/"engine/engine.py"
        ms=importlib.util.spec_from_file_location("main60_fanout_h8_repair001_native_engine",path)
        engine=importlib.util.module_from_spec(ms)
        sys.modules[ms.name]=engine;ms.loader.exec_module(engine)
        assert engine.v is r.proof.v and engine.CASE==CASE
    loaded_bound(inputs(spec))
    return r,engine

def actual_child(v,child,x,o,stats,*,budget=1,visit=None):
    x,o=g.cells(x),g.cells(o)
    assert len(x)==len(o) and not x&o and not g.won(x)
    if flat(child):
        v.check_cert(set(x),set(o),child)
        stats["actual_terminal_checks"]+=1
        if visit is not None:visit(x,o,child)
        return 0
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
