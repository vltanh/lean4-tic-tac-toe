"""Exhaust the literal 4-root O6=30 interfaces over completed H7 providers."""
if not __debug__:raise RuntimeError("Assertions required")
from collections import Counter
from contextlib import contextmanager
from itertools import combinations,product
from math import comb
from pathlib import Path
import argparse
import gc
import hashlib
import signal
import sys
import time
import types
import weakref
if __package__:
    from . import common as b
    from . import source
else:
    import common as b
    import source
d=b.d

def reject(call):
    try:call()
    except (AssertionError,FileNotFoundError):return
    raise AssertionError("Invalid subset controller call accepted")

def digest_rows(rows):
    h=hashlib.sha256()
    for row in rows:h.update(b.encoded(row))
    return h.hexdigest()

def independent_lines():
    result=set()
    for delta in product((-1,0,1),repeat=3):
        if delta==(0,0,0) or next(v for v in delta if v)!=1:continue
        for a in product(range(5),repeat=3):
            if any(not 0<=a[j]+4*delta[j]<5 for j in range(3)):continue
            result.add(frozenset(sum((a[j]+k*delta[j])*(25,5,1)[j] for j in range(3))
                                 for k in range(5)))
    assert len(result)==109 and result==set(d.LINES)
    return result

@contextmanager
def observe(family):
    last={}
    for role,child in family._children.items():
        assert "reply" not in child.__dict__ and "step" not in child.__dict__
        def reply(x,role=role,original=child.reply):
            q,value=original(x)
            last.clear();last.update(role=role,operation="reply",argument=x,q=q,value=value)
            return q,value
        def step(state,xp,role=role,original=child.step):
            q,value=original(state,xp)
            last.clear();last.update(role=role,operation="step",argument=state,xp=xp,q=q,value=value)
            return q,value
        child.reply=reply;child.step=step
    try:yield last
    finally:
        for role,child in family._children.items():
            del child.reply;del child.step
            assert child.reply.__func__ is family._apis[role].Family.reply
            assert child.step.__func__ is family._apis[role].Family.step

def inspect(family,previous,xp,answer,result,last):
    xx=previous.x|{xp}
    assert not d.won(xx)
    assert result.child is last["value"] and result.role==last["role"]
    if type(previous) is source._Wait:
        role,index,local=d.route(xx)
        assert result.role==role and last["operation"]=="reply" and last["argument"]==xx
    else:
        role=previous.role
        assert last["role"]==role and last["operation"]=="step"
        assert last["argument"] is previous.child and last["xp"]==xp
    assert answer==last["q"] and result.x==xx
    assert result.child.owner is family._children[role]._owner
    assert result.child.x==xx and result.child.o==result.o
    if answer is None:
        assert type(result) is source._Terminal and result.result=="DRAW"
        assert result.o==previous.o and xx|result.o==d.BOARD
        assert len(xx)==63 and len(result.o)==62
        assert not d.won(result.o)
    else:
        assert type(answer) is int and answer in d.BOARD-xx-previous.o
        assert result.o==previous.o|{answer}
        assert (type(result) is source._Terminal)==d.won(result.o)
        if type(result) is source._Terminal:assert result.result=="OWIN"
    if type(result) is source._Terminal:reject(lambda:family.step(result,0))
    elif previous.remaining:assert result.remaining<previous.remaining
    else:assert result.remaining==0

def invoke(family,previous,xp,last):
    last.clear()
    q,result=family.step(previous,xp)
    inspect(family,previous,xp,q,result,last)
    return q,result

def deepest_policy(state):
    child=state.child.child if state.role=="direct" else state.child
    assert hasattr(child,"policy")
    return child,child.policy

def inherited(family):
    for role,child in family._children.items():
        api=family._apis[role]
        assert set(type(child).__dict__)-{"__module__","__doc__"}=={"_public"}
        for name,value in api.Family.__dict__.items():
            if callable(value) and name!="_public":
                assert getattr(type(child),name) is getattr(api.Family,name),name
        if role=="direct":
            assert type(child._child) is api.source.Family
            assert child._child_public.__func__ is api.source.Family._public
    assert family.start.__func__ is source.Family.start and family.step.__func__ is source.Family.step

@contextmanager
def authenticated_public_phase(family,pins):
    """Temporarily cache authenticated lookups; all policy methods stay unchanged."""
    assert "_public" not in family.__dict__ and type(family) is source.Family
    original=family._public;runtime=original()
    bound_pins=family._pins;assert bound_pins==pins
    apis={role:original(child) for role,child in family._children.items()}
    assert all(api.runtime is runtime for api in apis.values())
    names=("start","step","_adopt","_issue","_seal","_check_state","_child_value")
    methods=tuple(getattr(source.Family,name) for name in names)
    classes={role:tuple((name,value) for name,value in api.Family.__dict__.items()
                         if callable(value) and name!="_public")
             for role,api in family._apis.items()}
    primitives={role:(api.pure_policy,api.pure_step,api.flat,api.v.local_setup,api.v.check_cert,
                      api.response.defensive_response) for role,api in apis.items()}
    inherited(family);family.pin_check();b.loaded_bound(pins);b.recheck(pins)
    def cached(child=None):
        assert not family._closed and family._runtime is runtime and family._pins is bound_pins
        assert tuple(getattr(source.Family,name) for name in names)==methods
        assert family.start.__func__ is methods[0] and family.step.__func__ is methods[1]
        if child is None:return runtime
        roles=[role for role,value in family._children.items() if value is child]
        assert len(roles)==1
        role=roles[0];api=apis[role]
        assert family._public_apis[role] is api and api.runtime is runtime
        assert tuple((name,value) for name,value in family._apis[role].Family.__dict__.items()
                     if callable(value) and name!="_public")==classes[role]
        assert (api.pure_policy,api.pure_step,api.flat,api.v.local_setup,api.v.check_cert,
                api.response.defensive_response)==primitives[role]
        return api
    family._public=cached
    try:yield runtime
    finally:
        installed=family.__dict__.get("_public") is cached
        if "_public" in family.__dict__:del family._public
        assert installed and family._public.__func__ is source.Family._public
        assert tuple(getattr(source.Family,name) for name in names)==methods
        assert original() is runtime
        for role,child in family._children.items():assert original(child) is apis[role]
        inherited(family);family.pin_check();b.loaded_bound(pins);b.recheck(pins)

def pre_public_reject(family,call):
    assert "_public" not in family.__dict__
    def forbidden(*args,**kwargs):raise RuntimeError("Invalid state reached a public hook")
    family._public=forbidden
    try:reject(call)
    finally:del family._public

def geometry(spec,out,family,pins):
    lines=independent_lines()
    won=lambda x:any(edge<=x for edge in lines)
    holes=lambda x,o:{next(iter(edge-x)) for edge in lines if not edge&o and len(edge&x)==4}
    live=lambda x,o:max((len(edge&x) for edge in lines if not edge&o),default=0)
    variables=tuple(sorted(d.BOARD-d.BASE-d.AFTER))
    global_variables=tuple(sorted(d.BOARD-d.GLOBAL_BASE-d.BEFORE))
    assert len(variables)==115 and len(global_variables)==117
    rank={p:i for i,p in enumerate(variables)}
    grank={p:i for i,p in enumerate(global_variables)}
    def triple(x,base,ranks):
        a,z,c=sorted(ranks[p] for p in x-base)
        return a+comb(z,2)+comb(c,3)
    allpairs={triple(d.BASE|{a,z},d.GLOBAL_BASE,grank):d.BASE|{a,z}
              for a,z in combinations(variables,2)}
    assert len(allpairs)==6555
    assert all(allpairs[index]==x for index,x in d.ROOT_BY_INDEX.items())
    assert len(set(allpairs)-set(d.ROOT_BY_INDEX))==6551 and 131268 not in d.ROOT_BY_INDEX
    counts=Counter();distinct={role:set() for role in b.ROLES};first={}
    hist6=[0]*5;hist7=[0]*5;forced6=forced7=0
    ih=hashlib.sha256();rh=hashlib.sha256()
    for index,a,z in d.ROOT_ROWS:
        x=d.BASE|{a,z}
        assert len(x)==6 and triple(x,d.GLOBAL_BASE,grank)==index
        assert not x&d.BEFORE and d.O6 not in x|d.BEFORE
        assert not won(x) and not won(d.BEFORE) and not won(d.AFTER)
        before=holes(x,d.BEFORE);assert before<={30}
        forced6+=bool(before);assert not holes(x,d.AFTER)
        hist6[live(x,d.AFTER)]+=1
        rh.update(b.encoded([index,sorted(x),30]))
        children=0
        for xp in sorted(d.BOARD-x-d.AFTER):
            xx=x|{xp};assert not won(xx)
            i=triple(xx,d.BASE,rank);role,j,local=d.route(xx)
            assert i==j and d._FLAGS[i]==b.ROLES.index(role)+1
            hs=holes(xx,d.AFTER);assert len(hs)<=1
            hist7[live(xx,d.AFTER)]+=1;forced7+=bool(hs)
            counts[role]+=1;distinct[role].add(i);children+=1
            first.setdefault(role,{"H6_index":index,"x6":sorted(x),"X7_move":xp,
                                  "H7_index":i,"local_H7_index":local})
            ih.update(b.encoded([index,xp,role,i,local]))
        assert children==113
    expected=b.expected_geometry(spec)
    actual={"runtime_H6_starts":len(d.ROOT_ROWS),"runtime_X7_interfaces":sum(counts.values()),
        "role_handoffs":{role:counts[role] for role in b.ROLES},
        "distinct_H7_children":{role:len(distinct[role]) for role in b.ROLES},
        "H6_after_O6_live_max":hist6,"H7_live_max":hist7,
        "forced_O6_starts":forced6,"forced_X7_children":forced7,
        "first_interface_by_role":first,"root_transcript_sha256":rh.hexdigest(),
        "interface_transcript_sha256":ih.hexdigest()}
    for key,value in actual.items():assert expected[key]==value,key
    report={"format":"O30-H6-4-GEOMETRY-RECEIPT-V1","frame":d.frame(),**actual,
        "independent_direction_lines_match":True,"all_earlier_terminals_checked":True,
        "all_legal_children_present":True,"outside_selected_pair_frame":6551,
        "hard_alternative_disjoint":True,"proof_inputs":pins}
    b.recheck(pins);b.exact(out/"geometry.json",b.encoded(report));return report

def runtime_batch(spec,out,number,family,pins):
    rows=b.runtime_roots(number);expected=b.expected_interfaces(spec)["runtime_batches"][number]
    runtime=family._public();saved=runtime.state();counts=Counter()
    ih=hashlib.sha256();hh=hashlib.sha256();counter_hash=hashlib.sha256()
    remaining=Counter()
    with runtime.bounded_runtime(), authenticated_public_phase(family,pins):
        with observe(family) as last:
            for index,a,z in rows:
                x=d.BASE|{a,z};q,pending=family.start(x)
                assert q==30 and pending.x==x and pending.o==d.AFTER and pending.remaining==3
                assert pending.owner is family._owner and type(pending) is source._Wait
                counts["starts"]+=1
                for xp in sorted(d.BOARD-x-d.AFTER):
                    role,i,local=d.route(x|{xp})
                    q,state=invoke(family,pending,xp,last)
                    assert state.role==role and type(state) is source._Continuation
                    child,_=deepest_policy(state);kind=child.kind
                    assert kind in ("pure","finite","counter")
                    assert state.remaining==child.remaining
                    ih.update(b.encoded([index,xp,role,i,local]))
                    hh.update(b.encoded([index,xp,role,i,local,q,state.remaining,kind]))
                    counts["interfaces"]+=1;counts[role]+=1;remaining[str(state.remaining)]+=1
                    if role in ("primary","primary002","primary004","primary005","primary006","primary007","primary008","primary009","primary010","primary011","alternate"):
                        forced=34 if role in ("primary","primary002","primary004","primary005","primary006","primary007","primary008","primary009","primary010","primary011") else 32
                        assert kind=="counter" and state.remaining==1
                        q,result=invoke(family,state,forced,last)
                        assert type(result) is source._Continuation and result.remaining==0
                        assert result.child.kind=="pure"
                        counts["forced_counter_handoffs"]+=1
                        counter_hash.update(b.encoded([index,xp,role,forced,q,"pure"]))
                        deviation=min(d.BOARD-state.x-state.o-{forced})
                        q,terminal=invoke(family,state,deviation,last)
                        assert q==forced and type(terminal) is source._Terminal
                        assert terminal.result=="OWIN" and d.won(terminal.o) and terminal.remaining==0
                        counts["actual_OWIN_samples"]+=1
                        counter_hash.update(b.encoded([index,xp,role,deviation,q,"OWIN"]))
                if counts["starts"]%16==0:runtime.collect_and_check()
        runtime.collect_and_check()
    assert runtime.state()==saved
    actual={"number":number,"first_root":rows[0][0],"last_root":rows[-1][0],
        "H6_roots":counts["starts"],"interfaces":counts["interfaces"],
        "role_handoffs":{role:counts[role] for role in b.ROLES},
        "forced_counter_handoffs":counts["forced_counter_handoffs"],
        "actual_OWIN_samples":counts["actual_OWIN_samples"],
        "interface_sha256":ih.hexdigest(),"handoff_sha256":hh.hexdigest()}
    assert actual==expected
    report={"format":"O30-H6-4-RUNTIME-BATCH-V1","frame":d.frame(),**actual,
        "reply_remaining_counts":dict(sorted(remaining.items())),
        "counter_callback_sha256":counter_hash.hexdigest(),
        "all_child_payload_identities_preserved":True,"inherited_policy_methods_unchanged":True,
        "ordinary_terminal_timing_checked":True,"runtime_restored":True,
        "runtime_access_scope":"authenticated_cache_inside_bounded_batches",
        "strict_rehash_at_every_runtime_callback":False,
        "strict_public_and_input_checks_at_boundaries":True,
        "all110_counter_deviations_replayed_here":False,"proof_inputs":pins}
    b.recheck(pins);b.exact(out/f"runtime-{number:03d}.json",b.encoded(report));return report

def flat(value):
    return (type(value) is list and len(value)==2 and type(value[0]) is int and value[0] in (0,1,2)
        and type(value[1]) is list and len(value[1])==5
        and all(type(h) is int and 0<=h<1<<25 for h in value[1]))

def finite_walk(family,state,node,role,index,path,last,counts,callbacks,terminals):
    assert type(state) is source._Continuation and state.role==role
    assert state.remaining in (1,2) and state.child.kind=="finite"
    assert state.child.policy is node
    assert set(node)=={"x","o","book","unknown"} and node["unknown"]==[]
    assert node["x"]==sorted(state.x) and node["o"]==sorted(state.o)
    assert set(node["book"])=={str(xp) for xp in d.BOARD-state.x-state.o}
    counts["nodes"]+=1
    for xp in sorted(d.BOARD-state.x-state.o):
        expected_q,expected_child=node["book"][str(xp)]
        q,result=invoke(family,state,xp,last)
        assert q==expected_q and result.remaining<state.remaining
        kind="OWIN" if expected_child=="OWIN" else "pure" if flat(expected_child) else "finite"
        after=state.remaining-1 if kind=="finite" else 0
        assert result.remaining==after
        callbacks.update(b.encoded([role,index,path,xp,q,kind,state.remaining,after]))
        counts["callbacks"]+=1
        if kind=="finite":
            assert type(result) is source._Continuation and result.child.policy is expected_child
            assert not d.won(result.o)
            finite_walk(family,result,expected_child,role,index,path+[xp],last,counts,callbacks,terminals)
        else:
            if kind=="OWIN":
                assert type(result) is source._Terminal and result.result=="OWIN"
                assert result.child.kind=="OWIN" and result.child.policy=="OWIN"
            else:
                assert flat(expected_child)
                payload=result.child.policy
                assert payload["mode"]=="pure" and payload["remaining"]==0
                assert payload["x"]==sorted(result.x) and payload["o"]==sorted(result.o)
                assert payload["certificate"]==expected_child
                assert result.child.kind==("pure" if role=="narrow" else "OWIN" if d.won(result.o) else "pure")
            terminals.update(b.encoded([role,index,path+[xp],q,kind,expected_child]))
            counts[kind]+=1

def fixture_start(family,record,last):
    assert record["H6_index"]==d.global_index(record["x6"])
    q,pending=family.start(record["x6"])
    assert q==30 and pending.remaining==3
    q,state=invoke(family,pending,record["X7_move"],last)
    assert q==record["expected_O7"] and state.role==record["role"]
    assert d.route(state.x)==(record["role"],record["H7_index"],record["provider_H7_index"])
    child,_=deepest_policy(state)
    assert state.remaining==record["expected_remaining"] and child.kind==record["expected_kind"]
    assert type(state) is source._Continuation
    return state

def fixtures(spec,out,family,pins):
    expected=b.expected_interfaces(spec);plan=b.expected_fixture_plan(spec)
    runtime=family._public();saved=runtime.state()
    callbacks=hashlib.sha256();terminals=hashlib.sha256();counts=Counter()
    finite_reports=[];plays=[];nested={}
    with runtime.bounded_runtime(), authenticated_public_phase(family,pins):
        with observe(family) as last:
            for record in expected["reachable_finite_entries"]:
                state=fixture_start(family,record,last)
                row,item=family._children[state.role]._row(record["provider_H7_index"])
                assert {"bytes":item["bytes"],"sha256":item["sha256"]}==record["entry"]
                assert state.child.policy==row["node"]
                local=Counter()
                finite_walk(family,state,state.child.policy,state.role,record["H7_index"],[],
                            last,local,callbacks,terminals)
                actual={key:local[key] for key in ("nodes","callbacks","pure","OWIN")}
                assert actual==record["statistics"]
                counts.update(local)
                finite_reports.append({"role":state.role,"H7_index":record["H7_index"],"statistics":actual})
                runtime.collect_and_check()
            for record in plan:
                state=fixture_start(family,record,last);calls=1;prefix=list(record["forced_prefix"])
                step_hash=hashlib.sha256()
                step_hash.update(b.encoded([record["X7_move"],record["expected_O7"],
                    sorted(state.x),sorted(state.o),state.remaining,"CONTINUE"]))
                depths=[state.remaining]
                while type(state) is not source._Terminal:
                    xp=prefix.pop(0) if prefix else sorted(d.BOARD-state.x-state.o,
                                                          reverse=record["style"]=="highest")[0]
                    assert xp in d.BOARD-state.x-state.o
                    q,result=invoke(family,state,xp,last);calls+=1
                    assert result.role==record["role"] and calls<=57
                    label=result.result if type(result) is source._Terminal else "CONTINUE"
                    step_hash.update(b.encoded([xp,q,sorted(result.x),sorted(result.o),result.remaining,label]))
                    if result.remaining!=depths[-1]:depths.append(result.remaining)
                    state=result
                assert not prefix
                assert (state.result=="DRAW" and calls==57) or (state.result=="OWIN" and calls<=56)
                if depths[:3]==[2,1,0]:nested.setdefault(state.role,[]).append(record["H7_index"])
                plays.append({"id":record["id"],"H6_index":record["H6_index"],"X7_move":record["X7_move"],
                    "role":state.role,"H7_index":record["H7_index"],"calls":calls,"result":state.result,
                    "remaining_path":depths,"step_sha256":step_hash.hexdigest()})
                if record["id"]%4==0:runtime.collect_and_check()
        runtime.collect_and_check()
    assert runtime.state()==saved
    assert len(plays)==b.FIXTURES and {role:sorted(set(indices)) for role,indices in nested.items()}=={}
    assert counts["nodes"]==expected["finite_nodes"] and counts["callbacks"]==expected["finite_callbacks"]
    assert counts["pure"]==expected["finite_pure_terminals"] and counts["OWIN"]==expected["finite_OWIN_terminals"]
    assert callbacks.hexdigest()==expected["finite_callback_sha256"]
    assert terminals.hexdigest()==expected["finite_terminal_sha256"]
    report={"format":"O30-H6-4-FIXTURES-V1","frame":d.frame(),"reachable_finite_entries":finite_reports,
        "finite_nodes":counts["nodes"],"finite_callbacks":counts["callbacks"],
        "finite_pure_terminals":counts["pure"],"finite_OWIN_terminals":counts["OWIN"],
        "finite_terminals":counts["pure"]+counts["OWIN"],
        "finite_callback_sha256":callbacks.hexdigest(),"finite_terminal_sha256":terminals.hexdigest(),
        "ordinary_fixtures":plays,"ordinary_fixture_count":len(plays),
        "ordinary_terminal_kinds":sorted({row["result"] for row in plays}),
        "nested_decrements":{role:sorted(set(indices)) for role,indices in sorted(nested.items())},
        "all_child_payload_identities_preserved":True,"all_reachable_finite_entries_wrapped":True,
        "ordinary_terminal_timing_checked":True,"runtime_restored":True,
        "runtime_access_scope":"authenticated_cache_inside_bounded_batches",
        "strict_rehash_at_every_runtime_callback":False,
        "strict_public_and_input_checks_at_boundaries":True,"proof_inputs":pins}
    b.recheck(pins);b.exact(out/"fixtures.json",b.encoded(report));return report

def guards(spec,out,family,pins):
    runtime=family._public();saved=runtime.state();plan=b.expected_fixture_plan(spec)
    first={};mutations=[];checks=[];outside=0
    for record in plan:first.setdefault(record["role"],record)
    assert set(first)=={role for role in b.ROLES if d.ROLE_COUNTS[role]}
    with runtime.bounded_runtime():
        with observe(family) as last:
            for role,record in first.items():
                probe=fixture_start(family,record,last);child,policy=deepest_policy(probe)
                xp=min(d.BOARD-probe.x-probe.o)
                original=child.policy
                object.__setattr__(child,"policy",b.read(b.encoded(policy)))
                try:pre_public_reject(family,lambda:family.step(probe,xp))
                finally:object.__setattr__(child,"policy",original)
                family._check_state(probe);mutations.append(role+":equal_value_policy_replacement")
                if isinstance(policy,dict) and "book" in policy:
                    key=min(policy["book"],key=int);pair=policy["book"][key]
                    old=pair[0];pair[0]=(old+1)%125;label="finite_reply_mutation"
                else:
                    assert isinstance(policy,dict) and "certificate" in policy
                    pair=policy["certificate"][1];old=pair[0];pair[0]=old^1;label="pure_mask_mutation"
                try:pre_public_reject(family,lambda:family.step(probe,xp))
                finally:pair[0]=old
                family._check_state(probe);mutations.append(role+":"+label)
                if "book" in policy:key=min(policy["book"],key=int);container=policy["book"]
                else:key="certificate";container=policy
                old=container[key];container[key]=b.read(b.encoded(old))
                try:pre_public_reject(family,lambda:family.step(probe,xp))
                finally:container[key]=old
                family._check_state(probe);mutations.append(role+":nested_container_identity")
                old=probe.remaining;object.__setattr__(probe,"remaining",old+1)
                try:pre_public_reject(family,lambda:family.step(probe,xp))
                finally:object.__setattr__(probe,"remaining",old)
                family._check_state(probe);mutations.append(role+":outer_field_mutation")
                old=child.x;object.__setattr__(child,"x",frozenset())
                try:pre_public_reject(family,lambda:family.step(probe,xp))
                finally:object.__setattr__(child,"x",old)
                family._check_state(probe);mutations.append(role+":child_field_mutation")
                invoke(family,probe,xp,last)
            assert len(mutations)==25
            record=plan[0];_,pending=family.start(record["x6"])
            xp=min(d.BOARD-pending.x-pending.o)
            for invalid in (source._Wait(object(),pending.x,pending.o,pending.remaining),
                            source._Wait(family._owner,pending.x,pending.o,pending.remaining),object()):
                pre_public_reject(family,lambda invalid=invalid:family.step(invalid,xp))
            checks.extend(("foreign_owner","fabricated_issued_owner","wrong_state_type"))
            for invalid in (True,min(pending.x),min(pending.o),-1,125):
                pre_public_reject(family,lambda invalid=invalid:family.step(pending,invalid))
            for invalid in ([],sorted(d.BASE),[True,0,1,20,60,120],sorted(pending.x)+[min(pending.x)]):
                pre_public_reject(family,lambda invalid=invalid:family.start(invalid))
            for index,x in d.pair_positions():
                if index not in d.ROOT_BY_INDEX:
                    pre_public_reject(family,lambda x=x:family.start(x));outside+=1
            assert outside==6551
            checks.extend(("illegal_X_move","malformed_start","all6551_outside_pair_roots"))
            other=source.Family._for_verifier(out)
            try:
                _,foreign=other.start(record["x6"])
                pre_public_reject(family,lambda:family.step(foreign,xp))
            finally:other.close()
            checks.append("actual_foreign_family_state")
            probe=fixture_start(family,first["direct"],last)
            provider=family._children["direct"];original=provider.step
            try:
                provider.step=lambda previous,move:(None,previous)
                reject(lambda:family.step(probe,min(d.BOARD-probe.x-probe.o)))
            finally:provider.step=original
            checks.append("premature_DRAW")
        for role in b.ROLES:assert family._public(family._children[role]).runtime is runtime
        reject(lambda:family._public(object()));checks.append("foreign_public_child")
        before_modules=dict(sys.modules)
        name="_o30_h64_unbound_probe"
        assert name not in sys.modules
        module=types.ModuleType(name);module.__file__=str(b.HERE/"unbound_probe.py")
        sys.modules[name]=module
        try:
            reject(family._public)
            for role in b.ROLES:reject(lambda role=role:family._public(family._children[role]))
        finally:del sys.modules[name]
        assert all(sys.modules.get(name) is item for name,item in before_modules.items())
        checks.append("strict_public_unbound_module")
        inside=runtime.state()
        class Probe(Exception):pass
        try:
            with authenticated_public_phase(family,pins):
                with runtime.bounded_runtime():
                    with runtime.bounded_runtime():raise Probe()
        except Probe:pass
        assert "_public" not in family.__dict__ and runtime.state()==inside
        checks.append("cache_and_nested_runtime_exception_restored")
        with authenticated_public_phase(family,pins):
            child=family._children["direct"];api=family._public(child);original=api.pure_step
            try:
                api.pure_step=lambda *args:None
                reject(lambda:family._public(child))
            finally:api.pure_step=original
        checks.append("cached_pure_primitive_identity")
        try:
            try:
                with authenticated_public_phase(family,pins):
                    sys.modules[name]=module
            except AssertionError:pass
            else:raise AssertionError("Unbound module escaped cached phase boundary")
        finally:sys.modules.pop(name,None)
        assert "_public" not in family.__dict__
        family.pin_check();b.loaded_bound(pins);b.recheck(pins)
        checks.append("cached_phase_boundary_unbound_module")
        runtime.collect_and_check()
    assert runtime.state()==saved
    inherited(family);family.pin_check()
    loaded=b.loaded_bound(pins)
    family.close();family.close()
    reject(lambda:family.start(record["x6"]));reject(lambda:family.step(pending,xp))
    checks.append("closed_family")
    report={"format":"O30-H6-4-GUARDS-V1","frame":d.frame(),
        "mutation_rejections":mutations,"mutation_rejection_count":25,
        "guard_rejections":checks,"outside_pair_roots_rejected":outside,
        "issued_mutations_and_invalid_start_X_calls_rejected_before_public":True,"inherited_policy_methods_unchanged":True,
        "runtime_restored_after_nested_exception":True,"premature_DRAW_rejected":True,
        "cached_phase_boundary_module_rejection_checked":True,
        "all_role_hooks_authenticated":True,"loaded_repository_python":loaded,"proof_inputs":pins}
    b.recheck(pins);b.exact(out/"guards.json",b.encoded(report));return report

def release_closed_family(family):
    # Verifier-only disposal: no live policy, source method or evidence value is changed.
    assert type(family) is source.Family and not family._closed
    children=tuple(weakref.ref(child) for child in family._children.values())
    family.close()
    assert family._closed and not family._children and not family._issued
    # The caller and dynamic provider classes may still hold this closed object.
    # Drop its receipt/API maps before constructing another independent family.
    family.__dict__.clear();family._closed=True
    gc.collect()
    assert all(ref() is None for ref in children),"Closed provider retained"
    family.close()  # Production close remains idempotent after disposal.


def aggregate(spec,out,family,pins):
    expected=b.expected_interfaces(spec);geometry_report=b.load(out/"geometry.json")
    assert geometry_report["format"]=="O30-H6-4-GEOMETRY-RECEIPT-V1"
    assert geometry_report["proof_inputs"]==pins and geometry_report["frame"]==d.frame()
    assert geometry_report["interface_transcript_sha256"]==expected["interface_sha256"]
    assert geometry_report["role_handoffs"]==d.ROLE_COUNTS
    assert geometry_report["all_earlier_terminals_checked"] is True
    assert geometry_report["all_legal_children_present"] is True
    batches=[];counts=Counter();roles=Counter();remaining=Counter();batch_rows=[]
    for n in range(b.RUNTIME_BATCHES):
        value=b.load(out/f"runtime-{n:03d}.json")
        assert value["format"]=="O30-H6-4-RUNTIME-BATCH-V1"
        assert value["proof_inputs"]==pins and value["frame"]==d.frame()
        for key,wanted in expected["runtime_batches"][n].items():assert value[key]==wanted,key
        for flag in ("all_child_payload_identities_preserved","inherited_policy_methods_unchanged",
                     "ordinary_terminal_timing_checked","runtime_restored",
                     "strict_public_and_input_checks_at_boundaries"):
            assert value[flag] is True,flag
        assert value["runtime_access_scope"]=="authenticated_cache_inside_bounded_batches"
        assert value["strict_rehash_at_every_runtime_callback"] is False
        assert value["all110_counter_deviations_replayed_here"] is False
        assert sum(value["reply_remaining_counts"].values())==value["interfaces"]
        counts.update({k:value[k] for k in ("H6_roots","interfaces","forced_counter_handoffs","actual_OWIN_samples")})
        roles.update(value["role_handoffs"]);remaining.update(value["reply_remaining_counts"])
        batch_rows.append([n,value["first_root"],value["last_root"],value["interface_sha256"],
                           value["handoff_sha256"],value["counter_callback_sha256"]])
        batches.append(value)
    assert counts=={"H6_roots":4,"interfaces":452,
                    "forced_counter_handoffs":164,"actual_OWIN_samples":164}
    assert dict(roles)==d.ROLE_COUNTS and dict(remaining)==expected["reply_remaining_counts"]
    plays=b.load(out/"fixtures.json");guard=b.load(out/"guards.json")
    assert plays["format"]=="O30-H6-4-FIXTURES-V1" and guard["format"]=="O30-H6-4-GUARDS-V1"
    assert plays["proof_inputs"]==guard["proof_inputs"]==pins
    assert plays["frame"]==guard["frame"]==d.frame()
    assert plays["runtime_access_scope"]=="authenticated_cache_inside_bounded_batches"
    assert plays["strict_rehash_at_every_runtime_callback"] is False
    assert plays["strict_public_and_input_checks_at_boundaries"] is True
    for key in ("finite_nodes","finite_callbacks","finite_pure_terminals","finite_OWIN_terminals",
                "finite_terminals","finite_callback_sha256","finite_terminal_sha256"):
        assert plays[key]==expected[key],key
    assert len(plays["reachable_finite_entries"])==0 and plays["ordinary_fixture_count"]==b.FIXTURES
    assert {k:sorted(set(v)) for k,v in plays["nested_decrements"].items()}==plays["nested_decrements"]
    assert plays["nested_decrements"]=={}
    assert plays["all_child_payload_identities_preserved"] is True
    assert plays["all_reachable_finite_entries_wrapped"] is True and plays["runtime_restored"] is True
    assert plays["ordinary_terminal_timing_checked"] is True
    plan=b.expected_fixture_plan(spec)
    for record,play in zip(plan,plays["ordinary_fixtures"],strict=True):
        for key in ("id","H6_index","X7_move","role","H7_index"):assert play[key]==record[key],key
        assert play["result"] in ("OWIN","DRAW") and 1<=play["calls"]<=57
        assert (play["result"]=="DRAW" and play["calls"]==57) or (play["result"]=="OWIN" and play["calls"]<=56)
    assert plays["ordinary_terminal_kinds"]==sorted({x["result"] for x in plays["ordinary_fixtures"]})
    assert guard["mutation_rejection_count"]==len(guard["mutation_rejections"])==25
    assert len(set(guard["mutation_rejections"]))==25 and guard["outside_pair_roots_rejected"]==6551
    assert Counter(label.split(":")[0] for label in guard["mutation_rejections"])=={role:5 for role in b.ROLES if d.ROLE_COUNTS[role]}
    for flag in ("issued_mutations_and_invalid_start_X_calls_rejected_before_public","inherited_policy_methods_unchanged",
                 "runtime_restored_after_nested_exception","premature_DRAW_rejected",
                 "cached_phase_boundary_module_rejection_checked","all_role_hooks_authenticated"):
        assert guard[flag] is True,flag
    outputs={str((out/name).relative_to(b.ROOT)):b.meta(out/name) for name in b.OUTPUTS}
    proof_inputs=b.merge(pins,outputs);b.recheck(proof_inputs)
    report={"format":"O30-H6-4-COMPLETE-V1","complete_source":True,
        "complete_local_H6_controller":True,"frame":d.frame(),"whole_H6_router_complete":False,
        "ordinary_opening_complete":False,"concrete_Lean_instance":False,
        "runtime_H6_starts":4,"runtime_X7_interfaces":452,"runtime_batches":b.RUNTIME_BATCHES,
        "role_handoffs":d.ROLE_COUNTS,"provider_domain_sizes":d.PROVIDER_DOMAINS,
        "reply_remaining_counts":dict(sorted(remaining.items())),"max_start_remaining":3,
        "forced_counter_handoffs":164,"actual_counter_OWIN_samples":164,
        "all110_counter_deviations_replayed_here":False,
        "reachable_finite_entries":0,"finite_nodes":plays["finite_nodes"],
        "finite_callbacks":plays["finite_callbacks"],"finite_terminals":plays["finite_terminals"],
        "finite_pure_terminals":plays["finite_pure_terminals"],"finite_OWIN_terminals":plays["finite_OWIN_terminals"],
        "finite_callback_sha256":plays["finite_callback_sha256"],
        "finite_terminal_sha256":plays["finite_terminal_sha256"],
        "completed_child_inputs":family._boundaries,
        "child_validity_inherited_from_completed_receipts":True,"child_certificates_replayed":False,
        "gate_outputs":outputs,"interface_sha256":expected["interface_sha256"],
        "handoff_sha256":expected["handoff_sha256"],"global_transcript_bound_by_exact_batch_digests":True,
        "runtime_batch_transcript_sha256":digest_rows(batch_rows),
        "ordinary_fixture_count":b.FIXTURES,"ordinary_fixtures":plays["ordinary_fixtures"],
        "ordinary_terminal_kinds":plays["ordinary_terminal_kinds"],"mutation_rejection_count":25,
        "runtime_access_scope":"authenticated_cache_inside_bounded_batches",
        "strict_rehash_at_every_runtime_callback":False,
        "cached_phases":["runtime","fixtures"],"strict_phases":["geometry","guards","aggregate"],
        **{flag:True for flag in b.COMPLETION_FLAGS},"proof_inputs":proof_inputs}
    b.exact(out/"verified.json",b.encoded(report))
    runtime=family._public();saved=runtime.state()
    release_closed_family(family)
    def exercise(completed,records):
        assert completed.max_remaining()==3
        with runtime.bounded_runtime(),observe(completed) as last:
            for record in records:
                state=fixture_start(completed,record,last)
                if state.role in ("primary","primary002","primary004","primary005","primary006","primary007","primary008","primary009","primary010","primary011","alternate"):
                    forced=34 if state.role in ("primary","primary002","primary004","primary005","primary006","primary007","primary008","primary009","primary010","primary011") else 32
                    q,result=invoke(completed,state,forced,last)
                    assert type(result) is source._Continuation and result.remaining==0
                    xp=min(d.BOARD-state.x-state.o-{forced})
                    q,terminal=invoke(completed,state,xp,last)
                    assert type(terminal) is source._Terminal and terminal.result=="OWIN"
                    state=result
                elif record["forced_prefix"]:
                    for xp in record["forced_prefix"]:
                        assert type(state) is source._Continuation
                        q,state=invoke(completed,state,xp,last)
                if type(state) is source._Continuation:
                    q,state=invoke(completed,state,min(d.BOARD-state.x-state.o),last)
                completed._public()
            runtime.collect_and_check()
        assert runtime.state()==saved
    explicit=source.Family(out)
    try:
        assert explicit.completed_receipt()==report
        explicit_inputs=b.merge(proof_inputs,{str((out/"verified.json").relative_to(b.ROOT)):b.meta(out/"verified.json")})
        assert explicit.proof_inputs()==explicit_inputs
        exercise(explicit,plan[::2])
    finally:release_closed_family(explicit)
    descriptor={"format":"O30-H6-4-DEFAULT-V1","root":str(out.relative_to(b.ROOT)),
        "authority":b.meta(b.HERE/"authority.json"),"verified":b.meta(out/"verified.json")}
    b.exact(b.HERE/"complete.json",b.encoded(descriptor))
    default_inputs=b.merge(explicit_inputs,{str((b.HERE/"complete.json").relative_to(b.ROOT)):b.meta(b.HERE/"complete.json")})
    completed=source.Family()
    try:
        assert completed.root==out and completed.completed_receipt()==report
        assert completed.proof_inputs()==default_inputs
        exercise(completed,plan[1::2]);completed.pin_check();b.recheck(default_inputs)
    finally:release_closed_family(completed)
    assert runtime.state()==saved
    b.exact(out/"default_contract.json",b.encoded({"format":"O30-H6-4-DEFAULT-CHECK-V1",
        "actual_explicit_constructor_checked":True,"actual_no_argument_constructor_checked":True,
        "strict_public_hook_exercised":True,"initial_handoffs_checked":b.FIXTURES,
        "counter_pure_and_actual_OWIN_branches_checked":True,"selected_finite_prefixes_checked":True,
        "receipt":b.meta(out/"verified.json"),"proof_inputs":default_inputs,
        "ordinary_opening_complete":False,"concrete_Lean_instance":False}))
    b.exact(out/"performance.json",b.encoded({"format":"O30-H6-4-PERFORMANCE-V1",
        "rss_kib":b.rss(),"initial_proof_inputs":len(pins),"receipt_proof_inputs":len(proof_inputs),
        "explicit_proof_inputs":len(explicit_inputs),"default_proof_inputs":len(default_inputs),
        "fresh_explicit_default_passed":True,"fresh_no_argument_default_passed":True,
        "runtime_restored":True,"child_certificates_replayed":False}))
    return report

def main():
    parser=argparse.ArgumentParser()
    parser.add_argument("--authority-sha256",required=True)
    parser.add_argument("--output",type=Path,required=True)
    parser.add_argument("--phase",choices=("geometry","runtime","fixtures","guards","aggregate"),required=True)
    parser.add_argument("--batch",type=int)
    args=parser.parse_args();spec=b.authority(args.authority_sha256);out=args.output.resolve()
    assert out.parent==b.HERE/"runs" and out.is_dir()
    assert not (out/"verified.json").exists() and not (b.HERE/"complete.json").exists()
    assert (args.batch is not None)==(args.phase=="runtime")
    if args.batch is not None:assert 0<=args.batch<b.RUNTIME_BATCHES
    def expired(*_):raise TimeoutError("O30 subset verification phase budget")
    old=signal.signal(signal.SIGALRM,expired);signal.setitimer(signal.ITIMER_REAL,600)
    family=None
    try:
        reject(lambda:source.Family(out));reject(source.Family)
        family=source.Family._for_verifier(out);pins=b.merge(family._initial)
        assert family._pins==pins and family._receipt is None
        b.recheck(pins);reject(family.completed_receipt);reject(family.proof_inputs)
        if args.phase=="geometry":result=geometry(spec,out,family,pins)
        elif args.phase=="runtime":result=runtime_batch(spec,out,args.batch,family,pins)
        elif args.phase=="fixtures":result=fixtures(spec,out,family,pins)
        elif args.phase=="guards":result=guards(spec,out,family,pins)
        else:result=aggregate(spec,out,family,pins)
        print(b.encoded({"phase":args.phase,"batch":args.batch,"format":result["format"],
            "complete_source":result.get("complete_source",False)}).decode(),end="",flush=True)
    finally:
        if family is not None:family.close()
        signal.setitimer(signal.ITIMER_REAL,0);signal.signal(signal.SIGALRM,old)

if __name__=="__main__":main()
