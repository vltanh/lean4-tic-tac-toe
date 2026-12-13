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
import sys
import time
import types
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
    assert result.role==last["role"]
    if isinstance(previous,source._Wait):
        role=d.route(previous.x,previous.forced_q,xp)[0]
        expected=30 if xp==60 else 60
        assert answer==expected and last["role"]==role
        assert last["operation"]=="reply" and last["argument"]==xx
        assert last["q"]==previous.forced_q
        virtual=d.MAIN_BEFORE if role=="main60" else d.BROAD_BEFORE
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

def deepest_policy(state):
    child=state.child
    if state.role=="direct":
        child=child.child
    assert hasattr(child,"policy")
    return child,child.policy

def pre_public_reject(family,call):
    assert "_public" not in family.__dict__
    def forbidden(*args,**kwargs):
        raise RuntimeError("Invalid state reached a public hook")
    family._public=forbidden
    try:
        reject(call)
    finally:
        del family._public

def independent_geometry():
    lines=independent_lines()
    won=lambda x:any(edge<=x for edge in lines)
    holes=lambda x,o:{next(iter(edge-x)) for edge in lines if not edge&o and len(edge&x)==4}
    roots={}
    for edge in lines:
        child=edge|d.BASE
        if len(child)!=7 or child&d.MAIN_BEFORE:
            continue
        for q in sorted(child-d.BASE):
            x=child-{q}
            assert not won(x) and holes(x,d.BEFORE)=={q}
            assert not x&{30,60,90} and q not in {30,60,90}
            assert x not in roots
            roots[x]=q
    assert roots==d.ROOT_REPLY and len(roots)==44
    return lines,won,holes

def run(spec,out):
    assert out.resolve()==out and out.parent==b.HERE/"runs" and not out.exists()
    assert not (b.HERE/"complete.json").exists()
    started=time.monotonic()
    out.mkdir(parents=True)
    reject(source.Family)
    reject(lambda:source.Family(out))
    family=source.Family._for_verifier(out)
    assert family._receipt is None
    initial=b.merge(family._pins)
    b.recheck(initial)
    assert family._spec==spec
    runtime=family._public()
    saved=runtime.state()
    lines,won,holes=independent_geometry()
    geometry=d.geometry()
    assert geometry==b.expected_geometry(spec)
    geometry_report={**geometry,"independent_endpoint_lines_match":True,"proof_inputs":initial}
    b.exact(out/"geometry.json",b.encoded(geometry_report))
    counts=Counter();handoffs=hashlib.sha256();fixture_starts=[];fixtures=[]
    probes={};nested={};declines={};mutation_checks=[];guard_checks=[]
    with runtime.bounded_runtime():
        with observe(family) as last:
            for index,x,q in d.positions():
                answer,state=family.start(x)
                assert answer==q and state.x==x and state.o==d.BEFORE|{q}
                assert state.remaining==3 and state in family._issued
                assert holes(x,d.BEFORE)=={q} and not holes(x,state.o)
                assert not won(x) and not won(state.o)
                counts["starts"]+=1
                regular_first=None
                for xp in sorted(d.BOARD-x-state.o):
                    xx=x|{xp};assert not won(xx)
                    role,actual_reply,child_index=d.route(x,q,xp)
                    virtual=d.MAIN_BEFORE if role=="main60" else d.BROAD_BEFORE
                    assert not xx&virtual and not won(virtual)
                    assert holes(xx,virtual)=={q} and not holes(virtual,xx)
                    answer,result=family.step(state,xp)
                    inspect(family,state,xp,answer,result,last)
                    assert answer==actual_reply and result.role==role
                    counts["interfaces"]+=1;counts[role]+=1
                    counts[(role,result.child.remaining)]+=1
                    terminal=result.result if isinstance(result,source._Terminal) else "CONTINUE"
                    handoffs.update(b.encoded([index,xp,role,child_index,q,answer,result.child.remaining,terminal]))
                    if isinstance(result,source._Continuation):
                        probes.setdefault(role,result)
                        if result.remaining==2:
                            nested.setdefault(role,result)
                    if xp!=60 and regular_first is None:
                        regular_first=xp
                assert regular_first is not None
                fixture_starts.extend(((index,x,regular_first,False),(index,x,60,True)))
                if counts["starts"]%8==0:
                    runtime.collect_and_check()
            assert counts["starts"]==44 and counts["interfaces"]==4972
            assert {role:counts[role] for role in b.ROLES}==d.ROLE_COUNTS
            assert set(probes)==set(b.ROLES)
            assert {"finite26","finite22"}<=set(nested)

            for role,previous in sorted(nested.items()):
                _,node=deepest_policy(previous)
                candidates=[int(xp) for xp,pair in node["book"].items() if isinstance(pair[1],dict)]
                assert candidates
                xp=min(candidates)
                answer,middle=family.step(previous,xp)
                inspect(family,previous,xp,answer,middle,last)
                assert isinstance(middle,source._Continuation) and middle.remaining==1
                _,next_node=deepest_policy(middle)
                xp=min(map(int,next_node["book"]))
                answer,result=family.step(middle,xp)
                inspect(family,middle,xp,answer,result,last)
                assert result.remaining==0
                declines[role]=[2,1,0]

            for ordinal,(index,x,first_move,reverse) in enumerate(fixture_starts):
                _,state=family.start(x);calls=0;roles=set()
                while not isinstance(state,source._Terminal):
                    move=first_move if isinstance(state,source._Wait) else sorted(d.BOARD-state.x-state.o,reverse=reverse)[0]
                    answer,result=family.step(state,move)
                    inspect(family,state,move,answer,result,last)
                    roles.add(result.role);state=result;calls+=1
                    assert calls<=57
                assert len(roles)==1
                assert (state.result=="DRAW" and calls==57) or (state.result=="OWIN" and calls<=56)
                fixtures.append({"H6_index":index,"first_X7":first_move,"reverse":reverse,
                                 "role":next(iter(roles)),"calls":calls,"result":state.result})
                if ordinal%8==0:
                    runtime.collect_and_check()
            assert len(fixtures)==88
            assert Counter(row["role"] for row in fixtures)=={"main60":44,"direct":2,"finite26":20,"finite22":22}

            for role,probe in sorted(probes.items()):
                child,policy=deepest_policy(probe)
                xp=min(d.BOARD-probe.x-probe.o)
                saved_policy=policy
                object.__setattr__(child,"policy",b.read(b.encoded(policy)))
                try:
                    pre_public_reject(family,lambda:family.step(probe,xp))
                finally:
                    object.__setattr__(child,"policy",saved_policy)
                family._check_state(probe)
                mutation_checks.append(role+":equal_value_policy_replacement")

                if isinstance(policy,dict) and "book" in policy:
                    key=min(policy["book"],key=int);pair=policy["book"][key]
                    original=pair[0];pair[0]=(original+1)%125
                    label="finite_reply_mutation"
                else:
                    cert=policy["certificate"] if isinstance(policy,dict) else policy
                    pair=cert[1];original=pair[0];pair[0]=original^1
                    label="pure_mask_mutation"
                try:
                    pre_public_reject(family,lambda:family.step(probe,xp))
                finally:
                    pair[0]=original
                family._check_state(probe)
                mutation_checks.append(role+":"+label)

                if isinstance(policy,dict) and "book" in policy:
                    key=min(policy["book"],key=int);container=policy["book"];old=container[key]
                elif isinstance(policy,dict):
                    container=policy;key="certificate";old=container[key]
                else:
                    container=policy;key=1;old=container[key]
                container[key]=b.read(b.encoded(old))
                try:
                    pre_public_reject(family,lambda:family.step(probe,xp))
                finally:
                    container[key]=old
                family._check_state(probe)
                mutation_checks.append(role+":nested_container_identity")

                old_remaining=probe.remaining
                object.__setattr__(probe,"remaining",old_remaining+1)
                try:
                    pre_public_reject(family,lambda:family.step(probe,xp))
                finally:
                    object.__setattr__(probe,"remaining",old_remaining)
                family._check_state(probe)
                mutation_checks.append(role+":outer_field_mutation")
                old_x=child.x
                object.__setattr__(child,"x",frozenset())
                try:
                    pre_public_reject(family,lambda:family.step(probe,xp))
                finally:
                    object.__setattr__(child,"x",old_x)
                family._check_state(probe)
                mutation_checks.append(role+":child_field_mutation")
                answer,result=family.step(probe,xp)
                inspect(family,probe,xp,answer,result,last)
            assert len(mutation_checks)==20

            index,x,q=d.positions()[0]
            _,state=family.start(x);xp=min(d.BOARD-state.x-state.o)
            for invalid in (source._Wait(object(),state.x,state.o,state.forced_q,state.remaining),
                            source._Wait(family._owner,state.x,state.o,state.forced_q,state.remaining),object()):
                pre_public_reject(family,lambda invalid=invalid:family.step(invalid,xp))
            guard_checks.extend(("foreign_state","fabricated_issued_owner","wrong_state_type"))
            for invalid in (True,min(state.x),min(state.o),-1,125):
                pre_public_reject(family,lambda invalid=invalid:family.step(state,invalid))
            for invalid in ([],sorted(d.BASE),[True,0,1,2,3,120],
                            [0,1,30,60,90,120],sorted(x)+[next(iter(x))]):
                pre_public_reject(family,lambda invalid=invalid:family.start(invalid))
            guard_checks.extend(("illegal_X_move","outside_literal_start_domain"))
            probe=probes["main60"];provider=family._children["main60"];original=provider.step
            try:
                provider.step=lambda previous,move:(None,"DRAW")
                reject(lambda:family.step(probe,min(d.BOARD-probe.x-probe.o)))
            finally:
                provider.step=original
            guard_checks.append("premature_DRAW")

            before_modules=dict(sys.modules)
            name="_retiming44_deliberately_unbound_probe_v2"
            assert name not in sys.modules
            module=types.ModuleType(name);module.__file__=str(b.HERE/"unbound_probe.py")
            sys.modules[name]=module
            try:
                reject(lambda:family._public())
                for role in b.ROLES:
                    reject(lambda role=role:family._public(family._children[role]))
            finally:
                del sys.modules[name]
            assert all(sys.modules.get(name) is module for name,module in before_modules.items())
            guard_checks.append("cached_public_unbound_module")
            for role in b.ROLES:
                api=family._public(family._children[role])
                assert (api if role=="main60" else api.runtime) is runtime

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
        runtime.collect_and_check()
    assert runtime.state()==saved
    for role,child in family._children.items():
        api=family._apis[role]
        for name,value in api.Family.__dict__.items():
            if callable(value) and name!="_public":
                assert getattr(type(child),name) is getattr(api.Family,name),name
        if role=="direct":
            assert type(child._child) is api.source.Family
            for name in ("reply","step","_state","_pure","_pure_state","_issue","_open"):
                if hasattr(api.source.Family,name):
                    assert getattr(type(child._child),name) is getattr(api.source.Family,name)
    family.pin_check();b.recheck(initial)
    loaded=b.loaded_bound(initial);boundaries=family._boundaries
    remaining={role:{str(k):counts[(role,k)] for k in range(b.MAX_REMAINING[role]+1)
                     if counts[(role,k)]} for role in b.ROLES}
    family.close();family.close()
    reject(lambda:family.start(x));reject(lambda:family.step(state,xp))
    assert runtime.state()==saved
    runtime_report={"format":"RETIMING44-ORDINARY-RUNTIME-V2","frame":d.frame(),
        "runtime_H6_starts":44,"runtime_X7_interfaces":4972,"role_handoffs":d.ROLE_COUNTS,
        "remaining_counts":remaining,"nested_decrements":declines,"max_start_remaining":3,
        "handoff_sha256":handoffs.hexdigest(),"ordinary_fixtures":fixtures,
        "ordinary_terminal_kinds":sorted({row["result"] for row in fixtures}),
        "mutation_rejections":mutation_checks,"guard_rejections":guard_checks,
        "all_child_payload_identities_preserved":True,"inherited_policy_methods_unchanged":True,
        "ordinary_terminal_timing_checked":True,"premature_DRAW_rejected":True,
        "closed_foreign_and_fabricated_states_rejected":True,
        "runtime_restored_after_nested_exception":True,
        "loaded_repository_python":loaded,"proof_inputs":initial}
    b.exact(out/"runtime.json",b.encoded(runtime_report))
    outputs={str((out/name).relative_to(b.ROOT)):b.meta(out/name) for name in b.OUTPUTS}
    pins=b.merge(initial,outputs);b.recheck(pins)
    report={"format":"RETIMING44-ORDINARY-H6-COMPLETE-V2","complete_local_H6_controller":True,
        "frame":d.frame(),"whole_H6_router_complete":False,"ordinary_opening_complete":False,
        "concrete_Lean_instance":False,"runtime_H6_starts":44,"runtime_X7_interfaces":4972,
        "role_handoffs":d.ROLE_COUNTS,"max_start_remaining":3,"ordinary_fixture_count":88,
        "completed_child_inputs":boundaries,"child_validity_inherited_from_completed_receipts":True,
        "child_certificates_replayed":False,"gate_outputs":outputs,"handoff_sha256":handoffs.hexdigest(),
        "ordinary_fixtures":fixtures,"ordinary_terminal_kinds":runtime_report["ordinary_terminal_kinds"],
        "mutation_rejection_count":len(mutation_checks),"proof_inputs":pins,
        **{flag:True for flag in b.COMPLETION_FLAGS}}
    b.exact(out/"verified.json",b.encoded(report))
    explicit=source.Family(out)
    try:
        assert explicit.completed_receipt()==report
        expected=b.merge(pins)
        expected[str((out/"verified.json").relative_to(b.ROOT))]=b.meta(out/"verified.json")
        assert explicit.proof_inputs()==expected
        assert explicit.max_remaining()==3
    finally:
        explicit.close()
    descriptor={"format":"RETIMING44-ORDINARY-DEFAULT-V2","root":str(out.relative_to(b.ROOT)),
        "authority":b.meta(b.HERE/"authority.json"),"verified":b.meta(out/"verified.json")}
    b.exact(b.HERE/"complete.json",b.encoded(descriptor))
    completed=source.Family()
    try:
        assert completed.completed_receipt()==report
        expected[str((b.HERE/"complete.json").relative_to(b.ROOT))]=b.meta(b.HERE/"complete.json")
        assert completed.proof_inputs()==b.merge(expected)
        with runtime.bounded_runtime():
            for _,root,reply in d.positions():
                q,state=completed.start(root)
                assert q==reply and state.remaining==3
        contract={"format":"RETIMING44-ORDINARY-DEFAULT-CHECK-V2",
            "actual_explicit_constructor_checked":True,"actual_no_argument_constructor_checked":True,
            "starts_checked":44,"receipt":b.meta(out/"verified.json"),
            "proof_inputs":completed.proof_inputs(),"ordinary_opening_complete":False,
            "concrete_Lean_instance":False}
        b.exact(out/"default_contract.json",b.encoded(contract))
    finally:
        completed.close()
    assert runtime.state()==saved
    performance={"format":"RETIMING44-ORDINARY-PERFORMANCE-V2","seconds":time.monotonic()-started,
        "rss_kib":b.rss(),"fresh_explicit_default_passed":True,"fresh_no_argument_default_passed":True,
        "runtime_restored":True,"child_certificates_replayed":False}
    b.exact(out/"performance.json",b.encoded(performance))
    return report

def main():
    parser=argparse.ArgumentParser()
    parser.add_argument("--authority-sha256",required=True)
    parser.add_argument("--output",type=Path,required=True)
    args=parser.parse_args()
    spec=b.authority(args.authority_sha256)
    report=run(spec,args.output.resolve())
    print(b.encoded({"format":report["format"],"runtime_X7_interfaces":4972,
        "complete_local_H6_controller":True,"ordinary_opening_complete":False}).decode(),end="",flush=True)

if __name__=="__main__":
    main()
