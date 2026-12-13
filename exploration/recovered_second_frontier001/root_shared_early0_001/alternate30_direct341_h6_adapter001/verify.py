"""Exhaust the additional341 ordinary H6 starts against the completed literal direct H7 child."""
if not __debug__:raise RuntimeError("Assertions required")
from collections import Counter
from contextlib import contextmanager
from itertools import combinations
from pathlib import Path
import argparse
import hashlib
import signal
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
    raise AssertionError("Invalid additional341 H6 call accepted")

def independent_lines():
    result=set()
    for left,right in combinations(range(125),2):
        a=(left//25,left//5%5,left%5);z=(right//25,right//5%5,right%5)
        delta=tuple(z[j]-a[j] for j in range(3))
        if any(v%4 for v in delta):continue
        step=tuple(v//4 for v in delta)
        if all(-1<=v<=1 for v in step):
            result.add(frozenset(sum((a[j]+k*step[j])*(25,5,1)[j] for j in range(3))
                                 for k in range(5)))
    assert len(result)==109 and result==set(d.LINES)
    return result

@contextmanager
def observe(family,counts):
    child=family._child;inner=child._child
    assert "reply" not in child.__dict__ and "step" not in child.__dict__
    assert "_pure_state" not in inner.__dict__
    old_reply,old_step,old_pure=child.reply,child.step,inner._pure_state
    last={}
    def reply(x):
        q,value=old_reply(x);last.clear();last.update(operation="reply",argument=x,q=q,value=value)
        return q,value
    def step(state,xp):
        q,value=old_step(state,xp);last.clear();last.update(operation="step",argument=state,xp=xp,q=q,value=value)
        return q,value
    def pure(x,o,payload):
        value=old_pure(x,o,payload)
        assert value.policy is payload and value.owner is inner._owner and value in inner._issued
        counts["opaque_public_payloads"]+=1
        return value
    child.reply=reply;child.step=step;inner._pure_state=pure
    try:yield last
    finally:
        del child.reply;del child.step;del inner._pure_state
        assert child.reply.__func__ is family._module.Family.reply
        assert child.step.__func__ is family._module.Family.step
        assert inner._pure_state.__func__ is family._module.source.Family._pure_state

def inspect(family,previous,xp,q,result,last):
    xx=previous.x|{xp};child=result.child;inner=child.child
    assert result.owner is family._owner and result in family._issued
    assert q==last["q"] and child is last["value"]
    assert child.owner is family._child._owner and child in family._child._issued
    assert inner.owner is family._child._child._owner and inner in family._child._child._issued
    assert result.x==child.x==inner.x==xx and not d.won(xx)
    assert result.remaining==child.remaining==inner.remaining==0
    if isinstance(previous,source._Wait):
        assert last["operation"]=="reply" and last["argument"]==xx and q is not None
    else:
        assert last["operation"]=="step" and last["argument"] is previous.child and last["xp"]==xp
    if q is None:
        assert isinstance(result,source._Terminal) and result.result=="DRAW"
        assert isinstance(child,family._module._Terminal) and child.result=="DRAW" and inner.kind=="DRAW"
        assert result.o==child.o==inner.o==previous.o and xx|result.o==d.BOARD
        assert len(xx)==63 and len(result.o)==62 and not d.won(result.o)
    else:
        assert type(q) is int and q in d.BOARD-xx-previous.o
        assert result.o==child.o==inner.o==previous.o|{q} and inner.kind=="pure"
        assert isinstance(result,source._Terminal)==d.won(result.o)
        if isinstance(result,source._Terminal):
            assert result.result=="OWIN" and isinstance(child,family._module._Terminal) and child.result=="OWIN"
        else:
            assert isinstance(result,source._Continuation) and isinstance(child,family._module._Continuation)
            assert result.payload_pin==b.payload_pin(child)
    if isinstance(result,source._Terminal):reject(lambda:family.step(result,0))
    assert (previous.remaining==1 and result.remaining<previous.remaining) or previous.remaining==result.remaining==0

def run(spec,out):
    assert out.resolve()==out and out.parent==b.HERE/"runs" and not out.exists()
    assert not (b.HERE/"verified.json").exists()
    out.mkdir(parents=True)
    reject(source.Family)
    family=source.Family._for_verifier()
    assert family._receipt is None and family._child.completed_receipt()==family._child_receipt
    assert family._spec==spec and family._child.max_remaining()==0
    initial=b.merge(family._pins);assert len(initial)==52;b.recheck(initial)
    api=family._public();assert api is family._child._public() is family._child._child._public()
    runtime=api.runtime;saved=runtime.state()
    lines=independent_lines()
    won=lambda x:any(edge<=x for edge in lines)
    holes=lambda x,o:{next(iter(edge-x)) for edge in lines if not edge&o and len(edge&x)==4}
    inner=family._child._child
    geometry=d.geometry(inner._mask)
    geometry["independent_endpoint_lines_match"]=True;geometry["proof_inputs"]=initial
    b.exact(out/"geometry.json",b.encoded(geometry))
    bridge=[];old_hook=family._public
    def watched(child=None):
        bridge.append(child is family._child);return old_hook(child)
    family._public=watched
    try:
        assert family._child._child._public() is api and bridge==[True]
    finally:del family._public
    assert family._public.__func__ is source.Family._public
    assert family._original_child_hook.__func__ is family._module.Family._public
    counts=Counter();handoffs=hashlib.sha256();triple_records=[];forced=[]
    roots=list(d.positions());probe=None
    with runtime.bounded_runtime():
        with observe(family,counts) as last:
            for index,x in roots:
                q,state=family.start(x)
                assert q==30 and state.x==x and state.o==d.AFTER and state.remaining==1
                assert state in family._issued and not holes(x,d.BEFORE)
                assert not won(x) and not won(state.o);counts["starts"]+=1
                for xp in sorted(d.BOARD-x-state.o):
                    xx=x|{xp};assert not won(xx)
                    answer,result=family.step(state,xp)
                    inspect(family,state,xp,answer,result,last)
                    child_index=d.child_index(xx);token=inner._tokens[child_index]
                    assert 0<token<=len(inner._rows)
                    oo,axis,masks=inner._rows[token-1]
                    assert result.child.child.policy["certificate"]==[axis,masks]
                    assert result.o==frozenset(oo) and answer==inner._replies[token-1]
                    current=holes(xx,state.o);assert len(current)<=1 and (not current or current=={answer})
                    if current:forced.append([index,xp,child_index,answer])
                    assert isinstance(result,source._Continuation),"No initial O7 wins against the fixed X base"
                    counts["interfaces"]+=1
                    handoffs.update(b.encoded([index,xp,child_index,answer,0,"CONTINUE"]))
                    triple_records.append([index,xp,child_index])
                    if probe is None:probe=result
                if counts["starts"]%20==0:runtime.collect_and_check()
            assert counts["starts"]==341 and counts["interfaces"]==counts["opaque_public_payloads"]==38533
            assert len(forced)==geometry["forced_X7_interfaces"]
            transcript=b.encoded(triple_records)
            assert {"bytes":len(transcript),"sha256":hashlib.sha256(transcript).hexdigest()}==d.GEOMETRY_TRANSCRIPT
            assert handoffs.hexdigest()==spec["expected"]["handoff_sha256"]
            for index in range(d.RAW):
                if index not in d.ADMITTED_SET:
                    reject(lambda index=index:family.start(d.decode(index)))
                    counts["outside_domain_rejections"]+=1
            assert counts["outside_domain_rejections"]==6214
            family._public();runtime.collect_and_check()
        runtime.collect_and_check()
    assert runtime.state()==saved

    fixtures=[];fixture_counts=Counter();fixture_digest=hashlib.sha256()
    with runtime.bounded_runtime():
        with observe(family,fixture_counts) as last:
            for ordinal in range(32):
                index,x=roots[ordinal*len(roots)//32];reverse=bool(ordinal%2)
                first=sorted(d.BOARD-x-d.AFTER,reverse=reverse)[0]
                _,state=family.start(x);calls=0
                while not isinstance(state,source._Terminal):
                    xp=first if isinstance(state,source._Wait) else sorted(d.BOARD-state.x-state.o,reverse=reverse)[0]
                    q,result=family.step(state,xp)
                    inspect(family,state,xp,q,result,last)
                    fixture_digest.update(b.encoded([ordinal,index,calls,xp,q,
                        result.result if isinstance(result,source._Terminal) else "CONTINUE"]))
                    state=result;calls+=1;assert calls<=57
                assert (state.result=="DRAW" and calls==57) or (state.result=="OWIN" and calls<=56)
                fixtures.append({"H6_index":index,"first_X7":first,"reverse":reverse,
                    "calls":calls,"result":state.result})
                runtime.collect_and_check()
            assert len(fixtures)==32 and probe is not None
            index,x=roots[0];_,state=family.start(x);xp=min(d.BOARD-state.x-state.o)
            for bad in (source._Wait(object(),state.x,state.o),
                        source._Wait(family._owner,state.x,state.o),object()):
                reject(lambda bad=bad:family.step(bad,xp))
            for bad in (True,min(state.x),min(state.o),-1,125):
                reject(lambda bad=bad:family.step(state,bad))
            for bad in ([],sorted(d.BASE),[0,1,30,60,90,120],
                        sorted(x)+[next(iter(x))],[True,1,30,60,120,2]):
                reject(lambda bad=bad:family.start(bad))
            original=probe.child.child.policy["certificate"][0]
            try:
                probe.child.child.policy["certificate"][0]=(original+1)%3
                reject(lambda:family.step(probe,min(d.BOARD-probe.x-probe.o)))
            finally:probe.child.child.policy["certificate"][0]=original
            assert b.payload_pin(probe.child)==probe.payload_pin
            actual_step=family._child.step
            def premature(previous,move):
                xx=previous.x|{move};oo=previous.o
                lower=inner._issue(family._module.source._State(inner._owner,xx,oo,0,"DRAW",
                    {"mode":"DRAW","remaining":0,"x":sorted(xx),"o":sorted(oo)}))
                terminal=family._child._issue(family._module._Terminal(family._child._owner,xx,oo,"DRAW",lower))
                return None,terminal
            family._child.step=premature
            try:reject(lambda:family.step(probe,min(d.BOARD-probe.x-probe.o)))
            finally:family._child.step=actual_step
            # The X winning move is rejected before even consulting a child reply.
            line=next(edge for edge in sorted(lines,key=lambda e:tuple(sorted(e))) if not edge&d.AFTER)
            winning_move=max(line);four=line-{winning_move}
            filler=next(frozenset(pair) for pair in combinations(sorted(d.BOARD-line-d.AFTER),2)
                        if not won(four|frozenset(pair)))
            ready=four|filler;assert len(ready)==6 and not won(ready) and won(ready|{winning_move})
            bad_wait=family._issue(source._Wait(family._owner,ready,d.AFTER));consulted=[]
            actual_reply=family._child.reply
            def forbidden_reply(_):
                consulted.append(True);raise AssertionError("Child consulted after actual X win")
            family._child.reply=forbidden_reply
            try:
                reject(lambda:family.step(bad_wait,winning_move));assert consulted==[]
            finally:family._child.reply=actual_reply
            other=source.Family._for_verifier()
            try:
                _,foreign_wait=other.start(x);reject(lambda:family.step(foreign_wait,xp))
                _,foreign=other.step(foreign_wait,xp)
                assert isinstance(foreign,source._Continuation)
                reject(lambda:family.step(foreign,min(d.BOARD-foreign.x-foreign.o)))
                other.pin_check()
            finally:other.close()
            reject(lambda:other.start(x));reject(lambda:other.step(foreign_wait,xp))
            inside=runtime.state()
            class Probe(Exception):pass
            try:
                with runtime.bounded_runtime():
                    with runtime.bounded_runtime():raise Probe()
            except Probe:pass
            assert runtime.state()==inside
            family._public();family._child._child._public()
        runtime.collect_and_check()
    assert runtime.state()==saved
    family.pin_check();b.recheck(initial);loaded=b.loaded_bound(initial)
    boundary=family._child_boundary
    family.close();family.close()
    reject(lambda:family.start(x));reject(lambda:family.step(state,xp))
    assert runtime.state()==saved
    runtime_report={"format":"ALTERNATE30-DIRECT341-H6-RUNTIME-V1","frame":d.frame(),
        "runtime_H6_starts":341,"runtime_X7_interfaces":38533,"direct_interfaces":38533,
        "runtime_outside_domain_rejections":6214,"max_start_remaining":1,
        "first_interface_OWIN":0,"source_opaque_public_payloads":counts["opaque_public_payloads"],
        "fixture_opaque_public_payloads":fixture_counts["opaque_public_payloads"],
        "geometry_transcript":d.GEOMETRY_TRANSCRIPT,"handoff_sha256":handoffs.hexdigest(),
        "forced_interfaces":forced,"ordinary_fixtures":fixtures,
        "fixture_step_sha256":fixture_digest.hexdigest(),
        "all_child_payload_identities_preserved":True,"ordinary_terminal_timing_checked":True,
        "premature_DRAW_rejected":True,"actual_X_win_rejected_before_child_reply":True,
        "mutated_payload_rejected":True,"closed_foreign_and_fabricated_states_rejected":True,
        "authenticated_parent_bridge_checked":True,"runtime_restored_after_nested_exception":True,
        "loaded_repository_python":loaded,"proof_inputs":initial}
    b.exact(out/"runtime.json",b.encoded(runtime_report))
    outputs={str((out/name).relative_to(b.ROOT)):b.meta(out/name) for name in ("geometry.json","runtime.json")}
    pins=b.merge(initial,outputs);assert len(pins)==54;b.recheck(pins)
    report={"format":"ALTERNATE30-DIRECT341-H6-COMPLETE-V1",
        "complete_local_H6_controller":True,"frame":d.frame(),
        "whole_H6_router_complete":False,"ordinary_opening_complete":False,"concrete_Lean_instance":False,
        "runtime_H6_starts":341,"runtime_X7_interfaces":38533,"direct_interfaces":38533,
        "runtime_outside_domain_rejections":6214,"max_start_remaining":1,"first_interface_OWIN":0,
        "completed_child_inputs":boundary,"geometry_transcript":d.GEOMETRY_TRANSCRIPT,
        "handoff_sha256":handoffs.hexdigest(),"ordinary_fixtures":fixtures,
        "fixture_step_sha256":fixture_digest.hexdigest(),
        "all_child_payload_identities_preserved":True,"ordinary_terminal_timing_checked":True,
        "premature_DRAW_rejected":True,"actual_X_win_rejected_before_child_reply":True,
        "closed_foreign_and_fabricated_states_rejected":True,"mutated_payload_rejected":True,
        "authenticated_parent_bridge_checked":True,"runtime_restored_after_nested_exception":True,
        "completed_child_required_in_verifier":True,"child_validity_inherited_from_completed_receipt":True,
        "child_certificates_replayed":False,"gate_outputs":outputs,"proof_inputs":pins}
    b.exact(out/"verified.json",b.encoded(report))
    b.exact(b.HERE/"verified.json",b.encoded(report))
    completed=source.Family()
    try:
        assert completed.completed_receipt()==report
        expected=b.merge(pins,{str((b.HERE/"verified.json").relative_to(b.ROOT)):b.meta(b.HERE/"verified.json")})
        assert len(expected)==55 and completed.proof_inputs()==expected
        for _,root in roots:
            q,start=completed.start(root);assert q==30 and start.remaining==1
        with runtime.bounded_runtime():
            _,default_wait=completed.start(roots[0][1])
            move=min(d.BOARD-default_wait.x-default_wait.o)
            q,default_child=completed.step(default_wait,move)
            assert q is not None and isinstance(default_child,source._Continuation)
            assert default_child.child.owner is completed._child._owner and default_child.remaining==0
            assert completed._public() is api and completed._child._child._public() is api
            runtime.collect_and_check()
        assert runtime.state()==saved;completed.pin_check()
        default={"format":"ALTERNATE30-DIRECT341-H6-DEFAULT-CHECK-V1",
            "actual_no_argument_constructor_checked":True,"starts_checked":341,"handoffs_checked":1,
            "receipt":b.meta(b.HERE/"verified.json"),"proof_inputs":completed.proof_inputs(),
            "whole_H6_router_complete":False,"ordinary_opening_complete":False,"concrete_Lean_instance":False}
        b.exact(out/"default_contract.json",b.encoded(default))
    finally:completed.close()
    assert runtime.state()==saved
    return report

def main():
    parser=argparse.ArgumentParser()
    parser.add_argument("--authority-sha256",required=True);parser.add_argument("--output",type=Path,required=True)
    args=parser.parse_args();spec=b.authority(args.authority_sha256)
    def expired(*_):raise TimeoutError("Additional341 ordinary H6 verification budget")
    old=signal.signal(signal.SIGALRM,expired);signal.setitimer(signal.ITIMER_REAL,1800)
    try:
        report=run(spec,args.output.resolve())
        print(b.encoded({"format":report["format"],"runtime_H6_starts":341,"runtime_X7_interfaces":38533,
            "complete_local_H6_controller":True,"whole_H6_router_complete":False,
            "ordinary_opening_complete":False}).decode(),end="",flush=True)
    finally:signal.setitimer(signal.ITIMER_REAL,0);signal.signal(signal.SIGALRM,old)

if __name__=="__main__":main()
