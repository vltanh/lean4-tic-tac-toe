"""Fresh ordinary two-root H5 gate with four bounded finite-aware fixture batches."""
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

def rss_observe(stage):
    # Diagnostic only: the unchanged admission check remains in common.rss().
    import resource
    value=resource.getrusage(resource.RUSAGE_SELF).ru_maxrss
    print(b.encoded({"format":"H5-PAIR40-80-RSS-OBSERVATION-V1","stage":stage,
        "process_peak_rss_kib":value,"admission_cap_kib":393216,
        "diagnostic_only":True}).decode(),end="",flush=True)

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
            if role in ("o30","o30_3100","o30_362","o30_184","o30_52"):
                assert family._apis[role].d.start(x6)==x6
            else:
                api=family._apis["narrow90"]
                assert api.d.admits(x6) and api.d.holes(x6,api.d.BEFORE)=={90}
            first.append([v,xp,index,role,q,b.MAX_REMAINING[role]])
            unique.add(index);roles[role]+=1
            legal7=sorted(d.BOARD-x6-o6);assert len(legal7)==113
            for x7p in legal7:
                x7=x6|{x7p};assert not d.won(x7)
                child_role="narrow90";child_index=None
                if role in ("o30","o30_3100","o30_362","o30_184","o30_52"):
                    child_role,child_index,_=family._apis[role].d.route(x7)
                    assert child_role in ("direct","primary","primary002","primary004","primary006","primary007","alternate","finite4")
                second.append([v,xp,index,x7p,role,child_role,child_index])
                next_roles[child_role]+=1;nested[role+"/"+child_role]+=1
    result={"format":"H5-PAIR40-80-GEOMETRY-V1","frame":d.frame(),"lines":len(d.LINES),
        "all_start_boards_and_O5_legal":True,"all_legal_X6_nonwinning":True,
        "all_child_O6_legal":True,"all_legal_X7_nonwinning":True,"H5_starts":2,
        "X6_interfaces":230,"distinct_H6_children":len(unique),"child_roles":dict(roles),
        "geometric_X7_interfaces":len(second),"next_roles":dict(next_roles),
        "next_roles_by_H6_role":dict(nested),"all_reached_O30_H7_assigned":True,"max_start_remaining":4,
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
                    assert wait.owner is family._owner and wait.x==x5 and wait.o==d.AFTER and wait.remaining==4
                    for xp in sorted(d.BOARD-x5-d.AFTER):
                        before=len(seen);reply,state=family.step(wait,xp)
                        role,index,expected=d.route(x5|{xp})
                        assert reply==expected and type(state) is source._Continuation
                        assert state.owner is family._owner and state in family._issued
                        assert state.role==role and state.x==x5|{xp} and state.o==d.AFTER|{reply}
                        assert len(seen)==before+1 and seen[-1][0]==role and seen[-1][1] is state.child and seen[-1][2] is state
                        api=family._apis[role];child=family._children[role]
                        assert type(state.child) is api._Wait and state.child in child._issued
                        assert state.child.owner is child._owner and state.child.x==state.x and state.child.o==state.o
                        assert state.remaining==state.child.remaining==b.MAX_REMAINING[role]<wait.remaining
                        family._check_state(state);rows.append([v,xp,index,role,reply,state.remaining])
                        roles[role]+=1;payloads+=1
    finally:assert runtime.state()==saved
    expected=b.expected_geometry(spec)
    assert rows==expected["first_interfaces"] and dict(roles)==d.ROLE_COUNTS and payloads==230
    inherited(family);family._public();family.pin_check();b.recheck(pins)
    result={"format":"H5-PAIR40-80-RUNTIME-V1","frame":d.frame(),"runtime_H5_starts":2,
        "runtime_X6_interfaces":230,"role_handoffs":dict(roles),"first_interfaces":rows,
        "first_interface_sha256":digest(rows),"opaque_H6_payloads":payloads,
        "all_start_boards_and_O5_legal":True,"all_legal_X6_interfaces_checked":True,
        "all_earlier_terminals_checked":True,"all_child_payload_identities_preserved":True,
        "inherited_policy_methods_unchanged":True,"ordinary_terminal_timing_checked":True,
        "strict_public_hook_for_each_valid_callback":True,"verifier_public_cache_used":False,
        "adoption_observer_calls_original_method_unchanged":True,
        "runtime_restored":True,"child_certificates_replayed":False,
        "proof_inputs":pins,"loaded_repository_python":loaded(pins)}
    b.exact(out/"runtime.json",b.encoded(result));return result

def play(family,plan):
    x5=d.BASE|{plan["H5_move"]};q,state=family.start(x5);assert q==91
    prefix=plan["prefix_X_moves"]
    assert type(prefix) is list and len(prefix) in (2,3,4) and prefix[0]==plan["X6_move"]
    finite=plan["counter_case"].startswith("finite_")
    assert finite==(plan["H7_role"]=="finite4")
    assert (len(prefix)==4 if finite else len(prefix) in (2,3))
    finite_replies=[];finite_ranks=[]
    steps=[];observed=[]
    with observe_adoption(family) as seen:
        for number in range(58):
            assert type(state) in (source._Wait,source._Continuation)
            xp=prefix[number] if number<len(prefix) else min(d.BOARD-state.x-state.o)
            assert type(xp) is int and xp in d.BOARD-state.x-state.o
            xx=state.x|{xp};assert not d.won(xx)
            before=state;count=len(seen);q,state=family.step(state,xp)
            assert state.x==xx and state.owner is family._owner and state in family._issued
            if q is None:
                assert type(state) is source._Terminal and state.result=="DRAW"
                assert xx|before.o==d.BOARD and len(xx)==63 and len(before.o)==62
                assert state.o==before.o and state.remaining==0 and len(seen)==count
            else:
                assert q in d.BOARD-xx-before.o and state.o==before.o|{q}
                assert len(seen)==count+1 and seen[-1][1] is state.child and seen[-1][2] is state
                observed.append(id(state.child))
            if number==0:
                assert state.role==plan["role"] and q==(90 if state.role=="narrow90" else 30)
                assert d.global_index(state.x)==plan["first_child_index"]
            if number==1:
                if state.role=="narrow90":
                    assert plan["H7_role"]=="narrow90" and plan["child_H7_index"] is None
                else:
                    assert state.child.role==plan["H7_role"]
                    _,index,_=family._apis[state.role].d.route(xx)
                    assert index==plan["child_H7_index"]
                if plan["counter_case"] in ("forced","OWIN"):
                    assert plan["H7_role"] in ("primary","primary002","primary004","primary006","primary007","alternate")
                    assert q==(34 if plan["H7_role"]=="alternate" else 32)
                    assert type(state) is source._Continuation and state.remaining==1
            if number==2 and plan["counter_case"] in ("forced","OWIN"):
                endpoint=32 if plan["H7_role"]=="alternate" else 34
                if plan["counter_case"]=="forced":
                    assert xp==endpoint and state.remaining==0
                else:
                    assert plan["counter_case"]=="OWIN" and xp!=endpoint and q==endpoint
                    assert type(state) is source._Terminal and state.result=="OWIN"
            if finite and 1<=number<=3:
                assert state.child.role=="finite4"
                finite_replies.append(q);finite_ranks.append(state.remaining)
                assert q==plan["expected_finite_O_replies"][number-1]
                assert state.remaining==plan["expected_finite_rank_path"][number-1]
                if number<3:
                    assert type(state) is source._Continuation and state.child.child.kind=="finite"
                elif plan["expected_terminal_on_prefix"]=="OWIN":
                    assert type(state) is source._Terminal and state.result=="OWIN"
                else:
                    assert plan["expected_terminal_on_prefix"]=="CONTINUE" and type(state) is source._Continuation
            if type(state) is source._Terminal:
                assert (state.result=="OWIN" and d.won(state.o)) or (
                    state.result=="DRAW" and state.x|state.o==d.BOARD and not d.won(state.x) and not d.won(state.o))
            else:assert not d.won(state.x) and not d.won(state.o)
            if before.remaining:assert state.remaining<before.remaining
            else:assert state.remaining==0
            steps.append([plan["id"],number,xp,q,state.role,state.remaining,
                          state.result if type(state) is source._Terminal else "CONTINUE",sorted(state.x),sorted(state.o)])
            if type(state) is source._Terminal:break
        else:raise AssertionError("Ordinary fixture did not terminate within board bound")
    assert len(prefix)<=len(steps)<=58 and state.role==plan["role"]
    assert finite_replies==plan["expected_finite_O_replies"] and finite_ranks==plan["expected_finite_rank_path"]
    result={key:plan[key] for key in ("id","H5_move","X6_move","role","first_child_index","H7_role",
                                    "child_H7_index","counter_case","prefix_X_moves")}
    result.update(X_callbacks=len(steps),O_replies=sum(row[3] is not None for row in steps),
        result=state.result,final_x=sorted(state.x),final_o=sorted(state.o),
        opaque_child_adoptions=len(observed),steps_sha256=digest(steps),
        finite_O_replies=finite_replies,finite_remaining_path=finite_ranks)
    return result,state

def fixtures(spec,out,family,pins,selected):
    assert type(selected) is int and 0<=selected<4
    runtime=family._public();saved=runtime.state();plan=b.expected_fixtures(spec)
    batch=plan["fixture_batches"][selected]
    assert batch["number"]==selected and batch["phase"]=="fixtures"+str(selected).zfill(3)
    rows=[plan["rows"][i] for i in batch["row_ids"]]
    assert len(rows)==batch["ordinary_fixture_count"]==23
    assert all(row["H5_move"]==batch["H5_move"] for row in rows)
    plays=[]
    try:
        with runtime.bounded_runtime():
            for row in rows:
                value,_=play(family,row);plays.append(value)
    finally:assert runtime.state()==saved
    assert len(plays)==23
    inherited(family);family._public();family.pin_check();b.recheck(pins)
    result={"format":"H5-PAIR40-80-FIXTURES-V1","frame":d.frame(),
        "fixture_batch_number":selected,"fixture_H5_move":batch["H5_move"],"fixture_ids":[row["id"] for row in rows],
        "ordinary_fixture_count":len(plays),"ordinary_fixtures":plays,
        "ordinary_terminal_kinds":sorted({p["result"] for p in plays}),
        "fixture_transcript_sha256":digest(plays),"all_child_payload_identities_preserved":True,
        "all_earlier_terminals_checked":True,"ordinary_terminal_timing_checked":True,
        "full_board_DRAW_guard_checked":True,"strict_public_hook_for_each_valid_callback":True,
        "verifier_public_cache_used":False,"runtime_restored":True,"child_certificates_replayed":False,
        "proof_inputs":pins,"loaded_repository_python":loaded(pins)}
    b.exact(out/("fixtures"+str(selected).zfill(3)+".json"),b.encoded(result));return result

def mutate_attr(obj,name,value,call):
    old=getattr(obj,name);object.__setattr__(obj,name,value)
    try:reject(call)
    finally:object.__setattr__(obj,name,old)

def guards(spec,out,family,pins,foreign):
    assert type(foreign) is source._Wait and type(foreign.owner) is object
    assert set(vars(foreign))=={"owner","x","o","remaining"} and foreign.remaining==4
    assert type(foreign.x) is frozenset and type(foreign.o) is frozenset
    runtime=family._public();saved=runtime.state();mutations=0;outside=0
    for v in sorted(d.BOARD-d.BASE-d.BEFORE):
        if v not in d.SELECTED:
            reject(lambda v=v:family.start(d.BASE|{v}));outside+=1
    assert outside==115
    reject(lambda:family.start([0,1,40,60,120,120]))
    reject(lambda:family.start([False,1,9,60,120]))
    reject(lambda:family.start([0,1,40,60]))
    try:
        with runtime.bounded_runtime():
            _,wait=family.start(d.ROOTS[0])
            _,o30=family.step(wait,3)
            _,o3100=family.step(wait,2)
            _,o362=family.step(wait,6)
            _,o184=family.step(wait,67)
            _,o52=family.step(wait,5)
            assert o30.role=="o30" and o3100.role=="o30_3100" and o362.role=="o30_362" and o184.role=="o30_184" and o52.role=="o30_52"
            _,narrow=family.step(wait,30)
            _,o30pure=family.step(o30,2)
            _,narrowpure=family.step(narrow,min(d.BOARD-narrow.x-narrow.o))
            _,o3100pure=family.step(o3100,3)
            _,o362pure=family.step(o362,2)
            _,o184pure=family.step(o184,2)
            _,o52pure=family.step(o52,2)
            assert all(type(s) is source._Continuation for s in (o30pure,o3100pure,o362pure,o184pure,o52pure,narrowpure))
            assert o30pure.remaining==o3100pure.remaining==o362pure.remaining==o184pure.remaining==o52pure.remaining==narrowpure.remaining==0
            assert o3100pure.child.role==o362pure.child.role==o184pure.child.role==o52pure.child.role=="direct"
            assert o30pure.child.role=="direct" and narrowpure.child.child["mode"]=="pure"
            _,other_o30=family.step(wait,3)
            _,other_o3100=family.step(wait,2)
            _,other_o362=family.step(wait,6)
            _,other_o184=family.step(wait,67)
            _,other_o52=family.step(wait,5)
            finite_pairs=[]
            for plan in b.expected_fixtures(spec)["rows"]:
                if plan["counter_case"]!="finite_lowest":continue
                _,fw=family.start(d.BASE|{plan["H5_move"]})
                _,fs=family.step(fw,plan["prefix_X_moves"][0])
                _,first=family.step(fs,plan["prefix_X_moves"][1])
                _,nested=family.step(first,plan["prefix_X_moves"][2])
                assert first.remaining==2 and nested.remaining==1
                assert first.child.role==nested.child.role=="finite4"
                finite_pairs.append((first,nested))
            assert len(finite_pairs)==4
            original=family._public
            def public_forbidden(*_args,**_kwargs):
                raise LookupError("Mutation reached public access")
            family._public=public_forbidden
            try:
                for obj,name,value,state in (
                    (wait,"owner",object(),wait),(wait,"x",set(wait.x),wait),(wait,"o",frozenset(),wait),
                    (wait,"remaining",3,wait),(o30,"role","narrow90",o30),(o30,"child",other_o30.child,o30),
                    (o30.child,"owner",object(),o30),(o30.child,"remaining",2,o30),
                    (narrow.child,"x",frozenset(),narrow),(narrow,"remaining",1,narrow),
                    (o30pure,"x",set(o30pure.x),o30pure),(narrowpure,"o",frozenset(),narrowpure),
                    (o3100,"role","o30",o3100),(o3100,"child",other_o3100.child,o3100),
                    (o3100.child,"owner",object(),o3100),(o3100.child,"remaining",2,o3100),
                    (o3100pure,"x",set(o3100pure.x),o3100pure),(o3100pure.child,"role","primary",o3100pure),
                    (o362,"role","o30",o362),(o362,"child",other_o362.child,o362),
                    (o362.child,"owner",object(),o362),(o362.child,"remaining",2,o362),
                    (o362pure,"x",set(o362pure.x),o362pure),(o362pure.child,"role","primary",o362pure),
                    (o184,"role","o30",o184),(o184,"child",other_o184.child,o184),
                    (o184.child,"owner",object(),o184),(o184.child,"remaining",2,o184),
                    (o184pure,"x",set(o184pure.x),o184pure),(o184pure.child,"role","primary",o184pure),
                    (o52,"role","o30",o52),(o52,"child",other_o52.child,o52),
                    (o52.child,"owner",object(),o52),(o52.child,"remaining",2,o52),
                    (o52pure,"x",set(o52pure.x),o52pure),(o52pure.child,"role","primary",o52pure)):
                    mutate_attr(obj,name,value,lambda state=state:family.step(state,min(d.BOARD-state.x-state.o)))
                    mutations+=1
                o30policy=o30pure.child.child.child.policy
                narrowpolicy=narrowpure.child.child
                o3100policy=o3100pure.child.child.child.policy
                o362policy=o362pure.child.child.child.policy
                o184policy=o184pure.child.child.child.policy
                o52policy=o52pure.child.child.child.policy
                for policy,state in ((o30policy,o30pure),(o3100policy,o3100pure),(o362policy,o362pure),(o184policy,o184pure),(o52policy,o52pure),(narrowpolicy,narrowpure)):
                    assert type(policy) is dict
                    policy["_h5_mutation_probe"]=True
                    try:reject(lambda state=state:family.step(state,min(d.BOARD-state.x-state.o)))
                    finally:del policy["_h5_mutation_probe"]
                    mutations+=1
                for state in (o30pure,o3100pure,o362pure,o184pure,o52pure,narrowpure):
                    replacement=source._Continuation(state.owner,state.role,state.child,state.x,state.o,state.remaining)
                    reject(lambda replacement=replacement:family.step(replacement,min(d.BOARD-replacement.x-replacement.o)))
                    mutations+=1
                for pair in finite_pairs:
                    for state in pair:
                        payload=state.child.child;policy=payload.policy
                        assert type(policy) is dict
                        policy["_h5_nested_finite_probe"]=True
                        try:reject(lambda state=state:family.step(state,min(d.BOARD-state.x-state.o)))
                        finally:del policy["_h5_nested_finite_probe"]
                        mutations+=1
                        mutate_attr(payload,"policy",b.read(b.encoded(policy)),lambda state=state:family.step(state,min(d.BOARD-state.x-state.o)))
                        mutations+=1
                reject(lambda:family.step(foreign,2))
            finally:
                assert family._public is public_forbidden
                del family._public
                assert family._public.__func__ is original.__func__
            assert mutations==64
            for state in (o30pure,o3100pure,o362pure,o184pure,o52pure,narrowpure):family._check_state(state)
            # Deliberately invalid child return tests the real parent full-board DRAW guard.
            provider=family._children["narrow90"]
            assert "step" not in provider.__dict__
            provider.step=lambda *_args:(None,object())
            try:reject(lambda:family.step(narrowpure,min(d.BOARD-narrowpure.x-narrowpure.o)))
            finally:del provider.step
            for role in ("o30","o30_3100","o30_362","o30_184","o30_52"):
                assert family._children[role]._public() is runtime
                direct=family._children[role]._children["direct"]
                pure_api=family._children[role]._public(direct)
                assert pure_api is not runtime and pure_api.runtime is runtime
            assert family._children["narrow90"]._public() is runtime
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
            terminal_plan=b.expected_fixtures(spec)["rows"][0]
            _,terminal=play(family,terminal_plan)
            reject(lambda:family.step(terminal,next(iter(d.BOARD-terminal.x-terminal.o),0)))
            reject(lambda:family.step(wait,True))
            reject(lambda:family.step(wait,next(iter(wait.x))))
    finally:
        assert runtime.state()==saved
    inherited(family);family._public();family.pin_check();b.recheck(pins)
    result={"format":"H5-PAIR40-80-GUARDS-V1","frame":d.frame(),"outside_start_rejections":115,
        "mutations_rejected_before_public_access":64,"issued_state_and_descendant_mutations_rejected":True,
        "closed_foreign_and_fabricated_states_rejected":True,"ordinary_terminal_states_rejected":True,
        "premature_DRAW_rejected":True,"full_board_DRAW_guard_checked":True,
        "nested_runtime_exception_restored":True,"runtime_restored_after_nested_exception":True,
        "unbound_repository_module_rejected":True,"all_role_hooks_authenticated":True,
        "inherited_policy_methods_unchanged":True,"strict_public_hook_exercised":True,
        "completed_children_required_in_verifier":True,
        "foreign_wait_has_no_family_reference":True,"foreign_constructor_sequenced_before_active":True,"proof_inputs":pins,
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

def reject_uncompleted_constructor(out,default=False):
    # Allocate the ordinary object explicitly only to retain its failed-construction
    # handle. Production __init__ and every child constructor still run unchanged.
    assert source.Family.__new__ is object.__new__
    probe=source.Family.__new__(source.Family);reference=weakref.ref(probe)
    try:
        if default:reject(lambda:source.Family.__init__(probe))
        else:reject(lambda:source.Family.__init__(probe,out))
        assert probe._closed and not probe._children and not probe._issued
    finally:
        if not probe._closed:probe.close()
        # Closed dynamic provider classes can retain this failed parent until GC.
        # Drop only the rejected object's ownership maps before any live Family.
        probe.__dict__.clear();probe._closed=True
        del probe
        gc.collect()
    assert reference() is None,"Rejected constructor retained its Family"
    return True

def prepare_foreign_wait(out):
    # Only this genuinely issued opaque Wait survives; no Family or proof map does.
    other=source.Family._for_verifier(out);reference=weakref.ref(other)
    runtime=other._public();saved=runtime.state()
    with runtime.bounded_runtime():
        _,foreign=other.start(d.ROOTS[0])
    assert runtime.state()==saved
    assert type(foreign) is source._Wait and type(foreign.owner) is object
    assert foreign.owner is other._owner and foreign in other._issued
    assert set(vars(foreign))=={"owner","x","o","remaining"}
    assert type(foreign.x) is frozenset and type(foreign.o) is frozenset
    assert all(type(p) is int for p in foreign.x|foreign.o) and foreign.remaining==4
    release_closed_family(other)
    reject(lambda:other.start(d.ROOTS[0]))
    del other
    gc.collect()
    assert reference() is None,"Retained foreign Wait kept its Family alive"
    return foreign

def aggregate(spec,out,family,pins,failed_probes):
    assert failed_probes==[True,True]
    runtime=family._public();saved=runtime.state()
    completed_child_inputs={role:b.merge(values) for role,values in family._boundaries.items()}
    release_closed_family(family)
    rss_observe("aggregate/family_disposed")
    assert family._closed and set(family.__dict__)=={"_closed"}
    assert not (out/"verified.json").exists() and not (b.HERE/"complete.json").exists()
    expected=b.expected_geometry(spec)
    geo=b.load(out/"geometry.json")
    assert {k:v for k,v in geo.items() if k not in ("proof_inputs","loaded_repository_python")}==expected
    assert geo["frame"]==d.frame() and geo["proof_inputs"]==pins;check_loaded(geo,pins)
    del geo
    runtime_report=b.load(out/"runtime.json")
    assert runtime_report["frame"]==d.frame() and runtime_report["proof_inputs"]==pins;check_loaded(runtime_report,pins)
    assert runtime_report["format"]=="H5-PAIR40-80-RUNTIME-V1"
    assert runtime_report["runtime_H5_starts"]==2 and runtime_report["runtime_X6_interfaces"]==230
    assert runtime_report["role_handoffs"]==d.ROLE_COUNTS and runtime_report["opaque_H6_payloads"]==230
    assert runtime_report["first_interfaces"]==expected["first_interfaces"]
    assert runtime_report["first_interface_sha256"]==expected["first_interface_sha256"]
    for key in ("all_start_boards_and_O5_legal","all_legal_X6_interfaces_checked","all_earlier_terminals_checked",
                "all_child_payload_identities_preserved","inherited_policy_methods_unchanged",
                "ordinary_terminal_timing_checked","strict_public_hook_for_each_valid_callback",
                "adoption_observer_calls_original_method_unchanged","runtime_restored"):
        assert runtime_report[key] is True,key
    assert runtime_report["verifier_public_cache_used"] is False and runtime_report["child_certificates_replayed"] is False
    del runtime_report
    fixture_plan=b.expected_fixtures(spec);plan=fixture_plan["rows"];assert len(plan)==92
    plays=[];batch_digests=[]
    for number in range(4):
        fx=b.load(out/("fixtures"+str(number).zfill(3)+".json"))
        assert fx["frame"]==d.frame() and fx["proof_inputs"]==pins;check_loaded(fx,pins)
        batch=fixture_plan["fixture_batches"][number]
        rows=[plan[i] for i in batch["row_ids"]]
        assert fx["format"]=="H5-PAIR40-80-FIXTURES-V1"
        assert fx["fixture_batch_number"]==number and fx["fixture_H5_move"]==batch["H5_move"] and fx["fixture_ids"]==[row["id"] for row in rows]
        assert fx["ordinary_fixture_count"]==len(rows)==batch["ordinary_fixture_count"]==23
        current=fx["ordinary_fixtures"];assert len(current)==len(rows)
        assert [row["id"] for row in current]==fx["fixture_ids"]
        assert fx["fixture_transcript_sha256"]==digest(current)
        assert fx["ordinary_terminal_kinds"]==sorted({p["result"] for p in current})
        for key in ("all_child_payload_identities_preserved","all_earlier_terminals_checked",
                    "ordinary_terminal_timing_checked","full_board_DRAW_guard_checked","strict_public_hook_for_each_valid_callback","runtime_restored"):
            assert fx[key] is True,key
        assert fx["verifier_public_cache_used"] is False and fx["child_certificates_replayed"] is False
        plays.extend(current);batch_digests.append(fx["fixture_transcript_sha256"])
        del current,fx
    assert len(plays)==92 and [p["id"] for p in plays]==list(range(92))
    for record,item in zip(plays,plan):
        assert set(record)=={"id","H5_move","X6_move","role","first_child_index","H7_role","child_H7_index",
                            "counter_case","prefix_X_moves","X_callbacks","O_replies","result","final_x","final_o",
                            "opaque_child_adoptions","steps_sha256","finite_O_replies","finite_remaining_path"}
        for key in ("id","H5_move","X6_move","role","first_child_index","H7_role","child_H7_index",
                    "counter_case","prefix_X_moves"):assert record[key]==item[key]
        assert type(record["X_callbacks"]) is int and 1<=record["X_callbacks"]<=58
        assert type(record["O_replies"]) is int and record["O_replies"]==record["opaque_child_adoptions"]
        xx,oo=d.cells(record["final_x"]),d.cells(record["final_o"]);assert not xx&oo and not d.won(xx)
        assert d.BASE|{record["H5_move"]}|set(record["prefix_X_moves"])<=xx
        assert d.AFTER|{90 if record["role"]=="narrow90" else 30}<=oo
        assert record["X_callbacks"]>=len(record["prefix_X_moves"])
        assert record["finite_O_replies"]==item["expected_finite_O_replies"]
        assert record["finite_remaining_path"]==item["expected_finite_rank_path"]
        if record["counter_case"]=="OWIN":assert record["result"]=="OWIN" and record["X_callbacks"]==3
        if record["counter_case"]=="finite_OWIN":assert record["result"]=="OWIN" and record["X_callbacks"]==4
        assert (record["result"]=="OWIN" and d.won(oo) and len(xx)==len(oo) and record["O_replies"]==record["X_callbacks"]) or (
            record["result"]=="DRAW" and xx|oo==d.BOARD and len(xx)==63 and len(oo)==62 and not d.won(oo) and record["O_replies"]==record["X_callbacks"]-1)
        assert len(xx)==5+record["X_callbacks"] and len(oo)==5+record["O_replies"]
        value=record["steps_sha256"];assert type(value) is str and len(value)==64 and set(value)<=set("0123456789abcdef")
    finite_plays=[row for row in plays if row["H7_role"]=="finite4"]
    assert len(finite_plays)==12
    finite_routes={(row["H5_move"],row["X6_move"],row["role"],row["child_H7_index"]) for row in finite_plays}
    assert len(finite_routes)==4 and {row["child_H7_index"] for row in finite_plays}=={122063,124058}
    for route in finite_routes:
        assert {row["counter_case"] for row in finite_plays if (row["H5_move"],row["X6_move"],row["role"],row["child_H7_index"])==route}=={"finite_lowest","finite_highest","finite_OWIN"}
    guard=b.load(out/"guards.json")
    assert guard["frame"]==d.frame() and guard["proof_inputs"]==pins;check_loaded(guard,pins)
    assert guard["format"]=="H5-PAIR40-80-GUARDS-V1"
    assert guard["outside_start_rejections"]==115 and guard["mutations_rejected_before_public_access"]==64
    for key in ("issued_state_and_descendant_mutations_rejected","closed_foreign_and_fabricated_states_rejected",
                "ordinary_terminal_states_rejected","premature_DRAW_rejected","full_board_DRAW_guard_checked",
                "nested_runtime_exception_restored","runtime_restored_after_nested_exception",
                "unbound_repository_module_rejected","all_role_hooks_authenticated",
                "inherited_policy_methods_unchanged","strict_public_hook_exercised","completed_children_required_in_verifier",
                "foreign_wait_has_no_family_reference","foreign_constructor_sequenced_before_active"):
        assert guard[key] is True,key
    del guard
    rss_observe("aggregate/phase_receipts_reduced")
    boundary=b.receipt_inputs(spec,out);assert len(boundary)==b.EXPECTED_INITIAL_COUNT+len(b.OUTPUTS)
    report={"format":"H5-PAIR40-80-COMPLETE-V1","complete_source":True,"complete_local_H5_controller":True,
        "frame":d.frame(),"runtime_H5_starts":2,"runtime_X6_interfaces":230,"role_handoffs":d.ROLE_COUNTS,
        "max_start_remaining":4,"geometric_X7_interfaces":25990,"next_roles":expected["next_roles"],
        "ordinary_fixture_count":92,"ordinary_fixtures":plays,"ordinary_terminal_kinds":sorted({p["result"] for p in plays}),
        "fixture_batches":4,"fixture_batch_H5_moves":[40,40,80,80],"fixture_batch_sha256":batch_digests,
        "nested_finite_fixture_count":12,"nested_finite_route_instances":4,"nested_finite_H7_indices":[122063,124058],
        "finite_fixture_transcript_sha256":digest(finite_plays),
        "first_interface_sha256":expected["first_interface_sha256"],"second_interface_sha256":expected["second_interface_sha256"],
        "fixture_transcript_sha256":digest(plays),"opaque_H6_payloads":230,
        "outside_start_rejections":115,"mutation_rejection_count":64,
        "strict_public_hook_for_each_valid_callback":True,"verifier_public_cache_used":False,
        "child_validity_inherited_from_completed_receipts":True,"child_certificates_replayed":False,
        "completed_child_inputs":completed_child_inputs,"gate_outputs":{str((out/name).relative_to(b.ROOT)):b.meta(out/name) for name in b.OUTPUTS},
        "whole_H5_router_complete":False,"ordinary_opening_complete":False,"concrete_Lean_instance":False,
        "proof_inputs":boundary}
    report.update({key:True for key in b.COMPLETION_FLAGS})
    report.update(failed_constructor_probe_disposal_checked=True,aggregate_reduction_without_live_family=True,
                  phase_envelopes_released_after_validation=True)
    b.recheck(boundary);b.exact(out/"verified.json",b.encoded(report))
    gc.collect()
    completed=source.Family(out)
    try:
        rss_observe("aggregate/explicit_constructor")
        assert completed.completed_receipt()==report and len(completed.proof_inputs())==len(boundary)+1
        with completed._public().bounded_runtime():
            for x5 in d.ROOTS:
                _,wait=completed.start(x5)
                selected=next(v for v,root in zip(d.SELECTED,d.ROOTS) if root==x5)
                for role in b.ROLES:
                    xp=next(row[1] for row in expected["first_interfaces"] if row[0]==selected and row[3]==role)
                    q,state=completed.step(wait,xp)
                    assert state.role==role and q==(90 if role=="narrow90" else 30)
                    assert state.child in completed._children[role]._issued
    finally:
        wait=state=None
        release_closed_family(completed)
        del completed
    rss_observe("aggregate/explicit_disposed")
    assert not (b.HERE/"complete.json").exists()
    descriptor={"format":"H5-PAIR40-80-DEFAULT-V1","root":str(out.relative_to(b.ROOT)),
        "authority":b.meta(b.HERE/"authority.json"),"verified":b.meta(out/"verified.json")}
    b.exact(b.HERE/"complete.json",b.encoded(descriptor))
    completed=source.Family()
    try:
        rss_observe("aggregate/default_constructor")
        assert completed.root==out and completed.completed_receipt()==report
        defaults=completed.proof_inputs();assert len(defaults)==len(boundary)+2
        with completed._public().bounded_runtime():
            for x5 in d.ROOTS:
                _,wait=completed.start(x5)
                selected=next(v for v,root in zip(d.SELECTED,d.ROOTS) if root==x5)
                for role in b.ROLES:
                    xp=next(row[1] for row in expected["first_interfaces"] if row[0]==selected and row[3]==role)
                    q,state=completed.step(wait,xp)
                    assert state.role==role and q==(90 if role=="narrow90" else 30)
                    assert state.child in completed._children[role]._issued
        completed.pin_check();b.recheck(defaults)
    finally:
        wait=state=None
        release_closed_family(completed)
        del completed
    rss_observe("aggregate/default_disposed")
    assert runtime.state()==saved
    b.exact(out/"default_contract.json",b.encoded({"format":"H5-PAIR40-80-DEFAULT-CONTRACT-V1",
        "frame":d.frame(),"real_explicit_constructor_passed":True,"real_no_argument_constructor_passed":True,
        "max_start_remaining":4,"all_H5_roots_and_child_roles_checked":True,"strict_public_hook_exercised":True,
        "failed_constructor_probe_disposal_checked":True,"aggregate_reduction_without_live_family":True,
        "phase_envelopes_released_after_validation":True,"proof_inputs":defaults}))
    rss_observe("aggregate/before_admission")
    b.exact(out/"performance.json",b.encoded({"rss_kib":b.rss(),
        "fresh_explicit_and_no_argument_defaults_passed":True,"initial_proof_inputs":len(pins),
        "proof_inputs":len(boundary),"explicit_proof_inputs":len(boundary)+1,"default_proof_inputs":len(defaults)}))
    return report

def main():
    parser=argparse.ArgumentParser()
    parser.add_argument("--authority-sha256",required=True)
    parser.add_argument("--output",type=Path,required=True)
    parser.add_argument("--phase",choices=("geometry","runtime","fixtures000","fixtures001","fixtures002","fixtures003","guards","aggregate"),required=True)
    args=parser.parse_args();spec=b.authority(args.authority_sha256);out=args.output.resolve()
    assert out.parent==b.HERE/"runs" and out.is_dir()
    assert not (out/"verified.json").exists() and not (b.HERE/"complete.json").exists()
    def expired(*_):raise TimeoutError("H5 composition phase budget")
    limit=600 if args.phase=="runtime" or args.phase.startswith("fixtures") else 300
    old=signal.signal(signal.SIGALRM,expired);signal.setitimer(signal.ITIMER_REAL,limit)
    family=None
    try:
        failed_probes=[reject_uncompleted_constructor(out),reject_uncompleted_constructor(out,True)]
        assert failed_probes==[True,True]
        rss_observe(args.phase+"/failed_constructor_probes_disposed")
        foreign=prepare_foreign_wait(out) if args.phase=="guards" else None
        family=source.Family._for_verifier(out)
        rss_observe(args.phase+"/verifier_family_constructed")
        pins=b.own_inputs(spec);assert family._pins==pins and len(pins)==b.EXPECTED_INITIAL_COUNT and family._receipt is None
        b.recheck(pins);reject(family.completed_receipt);reject(family.proof_inputs)
        dispatch={"geometry":geometry,"runtime":runtime_gate}
        if args.phase.startswith("fixtures"):
            result=fixtures(spec,out,family,pins,int(args.phase[len("fixtures"):]))
        elif args.phase=="guards":result=guards(spec,out,family,pins,foreign)
        elif args.phase=="aggregate":result=aggregate(spec,out,family,pins,failed_probes)
        else:result=dispatch[args.phase](spec,out,family,pins)
        print(b.encoded({"phase":args.phase,"format":result["format"],"complete_source":result.get("complete_source",False)}).decode(),end="",flush=True)
    finally:
        if family is not None:family.close()
        signal.setitimer(signal.ITIMER_REAL,0);signal.signal(signal.SIGALRM,old)

if __name__=="__main__":main()
