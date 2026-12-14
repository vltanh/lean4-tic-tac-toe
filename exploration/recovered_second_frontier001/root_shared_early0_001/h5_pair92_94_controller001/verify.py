"""Fresh ordinary H5 composition over five accepted H6 sources and separate child rank contracts."""
if not __debug__:raise RuntimeError("Assertions required")
import argparse
from collections import Counter
from contextlib import contextmanager
from dataclasses import fields
import gc
import hashlib
import weakref
from pathlib import Path
import signal
import sys
import types
if __package__:
    from . import common as b
    from . import source
else:
    import common as b
    import source
d=b.d

def digest(rows):
    return hashlib.sha256(b.encoded(rows)).hexdigest()

def reject(call):
    try:call()
    except (AssertionError,ValueError,TypeError,RuntimeError):return
    raise AssertionError("Expected rejection")

def inherited(family):
    for role,child in family._children.items():
        api=family._apis[role]
        assert set(type(child).__dict__)-{"__module__","__doc__"}=={"_public"}
        for name,value in api.Family.__dict__.items():
            if callable(value) and name!="_public":
                assert getattr(type(child),name) is getattr(api.Family,name),name
        assert not ({"start","step","proof_inputs","completed_receipt","close"}&set(child.__dict__))
        assert child.proof_inputs()==family._boundaries[role]
        assert child.completed_receipt()==family._child_receipts[role]
    assert source.Family.start is type(family).start and source.Family.step is type(family).step
    return True

def loaded(pins):
    names=b.loaded_bound(pins)
    assert str((b.HERE/"verify.py").relative_to(b.ROOT)) in names
    assert str((b.HERE/"source.py").relative_to(b.ROOT)) in names
    return names

def geometry(spec,out,family,pins):
    first=[];second=[];starts=[];unique=set();roles=Counter();next_roles=Counter();nested=Counter()
    for v,x5 in zip(d.SELECTED,d.ROOTS):
        assert d.start(x5)==x5 and not d.won(d.BEFORE) and not d.won(d.AFTER)
        legal=sorted(d.BOARD-x5-d.AFTER);assert len(legal)==115
        starts.append([v,sorted(x5),91])
        for xp in legal:
            x6=x5|{xp};role,index,q=d.route(x6);o6=d.AFTER|{q}
            assert not d.won(x6) and q in d.BOARD-x6-d.AFTER and not d.won(o6)
            assert not d.holes(x6,o6)
            api=family._apis[role]
            if role in ("o30","o30_3100"):
                assert api.d.start(x6)==x6
            elif role in d.EARLY_ROLES:
                assert x6 in (api.d.X6,api.d.XY_X6)
                assert o6==(api.d.O6 if x6==api.d.X6 else api.d.XY_O6)
                assert api.d.xy_cells(api.d.X6)==api.d.XY_X6
            else:
                assert role=="narrow90"
                assert api.d.admits(x6) and api.d.holes(x6,api.d.BEFORE)=={90}
            first.append([v,xp,index,role,q,113,b.MAX_REMAINING[role],b.RANK_SEMANTICS[role]])
            unique.add(index);roles[role]+=1
            legal7=sorted(d.BOARD-x6-o6);assert len(legal7)==113
            for x7p in legal7:
                x7=x6|{x7p};assert not d.won(x7)
                child_role="narrow90";child_index=None
                if role in ("o30","o30_3100"):
                    child_role,child_index,_=api.d.route(x7)
                    assert child_role in ("direct","primary","primary002","alternate")
                elif role in d.EARLY_ROLES:
                    canonical_x7=api.d.xy_cells(x7) if x6==api.d.XY_X6 else x7
                    canonical_p=api.d.xy_cell(x7p) if x6==api.d.XY_X6 else x7p
                    assert api.d.X6|{canonical_p}==canonical_x7
                    if canonical_p==api.d.SPECIAL:
                        child_role=role+"_counter"
                        assert api.d.holes(canonical_x7,api.d.O6)==frozenset((30,))
                    else:
                        child_role=role+"_direct";child_index=api.d.VARIABLES[0].index(canonical_p)
                        assert child_index in api.d.SELECTED[0] and api.d.decode(0,child_index)==canonical_x7
                second.append([v,xp,index,x7p,role,child_role,child_index])
                next_roles[child_role]+=1;nested[role+"/"+child_role]+=1
    result={"format":"H5-PAIR92-94-GEOMETRY-V1","frame":d.frame(),"lines":len(d.LINES),
        "all_start_boards_and_O5_legal":True,"all_legal_X6_nonwinning":True,
        "all_child_O6_legal":True,"all_legal_X7_nonwinning":True,"H5_starts":2,
        "X6_interfaces":230,"distinct_H6_children":len(unique),"child_roles":dict(roles),
        "geometric_X7_interfaces":len(second),"next_roles":dict(next_roles),
        "next_roles_by_H6_role":dict(nested),"all_reached_O30_H7_assigned":True,
        "rank_semantics":"actual_free_cells","max_start_remaining":115,"rank_after_first_O6":113,
        "child_rank_semantics":b.RANK_SEMANTICS,"child_max_remaining":b.MAX_REMAINING,
        "start_rows":starts,"first_interfaces":first,"first_interface_sha256":digest(first),
        "second_interface_sha256":digest(second),"child_source_validity_replayed":False}
    assert result==b.expected_geometry(spec)
    result.update(proof_inputs=pins,loaded_repository_python=loaded(pins))
    b.exact(out/"geometry.json",b.encoded(result));return result

@contextmanager
def observe_adoption(family):
    # The original production adoption performs every guard and keeps the exact child.
    original=family._adopt
    assert original.__func__ is source.Family._adopt
    seen=[]
    def record(role,child,xx,oo):
        value=original(role,child,xx,oo)
        assert value.child is child
        seen.append((role,child,value))
        return value
    assert "_adopt" not in family.__dict__
    family._adopt=record
    try:yield seen
    finally:
        assert family._adopt is record
        del family._adopt
        assert family._adopt.__func__ is source.Family._adopt

def canonical_early(family,state):
    assert state.role in d.EARLY_ROLES
    api=family._apis[state.role];provider=family._children[state.role];child=state.child
    assert type(child) is api._State
    provider._check_state(child)
    if child.kind=="mirror" or type(child.policy) is api._State:
        canonical=child.policy
        assert type(canonical) is api._State and canonical.kind!="mirror"
        assert type(canonical.policy) is not api._State
        provider._check_state(canonical)
        assert child.x==api.d.xy_cells(canonical.x) and child.o==api.d.xy_cells(canonical.o)
        assert child.remaining==canonical.remaining
        projection="xy"
    else:
        canonical=child;projection="canonical"
    return canonical,projection

def runtime_gate(spec,out,family,pins):
    runtime=family._public();saved=runtime.state()
    rows=[];roles=Counter();payloads=0
    inherited(family);family.pin_check()
    try:
        with runtime.bounded_runtime():
            with observe_adoption(family) as seen:
                for v,x5 in zip(d.SELECTED,d.ROOTS):
                    q,wait=family.start(x5)
                    assert q==91 and type(wait) is source._Wait
                    assert wait.owner is family._owner and wait.x==x5 and wait.o==d.AFTER and wait.remaining==115
                    for xp in sorted(d.BOARD-x5-d.AFTER):
                        before=len(seen);reply,state=family.step(wait,xp)
                        role,index,expected=d.route(x5|{xp})
                        assert reply==expected and type(state) is source._Continuation
                        assert state.owner is family._owner and state in family._issued
                        assert state.role==role and state.x==x5|{xp} and state.o==d.AFTER|{reply}
                        assert len(seen)==before+1 and seen[-1][0]==role and seen[-1][1] is state.child and seen[-1][2] is state
                        api=family._apis[role];child=family._children[role]
                        assert state.child in child._issued and state.child.owner is child._owner
                        assert state.child.x==state.x and state.child.o==state.o
                        assert state.remaining==113==wait.remaining-2
                        assert state.child.remaining==b.MAX_REMAINING[role]
                        if role in d.EARLY_ROLES:
                            canonical,projection=canonical_early(family,state)
                            assert canonical.kind=="start" and canonical.policy is None
                            assert canonical.x==api.d.X6 and canonical.o==api.d.O6
                            assert projection==("canonical" if state.x==api.d.X6 else "xy")
                        else:assert type(state.child) is api._Wait
                        family._check_state(state)
                        rows.append([v,xp,index,role,reply,state.remaining,state.child.remaining,b.RANK_SEMANTICS[role]])
                        roles[role]+=1;payloads+=1
    finally:assert runtime.state()==saved
    expected=b.expected_geometry(spec)
    assert rows==expected["first_interfaces"] and dict(roles)==d.ROLE_COUNTS and payloads==230
    inherited(family);family._public();family.pin_check();b.recheck(pins)
    result={"format":"H5-PAIR92-94-RUNTIME-V1","frame":d.frame(),"runtime_H5_starts":2,
        "runtime_X6_interfaces":230,"role_handoffs":dict(roles),"first_interfaces":rows,
        "first_interface_sha256":digest(rows),"opaque_H6_payloads":payloads,
        "rank_semantics":"actual_free_cells","max_start_remaining":115,"rank_after_first_O6":113,
        "child_rank_semantics":b.RANK_SEMANTICS,"child_max_remaining":b.MAX_REMAINING,
        "actual_free_cell_rank_checked":True,"heterogeneous_child_state_contracts_checked":True,
        "all_start_boards_and_O5_legal":True,"all_legal_X6_interfaces_checked":True,
        "all_earlier_terminals_checked":True,"all_child_payload_identities_preserved":True,
        "inherited_policy_methods_unchanged":True,"ordinary_terminal_timing_checked":True,
        "strict_public_hook_for_each_valid_callback":True,"verifier_public_cache_used":False,
        "adoption_observer_calls_original_method_unchanged":True,
        "runtime_restored":True,"child_certificates_replayed":False,
        "proof_inputs":pins,"loaded_repository_python":loaded(pins)}
    b.exact(out/"runtime.json",b.encoded(result));return result

def play(family,plan):
    x5=d.BASE|{plan["H5_move"]};q,state=family.start(x5);assert q==91 and state.remaining==115
    prefix=plan["prefix_X_moves"];scenario=plan["scenario"];early=plan["role"] in d.EARLY_ROLES
    assert type(prefix) is list and len(prefix) in (2,3,4) and prefix[0]==plan["X6_move"]
    assert (plan["early_prefix_contract"] is not None)==early
    steps=[];observed=[];prefix_replies=[];prefix_kinds=[]
    with observe_adoption(family) as seen:
        for number in range(58):
            assert type(state) in (source._Wait,source._Continuation)
            assert state.remaining==len(d.BOARD-state.x-state.o)
            xp=prefix[number] if number<len(prefix) else min(d.BOARD-state.x-state.o)
            assert type(xp) is int and xp in d.BOARD-state.x-state.o
            xx=state.x|{xp};assert not d.won(xx)
            before=state;count=len(seen);q,state=family.step(state,xp)
            assert state.x==xx and state.owner is family._owner and state in family._issued
            if q is None:
                assert type(state) is source._Terminal and state.result=="DRAW" and before.remaining==1
                assert xx|before.o==d.BOARD and len(xx)==63 and len(before.o)==62
                assert state.o==before.o and state.remaining==0 and len(seen)==count
            else:
                assert q in d.BOARD-xx-before.o and state.o==before.o|{q}
                assert len(seen)==count+1 and seen[-1][1] is state.child and seen[-1][2] is state
                observed.append(id(state.child))
            if number==0:
                role,index,expected=d.route(xx)
                assert state.role==plan["role"]==role and q==expected
                assert index==plan["first_child_index"] and state.remaining==113
            if early:
                canonical,projection=canonical_early(family,state)
                assert projection==plan["early_prefix_contract"]["projection"]
                assert state.child.remaining==state.remaining
                if number<len(prefix):
                    expected=plan["early_prefix_contract"]
                    assert q==expected["actual_O_replies"][number]
                    assert canonical.kind==expected["canonical_kinds"][number]
                    prefix_replies.append(q);prefix_kinds.append(canonical.kind)
                if number==1:
                    api=family._apis[state.role]
                    cp=api.d.xy_cell(xp) if projection=="xy" else xp
                    role=state.role+("_counter" if cp==api.d.SPECIAL else "_direct")
                    index=None if cp==api.d.SPECIAL else api.d.VARIABLES[0].index(cp)
                    assert plan["H7_role"]==role and plan["child_H7_index"]==index
            elif number==1:
                if state.role=="narrow90":
                    assert plan["H7_role"]=="narrow90" and plan["child_H7_index"] is None
                else:
                    assert state.child.role==plan["H7_role"]
                    _,index,_=family._apis[state.role].d.route(xx)
                    assert index==plan["child_H7_index"]
                if scenario!="ordinary":
                    assert plan["H7_role"] in ("primary","primary002","alternate")
                    assert q==(34 if plan["H7_role"]=="alternate" else 32)
                    assert type(state) is source._Continuation and state.remaining==111
                    assert state.child.remaining==1
            elif number==2 and scenario!="ordinary":
                endpoint=32 if plan["H7_role"]=="alternate" else 34
                if scenario=="forced":
                    assert xp==endpoint and state.child.remaining==0
                    if type(state) is source._Continuation:assert state.remaining==109
                else:
                    assert scenario=="OWIN" and xp!=endpoint and q==endpoint
                    assert type(state) is source._Terminal and state.result=="OWIN"
            if type(state) is source._Terminal:
                assert state.remaining==0 and ((state.result=="OWIN" and d.won(state.o)) or (
                    state.result=="DRAW" and state.x|state.o==d.BOARD and not d.won(state.x) and not d.won(state.o)))
            else:
                assert not d.won(state.x) and not d.won(state.o)
                assert state.remaining==before.remaining-2==len(d.BOARD-state.x-state.o)
            assert state.remaining<before.remaining
            steps.append([plan["id"],number,xp,q,state.role,state.remaining,state.child.remaining,
                          state.result if type(state) is source._Terminal else "CONTINUE",sorted(state.x),sorted(state.o)])
            if type(state) is source._Terminal:break
        else:raise AssertionError("Ordinary fixture did not terminate within board bound")
    assert len(prefix)<=len(steps)<=58 and state.role==plan["role"]
    if scenario=="OWIN":assert state.result=="OWIN" and len(steps)==3
    if scenario=="early_pending_OWIN":assert state.result=="OWIN" and len(steps)==4
    result={key:plan[key] for key in ("id","H5_move","X6_move","role","first_child_index","H7_role",
                                    "child_H7_index","scenario","prefix_X_moves","early_prefix_contract")}
    result.update(X_callbacks=len(steps),O_replies=sum(row[3] is not None for row in steps),
        result=state.result,final_x=sorted(state.x),final_o=sorted(state.o),
        opaque_child_adoptions=len(observed),steps_sha256=digest(steps),
        rank_semantics="actual_free_cells",child_rank_semantics=b.RANK_SEMANTICS[plan["role"]],
        observed_prefix_O_replies=prefix_replies,observed_prefix_child_kinds=prefix_kinds)
    return result,state

def fixtures(spec,out,family,pins):
    runtime=family._public();saved=runtime.state();plan=b.expected_fixtures(spec)
    plays=[]
    try:
        with runtime.bounded_runtime():
            for row in plan["rows"]:
                value,_=play(family,row);plays.append(value)
    finally:assert runtime.state()==saved
    assert len(plays)==44
    inherited(family);family._public();family.pin_check();b.recheck(pins)
    result={"format":"H5-PAIR92-94-FIXTURES-V1","frame":d.frame(),"ordinary_fixture_count":44,
        "ordinary_fixtures":plays,"ordinary_terminal_kinds":sorted({p["result"] for p in plays}),
        "fixture_transcript_sha256":digest(plays),"all_child_payload_identities_preserved":True,
        "all_earlier_terminals_checked":True,"ordinary_terminal_timing_checked":True,
        "actual_free_cell_rank_checked":True,"heterogeneous_child_state_contracts_checked":True,
        "all_early_prefix_contracts_checked":True,
        "full_board_DRAW_guard_checked":True,"strict_public_hook_for_each_valid_callback":True,
        "verifier_public_cache_used":False,"runtime_restored":True,"child_certificates_replayed":False,
        "proof_inputs":pins,"loaded_repository_python":loaded(pins)}
    b.exact(out/"fixtures.json",b.encoded(result));return result

def mutate_attr(obj,name,value,call):
    old=getattr(obj,name);object.__setattr__(obj,name,value)
    try:reject(call)
    finally:object.__setattr__(obj,name,old)

def prefix_state(family,plan,length=None):
    prefix=plan["prefix_X_moves"] if length is None else plan["prefix_X_moves"][:length]
    _,state=family.start(d.BASE|{plan["H5_move"]})
    for xp in prefix:
        assert type(state) in (source._Wait,source._Continuation)
        q,state=family.step(state,xp);assert q is not None
    assert type(state) is source._Continuation
    return state

def guards(spec,out,family,pins):
    runtime=family._public();saved=runtime.state();mutations=0;outside=0
    for v in sorted(d.BOARD-d.BASE-d.BEFORE):
        if v not in d.SELECTED:
            reject(lambda v=v:family.start(d.BASE|{v}));outside+=1
    assert outside==115
    reject(lambda:family.start([0,1,92,60,120,120]))
    reject(lambda:family.start([False,1,92,60,120]))
    reject(lambda:family.start([0,1,92,60]))
    other=None
    try:
        with runtime.bounded_runtime():
            _,wait=family.start(d.ROOTS[0])
            _,o30=family.step(wait,2)
            _,o3100=family.step(wait,6)
            assert o30.role=="o30" and o3100.role=="o30_3100"
            _,narrow=family.step(wait,30)
            _,o30pure=family.step(o30,3)
            _,narrowpure=family.step(narrow,2)
            _,o3100pure=family.step(o3100,2)
            assert all(type(s) is source._Continuation for s in (o30pure,o3100pure,narrowpure))
            assert o30pure.remaining==o3100pure.remaining==narrowpure.remaining==111
            assert o30pure.child.remaining==o3100pure.child.remaining==narrowpure.child.remaining==0
            assert o3100pure.child.role=="direct"
            assert o30pure.child.role=="direct" and narrowpure.child.child["mode"]=="pure"
            _,other_o30=family.step(wait,2)
            _,other_o3100=family.step(wait,6)
            # Prepare genuine canonical and XY descendants with the production methods.
            early=[]
            plan=b.expected_fixtures(spec)["rows"]
            for role in d.EARLY_ROLES:
                for projection in ("canonical","xy"):
                    rows=[r for r in plan if r["role"]==role and r["early_prefix_contract"]["projection"]==projection]
                    assert len(rows)==6
                    choose=lambda name:next(r for r in rows if r["scenario"]==name)
                    direct=prefix_state(family,choose("early_direct"))
                    start=prefix_state(family,choose("early_direct"),1)
                    alternate_start=prefix_state(family,choose("early_direct"),1)
                    counter=prefix_state(family,choose("early_equal"),2)
                    equal=prefix_state(family,choose("early_equal"))
                    pending=prefix_state(family,choose("early_pending_forced"),3)
                    cs,ps=canonical_early(family,start)
                    cc,pc=canonical_early(family,counter)
                    ce,pe=canonical_early(family,equal)
                    cp,pp=canonical_early(family,pending)
                    cd,pd=canonical_early(family,direct)
                    assert (ps,pc,pe,pp,pd)==(projection,)*5
                    assert (cs.kind,cc.kind,ce.kind,cp.kind,cd.kind)==("start","counter","counter","pending","single")
                    assert cc.policy[0].kind=="book" and ce.policy[0].kind=="pure"
                    assert cp.policy[2].kind=="pure" and cd.policy.kind=="pure"
                    early.append((role,projection,start,alternate_start,counter,equal,pending,direct,cs,cc,ce,cp,cd))
            assert len(early)==4
            original=family._public
            def public_forbidden(*_args,**_kwargs):
                raise LookupError("Mutation reached public access")
            family._public=public_forbidden
            try:
                for obj,name,value,state in (
                    (wait,"owner",object(),wait),(wait,"x",set(wait.x),wait),(wait,"o",frozenset(),wait),
                    (wait,"remaining",113,wait),(o30,"role","narrow90",o30),(o30,"child",other_o30.child,o30),
                    (o30.child,"owner",object(),o30),(o30.child,"remaining",2,o30),
                    (narrow.child,"x",frozenset(),narrow),(narrow,"remaining",1,narrow),
                    (o30pure,"x",set(o30pure.x),o30pure),(narrowpure,"o",frozenset(),narrowpure),
                    (o3100,"role","o30",o3100),(o3100,"child",other_o3100.child,o3100),
                    (o3100.child,"owner",object(),o3100),(o3100.child,"remaining",2,o3100),
                    (o3100pure,"x",set(o3100pure.x),o3100pure),(o3100pure.child,"role","primary",o3100pure)):
                    mutate_attr(obj,name,value,lambda state=state:family.step(state,min(d.BOARD-state.x-state.o)))
                    mutations+=1
                o30policy=o30pure.child.child.child.policy
                narrowpolicy=narrowpure.child.child
                o3100policy=o3100pure.child.child.child.policy
                for policy,state in ((o30policy,o30pure),(o3100policy,o3100pure),(narrowpolicy,narrowpure)):
                    assert type(policy) is dict
                    policy["_h5_mutation_probe"]=True
                    try:reject(lambda state=state:family.step(state,min(d.BOARD-state.x-state.o)))
                    finally:del policy["_h5_mutation_probe"]
                    mutations+=1
                for state in (o30pure,o3100pure,narrowpure):
                    replacement=source._Continuation(state.owner,state.role,state.child,state.x,state.o,state.remaining)
                    reject(lambda replacement=replacement:family.step(replacement,min(d.BOARD-replacement.x-replacement.o)))
                    mutations+=1
                assert mutations==24
                for role,projection,start,alternate_start,counter,equal,pending,direct,cs,cc,ce,cp,cd in early:
                    for obj,name,value,state in (
                        (start,"remaining",111,start),(start.child,"remaining",111,start),
                        (start.child,"owner",object(),start),(start.child,"kind","single",start),
                        (start.child,"x",set(start.child.x),start),(start,"child",alternate_start.child,start),
                        (cc,"policy",list(cc.policy),counter),(cc.policy[0],"owner",object(),counter),
                        (cc.policy[0],"policy",2,counter),(cp,"policy",list(cp.policy),pending),
                        (cp.policy[2],"x",frozenset(),pending),(cd.policy,"policy",dict(cd.policy.policy),direct)):
                        mutate_attr(obj,name,value,lambda state=state:family.step(state,min(d.BOARD-state.x-state.o)))
                        mutations+=1
                    for policy,state in ((ce.policy[0].policy,equal),(cp.policy[2].policy,pending)):
                        assert type(policy) is dict
                        policy["_h5_early_mutation_probe"]=True
                        try:reject(lambda state=state:family.step(state,min(d.BOARD-state.x-state.o)))
                        finally:del policy["_h5_early_mutation_probe"]
                        mutations+=1
                    api=family._apis[role];child=start.child
                    forged=api._State(child.owner,child.x,child.o,child.remaining,child.kind,child.policy)
                    mutate_attr(start,"child",forged,lambda:family.step(start,min(d.BOARD-start.x-start.o)))
                    mutations+=1
                    if projection=="xy":
                        forged=api._State(cs.owner,cs.x,cs.o,cs.remaining,cs.kind,cs.policy)
                        mutate_attr(child,"policy",forged,lambda:family.step(start,min(d.BOARD-start.x-start.o)))
                        mutations+=1
            finally:
                assert family._public is public_forbidden
                del family._public
                assert family._public.__func__ is original.__func__
            assert mutations==86
            for state in (o30pure,o3100pure,narrowpure):family._check_state(state)
            for row in early:
                for state in row[2:8]:family._check_state(state)
            # Actual-board DRAW guards run before any malformed child terminal is adopted.
            draw_states=[narrowpure]+[next(r[7] for r in early if r[0]==role and r[1]=="canonical") for role in d.EARLY_ROLES]
            for state in draw_states:
                provider=family._children[state.role]
                assert "step" not in provider.__dict__
                provider.step=lambda *_args:(None,object())
                try:reject(lambda state=state:family.step(state,min(d.BOARD-state.x-state.o)))
                finally:del provider.step
            for role in ("o30","o30_3100"):
                assert family._children[role]._public() is runtime
                direct=family._children[role]._children["direct"]
                pure_api=family._children[role]._public(direct)
                assert pure_api is not runtime and pure_api.runtime is runtime
            assert family._children["narrow90"]._public() is runtime
            for role in d.EARLY_ROLES:
                provider=family._children[role];api=provider._public()
                assert api is provider._api and api is not runtime and api.runtime is runtime
            before=runtime.state()
            class NestedStop(Exception):pass
            try:
                with runtime.bounded_runtime():
                    family._public()
                    raise NestedStop()
            except NestedStop:pass
            assert runtime.state()==before
            name="_h5_unbound_guard_module"
            assert name not in sys.modules
            module=types.ModuleType(name);module.__file__=str(b.HERE/"unbound_guard_probe.py")
            sys.modules[name]=module
            try:reject(family._public)
            finally:sys.modules.pop(name,None)
            other=source.Family._for_verifier(out)
            _,foreign=other.start(d.ROOTS[0])
            reject(lambda:family.step(foreign,2))
            other.close()
            reject(lambda:other.start(d.ROOTS[0]))
            terminal_plan=next(r for r in plan if r["scenario"]=="OWIN")
            _,terminal=play(family,terminal_plan)
            reject(lambda:family.step(terminal,next(iter(d.BOARD-terminal.x-terminal.o),0)))
            reject(lambda:family.step(wait,True))
            reject(lambda:family.step(wait,next(iter(wait.x))))
    finally:
        if other is not None:other.close()
        assert runtime.state()==saved
    inherited(family);family._public();family.pin_check();b.recheck(pins)
    result={"format":"H5-PAIR92-94-GUARDS-V1","frame":d.frame(),"outside_start_rejections":115,
        "mutations_rejected_before_public_access":86,"issued_state_and_descendant_mutations_rejected":True,
        "early_state_projections_checked":4,"early_virtual_descendant_seals_checked":True,
        "actual_free_cell_rank_checked":True,"heterogeneous_child_state_contracts_checked":True,
        "closed_foreign_and_fabricated_states_rejected":True,"ordinary_terminal_states_rejected":True,
        "premature_DRAW_rejected":True,"premature_DRAW_child_roles":["narrow90","early92","early94"],
        "full_board_DRAW_guard_checked":True,
        "nested_runtime_exception_restored":True,"runtime_restored_after_nested_exception":True,
        "unbound_repository_module_rejected":True,"all_role_hooks_authenticated":True,
        "inherited_policy_methods_unchanged":True,"strict_public_hook_exercised":True,
        "completed_children_required_in_verifier":True,"proof_inputs":pins,
        "loaded_repository_python":loaded(pins)}
    b.exact(out/"guards.json",b.encoded(result));return result

def check_loaded(row,pins):
    names=row["loaded_repository_python"]
    assert names==sorted(set(names))
    assert all(name.endswith(".py") and name in pins for name in names)
    for filename in ("verify.py","source.py"):
        assert str((b.HERE/filename).relative_to(b.ROOT)) in names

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
    runtime=family._public();saved=runtime.state()
    assert not (out/"verified.json").exists() and not (b.HERE/"complete.json").exists()
    geo=b.load(out/"geometry.json");runtime_report=b.load(out/"runtime.json")
    fx=b.load(out/"fixtures.json");guard=b.load(out/"guards.json")
    expected=b.expected_geometry(spec)
    assert {k:v for k,v in geo.items() if k not in ("proof_inputs","loaded_repository_python")}==expected
    for value in (geo,runtime_report,fx,guard):
        assert value["frame"]==d.frame() and value["proof_inputs"]==pins;check_loaded(value,pins)
    assert runtime_report["format"]=="H5-PAIR92-94-RUNTIME-V1"
    assert runtime_report["runtime_H5_starts"]==2 and runtime_report["runtime_X6_interfaces"]==230
    assert runtime_report["role_handoffs"]==d.ROLE_COUNTS and runtime_report["opaque_H6_payloads"]==230
    assert runtime_report["first_interfaces"]==expected["first_interfaces"]
    assert runtime_report["first_interface_sha256"]==expected["first_interface_sha256"]
    assert runtime_report["rank_semantics"]=="actual_free_cells"
    assert runtime_report["max_start_remaining"]==115 and runtime_report["rank_after_first_O6"]==113
    assert runtime_report["child_rank_semantics"]==b.RANK_SEMANTICS and runtime_report["child_max_remaining"]==b.MAX_REMAINING
    for key in ("all_start_boards_and_O5_legal","all_legal_X6_interfaces_checked","all_earlier_terminals_checked",
                "all_child_payload_identities_preserved","inherited_policy_methods_unchanged",
                "ordinary_terminal_timing_checked","strict_public_hook_for_each_valid_callback",
                "actual_free_cell_rank_checked","heterogeneous_child_state_contracts_checked",
                "adoption_observer_calls_original_method_unchanged","runtime_restored"):
        assert runtime_report[key] is True,key
    assert runtime_report["verifier_public_cache_used"] is False and runtime_report["child_certificates_replayed"] is False
    assert fx["format"]=="H5-PAIR92-94-FIXTURES-V1" and fx["ordinary_fixture_count"]==44
    plays=fx["ordinary_fixtures"];plan=b.expected_fixtures(spec)["rows"];assert len(plays)==len(plan)==44
    for record,item in zip(plays,plan):
        assert set(record)=={"id","H5_move","X6_move","role","first_child_index","H7_role","child_H7_index",
                            "scenario","prefix_X_moves","early_prefix_contract","X_callbacks","O_replies","result","final_x","final_o",
                            "opaque_child_adoptions","steps_sha256","rank_semantics","child_rank_semantics",
                            "observed_prefix_O_replies","observed_prefix_child_kinds"}
        for key in ("id","H5_move","X6_move","role","first_child_index","H7_role","child_H7_index",
                    "scenario","prefix_X_moves","early_prefix_contract"):assert record[key]==item[key]
        assert record["rank_semantics"]=="actual_free_cells"
        assert record["child_rank_semantics"]==b.RANK_SEMANTICS[record["role"]]
        assert type(record["X_callbacks"]) is int and 1<=record["X_callbacks"]<=58
        assert type(record["O_replies"]) is int and record["O_replies"]==record["opaque_child_adoptions"]
        xx,oo=d.cells(record["final_x"]),d.cells(record["final_o"]);assert not xx&oo and not d.won(xx)
        assert d.BASE|{record["H5_move"]}|set(record["prefix_X_moves"])<=xx
        first_x6=d.BASE|{record["H5_move"],record["X6_move"]}
        role,index,reply=d.route(first_x6)
        assert role==record["role"] and index==record["first_child_index"] and d.AFTER|{reply}<=oo
        assert record["X_callbacks"]>=len(record["prefix_X_moves"])
        early=record["early_prefix_contract"]
        if record["role"] in d.EARLY_ROLES:
            assert early is not None
            assert record["observed_prefix_O_replies"]==early["actual_O_replies"]
            assert record["observed_prefix_child_kinds"]==early["canonical_kinds"]
            assert set(early["actual_O_replies"])<=oo
        else:
            assert early is None and record["observed_prefix_O_replies"]==record["observed_prefix_child_kinds"]==[]
        if record["scenario"]=="OWIN":assert record["result"]=="OWIN" and record["X_callbacks"]==3
        if record["scenario"]=="early_pending_OWIN":assert record["result"]=="OWIN" and record["X_callbacks"]==4
        assert (record["result"]=="OWIN" and d.won(oo) and len(xx)==len(oo) and record["O_replies"]==record["X_callbacks"]) or (
            record["result"]=="DRAW" and xx|oo==d.BOARD and len(xx)==63 and len(oo)==62 and not d.won(oo) and record["O_replies"]==record["X_callbacks"]-1)
        assert len(xx)==5+record["X_callbacks"] and len(oo)==5+record["O_replies"]
        value=record["steps_sha256"];assert type(value) is str and len(value)==64 and set(value)<=set("0123456789abcdef")
    assert fx["fixture_transcript_sha256"]==digest(plays)
    assert fx["ordinary_terminal_kinds"]==sorted({p["result"] for p in plays})
    for key in ("all_child_payload_identities_preserved","all_earlier_terminals_checked",
                "ordinary_terminal_timing_checked","full_board_DRAW_guard_checked","strict_public_hook_for_each_valid_callback",
                "actual_free_cell_rank_checked","heterogeneous_child_state_contracts_checked","all_early_prefix_contracts_checked","runtime_restored"):
        assert fx[key] is True,key
    assert fx["verifier_public_cache_used"] is False and fx["child_certificates_replayed"] is False
    assert guard["format"]=="H5-PAIR92-94-GUARDS-V1"
    assert guard["outside_start_rejections"]==115 and guard["mutations_rejected_before_public_access"]==86
    assert guard["early_state_projections_checked"]==4
    assert guard["premature_DRAW_child_roles"]==["narrow90","early92","early94"]
    for key in ("issued_state_and_descendant_mutations_rejected","closed_foreign_and_fabricated_states_rejected",
                "ordinary_terminal_states_rejected","premature_DRAW_rejected","full_board_DRAW_guard_checked",
                "nested_runtime_exception_restored","runtime_restored_after_nested_exception",
                "unbound_repository_module_rejected","all_role_hooks_authenticated",
                "actual_free_cell_rank_checked","heterogeneous_child_state_contracts_checked","early_virtual_descendant_seals_checked",
                "inherited_policy_methods_unchanged","strict_public_hook_exercised","completed_children_required_in_verifier"):
        assert guard[key] is True,key
    boundary=b.receipt_inputs(spec,out);assert len(boundary)==513
    report={"format":"H5-PAIR92-94-COMPLETE-V1","complete_source":True,"complete_local_H5_controller":True,
        "frame":d.frame(),"runtime_H5_starts":2,"runtime_X6_interfaces":230,"role_handoffs":d.ROLE_COUNTS,
        "rank_semantics":"actual_free_cells","max_start_remaining":115,"child_rank_semantics":b.RANK_SEMANTICS,
        "geometric_X7_interfaces":25990,"next_roles":expected["next_roles"],
        "ordinary_fixture_count":44,"ordinary_fixtures":plays,"ordinary_terminal_kinds":fx["ordinary_terminal_kinds"],
        "first_interface_sha256":expected["first_interface_sha256"],"second_interface_sha256":expected["second_interface_sha256"],
        "fixture_transcript_sha256":fx["fixture_transcript_sha256"],"opaque_H6_payloads":230,
        "outside_start_rejections":115,"mutation_rejection_count":86,"early_state_projections_checked":4,
        "strict_public_hook_for_each_valid_callback":True,"verifier_public_cache_used":False,
        "child_validity_inherited_from_completed_receipts":True,"child_certificates_replayed":False,
        "completed_child_inputs":family._boundaries,"gate_outputs":{str((out/name).relative_to(b.ROOT)):b.meta(out/name) for name in b.OUTPUTS},
        "whole_H5_router_complete":False,"ordinary_opening_complete":False,"concrete_Lean_instance":False,
        "proof_inputs":boundary}
    report.update({key:True for key in b.COMPLETION_FLAGS})
    b.recheck(boundary);b.exact(out/"verified.json",b.encoded(report))
    release_closed_family(family)
    completed=source.Family(out)
    try:
        assert completed.completed_receipt()==report and len(completed.proof_inputs())==514
        with completed._public().bounded_runtime():
            for x5 in d.ROOTS:
                _,wait=completed.start(x5)
                selected=next(v for v,root in zip(d.SELECTED,d.ROOTS) if root==x5)
                roles=sorted({row[3] for row in expected["first_interfaces"] if row[0]==selected})
                assert len(roles)==4
                for role in roles:
                    xp=next(row[1] for row in expected["first_interfaces"] if row[0]==selected and row[3]==role)
                    q,state=completed.step(wait,xp)
                    assert state.role==role and q==d.route(x5|{xp})[2] and state.remaining==113
                    assert state.child in completed._children[role]._issued
    finally:
        release_closed_family(completed)
        del completed
    assert not (b.HERE/"complete.json").exists()
    descriptor={"format":"H5-PAIR92-94-DEFAULT-V1","root":str(out.relative_to(b.ROOT)),
        "authority":b.meta(b.HERE/"authority.json"),"verified":b.meta(out/"verified.json")}
    b.exact(b.HERE/"complete.json",b.encoded(descriptor))
    completed=source.Family()
    try:
        assert completed.root==out and completed.completed_receipt()==report
        defaults=completed.proof_inputs();assert len(defaults)==515
        with completed._public().bounded_runtime():
            for x5 in d.ROOTS:
                _,wait=completed.start(x5)
                selected=next(v for v,root in zip(d.SELECTED,d.ROOTS) if root==x5)
                roles=sorted({row[3] for row in expected["first_interfaces"] if row[0]==selected})
                assert len(roles)==4
                for role in roles:
                    xp=next(row[1] for row in expected["first_interfaces"] if row[0]==selected and row[3]==role)
                    q,state=completed.step(wait,xp)
                    assert state.role==role and q==d.route(x5|{xp})[2] and state.remaining==113
                    assert state.child in completed._children[role]._issued
        completed.pin_check();b.recheck(defaults)
    finally:
        release_closed_family(completed)
        del completed
    assert runtime.state()==saved
    b.exact(out/"default_contract.json",b.encoded({"format":"H5-PAIR92-94-DEFAULT-CONTRACT-V1",
        "frame":d.frame(),"real_explicit_constructor_passed":True,"real_no_argument_constructor_passed":True,
        "rank_semantics":"actual_free_cells","max_start_remaining":115,"child_rank_semantics":b.RANK_SEMANTICS,
        "both_H5_roots_and_child_roles_checked":True,"strict_public_hook_exercised":True,
        "proof_inputs":defaults}))
    b.exact(out/"performance.json",b.encoded({"rss_kib":b.rss(),
        "fresh_explicit_and_no_argument_defaults_passed":True,"initial_proof_inputs":509,
        "proof_inputs":513,"explicit_proof_inputs":514,"default_proof_inputs":515}))
    return report

def main():
    parser=argparse.ArgumentParser()
    parser.add_argument("--authority-sha256",required=True)
    parser.add_argument("--output",type=Path,required=True)
    parser.add_argument("--phase",choices=("geometry","runtime","fixtures","guards","aggregate"),required=True)
    args=parser.parse_args();spec=b.authority(args.authority_sha256);out=args.output.resolve()
    assert out.parent==b.HERE/"runs" and out.is_dir()
    assert not (out/"verified.json").exists() and not (b.HERE/"complete.json").exists()
    def expired(*_):raise TimeoutError("H5 composition phase budget")
    limit=1200 if args.phase=="fixtures" else 600 if args.phase in ("runtime","guards") else 300
    old=signal.signal(signal.SIGALRM,expired);signal.setitimer(signal.ITIMER_REAL,limit)
    family=None
    try:
        reject(lambda:source.Family(out));reject(source.Family)
        family=source.Family._for_verifier(out)
        pins=b.own_inputs(spec);assert family._pins==pins and len(pins)==509 and family._receipt is None
        b.recheck(pins);reject(family.completed_receipt);reject(family.proof_inputs)
        dispatch={"geometry":geometry,"runtime":runtime_gate,"fixtures":fixtures,"guards":guards,"aggregate":aggregate}
        result=dispatch[args.phase](spec,out,family,pins)
        print(b.encoded({"phase":args.phase,"format":result["format"],"complete_source":result.get("complete_source",False)}).decode(),end="",flush=True)
    finally:
        if family is not None:family.close()
        signal.setitimer(signal.ITIMER_REAL,0);signal.signal(signal.SIGALRM,old)

if __name__=="__main__":main()
