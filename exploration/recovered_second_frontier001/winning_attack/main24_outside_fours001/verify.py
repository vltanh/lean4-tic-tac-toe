"""Independent public-checker-only replay of completed main24 four books.

This proves only the listed completed subset. No candidate native selector or
historical local game is a mathematical premise; partial roots stay UNKNOWN.
"""
if not __debug__:
    raise RuntimeError("Assertions required")
import argparse
import hashlib
import json
import os
from pathlib import Path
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

def main():
    p=argparse.ArgumentParser()
    p.add_argument("--authority-sha256",required=True)
    p.add_argument("--output",type=Path,required=True)
    a=p.parse_args();out=a.output.resolve()
    assert out.is_relative_to(HERE/"runs") and out!=HERE/"runs"
    authority=HERE/"authority.json"
    assert meta(authority)["sha256"]==a.authority_sha256
    spec=read(authority)
    assert spec["format"]=="MAIN24-OUTSIDE-FOUR-AUTHORITY-V1"
    assert spec["candidate_only"] is True and spec["complete_source"] is False
    assert spec["base_x"]==sorted(g.BASE) and spec["before_o6"]==sorted(g.BEFORE)
    # All executable bytes are authenticated before importing the public checker.
    code_pins={n:{k:pin[k] for k in ("bytes","sha256")} for n,pin in spec["files"].items()
               if n.endswith(".py") or n.startswith("ordinary-5x5x5/")}
    recheck(code_pins)
    for name in spec["absent_initializers"]:
        assert not (ROOT/name).exists()
    pins={str(authority.relative_to(ROOT)):meta(authority),**code_pins}
    manifest=read(out/"preparation_manifest.json")
    assert manifest["format"]=="MAIN24-FOUR-PREPARATION-V1"
    assert manifest["candidate_only"] is True and manifest["complete_source"] is False
    for name,pin in manifest["files"].items():
        assert "/" not in name and meta(out/name)==pin
        pins[str((out/name).relative_to(ROOT))]=pin
    pins[str((out/"preparation_manifest.json").relative_to(ROOT))]=meta(out/"preparation_manifest.json")
    targets=read(out/"targets.json");zeros=read(out/"all_zero_fours.json")
    assert targets["format"]=="MAIN24-FOUR-TARGETS-V1" and targets["batch_count"]==23
    assert zeros["format"]=="MAIN24-FOUR-CANDIDATE-ZEROS-V1"
    required={t["index"]:t for t in g.four_tasks()}
    assert len(zeros["targets"])==2867
    assert len({t["index"] for t in zeros["targets"]})==2867
    assert all(required[t["index"]]==t for t in zeros["targets"])
    assert zeros["targets"]==sorted(zeros["targets"],key=lambda t:t["index"])
    old64=set(spec["completed64_indices"])
    eligible=[t for t in zeros["targets"] if t["index"] not in old64]
    batch=targets["batch"];assert type(batch) is int and 0<=batch<23
    assert targets["targets"]==eligible[batch::23] and 0<len(targets["targets"])<=128
    assert targets["geometry"]==g.selected_geometry(targets["targets"])
    selected={t["index"]:t for t in targets["targets"]}
    path=out/"materialized/candidate.json";catalog=read(path)
    pins[str(path.relative_to(ROOT))]=meta(path)
    assert catalog["format"]=="MAIN24-FOUR-FINITE-CANDIDATES-V1"
    assert catalog["candidate_only"] is True and catalog["complete_source"] is False
    assert catalog["base_x"]==sorted(g.BASE) and catalog["before_o6"]==sorted(g.BEFORE)
    assert catalog["target_indices"]==sorted(selected)
    assert set(catalog["entries"])=={str(i) for i in selected}
    complete=[];unknown=[]
    for i,t in sorted(selected.items()):
        entry=catalog["entries"][str(i)];assert set(entry)=={"reply","node"}
        x=g.cells(t["x7"]);q=entry["reply"];node=entry["node"]
        assert type(q) is int and q==t["reply"] and g.holes(x,g.BEFORE)=={q}
        assert q in g.BOARD-x-g.BEFORE
        assert isinstance(node,dict) and set(node)=={"x","o","book","unknown"}
        assert node["x"]==sorted(x) and node["o"]==sorted(g.BEFORE|{q})
        legal=g.BOARD-x-g.BEFORE-{q}
        assert isinstance(node["book"],dict) and isinstance(node["unknown"],list)
        assert node["unknown"]==sorted(set(node["unknown"]))
        assert all(type(p) is int and p in legal for p in node["unknown"])
        assert set(node["book"])|{str(p) for p in node["unknown"]}=={str(p) for p in legal}
        assert not set(node["book"])&{str(p) for p in node["unknown"]}
        (unknown if node["unknown"] else complete).append(i)
    assert complete,"No complete root is available for a positive subset receipt"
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
    with runtime.bounded_runtime():
        for number,index in enumerate(complete):
            node=catalog["entries"][str(index)]["node"]
            depths[str(index)]=replay(node,g.cells(node["x"]),g.cells(node["o"]))
            if number%16==0:
                runtime.collect_and_check()
        fixtures=[fullplay(complete[0],False),fullplay(complete[-1],True)]
        performance=runtime.collect_and_check()
        inside=runtime.state()
        class Probe(Exception):
            pass
        try:
            with runtime.bounded_runtime():
                raise Probe()
        except Probe:
            pass
        assert runtime.state()==inside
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
    receipt={"format":"MAIN24-FOUR-COLD-SUBSET-V1","complete_exact_subset":True,
             "selected_parent_count":len(selected),"complete_indices":complete,"unknown_indices":unknown,
             "base_x":sorted(g.BASE),"before_o6":sorted(g.BEFORE),"root_count":len(complete),
             "root_child_bindings":111*len(complete),"remaining_by_root":depths,
             "max_reply_remaining":max(depths.values()),"forced_initial_replies_checked":len(complete),
             "fresh_every_actual_terminal":True,"all_legal_X_children_checked":True,
             "no_virtual_OWIN_shortcut":True,"pure_continuation_fixtures":fixtures,
             "terminal_signature_sha256":sig.hexdigest(),**stats,
             "runtime_restored_after_normal_and_nested_exception":True,
             "loaded_repository_python_inputs_bound":True,"loaded_repository_python":sorted(set(loaded)),
             "proof_inputs":dict(sorted(pins.items())),"full_main24_gate_still_required":True,
             "whole_main24_complete":False,"new_opening_claimed":False}
    write_after_complete(out/"materialized/verified.json",receipt)
    observation=out/"materialized/verification_performance.json"
    temporary=observation.with_name(observation.name+".next")
    with temporary.open("wb") as stream:
        raw=encoded({"seconds":time.monotonic()-started,"performance":performance})
        assert stream.write(raw)==len(raw);stream.flush();os.fsync(stream.fileno())
    os.replace(temporary,observation)
    print(encoded(receipt).decode(),end="",flush=True)

if __name__=="__main__":
    main()
