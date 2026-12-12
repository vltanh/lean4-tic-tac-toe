"""Independent cold replay of the exact ten fixed main60 fork policies."""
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
ROOTS=(6914,6919,2235843,3381507,3454257,3454280,4398027,4399315,4760930,5542303)
MISSING=((2235843,11),(2235843,16),(2235843,27),(3381507,124),(3454257,124))
SEED=ROOT/"exploration/recovered_second_frontier001/adversarial/main60_tactical_repair002/runs/actions-48988879397-1/candidate.json"
SEED_PIN={"bytes":67280,"sha256":"4d8f703d1e2046c02d8d0eb8d5f68abf07ff10637b9a17ebb36c2ccd0d5fed81"}

def encoded(value):
    return (json.dumps(value,sort_keys=True,separators=(",",":"),allow_nan=False)+"\n").encode()

def read(path):
    path=Path(path)
    assert path.resolve()==path and path.is_file() and not path.is_symlink() and path.stat().st_size<=2<<20
    def unique(pairs):
        value=dict(pairs);assert len(value)==len(pairs);return value
    def bad(value):
        raise ValueError(value)
    return json.loads(path.read_bytes(),object_pairs_hook=unique,parse_constant=bad)

def meta(path):
    path=Path(path);assert path.is_file() and not path.is_symlink()
    h=hashlib.sha256();size=0
    with path.open("rb") as stream:
        for raw in iter(lambda:stream.read(1<<20),b""):
            size+=len(raw);h.update(raw)
    return {"bytes":size,"sha256":h.hexdigest()}

def recheck(pins):
    for name,pin in pins.items():
        path=ROOT/name;assert path.resolve()==path and meta(path)==pin,name

def exact(path,value):
    raw=encoded(value)
    with path.open("xb") as stream:
        assert stream.write(raw)==len(raw);stream.flush();os.fsync(stream.fileno())

def flat(cert):
    return (isinstance(cert,list) and len(cert)==2 and type(cert[0]) is int and cert[0] in range(3)
            and isinstance(cert[1],list) and len(cert[1])==5
            and all(type(m) is int and 0<=m<1<<25 for m in cert[1]))

def main():
    parser=argparse.ArgumentParser()
    parser.add_argument("--output",type=Path,required=True)
    parser.add_argument("--seconds",type=int,default=900)
    args=parser.parse_args();assert 0<args.seconds<=900
    out=args.output.resolve()
    assert out==args.output.absolute() and out.is_relative_to(HERE/"runs") and out!=HERE/"runs"
    assert out.is_dir() and not (out/"verified.json").exists()
    lock=(out/"writer.lock").open("a");fcntl.flock(lock,fcntl.LOCK_EX|fcntl.LOCK_NB)
    try:
        deps=read(HERE/"dependencies.json")
        assert deps["format"]=="MAIN60-FORK10-PUBLIC-DEPENDENCIES-V1"
        assert len(deps["files"])==17 and all(n.startswith("ordinary-5x5x5/") for n in deps["files"])
        pins={n:{k:p[k] for k in ("bytes","sha256")} for n,p in deps["files"].items()}
        for path in (Path(__file__).resolve(),HERE/"geometry.py",HERE/"dependencies.json",out/"candidate.json"):
            pins[str(path.relative_to(ROOT))]=meta(path)
        pins[str(SEED.relative_to(ROOT))]=SEED_PIN
        assert len(pins)==22
        recheck(pins)
        candidate=read(out/"candidate.json");seed=read(SEED)
        required_keys={"format","candidate_only","complete_source","complete_candidate",
                       "base_x","before_o6","target_indices","direct","entries"}
        assert set(candidate)==set(seed)==required_keys
        for value in (candidate,seed):
            assert value["format"]=="MAIN60-FORK-FINITE-CANDIDATES-V1"
            assert value["candidate_only"] is True and value["complete_source"] is False
            assert value["direct"]=={} and value["target_indices"]==list(ROOTS)
            assert value["base_x"]==sorted(g.BASE) and g.cells(value["base_x"])==g.BASE
            assert value["before_o6"]==sorted(g.BEFORE) and g.cells(value["before_o6"])==g.BEFORE
            assert set(value["entries"])==set(map(str,ROOTS))
        assert candidate["complete_candidate"] is True and seed["complete_candidate"] is False
        domain={t["index"]:t for t in g.fork_tasks()}
        assert set(ROOTS)<=set(domain)
        prior_missing=[];prior_known=0;roots={};nested=[]
        for i in ROOTS:
            t=domain[i];x=g.cells(t["x7"]);q=t["reply"];o=g.BEFORE|{q}
            assert len(x)==len(o)==7 and not x&o and not g.won(x)
            assert not g.holes(x,g.BEFORE) and q in g.safe_replies(x,g.BEFORE)
            entry=candidate["entries"][str(i)];old=seed["entries"][str(i)]
            assert set(entry)==set(old)=={"reply","node"} and type(entry["reply"]) is int
            assert entry["reply"]==old["reply"]==q
            node=entry["node"];before=old["node"]
            assert isinstance(node,dict) and set(node)==set(before)=={"x","o","book","unknown"}
            assert node["x"]==before["x"]==sorted(x) and node["o"]==before["o"]==sorted(o)
            assert g.cells(node["x"])==x and g.cells(node["o"])==o
            assert node["unknown"]==[] and isinstance(node["book"],dict)
            legal=g.BOARD-x-o;assert len(legal)==111
            assert set(node["book"])=={str(p) for p in legal}
            assert before["unknown"]==sorted(set(before["unknown"]))
            assert set(before["book"])=={str(p) for p in legal-set(before["unknown"])}
            for xp in before["unknown"]:
                assert type(xp) is int and xp in legal
                prior_missing.append((i,xp))
            for key,value in before["book"].items():
                assert node["book"][key]==value
                assert isinstance(value,list) and len(value)==2 and flat(value[1])
                prior_known+=1
            for key,value in node["book"].items():
                assert isinstance(value,list) and len(value)==2
                if isinstance(value[1],dict):
                    assert (i,int(key)) in MISSING
                    nested.append((i,int(key)))
            roots[i]=(x,o,node)
        assert tuple(sorted(prior_missing))==MISSING and prior_known==1105
        sys.dont_write_bytecode=True
        sys.path[:0]=[str(CASE),str(CASE/"strategy_extensions")]
        from last4_early104_guards import runtime
        v=runtime.proof.v;response=runtime.proof.response
        assert set(map(frozenset,v.LINES))==set(g.LINES)
        saved=runtime.state();started=time.monotonic()
        prior_alarm=signal.getsignal(signal.SIGALRM)
        assert signal.getitimer(signal.ITIMER_REAL)==(0.0,0.0)
        terminals=callbacks=forced=0;signature=hashlib.sha256()
        def walk(x,o,node,limit,path):
            nonlocal terminals,callbacks,forced
            assert len(x)==len(o) and not x&o and not g.won(x)
            if flat(node):
                v.check_cert(set(x),set(o),node)
                signature.update(encoded([path,sorted(x),sorted(o),node]))
                terminals+=1
                if terminals%64==0:runtime.collect_and_check()
                return 0
            assert limit>0 and isinstance(node,dict) and set(node)=={"x","o","book","unknown"}
            assert g.cells(node["x"])==x and node["x"]==sorted(x)
            assert g.cells(node["o"])==o and node["o"]==sorted(o) and node["unknown"]==[]
            assert isinstance(node["book"],dict)
            free=g.BOARD-x-o
            assert len(free)==125-2*len(o) and set(node["book"])=={str(p) for p in free}
            depth=0
            for xp in sorted(free):
                value=node["book"][str(xp)]
                assert isinstance(value,list) and len(value)==2
                q,child=value;xx=x|{xp}
                assert not g.won(xx)
                assert type(q) is int and q in g.safe_replies(xx,o) and q in g.BOARD-xx-o
                forced+=bool(g.holes(xx,o));callbacks+=1
                depth=max(depth,walk(xx,o|{q},child,limit-1,path+[xp,q]))
            return 1+depth
        def play(index,first=None,reverse=False):
            x,o,node=roots[index];calls=checks=seen_O_wins=0
            while True:
                free=sorted(g.BOARD-x-o,reverse=reverse);assert free
                xp=first if calls==0 and first is not None else free[0]
                assert xp in free;xx=x|{xp};assert not g.won(xx)
                if isinstance(node,dict):
                    assert node["x"]==sorted(x) and node["o"]==sorted(o) and node["unknown"]==[]
                    q,child=node["book"][str(xp)]
                else:
                    assert flat(node)
                    q,child=response.defensive_response(set(xx),set(o),xp,node)
                calls+=1
                if q is None:
                    assert child=="DRAW" and xx|o==g.BOARD and len(xx)==63 and len(o)==62
                    return {"index":index,"first_x8":first,"reverse":reverse,"calls":calls,
                            "continued_actual_checks":checks,"terminal":"DRAW",
                            "continued_after_O_win":seen_O_wins}
                assert type(q) is int and q in g.BOARD-xx-o
                x,o,node=xx,o|{q},child
                if flat(node):
                    v.check_cert(set(x),set(o),node);checks+=1
                else:
                    assert isinstance(node,dict) and node["x"]==sorted(x) and node["o"]==sorted(o)
                seen_O_wins+=g.won(o)
        def stop(*_):
            raise TimeoutError("Independent ten-root cold replay budget")
        signal.signal(signal.SIGALRM,stop);signal.setitimer(signal.ITIMER_REAL,args.seconds)
        try:
            with runtime.bounded_runtime():
                depths={i:walk(*roots[i],2,[i]) for i in ROOTS}
                assert all(d in (1,2) for d in depths.values())
                assert terminals==1110+108*len(nested) and callbacks==1110+109*len(nested)
                assert max(depths.values())==(2 if nested else 1)
                chosen=nested[0] if nested else MISSING[0]
                plays=[play(ROOTS[0]),play(chosen[0],chosen[1]),play(ROOTS[-1],reverse=True)]
                performance=runtime.collect_and_check();inside=runtime.state()
                class Probe(Exception):
                    pass
                try:
                    with runtime.bounded_runtime():
                        raise Probe()
                except Probe:
                    pass
                assert runtime.state()==inside
        finally:
            signal.setitimer(signal.ITIMER_REAL,0);signal.signal(signal.SIGALRM,prior_alarm)
            assert runtime.state()==saved
        loaded=[]
        for module in tuple(sys.modules.values()):
            value=getattr(module,"__file__",None)
            if value:
                path=Path(value).resolve()
                if path.is_relative_to(ROOT) and path.suffix==".py":
                    name=str(path.relative_to(ROOT));assert pins.get(name)==meta(path),name
                    loaded.append(name)
        recheck(pins)
        report={"format":"MAIN60-FORK10-COLD-SUBSET-V1","complete_exact_subset":True,
                "base_x":sorted(g.BASE),"before_o6":sorted(g.BEFORE),
                "root_count":10,"root_indices":list(ROOTS),"root_child_bindings":1110,
                "preserved_seed_leaf_bindings":1105,"original_missing_bindings":[list(t) for t in MISSING],
                "nested_H8_nodes":[list(t) for t in nested],
                "actual_terminal_occurrences":terminals,"actual_callbacks":callbacks,
                "max_reply_remaining":max(depths.values()),"root_remaining":{str(k):v for k,v in depths.items()},
                "unknown":[],"fresh_every_actual_terminal":True,"all_legal_children_checked":True,
                "forced_child_replies_checked":forced,"pure_full_board_plays":plays,
                "no_OWIN_shortcut":True,"old_certificate_validity_assumed":False,
                "terminal_signature_sha256":signature.hexdigest(),
                "runtime_restored_after_normal_and_nested_exception":True,
                "loaded_repository_python":sorted(set(loaded)),"proof_inputs":dict(sorted(pins.items())),
                "whole_main60_complete":False,"new_opening_claimed":False,
                "full_main60_source_gate_still_required":True}
        exact(out/"verified.json",report)
        exact(out/"verification_performance.json",{"seconds":time.monotonic()-started,"performance":performance})
        print(encoded(report).decode(),end="",flush=True)
    finally:
        fcntl.flock(lock,fcntl.LOCK_UN);lock.close()

if __name__=="__main__":
    main()
