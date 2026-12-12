"""Independent literal public-checker replay; no discovery imports or old validity premise."""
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
def read(path):
    path=Path(path);assert path.is_file() and not path.is_symlink() and path.stat().st_size<=2<<20
    def unique(pairs):
        obj=dict(pairs);assert len(obj)==len(pairs);return obj
    def bad(v):raise ValueError(v)
    return json.loads(path.read_bytes(),object_pairs_hook=unique,parse_constant=bad)
def meta(path):
    path=Path(path);assert path.is_file() and not path.is_symlink()
    raw=path.read_bytes();return {"bytes":len(raw),"sha256":hashlib.sha256(raw).hexdigest()}
def recheck(pins):
    for name,pin in pins.items():
        path=ROOT/name;assert path.resolve()==path and meta(path)==pin,name
def save(path,value):
    raw=encoded(value)
    if path.exists():assert path.read_bytes()==raw;return
    temp=path.with_name(path.name+".next")
    with temp.open("xb") as f:assert f.write(raw)==len(raw);f.flush();os.fsync(f.fileno())
    os.replace(temp,path)

def run(spec,out):
    assert spec["format"]=="MAIN60-FOUR-QUIET-AUTHORITY-V1" and spec["targets"]==g.tasks()
    assert spec["candidate_only"] is True and spec["complete_source"] is False
    pins={str((HERE/"authority.json").relative_to(ROOT)):meta(HERE/"authority.json")}
    for name,pin in spec["files"].items():
        if name.startswith("ordinary-5x5x5/") or name in (
                str((HERE/"cold.py").relative_to(ROOT)),str((HERE/"geometry.py").relative_to(ROOT))):
            pins[name]={k:pin[k] for k in ("bytes","sha256")}
    recheck(pins)
    for name in spec["absent_initializers"]:assert not (ROOT/name).exists()
    source=read(out/"candidate.json");report=read(out/"report.json");lease=read(out/"inputs.json")
    assert source["format"]=="MAIN60-FOUR-QUIET-CANDIDATE-V1"
    assert source["candidate_only"] is True and source["complete_source"] is False
    tasks=g.task_map();assert source["target_indices"]==sorted(tasks)
    assert source["base_x"]==sorted(g.BASE) and source["before_o6"]==sorted(g.BEFORE)
    unknown=source["unknown_indices"]
    assert isinstance(unknown,list) and all(type(i) is int and i in tasks for i in unknown)
    assert unknown==sorted(set(unknown))
    assert set(source["entries"])=={str(i) for i in set(tasks)-set(unknown)}
    complete=sorted(set(tasks)-set(unknown));assert complete
    assert source["complete_candidate"]==(not unknown)
    assert report["format"]=="MAIN60-FOUR-QUIET-SEARCH-REPORT-V1"
    assert report["candidate_only"] is True and report["complete_source"] is False
    assert report["complete_indices"]==complete and report["unknown_indices"]==unknown
    assert report["complete_roots"]==len(complete) and report["targets"]==4
    assert report["resume_complete"] is True and report["runtime_restored"] is True and report["error"] is None
    assert lease["format"]=="MAIN60-FOUR-QUIET-LEASE-V1" and lease["targets"]==g.tasks()
    assert lease["candidate_only"] is True and lease["complete_source"] is False
    assert report["lease_sha256"]==meta(out/"inputs.json")["sha256"]
    assert report["positive"]==meta(out/"positive.jsonl") and report["attempts"]==meta(out/"attempts.jsonl")
    for name in ("candidate.json","report.json","inputs.json","positive.jsonl","attempts.jsonl"):
        pins[str((out/name).relative_to(ROOT))]=meta(out/name)
    sys.dont_write_bytecode=True;sys.path[:0]=[str(CASE),str(CASE/"strategy_extensions")]
    from last4_early104_guards import runtime
    v=runtime.proof.v;response=runtime.proof.response
    assert set(map(frozenset,v.LINES))==set(g.LINES)
    digest=hashlib.sha256();stats={"actual_terminal_occurrences":0,"actual_callbacks":0,"finite_nodes":0}
    def replay(policy,x,o,budget=2):
        assert len(x)==len(o) and not x&o and not g.won(x)
        if g.flat(policy):
            v.check_cert(set(x),set(o),policy)
            stats["actual_terminal_occurrences"]+=1
            digest.update(encoded([sorted(x),sorted(o),policy]))
            if stats["actual_terminal_occurrences"]%64==0:runtime.collect_and_check()
            return 0
        assert budget>0 and isinstance(policy,dict) and set(policy)=={"x","o","book","unknown"}
        assert policy["x"]==sorted(x) and policy["o"]==sorted(o) and policy["unknown"]==[]
        assert g.cells(policy["x"])==x and g.cells(policy["o"])==o
        assert set(policy["book"])=={str(p) for p in g.BOARD-x-o}
        assert len(policy["book"])==(111 if len(x)==7 else 109)
        stats["finite_nodes"]+=1;depth=1
        for xp in sorted(g.BOARD-x-o):
            value=policy["book"][str(xp)];assert isinstance(value,list) and len(value)==2
            q,child=value;xx=x|{xp}
            assert type(q) is int and q in g.safe_replies(xx,o)
            stats["actual_callbacks"]+=1
            depth=max(depth,1+replay(child,xx,o|{q},budget-1))
        assert depth<=budget;return depth
    def fullplay(index,reverse):
        task=tasks[index];entry=source["entries"][str(index)]
        x=g.cells(task["x7"]);o=g.BEFORE|{entry["reply"]};policy=entry["policy"]
        steps=checks=owins=0
        while True:
            legal=sorted(g.BOARD-x-o,reverse=reverse);assert legal
            xp=legal[0];xx=x|{xp};assert not g.won(xx)
            if g.flat(policy):
                q,child=response.defensive_response(xx,o,xp,policy)
            else:
                assert policy["x"]==sorted(x) and policy["o"]==sorted(o) and policy["unknown"]==[]
                q,child=policy["book"][str(xp)]
            steps+=1
            if q is None:
                assert child=="DRAW" and xx|o==g.BOARD and len(xx)==63 and len(o)==62
                return {"index":index,"reverse":reverse,"steps":steps,"result":"DRAW",
                        "continued_checks":checks,"continued_after_O_wins":owins}
            assert type(q) is int and q in g.BOARD-xx-o
            x,o,policy=xx,o|{q},child;owins+=g.won(o)
            if g.flat(policy):v.check_cert(set(x),set(o),policy);checks+=1
    old=runtime.state();started=time.monotonic();depths={};fixtures=[]
    alarm=signal.getsignal(signal.SIGALRM);assert signal.getitimer(signal.ITIMER_REAL)==(0.0,0.0)
    def timeout(*_):raise TimeoutError("Literal four-root cold deadline")
    signal.signal(signal.SIGALRM,timeout);signal.setitimer(signal.ITIMER_REAL,600)
    try:
        with runtime.bounded_runtime():
            for n,index in enumerate(complete):
                entry=source["entries"][str(index)];assert isinstance(entry,dict) and set(entry)=={"reply","policy"}
                q=entry["reply"];x=g.cells(tasks[index]["x7"])
                assert type(q) is int and q in g.safe_replies(x,g.BEFORE)
                depths[str(index)]=replay(entry["policy"],x,g.BEFORE|{q})
                fixtures.append(fullplay(index,bool(n%2)))
                runtime.collect_and_check()
            performance=runtime.collect_and_check()
            inside=runtime.state()
            class Probe(Exception):pass
            try:
                with runtime.bounded_runtime():raise Probe()
            except Probe:pass
            assert runtime.state()==inside
    finally:
        signal.setitimer(signal.ITIMER_REAL,0);signal.signal(signal.SIGALRM,alarm)
        assert runtime.state()==old
    loaded=[]
    for module in tuple(sys.modules.values()):
        raw=getattr(module,"__file__",None)
        if raw:
            path=Path(raw).resolve()
            if path.is_relative_to(ROOT) and path.suffix==".py":
                name=str(path.relative_to(ROOT));assert pins.get(name)==meta(path),("Unbound loaded file",name)
                loaded.append(name)
    recheck(pins)
    receipt={"format":"MAIN60-FOUR-QUIET-COLD-SUBSET-V1","complete_exact_subset":True,
             "target_count":4,"root_count":len(complete),"complete_indices":complete,"unknown_indices":unknown,
             "all_four_literal_roots_complete":not unknown,"base_x":sorted(g.BASE),"before_o6":sorted(g.BEFORE),
             "remaining_by_root":depths,"max_reply_remaining":max(depths.values()),**stats,
             "terminal_signature_sha256":digest.hexdigest(),"fresh_every_actual_terminal":True,
             "all_legal_X_children_checked":True,"no_OWIN_shortcut":True,"full_board_DRAW_only":True,
             "pure_continuation_fixtures":fixtures,"runtime_restored":True,
             "loaded_repository_python":sorted(set(loaded)),"proof_inputs":dict(sorted(pins.items())),
             "whole_main60_complete":False,"new_opening_claimed":False}
    save(out/"verified.json",receipt)
    save(out/"verification_performance.json",{"seconds":time.monotonic()-started,"performance":performance})
    print(encoded({k:receipt[k] for k in ("format","root_count","unknown_indices","max_reply_remaining",
                   "actual_terminal_occurrences","whole_main60_complete")}).decode(),end="",flush=True)

def main():
    p=argparse.ArgumentParser();p.add_argument("--authority-sha256",required=True)
    p.add_argument("--output",type=Path,required=True);a=p.parse_args();out=a.output.resolve()
    assert out.is_relative_to(HERE/"runs") and out!=HERE/"runs"
    authority=HERE/"authority.json";assert meta(authority)["sha256"]==a.authority_sha256
    spec=read(authority)
    lock=(out/"writer.lock").open("a");fcntl.flock(lock,fcntl.LOCK_EX|fcntl.LOCK_NB)
    try:run(spec,out)
    finally:fcntl.flock(lock,fcntl.LOCK_UN);lock.close()
if __name__=="__main__":main()
