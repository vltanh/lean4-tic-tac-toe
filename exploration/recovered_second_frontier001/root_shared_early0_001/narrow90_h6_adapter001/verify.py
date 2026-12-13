"""Exhaust every narrow90 ordinary H6 handoff and both finite subtrees."""
if not __debug__:
    raise RuntimeError("Assertions required")
from collections import Counter
from contextlib import contextmanager
from itertools import combinations
from pathlib import Path
import argparse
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
    raise AssertionError("Invalid narrow90 call accepted")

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
    child=family._child
    assert "reply" not in child.__dict__ and "step" not in child.__dict__
    last={}
    old_reply,old_step=child.reply,child.step
    def reply(x):
        q,value=old_reply(x)
        last.clear();last.update(operation="reply",argument=x,q=q,value=value)
        return q,value
    def step(state,xp):
        q,value=old_step(state,xp)
        last.clear();last.update(operation="step",argument=state,xp=xp,q=q,value=value)
        return q,value
    child.reply=reply;child.step=step
    try:
        yield last
    finally:
        del child.reply;del child.step
        assert child.reply.__func__ is family._api.Family.reply
        assert child.step.__func__ is family._api.Family.step

def inspect(family,previous,xp,answer,result,last):
    xx=previous.x|{xp}
    assert answer==last["q"] and result.child is last["value"]
    if isinstance(previous,source._Wait):
        assert last["operation"]=="reply" and last["argument"]==xx
    else:
        assert last["operation"]=="step" and last["argument"] is previous.child and last["xp"]==xp
    assert result.x==xx and result.child["x"]==sorted(xx)
    if answer is None:
        assert isinstance(result,source._Terminal) and result.result=="DRAW"
        assert result.o==previous.o and xx|result.o==d.BOARD
        assert result.child["mode"]=="DRAW" and len(xx)==63 and len(result.o)==62
    else:
        assert type(answer) is int and answer in d.BOARD-xx-previous.o
        assert result.o==previous.o|{answer}
        assert result.child["o"]==sorted(result.o)
        assert isinstance(result,source._Terminal)==d.won(result.o)
        if isinstance(result,source._Terminal):
            assert result.result=="OWIN"
        else:
            assert result.payload_pin==b.payload_pin(result.child)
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
    assert family._receipt is None and family._child.receipt["complete_source"] is True
    assert family._spec==spec
    initial=b.merge(family._pins)
    b.recheck(initial)
    runtime=family._public()
    saved=runtime.state()
    lines=independent_lines()
    won=lambda x:any(edge<=x for edge in lines)
    holes=lambda x,o:{next(iter(edge-x)) for edge in lines if not edge&o and len(edge&x)==4}
    geometry=d.geometry()
    geometry["independent_endpoint_lines_match"]=True
    geometry["proof_inputs"]=initial
    b.exact(out/"geometry.json",b.encoded(geometry))
    multiplicity=bytearray(d.CHILDREN)
    counts=Counter()
    handoffs=hashlib.sha256()
    finite_digest=hashlib.sha256()
    finite_starts=[]
    probe=None
    roots=list(d.positions())
    with runtime.bounded_runtime():
        with observe(family) as last:
            for index,x,v in roots:
                q,state=family.start(x)
                assert q==90 and state.x==x and state.o==d.AFTER and state.remaining==2
                assert state in family._issued and holes(x,d.BEFORE)=={90}
                assert not won(x) and not won(state.o)
                counts["starts"]+=1
                for xp in sorted(d.BOARD-x-state.o):
                    xx=x|{xp}
                    assert not won(xx) and not holes(xx,state.o)
                    answer,result=family.step(state,xp)
                    inspect(family,state,xp,answer,result,last)
                    child_index=d.child_index(xx)
                    multiplicity[child_index]+=1
                    counts["interfaces"]+=1
                    counts["first_OWIN"]+=isinstance(result,source._Terminal)
                    kind=result.child["mode"]
                    counts[kind]+=1
                    assert (child_index==14)==(kind=="book")
                    assert result.child["remaining"]==(1 if child_index==14 else 0)
                    handoffs.update(b.encoded([index,xp,child_index,answer,result.child["remaining"],
                        result.result if isinstance(result,source._Terminal) else "CONTINUE"]))
                    if probe is None and isinstance(result,source._Continuation):
                        probe=result
                    if child_index==14:
                        assert isinstance(result,source._Continuation)
                        finite_starts.append((index,x,xp))
                        for move in sorted(d.BOARD-result.x-result.o):
                            reply,leaf=family.step(result,move)
                            inspect(family,result,move,reply,leaf,last)
                            assert leaf.child["mode"]=="pure" and leaf.child["remaining"]==0
                            counts["finite_callbacks"]+=1
                            counts["finite_OWIN"]+=isinstance(leaf,source._Terminal)
                            finite_digest.update(b.encoded([index,xp,move,reply,
                                leaf.result if isinstance(leaf,source._Terminal) else "CONTINUE"]))
                if counts["starts"]%20==0:
                    runtime.collect_and_check()
            assert counts["starts"]==114 and counts["interfaces"]==12882
            assert counts["pure"]==12880 and counts["book"]==2 and counts["finite_callbacks"]==222
            assert len(finite_starts)==2 and set(multiplicity)=={2}
            assert counts["first_OWIN"]==counts["finite_OWIN"]==0
            assert handoffs.hexdigest()==d.EXPECTED_HANDOFF_SHA256
            assert finite_digest.hexdigest()==d.EXPECTED_FINITE_SHA256
            assert {"bytes":len(multiplicity),"sha256":hashlib.sha256(multiplicity).hexdigest()}==d.EXPECTED_MULTIPLICITY

            plans=[]
            for ordinal in range(30):
                index,x,v=roots[ordinal*len(roots)//30]
                reverse=bool(ordinal%2)
                first=sorted(d.BOARD-x-d.AFTER,reverse=reverse)[0]
                plans.append((index,x,first,reverse))
            plans.extend((index,x,xp,bool(j)) for j,(index,x,xp) in enumerate(finite_starts))
            assert len(plans)==32
            fixtures=[]
            for index,x,first,reverse in plans:
                _,state=family.start(x)
                calls=0
                while not isinstance(state,source._Terminal):
                    xp=first if isinstance(state,source._Wait) else sorted(d.BOARD-state.x-state.o,reverse=reverse)[0]
                    answer,result=family.step(state,xp)
                    inspect(family,state,xp,answer,result,last)
                    state=result;calls+=1
                    assert calls<=57
                assert (state.result=="DRAW" and calls==57) or (state.result=="OWIN" and calls<=56)
                fixtures.append({"H6_index":index,"first_X7":first,"reverse":reverse,
                                 "calls":calls,"result":state.result})
                runtime.collect_and_check()
            index,x,v=roots[0]
            _,state=family.start(x)
            xp=min(d.BOARD-state.x-state.o)
            for invalid in (source._Wait(object(),state.x,state.o),
                            source._Wait(family._owner,state.x,state.o),object()):
                reject(lambda invalid=invalid:family.step(invalid,xp))
            for invalid in (True,min(state.x),min(state.o),-1,125):
                reject(lambda invalid=invalid:family.step(state,invalid))
            for invalid in ([],sorted(d.BASE),[0,1,30,60,90,120],
                            sorted(x)+[next(iter(x))],[True,1,30,60,120,2]):
                reject(lambda invalid=invalid:family.start(invalid))
            assert probe is not None and isinstance(probe,source._Continuation)
            old=probe.child["remaining"]
            try:
                probe.child["remaining"]=1-old
                reject(lambda:family.step(probe,min(d.BOARD-probe.x-probe.o)))
            finally:
                probe.child["remaining"]=old
            assert b.payload_pin(probe.child)==probe.payload_pin
            original=family._child.step
            try:
                family._child.step=lambda previous,move:(None,{"mode":"DRAW"})
                reject(lambda:family.step(probe,min(d.BOARD-probe.x-probe.o)))
            finally:
                family._child.step=original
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
    family.pin_check()
    b.recheck(initial)
    loaded=b.loaded_bound(initial)
    boundary=family._child_boundary
    family.close();family.close()
    reject(lambda:family.start(x))
    reject(lambda:family.step(state,xp))
    assert runtime.state()==saved
    runtime_report={"format":"NARROW90-ORDINARY-H6-RUNTIME-V1","frame":d.frame(),
        "runtime_H6_starts":114,"runtime_X7_interfaces":12882,
        "direct_interfaces":12880,"finite_interfaces":2,"finite_callbacks_checked":222,
        "max_start_remaining":2,"first_interface_OWIN":0,"finite_interface_OWIN":0,"handoff_sha256":handoffs.hexdigest(),
        "finite_callback_sha256":finite_digest.hexdigest(),"ordinary_fixtures":fixtures,
        "all_child_payload_identities_preserved":True,"ordinary_terminal_timing_checked":True,
        "premature_DRAW_rejected":True,"mutated_legacy_payload_rejected":True,
        "closed_foreign_and_fabricated_states_rejected":True,
        "runtime_restored_after_nested_exception":True,
        "loaded_repository_python":loaded,"proof_inputs":initial}
    b.exact(out/"runtime.json",b.encoded(runtime_report))
    outputs={str((out/name).relative_to(b.ROOT)):b.meta(out/name)
             for name in ("geometry.json","runtime.json")}
    pins=b.merge(initial,outputs)
    b.recheck(pins)
    report={"format":"NARROW90-ORDINARY-H6-COMPLETE-V1",
        "complete_local_H6_controller":True,"frame":d.frame(),
        "whole_H6_router_complete":False,"ordinary_opening_complete":False,"concrete_Lean_instance":False,
        "runtime_H6_starts":114,"runtime_X7_interfaces":12882,
        "direct_interfaces":12880,"finite_interfaces":2,"finite_callbacks_checked":222,
        "max_start_remaining":2,"first_interface_OWIN":0,"finite_interface_OWIN":0,"completed_child_inputs":boundary,
        "all_child_payload_identities_preserved":True,"ordinary_terminal_timing_checked":True,
        "closed_foreign_and_fabricated_states_rejected":True,"mutated_legacy_payload_rejected":True,
        "runtime_restored_after_nested_exception":True,"completed_child_required_in_verifier":True,
        "child_validity_inherited_from_completed_receipt":True,"child_certificates_replayed":False,
        "handoff_sha256":handoffs.hexdigest(),"finite_callback_sha256":finite_digest.hexdigest(),
        "ordinary_fixtures":fixtures,"gate_outputs":outputs,"proof_inputs":pins}
    b.exact(b.HERE/"verified.json",b.encoded(report))
    completed=source.Family()
    try:
        assert completed.completed_receipt()==report
        expected=b.merge(pins)
        expected[str((b.HERE/"verified.json").relative_to(b.ROOT))]=b.meta(b.HERE/"verified.json")
        assert completed.proof_inputs()==dict(sorted(expected.items()))
        for _,root,v in d.positions():
            q,state=completed.start(root)
            assert q==90 and state.remaining==2
        default={"format":"NARROW90-ORDINARY-DEFAULT-CHECK-V1",
                 "actual_no_argument_constructor_checked":True,"starts_checked":114,
                 "receipt":b.meta(b.HERE/"verified.json"),"proof_inputs":completed.proof_inputs(),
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
    print(b.encoded({"format":report["format"],"runtime_X7_interfaces":12882,
                     "complete_local_H6_controller":True,"ordinary_opening_complete":False}).decode(),
          end="",flush=True)

if __name__=="__main__":
    main()
