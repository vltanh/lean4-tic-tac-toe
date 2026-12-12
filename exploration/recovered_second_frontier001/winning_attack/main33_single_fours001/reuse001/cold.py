"""Independent cold replay of exactly88 main33 four books.

The old completed source, candidate reconstruction and imported labels are
not mathematical premises. Every one of the9768 actual H8 leaves is checked.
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

def encoded(v):
    return (json.dumps(v,sort_keys=True,separators=(",",":"),allow_nan=False)+"\n").encode()

def read(path):
    path=Path(path);assert path.is_file() and not path.is_symlink() and path.stat().st_size<=2<<20
    def unique(pairs):
        value=dict(pairs);assert len(value)==len(pairs)
        return value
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

def exact(path,value):
    raw=encoded(value)
    with path.open("xb") as stream:
        assert stream.write(raw)==len(raw);stream.flush();os.fsync(stream.fileno())

def main():
    parser=argparse.ArgumentParser()
    parser.add_argument("--output",type=Path,required=True)
    parser.add_argument("--seconds",type=int,default=900)
    args=parser.parse_args();assert 0<args.seconds<=900
    out=args.output.resolve()
    assert out==args.output.absolute() and out.is_relative_to(HERE/"runs") and out!=HERE/"runs"
    assert out.is_dir() and not (out/"verified.json").exists()
    lock=(out/"writer.lock").open("a")
    fcntl.flock(lock,fcntl.LOCK_EX|fcntl.LOCK_NB)
    try:
        deps=read(HERE/"dependencies.json")
        assert deps["format"]=="MAIN33-FOUR88-PUBLIC-DEPENDENCIES-V1"
        assert len(deps["files"])==17 and all(n.startswith("ordinary-5x5x5/") for n in deps["files"])
        pins={n:{k:p[k] for k in ("bytes","sha256")} for n,p in deps["files"].items()}
        for path in (Path(__file__).resolve(),HERE/"geometry.py",HERE/"dependencies.json",out/"source.json"):
            pins[str(path.relative_to(ROOT))]=meta(path)
        recheck(pins)
        candidate=read(out/"source.json")
        assert set(candidate)=={"format","candidate_only","complete_source","base_x","before_o6",
                                "entries","origins","actual_old_policies_unchanged"}
        assert candidate["format"]=="MAIN33-FOUR88-CANDIDATE-V1"
        assert candidate["candidate_only"] is True and candidate["complete_source"] is False
        assert g.cells(candidate["base_x"])==g.BASE and candidate["base_x"]==sorted(g.BASE)
        assert g.cells(candidate["before_o6"])==g.BEFORE and candidate["before_o6"]==sorted(g.BEFORE)
        targets=g.targets()
        assert candidate["origins"]==[[t["source_fixed_mark"],t["source_index"],t["index"]] for t in targets]
        assert candidate["actual_old_policies_unchanged"] is True
        assert set(candidate["entries"])=={str(t["index"]) for t in targets}
        shaped={}
        for task in targets:
            shaped[task["index"]]=g.shape(candidate["entries"][str(task["index"])],task)
        sys.dont_write_bytecode=True
        sys.path[:0]=[str(CASE),str(CASE/"strategy_extensions")]
        from last4_early104_guards import runtime
        v=runtime.proof.v;response=runtime.proof.response
        assert set(map(frozenset,v.LINES))==set(g.LINES)
        prior=runtime.state();started=time.monotonic()
        alarm=signal.getsignal(signal.SIGALRM)
        assert signal.getitimer(signal.ITIMER_REAL)==(0.0,0.0)
        def timeout(*_):
            raise TimeoutError("Cold subset replay budget")
        terminals=0;forced_children=0;signature=hashlib.sha256()
        def fullplay(index,reverse):
            x,o,node=shaped[index]
            calls=checks=observed_O_wins=0
            while True:
                legal=sorted(g.BOARD-x-o,reverse=reverse);assert legal
                xp=legal[0];xx=x|{xp};assert not g.won(xx)
                if isinstance(node,dict):
                    assert node["x"]==sorted(x) and node["o"]==sorted(o) and node["unknown"]==[]
                    q,child=node["book"][str(xp)]
                else:
                    assert g.flat(node)
                    q,child=response.defensive_response(set(xx),set(o),xp,node)
                calls+=1
                if q is None:
                    assert child=="DRAW" and xx|o==g.BOARD and len(xx)==63 and len(o)==62
                    return {"index":index,"reverse":reverse,"calls":calls,
                            "continued_actual_checks":checks,"terminal":"DRAW",
                            "continued_after_O_win":observed_O_wins}
                assert type(q) is int and q in g.BOARD-xx-o and g.flat(child)
                x,o,node=xx,o|{q},child
                v.check_cert(set(x),set(o),node);checks+=1
                observed_O_wins+=g.won(o)
        signal.signal(signal.SIGALRM,timeout);signal.setitimer(signal.ITIMER_REAL,args.seconds)
        try:
            with runtime.bounded_runtime():
                for number,task in enumerate(targets):
                    x,o,node=shaped[task["index"]]
                    assert g.holes(x,g.BEFORE)=={task["reply"]}
                    for xp in sorted(g.BOARD-x-o):
                        q,cert=node["book"][str(xp)];xx,oo=x|{xp},o|{q}
                        assert len(xx)==len(oo)==8 and not xx&oo and not g.won(xx)
                        hs=g.holes(xx,o);assert len(hs)<=1 and (not hs or hs=={q})
                        forced_children+=bool(hs)
                        v.check_cert(set(xx),set(oo),cert)
                        signature.update(encoded([task["index"],xp,q,cert]))
                        terminals+=1
                        if terminals%128==0:
                            runtime.collect_and_check()
                    if number%8==0:
                        runtime.collect_and_check()
                assert terminals==9768 and forced_children==0
                plays=[fullplay(targets[0]["index"],False),fullplay(targets[-1]["index"],True)]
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
        finally:
            signal.setitimer(signal.ITIMER_REAL,0);signal.signal(signal.SIGALRM,alarm)
            assert runtime.state()==prior
        loaded=[]
        for module in tuple(sys.modules.values()):
            raw=getattr(module,"__file__",None)
            if raw:
                path=Path(raw).resolve()
                if path.is_relative_to(ROOT) and path.suffix==".py":
                    name=str(path.relative_to(ROOT));assert pins.get(name)==meta(path),name
                    loaded.append(name)
        recheck(pins)
        report={"format":"MAIN33-FOUR88-COLD-SUBSET-V1","complete_exact_subset":True,
                "base_x":sorted(g.BASE),"before_o6":sorted(g.BEFORE),
                "root_count":88,"root_indices":[t["index"] for t in targets],
                "origins":candidate["origins"],"root_child_bindings":9768,
                "actual_terminal_occurrences":terminals,"unknown":[],
                "max_reply_remaining":1,"forced_initial_replies_checked":88,
                "forced_child_replies_checked":forced_children,
                "fresh_every_actual_terminal":True,"all_111_children_checked":True,
                "pure_full_board_plays":plays,"no_OWIN_shortcut":True,
                "old_source_receipt_assumed":False,"discovery_selectors_used":False,
                "terminal_signature_sha256":signature.hexdigest(),
                "runtime_restored_after_normal_and_nested_exception":True,
                "loaded_repository_python_inputs_bound":True,
                "loaded_repository_python":sorted(set(loaded)),"proof_inputs":dict(sorted(pins.items())),
                "whole_main33_complete":False,"new_opening_claimed":False,
                "full_main33_source_gate_still_required":True}
        exact(out/"verified.json",report)
        exact(out/"verification_performance.json",{"seconds":time.monotonic()-started,"performance":performance})
        print(encoded(report).decode(),end="",flush=True)
    finally:
        fcntl.flock(lock,fcntl.LOCK_UN);lock.close()

if __name__=="__main__":
    main()
