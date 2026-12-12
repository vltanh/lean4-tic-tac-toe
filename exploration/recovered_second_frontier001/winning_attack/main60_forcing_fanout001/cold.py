"""Independent public-checker-only cold replay of complete main60 fanout roots.

Partial nodes remain UNKNOWN. No selector, candidate label, old local game or
legacy subset receipt supplies mathematical validity to a new terminal.
"""
if not __debug__:
    raise RuntimeError("Assertions required")
import argparse
import fcntl
import hashlib
import json
import os
from pathlib import Path
import signal
import sys
import time
import geometry as g

HERE=Path(__file__).resolve().parent
ROOT=next(p for p in HERE.parents if (p/"ordinary-5x5x5/FiveCube/Board.lean").is_file())
CASE=ROOT/"ordinary-5x5x5"

def encoded(value):
    return (json.dumps(value,sort_keys=True,separators=(",",":"),allow_nan=False)+"\n").encode()

def read(path,limit=32<<20):
    path=Path(path);assert path.is_file() and not path.is_symlink() and path.stat().st_size<=limit
    def unique(pairs):
        out=dict(pairs);assert len(out)==len(pairs),"Duplicate key"
        return out
    def bad(value):
        raise ValueError(value)
    return json.loads(path.read_bytes(),object_pairs_hook=unique,parse_constant=bad)

def meta(path):
    path=Path(path);assert path.is_file() and not path.is_symlink()
    h=hashlib.sha256();size=0
    with path.open("rb") as stream:
        for raw in iter(lambda:stream.read(1<<20),b""):
            h.update(raw);size+=len(raw)
    return {"bytes":size,"sha256":h.hexdigest()}

def recheck(pins):
    for name,pin in pins.items():
        path=ROOT/name
        assert path.resolve()==path and meta(path)==pin,name

def write_after_complete(path,value):
    raw=encoded(value);temp=path.with_name(path.name+".next")
    if path.exists():
        assert path.read_bytes()==raw,"Changed completed subset receipt"
        return
    with temp.open("xb") as stream:
        assert stream.write(raw)==len(raw);stream.flush();os.fsync(stream.fileno())
    os.replace(temp,path)

def flat(raw):
    return (isinstance(raw,list) and len(raw)==2 and type(raw[0]) is int and raw[0] in range(3)
            and isinstance(raw[1],list) and len(raw[1])==5
            and all(type(h) is int and 0<=h<1<<25 for h in raw[1]))


def partial_ready(node,x,o,budget=2):
    assert len(x)==len(o) and not x&o and not g.won(x)
    if flat(node):
        return True
    assert budget>0 and isinstance(node,dict) and set(node)=={"x","o","book","unknown"}
    assert node["x"]==sorted(x) and node["o"]==sorted(o)
    assert g.cells(node["x"])==x and g.cells(node["o"])==o
    assert isinstance(node["book"],dict) and isinstance(node["unknown"],list)
    legal=g.BOARD-x-o;unknown=node["unknown"]
    assert unknown==sorted(set(unknown)) and all(type(p) is int and p in legal for p in unknown)
    assert set(node["book"])|{str(p) for p in unknown}=={str(p) for p in legal}
    assert not set(node["book"])&{str(p) for p in unknown}
    ready=not unknown
    for key,value in node["book"].items():
        assert str(int(key))==key and int(key) in legal
        assert isinstance(value,list) and len(value)==2
        xp=int(key);q,child=value
        assert type(q) is int and q in g.BOARD-x-o-{xp}
        xx,oo=x|{xp},o|{q};assert not g.won(xx)
        hs=g.holes(xx,o);assert len(hs)<=1 and (not hs or hs=={q})
        child_ready=partial_ready(child,xx,oo,budget-1)
        ready=ready and child_ready
    return ready

def run(spec,out,seconds):
    assert 0<seconds<=1800
    authority=HERE/"authority.json"
    assert spec["format"]=="MAIN60-FORCING-SEED-FANOUT-AUTHORITY-V1" and spec["bound"] is True
    assert spec["candidate_only"] is True and spec["complete_source"] is False
    assert spec["base_x"]==sorted(g.BASE) and spec["before_o6"]==sorted(g.BEFORE)
    code_pins={n:{k:pin[k] for k in ("bytes","sha256")} for n,pin in spec["files"].items()
               if n.endswith(".py") or n.startswith("ordinary-5x5x5/")}
    recheck(code_pins)
    for name in spec["absent_initializers"]:
        assert not (ROOT/name).exists()
    pins={str(authority.relative_to(ROOT)):meta(authority),**code_pins}
    manifest=read(out/"preparation_manifest.json")
    assert manifest["format"]=="MAIN60-FORCING-FANOUT-PREPARATION-V1"
    assert manifest["candidate_only"] is True and manifest["complete_source"] is False
    for name,pin in manifest["files"].items():
        assert "/" not in name and meta(out/name)==pin
        pins[str((out/name).relative_to(ROOT))]=pin
    pins[str((out/"preparation_manifest.json").relative_to(ROOT))]=meta(out/"preparation_manifest.json")
    targets=read(out/"targets.json");zeros=read(out/"all_zero_fours.json")
    assert targets["format"]=="MAIN60-FORCING-FANOUT-TARGETS-V1"
    assert zeros["format"]=="MAIN60-FORCING-FANOUT-ZEROS-V1"
    legacy=read(ROOT/spec["legacy45"]["receipt"])
    assert meta(ROOT/spec["legacy45"]["receipt"])=={k:spec["files"][spec["legacy45"]["receipt"]][k] for k in ("bytes","sha256")}
    assert legacy["complete_exact_subset"] is True and legacy["root_count"]==45
    assert len(legacy["proof_inputs"])==21
    recheck(legacy["proof_inputs"])
    for name,pin in legacy["proof_inputs"].items():
        if name in pins:assert pins[name]==pin
        pins[name]=pin
    pins[spec["legacy45"]["receipt"]]=meta(ROOT/spec["legacy45"]["receipt"])
    known=set(legacy["root_indices"])
    pilot_path=ROOT/spec["pilot128"]["receipt"]
    pilot=read(pilot_path);pilot_targets=read(ROOT/spec["pilot128"]["targets"])
    plan=read(ROOT/spec["selection"]["plan"])
    current=read(ROOT/spec["pool"]["remaining"])
    for name in (spec["pilot128"]["receipt"],spec["pilot128"]["targets"],
                 spec["selection"]["plan"],spec["pool"]["remaining"]):
        assert meta(ROOT/name)=={k:spec["files"][name][k] for k in ("bytes","sha256")}
        pins[name]=meta(ROOT/name)
    assert pilot["format"]=="MAIN60-FORCING-PILOT-COLD-SUBSET-V1"
    assert pilot["complete_exact_subset"] is True and pilot["root_count"]==128
    assert pilot["unknown_indices"]==[] and pilot["max_reply_remaining"]==2
    assert pilot["whole_main60_complete"] is False and pilot["new_opening_claimed"] is False
    assert pilot_targets["format"]=="MAIN60-FORCING-PILOT-TARGETS-V1"
    known128=set(pilot["complete_indices"])
    assert len(known128)==128 and pilot["complete_indices"]==[t["index"] for t in pilot_targets["targets"]]
    assert all(g.four_map().get(t["index"])==t for t in pilot_targets["targets"])
    assert pilot["proof_inputs"][spec["pilot128"]["targets"]]==meta(ROOT/spec["pilot128"]["targets"])
    assert current["candidate_only"] is True and current["complete_source"] is False
    assert zeros["targets"]==[g.four_map()[i] for i in current["indices"] if i in g.four_map()]
    selected_list,priority=g.selected_plan(zeros["targets"],known,known128,spec["_batch"],plan)
    assert targets["batch"]==zeros["batch"]==spec["_batch"]
    assert targets["known128_zero_intersection"]==zeros["known128_zero_intersection"]==sorted(known128&{t["index"] for t in zeros["targets"]})
    assert targets["targets"]==selected_list and targets["priority_order"]==priority
    assert targets["maximum_parents"]==128 and 0<len(selected_list)<=128
    structure=g.structure(selected_list)
    assert targets["geometry"]==structure["summary"]
    assert structure["posts"]=={} and structure["h9"]=={} and structure["summary"]["forced_H8_bindings"]==0
    selected={t["index"]:t for t in selected_list}
    path=out/"materialized/candidate.json";catalog=read(path)
    pins[str(path.relative_to(ROOT))]=meta(path)
    report_path=out/"materialized/report.json";report=read(report_path)
    pins[str(report_path.relative_to(ROOT))]=meta(report_path)
    journal=out/"materialized/positive.jsonl"
    assert report["journal"]==meta(journal) and report["journal_replay_complete"] is True
    pins[str(journal.relative_to(ROOT))]=meta(journal)
    assert report["native_game_queries"]==0 and report["error"] is None
    assert catalog["format"]=="MAIN60-FORCING-FANOUT-CANDIDATES-V1"
    assert catalog["candidate_only"] is True and catalog["complete_source"] is False
    assert catalog["base_x"]==sorted(g.BASE) and catalog["before_o6"]==sorted(g.BEFORE)
    assert catalog["target_indices"]==sorted(selected) and set(catalog["entries"])=={str(i) for i in selected}
    complete=[];unknown=[]
    for index,t in sorted(selected.items()):
        entry=catalog["entries"][str(index)]
        assert isinstance(entry,dict) and set(entry)=={"reply","node"}
        x=g.cells(t["x7"]);q=entry["reply"]
        assert type(q) is int and q==t["reply"] and q in g.BOARD-x-g.BEFORE
        assert g.holes(x,g.BEFORE)=={q}
        ready=partial_ready(entry["node"],x,g.BEFORE|{q})
        (complete if ready else unknown).append(index)
    assert complete,"No complete root is available for a positive subset receipt"
    assert report["complete_indices"]==complete and report["complete_roots"]==len(complete)
    assert catalog["complete_candidate"]==(not unknown)
    sys.dont_write_bytecode=True
    sys.path[:0]=[str(CASE),str(CASE/"strategy_extensions")]
    from last4_early104_guards import runtime
    v=runtime.proof.v;response=runtime.proof.response
    assert set(map(frozenset,v.LINES))==set(g.LINES)
    stats={"finite_nodes":0,"actual_callbacks":0,"actual_terminal_occurrences":0,"forced_child_replies":0}
    sig=hashlib.sha256()
    def replay(node,x,o,budget=2):
        assert len(x)==len(o) and not x&o and not g.won(x)
        if flat(node):
            v.check_cert(set(x),set(o),node)
            stats["actual_terminal_occurrences"]+=1
            if stats["actual_terminal_occurrences"]%64==0:runtime.collect_and_check()
            sig.update(encoded([sorted(x),sorted(o),node]))
            return 0
        assert budget>0 and isinstance(node,dict) and set(node)=={"x","o","book","unknown"}
        assert node["x"]==sorted(x) and node["o"]==sorted(o) and node["unknown"]==[]
        assert len(x)<62
        legal=g.BOARD-x-o
        assert set(node["book"])=={str(p) for p in legal}
        stats["finite_nodes"]+=1;remaining=1
        for xp in sorted(legal):
            value=node["book"][str(xp)]
            assert isinstance(value,list) and len(value)==2
            q,child=value;assert type(q) is int and q in g.BOARD-x-o-{xp}
            xx,oo=x|{xp},o|{q};assert not g.won(xx)
            hs=g.holes(xx,o);assert len(hs)<=1 and (not hs or hs=={q})
            stats["forced_child_replies"]+=bool(hs);stats["actual_callbacks"]+=1
            remaining=max(remaining,1+replay(child,xx,oo,budget-1))
        assert remaining<=budget
        return remaining
    def fullplay(index,reverse):
        entry=catalog["entries"][str(index)]
        x=g.cells(entry["node"]["x"]);o=g.cells(entry["node"]["o"]);node=entry["node"]
        steps=0;continued_checks=0;observed_O_wins=0
        while True:
            legal=sorted(g.BOARD-x-o,reverse=reverse);assert legal
            xp=legal[0];xx=x|{xp};assert not g.won(xx)
            if isinstance(node,dict):
                assert node["unknown"]==[] and node["x"]==sorted(x) and node["o"]==sorted(o)
                q,child=node["book"][str(xp)]
            else:
                assert flat(node)
                q,child=response.defensive_response(xx,o,xp,node)
            steps+=1
            if q is None:
                assert child=="DRAW" and xx|o==g.BOARD and len(xx)==63 and len(o)==62
                return {"index":index,"reverse":reverse,"steps":steps,"result":"DRAW",
                        "continued_checks":continued_checks,"continued_after_O_wins":observed_O_wins}
            assert type(q) is int and q in g.BOARD-xx-o
            x,o,node=xx,o|{q},child
            observed_O_wins+=g.won(o)
            if flat(node):
                v.check_cert(set(x),set(o),node);continued_checks+=1
    saved=runtime.state();started=time.monotonic();depths={}
    alarm=signal.getsignal(signal.SIGALRM)
    assert signal.getitimer(signal.ITIMER_REAL)==(0.0,0.0)
    def timeout(*_):raise TimeoutError("Cold main60 fanout subset deadline")
    signal.signal(signal.SIGALRM,timeout);signal.setitimer(signal.ITIMER_REAL,seconds)
    try:
        with runtime.bounded_runtime():
            for number,index in enumerate(complete):
                node=catalog["entries"][str(index)]["node"]
                depths[str(index)]=replay(node,g.cells(node["x"]),g.cells(node["o"]))
                if number%16==0:runtime.collect_and_check()
            fixture_indices=[complete[0],complete[-1]]
            deep=next((i for i in complete if depths[str(i)]==2),None)
            if deep is not None and deep not in fixture_indices:fixture_indices.append(deep)
            fixtures=[fullplay(index,bool(k%2)) for k,index in enumerate(fixture_indices)]
            performance=runtime.collect_and_check()
            inside=runtime.state()
            class Probe(Exception):pass
            try:
                with runtime.bounded_runtime():raise Probe()
            except Probe:pass
            assert runtime.state()==inside
    finally:
        signal.setitimer(signal.ITIMER_REAL,0);signal.signal(signal.SIGALRM,alarm)
        assert runtime.state()==saved
    loaded=[]
    for module in tuple(sys.modules.values()):
        raw=getattr(module,"__file__",None)
        if raw:
            modpath=Path(raw).resolve()
            if modpath.is_relative_to(ROOT) and modpath.suffix==".py":
                name=str(modpath.relative_to(ROOT))
                assert pins.get(name)==meta(modpath),("Unbound imported Python",name)
                loaded.append(name)
    recheck(pins)
    receipt={"format":"MAIN60-FORCING-FANOUT-COLD-SUBSET-V1","complete_exact_subset":True,
             "selected_parent_count":len(selected),"complete_indices":complete,"unknown_indices":unknown,"batch":spec["_batch"],
             "base_x":sorted(g.BASE),"before_o6":sorted(g.BEFORE),"root_count":len(complete),
             "root_child_bindings":111*len(complete),"remaining_by_root":depths,
             "max_reply_remaining":max(depths.values()),"forced_initial_replies_checked":len(complete),
             "fresh_every_actual_terminal":True,"all_legal_X_children_checked":True,
             "all_required_109_child_H9_nodes_checked":True,"partial_nodes_not_promoted":True,
             "no_virtual_OWIN_shortcut":True,"pure_continuation_fixtures":fixtures,
             "terminal_signature_sha256":sig.hexdigest(),**stats,
             "runtime_restored_after_normal_and_nested_exception":True,
             "loaded_repository_python_inputs_bound":True,"loaded_repository_python":sorted(set(loaded)),
             "proof_inputs":dict(sorted(pins.items())),"full_main60_source_gate_still_required":True,
             "whole_main60_complete":False,"old45_receipt_expanded":False,"new_opening_claimed":False}
    write_after_complete(out/"materialized/verified.json",receipt)
    write_after_complete(out/"materialized/verification_performance.json",
                         {"seconds":time.monotonic()-started,"performance":performance})
    print(encoded({k:receipt[k] for k in ("format","complete_exact_subset","root_count",
        "root_child_bindings","actual_terminal_occurrences","actual_callbacks","max_reply_remaining",
        "whole_main60_complete")}).decode(),end="",flush=True)

def main():
    p=argparse.ArgumentParser()
    p.add_argument("--authority-sha256",required=True)
    p.add_argument("--batch",type=int,required=True)
    p.add_argument("--output",type=Path,required=True)
    p.add_argument("--seconds",type=int,default=1800)
    a=p.parse_args();out=a.output.resolve()
    assert out.is_relative_to(HERE/"runs") and out!=HERE/"runs"
    authority=HERE/"authority.json";assert meta(authority)["sha256"]==a.authority_sha256
    spec=read(authority)
    assert type(a.batch) is int and 0<=a.batch<24
    assert out.name=="batch-"+str(a.batch).zfill(2) and len(out.relative_to(HERE/"runs").parts)==2
    spec["_batch"]=a.batch
    lock=(out/"materialized/writer.lock").open("a")
    fcntl.flock(lock,fcntl.LOCK_EX|fcntl.LOCK_NB)
    try:run(spec,out,a.seconds)
    finally:fcntl.flock(lock,fcntl.LOCK_UN);lock.close()

if __name__=="__main__":
    main()
