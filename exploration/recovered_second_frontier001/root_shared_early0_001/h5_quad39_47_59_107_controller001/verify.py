"""Fresh ordinary four-root H5 gate over five completed H6 sources."""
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
            if role in ("o30","o30_3100","o30_362","o30_184"):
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
                if role in ("o30","o30_3100","o30_362","o30_184"):
                    child_role,child_index,_=family._apis[role].d.route(x7)
                    assert child_role in ("direct","primary","primary002","primary004","primary006","alternate")
                second.append([v,xp,index,x7p,role,child_role,child_index])
                next_roles[child_role]+=1;nested[role+"/"+child_role]+=1
    result={"format":"H5-QUAD39-47-59-107-GEOMETRY-V1","frame":d.frame(),"lines":len(d.LINES),
        "all_start_boards_and_O5_legal":True,"all_legal_X6_nonwinning":True,
        "all_child_O6_legal":True,"all_legal_X7_nonwinning":True,"H5_starts":4,
        "X6_interfaces":460,"distinct_H6_children":len(unique),"child_roles":dict(roles),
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
    assert rows==expected["first_interfaces"] and dict(roles)==d.ROLE_COUNTS and payloads==460
    inherited(family);family._public();family.pin_check();b.recheck(pins)
    result={"format":"H5-QUAD39-47-59-107-RUNTIME-V1","frame":d.frame(),"runtime_H5_starts":4,
        "runtime_X6_interfaces":460,"role_handoffs":dict(roles),"first_interfaces":rows,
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
    assert type(prefix) is list and len(prefix) in (2,3) and prefix[0]==plan["X6_move"]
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
                if plan["counter_case"]!="ordinary":
                    assert plan["H7_role"] in ("primary","primary002","primary004","primary006","alternate")
                    assert q==(34 if plan["H7_role"]=="alternate" else 32)
                    assert type(state) is source._Continuation and state.remaining==1
            if number==2 and plan["counter_case"]!="ordinary":
                endpoint=32 if plan["H7_role"]=="alternate" else 34
                if plan["counter_case"]=="forced":
                    assert xp==endpoint and state.remaining==0
                else:
                    assert plan["counter_case"]=="OWIN" and xp!=endpoint and q==endpoint
                    assert type(state) is source._Terminal and state.result=="OWIN"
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
    result={key:plan[key] for key in ("id","H5_move","X6_move","role","first_child_index","H7_role",
                                    "child_H7_index","counter_case","prefix_X_moves")}
    result.update(X_callbacks=len(steps),O_replies=sum(row[3] is not None for row in steps),
        result=state.result,final_x=sorted(state.x),final_o=sorted(state.o),
        opaque_child_adoptions=len(observed),steps_sha256=digest(steps))
    return result,state

def fixtures(spec,out,family,pins,selected):
    assert selected in d.SELECTED
    runtime=family._public();saved=runtime.state();plan=b.expected_fixtures(spec)
    rows=[row for row in plan["rows"] if row["H5_move"]==selected]
    expected_counts={39:29,47:27,59:29,107:27}
    assert len(rows)==expected_counts[selected]
    plays=[]
    try:
        with runtime.bounded_runtime():
            for row in rows:
                value,_=play(family,row);plays.append(value)
    finally:assert runtime.state()==saved
    assert len(plays)==expected_counts[selected]
    inherited(family);family._public();family.pin_check();b.recheck(pins)
    result={"format":"H5-QUAD39-47-59-107-FIXTURES-V1","frame":d.frame(),
        "fixture_H5_move":selected,"fixture_ids":[row["id"] for row in rows],
        "ordinary_fixture_count":len(plays),"ordinary_fixtures":plays,
        "ordinary_terminal_kinds":sorted({p["result"] for p in plays}),
        "fixture_transcript_sha256":digest(plays),"all_child_payload_identities_preserved":True,
        "all_earlier_terminals_checked":True,"ordinary_terminal_timing_checked":True,
        "full_board_DRAW_guard_checked":True,"strict_public_hook_for_each_valid_callback":True,
        "verifier_public_cache_used":False,"runtime_restored":True,"child_certificates_replayed":False,
        "proof_inputs":pins,"loaded_repository_python":loaded(pins)}
    b.exact(out/("fixtures"+str(selected)+".json"),b.encoded(result));return result

def mutate_attr(obj,name,value,call):
    old=getattr(obj,name);object.__setattr__(obj,name,value)
    try:reject(call)
    finally:object.__setattr__(obj,name,old)

def guards(spec,out,family,pins):
    runtime=family._public();saved=runtime.state();mutations=0;outside=0
    for v in sorted(d.BOARD-d.BASE-d.BEFORE):
        if v not in d.SELECTED:
            reject(lambda v=v:family.start(d.BASE|{v}));outside+=1
    assert outside==113
    reject(lambda:family.start([0,1,39,60,120,120]))
    reject(lambda:family.start([False,1,9,60,120]))
    reject(lambda:family.start([0,1,39,60]))
    other=None
    try:
        with runtime.bounded_runtime():
            _,wait=family.start(d.ROOTS[0])
            _,o30=family.step(wait,3)
            _,o3100=family.step(wait,2)
            _,o362=family.step(wait,7)
            _,o184=family.step(wait,20)
            assert o30.role=="o30" and o3100.role=="o30_3100" and o362.role=="o30_362" and o184.role=="o30_184"
            _,narrow=family.step(wait,30)
            _,o30pure=family.step(o30,5)
            _,narrowpure=family.step(narrow,min(d.BOARD-narrow.x-narrow.o))
            _,o3100pure=family.step(o3100,5)
            _,o362pure=family.step(o362,2)
            _,o184pure=family.step(o184,2)
            assert all(type(s) is source._Continuation for s in (o30pure,o3100pure,o362pure,o184pure,narrowpure))
            assert o30pure.remaining==o3100pure.remaining==o362pure.remaining==o184pure.remaining==narrowpure.remaining==0
            assert o3100pure.child.role==o362pure.child.role==o184pure.child.role=="direct"
            assert o30pure.child.role=="direct" and narrowpure.child.child["mode"]=="pure"
            _,other_o30=family.step(wait,3)
            _,other_o3100=family.step(wait,2)
            _,other_o362=family.step(wait,7)
            _,other_o184=family.step(wait,20)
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
                    (o184pure,"x",set(o184pure.x),o184pure),(o184pure.child,"role","primary",o184pure)):
                    mutate_attr(obj,name,value,lambda state=state:family.step(state,min(d.BOARD-state.x-state.o)))
                    mutations+=1
                o30policy=o30pure.child.child.child.policy
                narrowpolicy=narrowpure.child.child
                o3100policy=o3100pure.child.child.child.policy
                o362policy=o362pure.child.child.child.policy
                o184policy=o184pure.child.child.child.policy
                for policy,state in ((o30policy,o30pure),(o3100policy,o3100pure),(o362policy,o362pure),(o184policy,o184pure),(narrowpolicy,narrowpure)):
                    assert type(policy) is dict
                    policy["_h5_mutation_probe"]=True
                    try:reject(lambda state=state:family.step(state,min(d.BOARD-state.x-state.o)))
                    finally:del policy["_h5_mutation_probe"]
                    mutations+=1
                for state in (o30pure,o3100pure,o362pure,o184pure,narrowpure):
                    replacement=source._Continuation(state.owner,state.role,state.child,state.x,state.o,state.remaining)
                    reject(lambda replacement=replacement:family.step(replacement,min(d.BOARD-replacement.x-replacement.o)))
                    mutations+=1
            finally:
                assert family._public is public_forbidden
                del family._public
                assert family._public.__func__ is original.__func__
            assert mutations==40
            for state in (o30pure,o3100pure,o362pure,o184pure,narrowpure):family._check_state(state)
            # Deliberately invalid child return tests the real parent full-board DRAW guard.
            provider=family._children["narrow90"]
            assert "step" not in provider.__dict__
            provider.step=lambda *_args:(None,object())
            try:reject(lambda:family.step(narrowpure,min(d.BOARD-narrowpure.x-narrowpure.o)))
            finally:del provider.step
            for role in ("o30","o30_3100","o30_362","o30_184"):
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
            other=source.Family._for_verifier(out)
            _,foreign=other.start(d.ROOTS[0])
            reject(lambda:family.step(foreign,2))
            other.close()
            reject(lambda:other.start(d.ROOTS[0]))
            terminal_plan=b.expected_fixtures(spec)["rows"][0]
            _,terminal=play(family,terminal_plan)
            reject(lambda:family.step(terminal,next(iter(d.BOARD-terminal.x-terminal.o),0)))
            reject(lambda:family.step(wait,True))
            reject(lambda:family.step(wait,next(iter(wait.x))))
    finally:
        if other is not None:other.close()
        assert runtime.state()==saved
    inherited(family);family._public();family.pin_check();b.recheck(pins)
    result={"format":"H5-QUAD39-47-59-107-GUARDS-V1","frame":d.frame(),"outside_start_rejections":113,
        "mutations_rejected_before_public_access":40,"issued_state_and_descendant_mutations_rejected":True,
        "closed_foreign_and_fabricated_states_rejected":True,"ordinary_terminal_states_rejected":True,
        "premature_DRAW_rejected":True,"full_board_DRAW_guard_checked":True,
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
    batches=[b.load(out/("fixtures"+str(v)+".json")) for v in d.SELECTED];guard=b.load(out/"guards.json")
    expected=b.expected_geometry(spec)
    assert {k:v for k,v in geo.items() if k not in ("proof_inputs","loaded_repository_python")}==expected
    for value in (geo,runtime_report,*batches,guard):
        assert value["frame"]==d.frame() and value["proof_inputs"]==pins;check_loaded(value,pins)
    assert runtime_report["format"]=="H5-QUAD39-47-59-107-RUNTIME-V1"
    assert runtime_report["runtime_H5_starts"]==4 and runtime_report["runtime_X6_interfaces"]==460
    assert runtime_report["role_handoffs"]==d.ROLE_COUNTS and runtime_report["opaque_H6_payloads"]==460
    assert runtime_report["first_interfaces"]==expected["first_interfaces"]
    assert runtime_report["first_interface_sha256"]==expected["first_interface_sha256"]
    for key in ("all_start_boards_and_O5_legal","all_legal_X6_interfaces_checked","all_earlier_terminals_checked",
                "all_child_payload_identities_preserved","inherited_policy_methods_unchanged",
                "ordinary_terminal_timing_checked","strict_public_hook_for_each_valid_callback",
                "adoption_observer_calls_original_method_unchanged","runtime_restored"):
        assert runtime_report[key] is True,key
    assert runtime_report["verifier_public_cache_used"] is False and runtime_report["child_certificates_replayed"] is False
    plan=b.expected_fixtures(spec)["rows"];assert len(plan)==112
    plays=[];batch_digests=[]
    for selected,fx in zip(d.SELECTED,batches):
        rows=[row for row in plan if row["H5_move"]==selected]
        assert fx["format"]=="H5-QUAD39-47-59-107-FIXTURES-V1"
        assert fx["fixture_H5_move"]==selected and fx["fixture_ids"]==[row["id"] for row in rows]
        assert fx["ordinary_fixture_count"]==len(rows)=={39:29,47:27,59:29,107:27}[selected]
        current=fx["ordinary_fixtures"];assert len(current)==len(rows)
        assert [row["id"] for row in current]==fx["fixture_ids"]
        assert fx["fixture_transcript_sha256"]==digest(current)
        assert fx["ordinary_terminal_kinds"]==sorted({p["result"] for p in current})
        for key in ("all_child_payload_identities_preserved","all_earlier_terminals_checked",
                    "ordinary_terminal_timing_checked","full_board_DRAW_guard_checked","strict_public_hook_for_each_valid_callback","runtime_restored"):
            assert fx[key] is True,key
        assert fx["verifier_public_cache_used"] is False and fx["child_certificates_replayed"] is False
        plays.extend(current);batch_digests.append(fx["fixture_transcript_sha256"])
    assert len(plays)==112 and [p["id"] for p in plays]==list(range(112))
    for record,item in zip(plays,plan):
        assert set(record)=={"id","H5_move","X6_move","role","first_child_index","H7_role","child_H7_index",
                            "counter_case","prefix_X_moves","X_callbacks","O_replies","result","final_x","final_o",
                            "opaque_child_adoptions","steps_sha256"}
        for key in ("id","H5_move","X6_move","role","first_child_index","H7_role","child_H7_index",
                    "counter_case","prefix_X_moves"):assert record[key]==item[key]
        assert type(record["X_callbacks"]) is int and 1<=record["X_callbacks"]<=58
        assert type(record["O_replies"]) is int and record["O_replies"]==record["opaque_child_adoptions"]
        xx,oo=d.cells(record["final_x"]),d.cells(record["final_o"]);assert not xx&oo and not d.won(xx)
        assert d.BASE|{record["H5_move"]}|set(record["prefix_X_moves"])<=xx
        assert d.AFTER|{90 if record["role"]=="narrow90" else 30}<=oo
        assert record["X_callbacks"]>=len(record["prefix_X_moves"])
        if record["counter_case"]=="OWIN":assert record["result"]=="OWIN" and record["X_callbacks"]==3
        assert (record["result"]=="OWIN" and d.won(oo) and len(xx)==len(oo) and record["O_replies"]==record["X_callbacks"]) or (
            record["result"]=="DRAW" and xx|oo==d.BOARD and len(xx)==63 and len(oo)==62 and not d.won(oo) and record["O_replies"]==record["X_callbacks"]-1)
        assert len(xx)==5+record["X_callbacks"] and len(oo)==5+record["O_replies"]
        value=record["steps_sha256"];assert type(value) is str and len(value)==64 and set(value)<=set("0123456789abcdef")
    assert guard["format"]=="H5-QUAD39-47-59-107-GUARDS-V1"
    assert guard["outside_start_rejections"]==113 and guard["mutations_rejected_before_public_access"]==40
    for key in ("issued_state_and_descendant_mutations_rejected","closed_foreign_and_fabricated_states_rejected",
                "ordinary_terminal_states_rejected","premature_DRAW_rejected","full_board_DRAW_guard_checked",
                "nested_runtime_exception_restored","runtime_restored_after_nested_exception",
                "unbound_repository_module_rejected","all_role_hooks_authenticated",
                "inherited_policy_methods_unchanged","strict_public_hook_exercised","completed_children_required_in_verifier"):
        assert guard[key] is True,key
    boundary=b.receipt_inputs(spec,out);assert len(boundary)==b.EXPECTED_INITIAL_COUNT+len(b.OUTPUTS)
    report={"format":"H5-QUAD39-47-59-107-COMPLETE-V1","complete_source":True,"complete_local_H5_controller":True,
        "frame":d.frame(),"runtime_H5_starts":4,"runtime_X6_interfaces":460,"role_handoffs":d.ROLE_COUNTS,
        "max_start_remaining":4,"geometric_X7_interfaces":51980,"next_roles":expected["next_roles"],
        "ordinary_fixture_count":112,"ordinary_fixtures":plays,"ordinary_terminal_kinds":sorted({p["result"] for p in plays}),
        "fixture_batches":4,"fixture_batch_H5_moves":list(d.SELECTED),"fixture_batch_sha256":batch_digests,
        "first_interface_sha256":expected["first_interface_sha256"],"second_interface_sha256":expected["second_interface_sha256"],
        "fixture_transcript_sha256":digest(plays),"opaque_H6_payloads":460,
        "outside_start_rejections":113,"mutation_rejection_count":40,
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
        release_closed_family(completed)
        del completed
    assert not (b.HERE/"complete.json").exists()
    descriptor={"format":"H5-QUAD39-47-59-107-DEFAULT-V1","root":str(out.relative_to(b.ROOT)),
        "authority":b.meta(b.HERE/"authority.json"),"verified":b.meta(out/"verified.json")}
    b.exact(b.HERE/"complete.json",b.encoded(descriptor))
    completed=source.Family()
    try:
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
        release_closed_family(completed)
        del completed
    assert runtime.state()==saved
    b.exact(out/"default_contract.json",b.encoded({"format":"H5-QUAD39-47-59-107-DEFAULT-CONTRACT-V1",
        "frame":d.frame(),"real_explicit_constructor_passed":True,"real_no_argument_constructor_passed":True,
        "max_start_remaining":4,"all_H5_roots_and_child_roles_checked":True,"strict_public_hook_exercised":True,
        "proof_inputs":defaults}))
    b.exact(out/"performance.json",b.encoded({"rss_kib":b.rss(),
        "fresh_explicit_and_no_argument_defaults_passed":True,"initial_proof_inputs":len(pins),
        "proof_inputs":len(boundary),"explicit_proof_inputs":len(boundary)+1,"default_proof_inputs":len(defaults)}))
    return report

def main():
    parser=argparse.ArgumentParser()
    parser.add_argument("--authority-sha256",required=True)
    parser.add_argument("--output",type=Path,required=True)
    parser.add_argument("--phase",choices=("geometry","runtime","fixtures39","fixtures47","fixtures59","fixtures107","guards","aggregate"),required=True)
    args=parser.parse_args();spec=b.authority(args.authority_sha256);out=args.output.resolve()
    assert out.parent==b.HERE/"runs" and out.is_dir()
    assert not (out/"verified.json").exists() and not (b.HERE/"complete.json").exists()
    def expired(*_):raise TimeoutError("H5 composition phase budget")
    limit=600 if args.phase=="runtime" or args.phase.startswith("fixtures") else 300
    old=signal.signal(signal.SIGALRM,expired);signal.setitimer(signal.ITIMER_REAL,limit)
    family=None
    try:
        reject(lambda:source.Family(out));reject(source.Family)
        family=source.Family._for_verifier(out)
        pins=b.own_inputs(spec);assert family._pins==pins and len(pins)==b.EXPECTED_INITIAL_COUNT and family._receipt is None
        b.recheck(pins);reject(family.completed_receipt);reject(family.proof_inputs)
        dispatch={"geometry":geometry,"runtime":runtime_gate,"guards":guards,"aggregate":aggregate}
        if args.phase.startswith("fixtures"):
            result=fixtures(spec,out,family,pins,int(args.phase[len("fixtures"):]))
        else:result=dispatch[args.phase](spec,out,family,pins)
        print(b.encoded({"phase":args.phase,"format":result["format"],"complete_source":result.get("complete_source",False)}).decode(),end="",flush=True)
    finally:
        if family is not None:family.close()
        signal.setitimer(signal.ITIMER_REAL,0);signal.signal(signal.SIGALRM,old)

if __name__=="__main__":main()
