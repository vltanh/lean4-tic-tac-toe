"""Exhaust every retimed interface using completed H7 providers."""
if not __debug__:
    raise RuntimeError("Assertions required")
from collections import Counter
from contextlib import contextmanager
from itertools import combinations
from pathlib import Path
import argparse
import gc
import hashlib
if __package__:
    from . import common as b
    from . import source
else:
    import common as b
    import source
d=b.d

def reject(call):
    try:
        call()
    except (AssertionError,FileNotFoundError):
        return
    raise AssertionError("Invalid retiming call accepted")

def independent_lines():
    result=set()
    for left,right in combinations(range(125),2):
        a=(left//25,left//5%5,left%5)
        z=(right//25,right//5%5,right%5)
        delta=tuple(z[j]-a[j] for j in range(3))
        if any(v%4 for v in delta):
            continue
        step=tuple(v//4 for v in delta)
        if all(-1<=v<=1 for v in step):
            result.add(frozenset(sum((a[j]+k*step[j])*(25,5,1)[j] for j in range(3))
                                 for k in range(5)))
    assert len(result)==109 and result==set(d.LINES)
    return result

@contextmanager
def observe(family):
    saved={};last={}
    for role,child in family._children.items():
        assert "reply" not in child.__dict__ and "step" not in child.__dict__
        saved[role]=(child.reply,child.step)
        def reply(x,role=role,original=child.reply):
            q,value=original(x)
            last.clear();last.update(role=role,operation="reply",argument=x,q=q,value=value)
            return q,value
        def step(state,xp,role=role,original=child.step):
            q,value=original(state,xp)
            last.clear();last.update(role=role,operation="step",argument=state,xp=xp,q=q,value=value)
            return q,value
        child.reply=reply;child.step=step
    try:
        yield last
    finally:
        for role,child in family._children.items():
            del child.reply;del child.step
            assert child.reply.__func__ is family._apis[role].Family.reply
            assert child.step.__func__ is family._apis[role].Family.step

def inspect(family,previous,xp,answer,result,last):
    xx=previous.x|{xp}
    assert result.child is last["value"]
    if isinstance(previous,source._Wait):
        role="broad30" if xp==60 else "main60"
        expected=30 if xp==60 else 60
        assert answer==expected and last["role"]==role
        assert last["operation"]=="reply" and last["argument"]==xx
        assert last["q"]==previous.forced_q
        virtual=d.BROAD_BEFORE if role=="broad30" else d.MAIN_BEFORE
        assert virtual|{last["q"]}==previous.o|{answer}
    else:
        role=previous.role
        assert last["role"]==role and last["operation"]=="step"
        assert last["argument"] is previous.child and last["xp"]==xp
        assert answer==last["q"]
    assert result.x==xx
    if answer is None:
        assert isinstance(result,source._Terminal) and result.result=="DRAW"
        assert result.o==previous.o and xx|result.o==d.BOARD
        assert len(xx)==63 and len(result.o)==62
        assert not d.won(xx) and not d.won(result.o)
    else:
        assert type(answer) is int and answer in d.BOARD-xx-previous.o
        assert result.o==previous.o|{answer}
        assert result.child.owner is family._children[role]._owner
        assert result.child.x==result.x and result.child.o==result.o
        assert isinstance(result,source._Terminal)==d.won(result.o)
        if isinstance(result,source._Terminal):
            assert result.result=="OWIN"
    if isinstance(result,source._Terminal):
        reject(lambda:family.step(result,0))
    elif previous.remaining:
        assert result.remaining<previous.remaining
    else:
        assert result.remaining==0

def run(spec,out):
    assert out.resolve()==out and out.is_relative_to(b.HERE/"runs") and not out.exists()
    assert not (b.HERE/"verified.json").exists()
    out.mkdir(parents=True)
    reject(source.Family)
    family=source.Family._for_verifier()
    assert family._receipt is None
    initial=b.merge(family._pins)
    b.recheck(initial)
    assert family._spec==spec
    runtime=family._public()
    saved=runtime.state()
    lines=independent_lines()
    won=lambda x:any(edge<=x for edge in lines)
    holes=lambda x,o:{next(iter(edge-x)) for edge in lines if not edge&o and len(edge&x)==4}
    geometry=d.geometry()
    geometry["independent_endpoint_lines_match"]=True
    geometry["proof_inputs"]=initial
    b.exact(out/"geometry.json",b.encoded(geometry))
    counts=Counter()
    handoffs=hashlib.sha256()
    fixtures=[]
    fixture_starts=[]
    probe=None
    with runtime.bounded_runtime():
        with observe(family) as last:
            for index,x,q in d.positions():
                answer,state=family.start(x)
                assert answer==q and state.x==x and state.o==d.BEFORE|{q}
                assert state.remaining==family.max_remaining() and state in family._issued
                assert holes(x,d.BEFORE)=={q} and not holes(x,state.o)
                assert not won(x) and not won(state.o)
                counts["starts"]+=1
                regular_first=None
                for xp in sorted(d.BOARD-x-state.o):
                    xx=x|{xp}
                    assert not won(xx)
                    virtual=d.BROAD_BEFORE if xp==60 else d.MAIN_BEFORE
                    assert not xx&virtual and not won(virtual)
                    assert holes(xx,virtual)=={q} and not holes(virtual,xx)
                    answer,result=family.step(state,xp)
                    inspect(family,state,xp,answer,result,last)
                    role="broad30" if xp==60 else "main60"
                    counts["interfaces"]+=1
                    if probe is None and isinstance(result,source._Continuation):
                        probe=result
                    counts[role]+=1
                    counts[(role,result.child.remaining)]+=1
                    child_index=d.colex(xx,d.BROAD_BASE if xp==60 else d.BASE,virtual,3 if xp==60 else 4)
                    terminal=result.result if isinstance(result,source._Terminal) else "CONTINUE"
                    handoffs.update(b.encoded([index,xp,role,child_index,q,answer,result.child.remaining,terminal]))
                    if xp!=60 and regular_first is None:
                        regular_first=xp
                assert regular_first is not None
                fixture_starts.extend(((index,x,regular_first,False),(index,x,60,True)))
            assert counts["starts"]==44 and counts["interfaces"]==4972
            assert counts["main60"]==4928 and counts["broad30"]==44

            for ordinal,(index,x,first_move,reverse) in enumerate(fixture_starts):
                _,state=family.start(x)
                calls=0
                while not isinstance(state,source._Terminal):
                    move=first_move if isinstance(state,source._Wait) else sorted(d.BOARD-state.x-state.o,reverse=reverse)[0]
                    answer,result=family.step(state,move)
                    inspect(family,state,move,answer,result,last)
                    state=result;calls+=1
                    assert calls<=57
                assert (state.result=="DRAW" and calls==57) or (state.result=="OWIN" and calls<=56)
                fixtures.append({"H6_index":index,"first_X7":first_move,"reverse":reverse,
                                 "calls":calls,"result":state.result})
                if ordinal%8==0:
                    runtime.collect_and_check()
            assert len(fixtures)==88
            index,x,q=d.positions()[0]
            _,state=family.start(x)
            xp=min(d.BOARD-state.x-state.o)
            for invalid in (source._Wait(object(),state.x,state.o,state.forced_q,state.remaining),
                            source._Wait(family._owner,state.x,state.o,state.forced_q,state.remaining),object()):
                reject(lambda invalid=invalid:family.step(invalid,xp))
            for invalid in (True,min(state.x),min(state.o),-1,125):
                reject(lambda invalid=invalid:family.step(state,invalid))
            for invalid in ([],sorted(d.BASE),[True,0,1,2,3,120],
                            [0,1,30,60,90,120],sorted(x)+[next(iter(x))]):
                reject(lambda invalid=invalid:family.start(invalid))
            assert probe is not None and len(d.BOARD-probe.x-probe.o)>1
            provider=family._children[probe.role]
            original=provider.step
            try:
                provider.step=lambda previous,move:(None,"DRAW")
                reject(lambda:family.step(probe,min(d.BOARD-probe.x-probe.o)))
            finally:
                provider.step=original
            inside=runtime.state()
            class Probe(Exception):
                pass
            try:
                with runtime.bounded_runtime():
                    with runtime.bounded_runtime():
                        raise Probe()
            except Probe:
                pass
            assert runtime.state()==inside
            family._public()
        runtime.collect_and_check()
    assert runtime.state()==saved
    inherited=("__init__","_open","reply","step","completed_receipt","proof_inputs","pin_check","close")
    for role,child in family._children.items():
        for name in inherited:
            assert getattr(type(child),name) is getattr(family._apis[role].Family,name)
    family.pin_check()
    b.recheck(initial)
    loaded=b.loaded_bound(initial)
    boundaries=family._boundaries
    maximum=family.max_remaining()
    remaining={role:{str(k):counts[(role,k)] for k in range(family._limits[role]+1)
                     if counts[(role,k)]} for role in b.ROLES}
    family.close();family.close()
    reject(lambda:family.start(x))
    reject(lambda:family.step(state,xp))
    assert runtime.state()==saved
    runtime_report={"format":"RETIMING44-ORDINARY-RUNTIME-V1","frame":d.frame(),
        "runtime_H6_starts":counts["starts"],"runtime_X7_interfaces":counts["interfaces"],
        "main60_handoffs":counts["main60"],"broad30_handoffs":counts["broad30"],
        "remaining_counts":remaining,"max_start_remaining":maximum,
        "handoff_sha256":handoffs.hexdigest(),"ordinary_fixtures":fixtures,
        "all_child_payload_identities_preserved":True,
        "inherited_policy_methods_unchanged":True,"ordinary_terminal_timing_checked":True,
        "premature_DRAW_rejected":True,"closed_foreign_and_fabricated_states_rejected":True,
        "runtime_restored_after_nested_exception":True,
        "loaded_repository_python":loaded,"proof_inputs":initial}
    b.exact(out/"runtime.json",b.encoded(runtime_report))
    outputs={str((out/name).relative_to(b.ROOT)):b.meta(out/name)
             for name in ("geometry.json","runtime.json")}
    pins=b.merge(initial,outputs)
    b.recheck(pins)
    report={"format":"RETIMING44-ORDINARY-H6-COMPLETE-V1",
        "complete_local_H6_controller":True,"frame":d.frame(),
        "whole_H6_router_complete":False,"ordinary_opening_complete":False,
        "concrete_Lean_instance":False,"runtime_H6_starts":44,
        "runtime_X7_interfaces":4972,"main60_handoffs":4928,"broad30_handoffs":44,
        "max_start_remaining":maximum,"completed_child_inputs":boundaries,
        "exact_actual_virtual_board_equalities":True,"all_earlier_terminals_checked":True,
        "all_child_payload_identities_preserved":True,"inherited_policy_methods_unchanged":True,
        "closed_foreign_and_fabricated_states_rejected":True,
        "runtime_restored_after_nested_exception":True,"ordinary_terminal_timing_checked":True,
        "completed_children_required_in_verifier":True,
        "child_validity_inherited_from_completed_receipts":True,
        "child_certificates_replayed":False,"gate_outputs":outputs,
        "handoff_sha256":handoffs.hexdigest(),"ordinary_fixtures":fixtures,
        "proof_inputs":pins}
    b.exact(b.HERE/"verified.json",b.encoded(report))
    completed=source.Family()
    try:
        assert completed.completed_receipt()==report
        expected=b.merge(pins)
        expected[str((b.HERE/"verified.json").relative_to(b.ROOT))]=b.meta(b.HERE/"verified.json")
        assert completed.proof_inputs()==dict(sorted(expected.items()))
        for _,root,reply in d.positions():
            q,state=completed.start(root)
            assert q==reply and state.remaining==maximum
        default={"format":"RETIMING44-ORDINARY-DEFAULT-CHECK-V1",
                 "actual_no_argument_constructor_checked":True,"starts_checked":44,
                 "receipt":b.meta(b.HERE/"verified.json"),
                 "proof_inputs":completed.proof_inputs(),
                 "ordinary_opening_complete":False,"concrete_Lean_instance":False}
        b.exact(out/"default_contract.json",b.encoded(default))
    finally:
        completed.close()
    assert runtime.state()==saved
    return report

def main():
    parser=argparse.ArgumentParser()
    parser.add_argument("--authority-sha256",required=True)
    parser.add_argument("--output",type=Path,required=True)
    args=parser.parse_args()
    spec=b.authority(args.authority_sha256)
    report=run(spec,args.output.resolve())
    print(b.encoded({"format":report["format"],"runtime_X7_interfaces":4972,
                     "complete_local_H6_controller":True,
                     "ordinary_opening_complete":False}).decode(),end="",flush=True)

if __name__=="__main__":
    main()
