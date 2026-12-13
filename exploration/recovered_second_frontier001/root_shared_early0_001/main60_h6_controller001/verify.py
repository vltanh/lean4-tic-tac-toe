"""Fresh geometry and ordinary-wrapper verification using a completed H7 premise."""
if not __debug__:
    raise RuntimeError("Assertions required")
from contextlib import contextmanager
from collections import Counter
import argparse
import gc
import hashlib
from pathlib import Path
import signal
import subprocess
import tempfile
import time
if __package__:
    from . import common as b
    from . import source
else:
    import common as b
    import source
d=b.d

def reject(action):
    try:action()
    except (AssertionError,FileNotFoundError):return
    raise AssertionError("Invalid wrapper call accepted")

@contextmanager
def observe(family):
    child=family._child;old_reply=child.reply;old_step=child.step;last={}
    assert "reply" not in child.__dict__ and "step" not in child.__dict__
    def reply(x):
        q,value=old_reply(x)
        last.clear();last.update(operation="reply",argument=x,q=q,value=value)
        return q,value
    def step(state,xp):
        q,value=old_step(state,xp)
        last.clear();last.update(operation="step",argument=state,xp=xp,q=q,value=value)
        return q,value
    child.reply=reply;child.step=step
    try:yield last
    finally:
        del child.reply;del child.step
        assert child.reply.__func__ is family._api.Family.reply
        assert child.step.__func__ is family._api.Family.step

def native(out):
    with tempfile.TemporaryDirectory(prefix="main60-h6-geometry-") as temporary:
        exe=Path(temporary)/"geometry"
        subprocess.run(["g++","-O3","-std=c++20",str(b.HERE/"geometry_check.cpp"),"-o",str(exe)],
                       check=True,timeout=120)
        result=subprocess.run([str(exe),str(out/"h6_flags.bin"),str(out/"x7_multiplicity.bin")],
                       check=True,stdout=subprocess.PIPE,stderr=subprocess.PIPE,timeout=1200)
    value=b.read(result.stdout)
    assert value["format"]=="MAIN60-H6-NATIVE-INTERFACES-V1" and value["geometry_only"] is True
    assert value["raw_H6"]==d.RAW and value["admitted_H6"]==d.ROOTS
    assert value["legal_X7_interfaces"]==d.INTERFACES and value["forced_60_roots"]==114
    assert value["all_actual_X7_nonwinning"] is True and value["excluded_X7_wins_unreachable"] is True
    assert value["multiplicity"]=={"0":11,"1":0,"2":0,"3":4928,"4":7155306}
    assert value["whole_H6_router_complete"] is False
    assert b.meta(out/"h6_flags.bin")["bytes"]==d.RAW
    assert b.meta(out/"x7_multiplicity.bin")["bytes"]==d.CHILD_TOTAL
    return value

def first_parent(index):
    x=d.child_decode(index)
    for xp in sorted(x-d.BASE):
        parent=x-{xp}
        if d.admits(parent):return parent,xp
    raise AssertionError("A nonwinning H7 root has no admitted H6 predecessor")

def run(spec,out):
    assert out.resolve()==out and out.is_relative_to(b.HERE/"runs") and not out.exists()
    assert not (b.HERE/"verified.json").exists()
    out.mkdir(parents=True)
    reject(source.Family)
    gc.collect();b.rss()
    family=source.Family._for_verifier()
    assert family._receipt is None and family._child._receipt is not None
    assert family._child._receipt["complete_source"] is True
    initial=b.merge(family._pins);b.recheck(initial)
    runtime=family._child._public();saved=runtime.state()
    started=time.monotonic();native_report=native(out)
    flags=(out/"h6_flags.bin").read_bytes()
    multiplicity=(out/"x7_multiplicity.bin").read_bytes()
    excluded=d.excluded_predecessors();expected=bytearray([4])*d.CHILD_TOTAL
    for x in excluded:
        assert 60 not in x and not x&d.AFTER
        for xp in sorted(d.BOARD-x-d.AFTER):
            index=d.child_index(x|{xp});assert expected[index]>0;expected[index]-=1
    assert bytes(expected)==multiplicity
    assert tuple(multiplicity.count(i) for i in range(5))==(11,0,0,4928,7155306)
    assert {i for i,value in enumerate(multiplicity) if not value}==d.CHILD_WINS
    assert sum(multiplicity)==d.INTERFACES
    del expected,multiplicity
    counts=Counter();retimed=set();admission_digest=hashlib.sha256()
    for index,x in d.positions():
        assert d.index_of(x)==index
        if d.won(x):kind=0
        elif 60 in x:kind=2
        elif not d.admits(x):kind=3
        else:kind=1
        assert flags[index]==kind;counts[kind]+=1
        if kind!=1:
            reject(lambda x=x:family.start(x))
            if kind==3:retimed.add(x)
            continue
        q,state=family.start(x)
        assert q==60 and isinstance(state,source._Wait) and state.remaining==3
        assert state.owner is family._owner and state.x==x and state.o==d.AFTER
        assert state in family._issued and not d.holes(x,d.AFTER) and not d.won(d.AFTER)
        counts["starts"]+=1;counts["forced_60"]+=d.holes(x,d.BEFORE)=={60}
        admission_digest.update(b.encoded([index,sorted(x),q]))
        if counts["starts"]%50000==0:
            print(b.encoded({"phase":"H6 starts","checked":counts["starts"],"rss_kib":b.rss()}).decode(),end="",flush=True)
    assert [counts[i] for i in range(4)]==[1,253416,6669,44]
    assert counts["starts"]==d.ROOTS and counts["forced_60"]==114
    assert retimed==set(excluded)
    geometry={"format":"MAIN60-H6-GEOMETRY-COMPLETE-V1","geometry_only":True,
        "frame":d.frame(),"native":native_report,"Python_H6_guard_equals_native":True,
        "independent_omitted_predecessor_multiplicity_equals_native":True,
        "admission_sha256":admission_digest.hexdigest(),
        "flags":b.meta(out/"h6_flags.bin"),"multiplicity":b.meta(out/"x7_multiplicity.bin"),
        "proof_inputs":initial}
    b.exact(out/"geometry.json",b.encoded(geometry))
    first={}
    for index,token in enumerate(family._child._tokens):
        if token and token not in first:first[token]=index
    assert set(first)==set(range(1,len(family._child._rows)+1))
    finite=sorted(family._child._entries)
    assert len(finite)==3125 and set(first.values()).isdisjoint(finite)
    handoffs=sorted(set(first.values())|set(finite))
    signature=hashlib.sha256();handoff_counts=Counter();fixtures=[];nested_continued=0
    def inspect(previous,xp,q,result,last):
        xx=previous.x|{xp}
        assert last["q"]==q
        if isinstance(previous,source._Wait):
            assert last["operation"]=="reply" and last["argument"]==xx
        else:
            assert last["operation"]=="step" and last["argument"] is previous.child and last["xp"]==xp
        if q is None:
            assert last["value"]=="DRAW" and isinstance(result,source._Terminal)
            assert result.result=="DRAW" and result.child is None
            assert result.x==xx and result.o==previous.o and xx|previous.o==d.BOARD
            assert len(xx)==63 and len(previous.o)==62 and not d.won(previous.o)
        else:
            assert q in d.BOARD-xx-previous.o and result.child is last["value"]
            assert result.child.owner is family._child._owner
            assert result.x==xx and result.o==previous.o|{q}
            assert isinstance(result,source._Terminal)==d.won(result.o)
            if isinstance(result,source._Terminal):assert result.result=="OWIN"
        if isinstance(result,source._Terminal):
            reject(lambda:family.step(result,0))
        elif previous.remaining:
            assert result.remaining<previous.remaining
        else:assert result.remaining==0
    with runtime.bounded_runtime():
        with observe(family) as last:
            for ordinal,index in enumerate(handoffs,1):
                root,xp=first_parent(index);q,state=family.start(root)
                assert q==60
                reply,child=family.step(state,xp);inspect(state,xp,reply,child,last)
                raw_child=last["value"]
                assert raw_child.x==d.child_decode(index) and raw_child.o==d.AFTER|{reply}
                expected_remaining=family._child._entries[index]["remaining"] if index in family._child._entries else 0
                assert raw_child.remaining==expected_remaining
                handoff_counts[expected_remaining]+=1
                signature.update(b.encoded([index,reply,expected_remaining,
                    child.result if isinstance(child,source._Terminal) else "CONTINUE"]))
                if isinstance(child,source._Continuation) and expected_remaining==2 and nested_continued==0:
                    candidates=[p for p,pair in child.child.policy["book"].items() if isinstance(pair[1],dict)]
                    assert candidates
                    move=min(map(int,candidates));answer,descendant=family.step(child,move)
                    inspect(child,move,answer,descendant,last)
                    assert last["value"].remaining==1
                    if isinstance(descendant,source._Continuation):
                        move=min(d.BOARD-descendant.x-descendant.o)
                        answer,leaf=family.step(descendant,move);inspect(descendant,move,answer,leaf,last)
                        assert last["value"].remaining==0
                        nested_continued+=1
                if ordinal%500==0:
                    runtime.collect_and_check()
            assert sum(handoff_counts.values())==len(first)+3125
            assert handoff_counts[0]==len(first) and handoff_counts[1]+handoff_counts[2]==3125
            assert handoff_counts[2]>0 and nested_continued==1
            def fullplay(index,reverse,prefer_nested):
                root,initial_xp=first_parent(index);_,state=family.start(root)
                steps=checks=0
                while not isinstance(state,source._Terminal):
                    legal=sorted(d.BOARD-state.x-state.o,reverse=reverse)
                    if isinstance(state,source._Wait):move=initial_xp
                    elif prefer_nested and isinstance(state.child.policy,dict):
                        choices=[v for v in legal if isinstance(state.child.policy["book"][str(v)][1],dict)]
                        move=choices[0] if choices else legal[0]
                    else:move=legal[0]
                    answer,result=family.step(state,move)
                    inspect(state,move,answer,result,last)
                    steps+=1
                    if answer is not None and isinstance(result.child.policy,list):
                        runtime.proof.v.check_cert(set(result.x),set(result.o),result.child.policy);checks+=1
                    state=result;assert steps<=57
                if state.result=="DRAW":assert steps==57 and state.x|state.o==d.BOARD
                else:assert state.result=="OWIN" and d.won(state.o) and steps<=56
                return {"source_index":index,"reverse":reverse,"prefer_nested":prefer_nested,
                    "steps":steps,"result":state.result,"actual_certificate_checks":checks}
            core_plays=family._child._receipt["full_board_plays"]
            for ordinal,play in enumerate(core_plays):
                fixture=fullplay(play["index"],bool(ordinal%2),True)
                expected_result="OWIN" if play["continued_after_O_wins"] else "DRAW"
                assert fixture["result"]==expected_result
                fixture["matched_completed_child_virtual_play"]=True;fixtures.append(fixture)
            kinds={item["result"] for item in fixtures}
            for token,index in sorted(first.items()):
                if len(kinds)==2 or len(fixtures)>=32:break
                if any(item["source_index"]==index for item in fixtures):continue
                fixture=fullplay(index,bool(len(fixtures)%2),False)
                fixtures.append(fixture);kinds.add(fixture["result"])
            root,xp=first_parent(handoffs[0]);_,state=family.start(root)
            foreign=source._Wait(object(),state.x,state.o)
            fabricated=source._Wait(family._owner,state.x,state.o)
            for invalid in (foreign,fabricated,object()):
                reject(lambda invalid=invalid:family.step(invalid,xp))
            for invalid in (True,min(state.x),min(state.o)):
                reject(lambda invalid=invalid:family.step(state,invalid))
            for invalid in ([],sorted(d.BASE),[True,0,1,2,3,120]):
                reject(lambda invalid=invalid:family.start(invalid))
            inside=runtime.state()
            class Probe(Exception):pass
            try:
                with runtime.bounded_runtime():
                    with runtime.bounded_runtime():raise Probe()
            except Probe:pass
            assert runtime.state()==inside
            family._child._public()
        runtime.collect_and_check()
    assert runtime.state()==saved
    for name in ("_open","reply","step","_state","_row","completed_receipt","proof_inputs","pin_check","close"):
        assert getattr(type(family._child),name) is getattr(family._api.Family,name)
    family.pin_check();b.recheck(initial);loaded=b.loaded_bound(initial)
    child_boundary=family._child_boundary
    family.close();family.close()
    reject(lambda:family.start(root));reject(lambda:family.step(state,xp))
    assert runtime.state()==saved
    runtime_report={"format":"MAIN60-H6-RUNTIME-COMPLETE-V1","frame":d.frame(),
        "runtime_H6_starts":counts["starts"],"runtime_rejected_other_H6":6714,
        "runtime_handoffs_checked":len(handoffs),"direct_allocations_checked":len(first),
        "finite_roots_checked":3125,"remaining_counts":dict(sorted(handoff_counts.items())),
        "nested_remaining_two_to_one_to_zero_checked":True,
        "all_payload_identities_preserved":True,"inherited_policy_method_identities_preserved":True,
        "handoff_sha256":signature.hexdigest(),"ordinary_fixtures":fixtures,
        "ordinary_terminal_kinds":sorted(kinds),"actual_ordinary_timing_checked":True,
        "runtime_restored_after_nested_exception":True,"closed_and_foreign_states_rejected":True,
        "loaded_repository_python":loaded,"proof_inputs":initial}
    b.exact(out/"runtime.json",b.encoded(runtime_report))
    outputs={str((out/name).relative_to(b.ROOT)):b.meta(out/name)
             for name in ("geometry.json","h6_flags.bin","x7_multiplicity.bin","runtime.json")}
    proof_inputs=b.merge(initial,outputs);b.recheck(proof_inputs)
    report={"format":"MAIN60-H6-ADAPTER-COMPLETE-V1","complete_local_H6_controller":True,
        "frame":d.frame(),"whole_H6_router_complete":False,"ordinary_opening_complete":False,
        "compiled_legal_X7_interfaces":d.INTERFACES,"runtime_H6_starts":d.ROOTS,
        "runtime_handoffs_checked":len(handoffs),"max_start_remaining":3,
        "completed_child_inputs":child_boundary,"gate_outputs":outputs,
        "all_excluded_X7_wins_unreachable":True,"all_child_payload_identities_preserved":True,
        "all_inherited_policy_methods_unchanged":True,"actual_ordinary_timing_checked":True,
        "closed_and_foreign_states_rejected":True,"runtime_restored_after_nested_exception":True,
        "completed_child_required_in_verifier":True,"child_archive_replayed":False,
        "child_validity_inherited_from_completed_receipt":True,
        "ordinary_terminal_kinds":sorted(kinds),"ordinary_fixtures":fixtures,
        "proof_inputs":proof_inputs,"concrete_Lean_instance":False}
    b.exact(b.HERE/"verified.json",b.encoded(report))
    default=source.Family()
    try:
        assert default.completed_receipt()==report
        q,state=default.start(root);assert q==60 and state.remaining==3
        default.pin_check()
    finally:default.close()
    b.exact(out/"verified.json",b.encoded(report))
    b.exact(out/"performance.json",b.encoded({"seconds":time.monotonic()-started,
        "rss_kib":b.rss(),"fresh_no_argument_default_passed":True}))
    print(b.encoded({"phase":"complete H6 adapter","roots":d.ROOTS,"interfaces":d.INTERFACES,
        "runtime_handoffs":len(handoffs),"ordinary_terminal_kinds":sorted(kinds),
        "whole_H6_router_complete":False}).decode(),end="",flush=True)

def main():
    parser=argparse.ArgumentParser()
    parser.add_argument("--authority-sha256",required=True);parser.add_argument("--output",type=Path,required=True)
    args=parser.parse_args();spec=b.authority(args.authority_sha256)
    def expired(*_):raise TimeoutError("H6 adapter verification budget")
    old=signal.signal(signal.SIGALRM,expired);signal.setitimer(signal.ITIMER_REAL,3600)
    try:run(spec,args.output.resolve())
    finally:signal.setitimer(signal.ITIMER_REAL,0);signal.signal(signal.SIGALRM,old)

if __name__=="__main__":main()
