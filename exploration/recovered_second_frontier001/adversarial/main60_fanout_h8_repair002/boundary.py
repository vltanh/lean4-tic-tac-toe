"""Pinned all-batch residual H8 boards, immutable source projection and fresh admission."""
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
EXPECTED={"parents":96,"complete_parents":0,"known_bindings":10526,"finite_H8_children":0,"unknown_bindings":130,"unknown_boards":74,"quiet_unknown":74,"forced_unknown":0,"repair_parents":96,"selected_old_siblings":10526}
REPAIR_PARENTS=tuple([2459,2817,2903,2908,6478,6480,6484,6527,6915,120220,149698,558692,636223,690182,690263,854893,1089799,1089868,1089874,1128938,1311418,1466933,1503870,1503939,1503945,2556559,2556628,2556634,2764228,2808583,2810347,2845328,2845421,2851218,2853610,2853633,2913935,3009353,3211988,3254568,3255405,3255423,3323329,3323398,3323404,3338449,3338793,3351982,3355573,3364728,3379389,3379733,3380217,3380218,3380220,3380231,3380242,3380849,3380873,3381154,3381178,3381508,3395872,3396727,3454258,3833231,4422644,4422713,4422719,4552099,5773933,5917169,5918573,5918597,6027582,6914709,6914778,6914784,7037057,7057324,7058728,7058752,7153713,7153729,7153735,7153736,7153767,7153782,7153788,7153792,7153793,7153802,7160139,7160144,7160153,7160228])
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
    assert spec["format"]=="MAIN60-ALL-RESIDUAL-H8-AUTHORITY-V1"
    assert spec["candidate_only"] is True and spec["complete_source"] is False
    assert spec["source_run"]==49033182951 and spec["source_attempt"]==1
    assert spec["source_head"]=="65c3b3f51ff6d101e1ced6532d15b6993b129ddb"
    assert spec["observer_run"]==49039922485 and spec["observer_job"]==150843610774
    assert spec["observer_head"]=="b04dbd8a40d8cd0ee7794fdf3e9a97d891ce2ffa"
    assert spec["prefix"]==str(HERE.relative_to(ROOT))
    assert spec["repair_parent_indices"]==list(REPAIR_PARENTS)
    assert spec["base_x"]==sorted(g.BASE) and spec["before_o6"]==sorted(g.BEFORE)
    assert spec["expected"]==EXPECTED and spec["profiles"]==PROFILES and spec["limits"]==LIMITS
    assert spec["new_H9_expansion"] is False and spec["old_receipts_are_not_mathematical_premises"] is True
    for name,pin in spec["files"].items():assert meta(safe(name))==part(pin),name
    for name in spec["absent_initializers"]:
        path=ROOT/name;assert path.resolve()==path and not path.exists(),name
    assert len(spec["public_files"])==17 and len(spec["native_files"])==2
    assert all(n in spec["files"] for n in spec["public_files"]+spec["native_files"])
    assert all(spec[k] in spec["files"] for k in ("source_map","observer_hints","hint_originals"))
    source=load(safe(spec["source_map"]))
    assert source["format"]=="MAIN60-ALL-RESIDUAL-H8-SOURCE-MAP-V1"
    assert source["repair_parent_indices"]==list(REPAIR_PARENTS) and source["expected"]==EXPECTED
    assert source["artifact"]["id"]==16644876436 and source["artifact"]["size_in_bytes"]==110453370
    assert source["artifact"]["digest"]=="sha256:121d5e4489c16a661ee9be98381398b3e78588903aed373d23813189d09aaaf0"
    assert len(source["batches"])==20
    return spec

def inputs(spec,out=None):
    pins={n:part(p) for n,p in spec["files"].items()}
    pins[str((HERE/"authority.json").relative_to(ROOT))]=meta(HERE/"authority.json")
    if out is not None:
        assert out.resolve()==out and out.is_relative_to(HERE/"runs")
        boot=load(out/"bootstrap.json");source=load(safe(spec["source_map"]))
        assert boot["format"]=="MAIN60-ALL-RESIDUAL-H8-BOOTSTRAP-V1"
        assert boot["static_inputs"]==dict(sorted(pins.items()))
        assert boot["artifact"]=={"id":16644876436,"bytes":110453370,
            "sha256":"121d5e4489c16a661ee9be98381398b3e78588903aed373d23813189d09aaaf0"}
        expected={}
        for record in source["batches"]:
            folder="source/batch-"+str(record["batch"]).zfill(2)
            for name,old in (("candidate.json","materialized/candidate.json"),("targets.json","targets.json")):
                expected[folder+"/"+name]=part(record["members"][old])
        assert boot["source_files"]==expected and boot["certificate_validity_adopted"] is False
        assert boot["expected"]==EXPECTED and boot["selected_parent_indices"]==list(REPAIR_PARENTS)
        assert boot["all130_aliases_preserved"] is True and boot["native_queries"]==0
        for name,pin in expected.items():
            path=out/name;assert path.resolve()==path and meta(path)==pin
            pins[str(path.relative_to(ROOT))]=pin
        for name in ("seed.json","targets.json"):
            assert meta(out/name)==boot["projected_files"][name]
            pins[str((out/name).relative_to(ROOT))]=meta(out/name)
        pins[str((out/"bootstrap.json").relative_to(ROOT))]=meta(out/"bootstrap.json")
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

def project(spec,out):
    source=load(safe(spec["source_map"]));hints=load(safe(spec["observer_hints"]))
    assert hints["complete_observation"] is True and hints["hints_only"] is True
    assert hints["distinct_missing_actual_boards"]==74 and hints["missing_aliases"]==130
    assert hints["reported_present_aliases"]==hints["unobserved_batch_aliases"]==0
    assert hints["source_run"]==49033182951 and hints["source_head"]==spec["source_head"]
    domain={t["index"]:t for t in g.four_tasks()};assert len(domain)==5223
    chosen=source["targets"];assert [t["index"] for t in chosen]==list(REPAIR_PARENTS)
    assert all(domain[t["index"]]==t for t in chosen)
    entries={};batch_by_index={}
    for record in source["batches"]:
        batch=record["batch"];folder=out/("source/batch-"+str(batch).zfill(2))
        for name,old in (("candidate.json","materialized/candidate.json"),("targets.json","targets.json")):
            assert meta(folder/name)==part(record["members"][old])
        catalog=load(folder/"candidate.json");targets=load(folder/"targets.json")
        assert targets["format"]=="MAIN60-FORCING-FANOUT-TARGETS-V1" and targets["batch"]==batch
        assert targets["all_batch_count"]==24
        tasks=targets["targets"];ids=[t["index"] for t in tasks]
        assert ids==sorted(set(ids)) and len(ids)==(19 if batch==23 else 128)
        assert all(domain[t["index"]]==t for t in tasks)
        assert catalog["format"]=="MAIN60-FORCING-FANOUT-CANDIDATES-V1"
        assert catalog["candidate_only"] is True and catalog["complete_source"] is False
        assert catalog["base_x"]==sorted(g.BASE) and catalog["before_o6"]==sorted(g.BEFORE)
        assert catalog["target_indices"]==ids and set(catalog["entries"])==set(map(str,ids))
        selected=record["selected_indices"]
        assert selected==sorted(set(selected)) and set(selected)<=set(ids)
        for i in selected:
            assert i in REPAIR_PARENTS and str(i) not in entries
            entries[str(i)]=catalog["entries"][str(i)];batch_by_index[i]=batch
    assert set(map(int,entries))==set(REPAIR_PARENTS)
    seed={"format":"MAIN60-ALL-RESIDUAL-H8-CANDIDATES-V1","candidate_only":True,
          "complete_source":False,"complete_candidate":False,"base_x":sorted(g.BASE),
          "before_o6":sorted(g.BEFORE),"target_indices":list(REPAIR_PARENTS),
          "source_batch_by_index":{str(i):batch_by_index[i] for i in REPAIR_PARENTS},
          "entries":entries}
    groups={};known=[]
    for task in chosen:
        i=task["index"];x=g.cells(task["x7"]);q=task["reply"];o=g.BEFORE|{q}
        entry=entries[str(i)]
        assert set(entry)=={"reply","node"} and type(entry["reply"]) is int and entry["reply"]==q
        assert g.index_of(x)==i and not g.won(x) and g.holes(x,g.BEFORE)=={q}
        node=entry["node"];assert set(node)=={"x","o","book","unknown"}
        assert node["x"]==sorted(x) and node["o"]==sorted(o)
        legal=g.BOARD-x-o;assert len(legal)==111 and isinstance(node["book"],dict)
        assert isinstance(node["unknown"],list) and node["unknown"]
        assert all(type(p) is int for p in node["unknown"])
        assert node["unknown"]==sorted(set(node["unknown"]))
        assert set(node["book"])|{str(p) for p in node["unknown"]}=={str(p) for p in legal}
        assert not set(node["book"])&{str(p) for p in node["unknown"]}
        for xp in sorted(legal):
            xx=x|{xp};key=g.group_key(xx,o)
            assert g.classify(xx,o)==("quiet",frozenset())
            if str(xp) in node["book"]:
                value=node["book"][str(xp)]
                assert isinstance(value,list) and len(value)==2 and flat(value[1])
                q8,child=value;assert type(q8) is int and q8 in g.safe_replies(xx,o)
                known.append((i,xp,q8,child))
            else:
                rec=groups.setdefault(key,{"key":key,"x8":sorted(xx),"before_o7":sorted(o),
                                          "bindings":[],"aliases":[]})
                rec["bindings"].append([i,xp]);rec["aliases"].append([batch_by_index[i],i,xp])
    assert len(known)==10526 and len(groups)==74 and sum(len(v["bindings"]) for v in groups.values())==130
    for rec in groups.values():
        rec["bindings"].sort();rec["aliases"].sort()
        rec["tactics"]={"xwin":False,"forced_replies":[],"quiet_fork_moves":[]}
    expected={v["group_key"]:v for v in hints["boards"]}
    assert set(expected)==set(groups)
    for key,rec in groups.items():
        h=expected[key]
        assert rec["x8"]==h["x8"] and rec["before_o7"]==h["before_o7"]
        assert rec["aliases"]==h["missing_aliases"] and h["reported_present_aliases"]==h["unobserved_batch_aliases"]==[]
    return seed,dict(sorted(groups.items())),known

def targets(spec,seed,groups):
    return {"format":"MAIN60-ALL-RESIDUAL-H8-TARGETS-V1","candidate_only":True,"complete_source":False,
            "parents":list(REPAIR_PARENTS),"source_map":meta(safe(spec["source_map"])),
            "targets":list(groups.values())}

def seed(spec,out):
    result=project(spec,out);catalog,groups,known=result
    assert (out/"seed.json").read_bytes()==encoded(catalog)
    assert (out/"targets.json").read_bytes()==encoded(targets(spec,catalog,groups))
    return result

def hint_rows(spec,groups):
    raw=safe(spec["hint_originals"]).read_bytes()
    assert raw.endswith(b"\n")
    rows=[];previous="0"*64
    for number,line in enumerate(raw.splitlines(keepends=True)):
        item=read(line);assert encoded(item)==line
        assert item["format"]=="MAIN60-FANOUT-H8-REPAIR-POSITIVE-V1"
        assert item["sequence"]==number and item["previous_sha256"]==previous
        previous=hashlib.sha256(line).hexdigest()
        key=item["key"];assert key in groups and item["public_checked"] is True
        group=groups[key]
        assert item["x8"]==group["x8"] and item["before_o7"]==group["before_o7"]
        assert type(item["reply"]) is int and item["reply"] in g.safe_replies(group["x8"],group["before_o7"])
        assert flat(item["certificate"])
        rows.append({"key":key,"reply":item["reply"],"certificate":item["certificate"],
                     "number":number,"source_sha256":hashlib.sha256(raw).hexdigest()})
    assert len(rows)==4 and len({v["key"] for v in rows})==4
    assert sum(len(groups[v["key"]]["bindings"]) for v in rows)==8
    return rows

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
        ms=importlib.util.spec_from_file_location("main60_all_residual_h8_repair002_native_engine",path)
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
