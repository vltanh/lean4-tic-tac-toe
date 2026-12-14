"""Fresh eight-H5 composition with exact provider states and actual outer ranks."""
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
    assert tuple(family._apis)==b.ROLES
    assert family._constructor_checked==list(b.ROLES)
    assert set(family._method_contracts)==set(b.ROLES)
    for role in b.ROLES:family._static_role(role)
    for handle in tuple(family._claims):
        child,api=family._check_handle(handle);role=handle.role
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

def finite_summary(provider,index):
    # Re-read accepted finite entries and their literal legal edges; pure certificates
    # remain premises of the completed child source.
    row,item=provider._row(index)
    counts={"nodes":0,"callbacks":0,"pure":0,"OWIN":0}
    def walk(node):
        assert type(node) is dict and set(node)=={"x","o","book","unknown"} and node["unknown"]==[]
        x,o=d.cells(node["x"]),d.cells(node["o"])
        assert len(x)==len(o) and not x&o and not d.won(x) and not d.won(o)
        legal=d.BOARD-x-o;assert set(node["book"])=={str(p) for p in legal}
        counts["nodes"]+=1;depth=1
        for xp in sorted(legal):
            pair=node["book"][str(xp)];assert type(pair) is list and len(pair)==2
            q,child=pair;xx=x|{xp}
            assert not d.won(xx) and type(q) is int and q in d.BOARD-xx-o
            oo=o|{q};counts["callbacks"]+=1
            if child=="OWIN":
                assert d.won(oo);counts["OWIN"]+=1
            elif type(child) is list:
                assert len(child)==2 and type(child[0]) is int and child[0] in (0,1,2)
                assert type(child[1]) is list and len(child[1])==5
                assert all(type(m) is int and 0<=m<1<<25 for m in child[1])
                assert not d.won(oo);counts["pure"]+=1
            else:
                assert type(child) is dict and child["x"]==sorted(xx) and child["o"]==sorted(oo)
                depth=max(depth,1+walk(child))
        return depth
    depth=walk(row["node"]);assert depth==item["remaining"] and counts["pure"]==111
    assert b.part(item)=={"bytes":len(b.encoded(row)),"sha256":digest(row)}
    return {"height":depth,"entry_pin":b.part(item),**counts}

def geometry(spec,out,family,pins):
    first=[];second=[];starts=[];unique=set();roles=Counter();next_roles=Counter();nested=Counter()
    finite_routes=[];finite_entries={}
    for v,x5 in zip(d.SELECTED,d.ROOTS):
        assert d.start(x5)==x5 and not d.won(d.BEFORE) and not d.won(d.AFTER)
        legal=sorted(d.BOARD-x5-d.AFTER);assert len(legal)==115
        starts.append([v,sorted(x5),91])
        for xp in legal:
            x6=x5|{xp};role,index,q=d.route(x6);o6=d.AFTER|{q}
            assert not d.won(x6) and q in d.BOARD-x6-d.AFTER and not d.won(o6)
            assert not d.holes(x6,o6)
            api=family._apis[role]
            if role in d.FIXED_ROLES:
                assert api.d.start(x6)==x6
            elif role in d.EARLY_ROLES:
                _,_,family_value,projection=d.EARLY_ROUTES[index]
                root=api.d.root_x(family_value)
                assert x6==(root if projection=="canonical" else api.d.xy_cells(root))
                assert o6==(api.d.O6 if projection=="canonical" else api.d.XY_O6)
                assert family_value in d.SHARED_REACHED_VALUES and api.d.xy_cells(api.d.xy_cells(root))==root
            else:
                assert role=="narrow90"
                assert api.d.admits(x6) and api.d.holes(x6,api.d.BEFORE)=={90}
            first.append([v,xp,index,role,q,113,b.MAX_REMAINING[role],b.RANK_SEMANTICS[role]])
            unique.add(index);roles[role]+=1
            legal7=sorted(d.BOARD-x6-o6);assert len(legal7)==113
            for x7p in legal7:
                x7=x6|{x7p};assert not d.won(x7)
                child_role="narrow90";child_index=None
                if role in d.FIXED_ROLES:
                    child_role,child_index,_=api.d.route(x7)
                    assert child_role in ("direct","primary","primary002","primary004","primary005","primary006","primary007","primary008","primary009","primary010","alternate","finite26","finite22","finite4")
                    if child_role in ("finite26","finite22","finite4"):
                        finite_routes.append({"H5_move":v,"X6_move":xp,"H6_index":index,"X7_move":x7p,
                            "role":role,"H7_role":child_role,"child_H7_index":child_index})
                        key=child_role+"/"+str(child_index)
                        if key not in finite_entries:
                            handle=family._acquire(role)
                            finite_entries[key]=finite_summary(handle.provider._children[child_role],child_index)
                            handle=None;gc.collect()
                elif role in d.EARLY_ROLES:
                    canonical_x7=api.d.xy_cells(x7) if projection=="xy" else x7
                    canonical_p=api.d.xy_cell(x7p) if projection=="xy" else x7p
                    assert root|{canonical_p}==canonical_x7
                    if canonical_p==api.d.SPECIAL:
                        child_role=role+"_counter"
                        assert api.d.holes(canonical_x7,api.d.O6)==frozenset((30,))
                    else:
                        child_role=role+"_direct";child_index=api.d.index(0,family_value,canonical_p)
                        assert child_index in api.d.SELECTED[0] and api.d.decode(0,child_index)==canonical_x7
                second.append([v,xp,index,x7p,role,child_role,child_index])
                next_roles[child_role]+=1;nested[role+"/"+child_role]+=1
    assert len(finite_routes)==0 and len(finite_entries)==0
    result={"format":"H5-EIGHT20-LAZY-GEOMETRY-V1","frame":d.frame(),"lines":len(d.LINES),
        "all_start_boards_and_O5_legal":True,"all_legal_X6_nonwinning":True,
        "all_child_O6_legal":True,"all_legal_X7_nonwinning":True,"H5_starts":8,
        "X6_interfaces":920,"distinct_H6_children":len(unique),"child_roles":dict(roles),
        "geometric_X7_interfaces":len(second),"next_roles":dict(next_roles),
        "next_roles_by_H6_role":dict(nested),"all_reached_O30_H7_assigned":True,
        "rank_semantics":"actual_free_cells","max_start_remaining":115,"rank_after_first_O6":113,
        "child_rank_semantics":b.RANK_SEMANTICS,"child_max_remaining":b.MAX_REMAINING,
        "start_rows":starts,"first_interfaces":first,"first_interface_sha256":digest(first),
        "second_interface_sha256":digest(second),"finite_route_instances":finite_routes,
        "finite_entries":finite_entries,"child_source_validity_replayed":False,
        "completed_child_receipts_required":True,"H620_receipt_required":True}
    assert result==b.expected_geometry(spec)
    result.update(proof_inputs=pins,loaded_repository_python=loaded(pins))
    b.exact(out/"geometry.json",b.encoded(result));return result

@contextmanager
def observe_adoption(family):
    # Weak records authenticate each immediate result without retaining its provider.
    original=family._adopt
    assert original.__func__ is source.Family._adopt
    seen=[]
    def record(handle,child,xx,oo):
        value=original(handle,child,xx,oo)
        assert value.child is child and value.handle is handle
        seen.append((handle.role,weakref.ref(child),weakref.ref(value)))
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
    provider,api=family._check_handle(state.handle);child=state.child
    assert type(child) is api._State and child.family_value in d.SHARED_REACHED_VALUES
    provider._check_state(child)
    if child.kind=="mirror" or type(child.policy) is api._State:
        canonical=child.policy
        assert type(canonical) is api._State and canonical.kind!="mirror"
        assert type(canonical.policy) is not api._State
        provider._check_state(canonical)
        assert child.x==api.d.xy_cells(canonical.x) and child.o==api.d.xy_cells(canonical.o)
        assert child.remaining==canonical.remaining and child.family_value==canonical.family_value
        projection="xy"
    else:
        canonical=child;projection="canonical"
    return canonical,projection

def runtime_gate(spec,out,family,pins):
    runtime=family._public();saved=runtime.state()
    rows=[];roles=Counter();payloads=0;waits={}
    inherited(family);family.pin_check()
    try:
        with runtime.bounded_runtime():
            with observe_adoption(family) as seen:
                for v,x5 in zip(d.SELECTED,d.ROOTS):
                    q,wait=family.start(x5)
                    assert q==91 and type(wait) is source._Wait
                    assert wait.owner is family._owner and wait.x==x5 and wait.o==d.AFTER and wait.remaining==115
                    waits[v]=wait
                opened=family._lifecycle["opened"];retired=family._lifecycle["retired"]
                for selected_role in b.ROLES:
                    for v,x5 in zip(d.SELECTED,d.ROOTS):
                        wait=waits[v]
                        for xp in sorted(d.BOARD-x5-d.AFTER):
                            if d.route(x5|{xp})[0]!=selected_role:continue
                            before=len(seen);reply,state=family.step(wait,xp)
                            role,index,expected=d.route(x5|{xp})
                            assert reply==expected and type(state) is source._Continuation
                            assert state.owner is family._owner and state in family._issued
                            assert state.role==role and state.x==x5|{xp} and state.o==d.AFTER|{reply}
                            assert len(seen)==before+1 and seen[-1][0]==role and seen[-1][1]() is state.child and seen[-1][2]() is state
                            child,api=family._check_handle(state.handle)
                            assert state.child in child._issued and state.child.owner is child._owner
                            assert state.child.x==state.x and state.child.o==state.o
                            assert state.remaining==113==wait.remaining-2
                            assert state.child.remaining==b.MAX_REMAINING[role]
                            if role in d.EARLY_ROLES:
                                canonical,projection=canonical_early(family,state)
                                assert canonical.kind=="start" and canonical.policy is None
                                _,_,family_value,expected_projection=d.EARLY_ROUTES[index]
                                assert canonical.x==api.d.root_x(family_value) and canonical.o==api.d.O6
                                assert canonical.family_value==state.child.family_value==family_value
                                assert projection==expected_projection
                            else:assert type(state.child) is api._Wait
                            family._check_state(state)
                            rows.append([v,xp,index,role,reply,state.remaining,state.child.remaining,b.RANK_SEMANTICS[role]])
                            roles[role]+=1;payloads+=1
                    state=child=canonical=None;gc.collect();family._check_lifecycle()
                    assert not family._handles and not family._claims
                role_constructions=family._lifecycle["opened"]-opened
                role_retirements=family._lifecycle["retired"]-retired
                assert role_constructions==role_retirements==len(b.ROLES)==9
                assert all(type(role) is str and type(child_ref) is weakref.ReferenceType
                           and type(state_ref) is weakref.ReferenceType for role,child_ref,state_ref in seen)
                assert all(child_ref() is None and state_ref() is None for _,child_ref,state_ref in seen)
                rows.sort(key=lambda row:(row[0],row[1]))
    finally:assert runtime.state()==saved
    expected=b.expected_geometry(spec)
    assert rows==expected["first_interfaces"] and dict(roles)==d.ROLE_COUNTS and payloads==920
    inherited(family);family._public();family.pin_check();b.recheck(pins)
    result={"format":"H5-EIGHT20-LAZY-RUNTIME-V1","frame":d.frame(),"runtime_H5_starts":8,
        "runtime_X6_interfaces":920,"role_handoffs":dict(roles),"first_interfaces":rows,
        "first_interface_sha256":digest(rows),"opaque_H6_payloads":payloads,
        "rank_semantics":"actual_free_cells","max_start_remaining":115,"rank_after_first_O6":113,
        "child_rank_semantics":b.RANK_SEMANTICS,"child_max_remaining":b.MAX_REMAINING,
        "actual_free_cell_rank_checked":True,"heterogeneous_child_state_contracts_checked":True,
        "shared_family_identity_checked":True,"static_role_grouping_checked":True,
        "weak_adoption_observer_checked":True,"runtime_provider_constructions":role_constructions,
        "runtime_provider_retirements":role_retirements,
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
    finite=scenario.startswith("finite_")
    assert finite==(plan["H7_role"] in ("finite26","finite22","finite4"))
    assert (plan["finite_entry_pin"] is not None)==finite
    assert len(plan["expected_finite_O_replies"])==len(plan["expected_finite_rank_path"])==(len(prefix)-1 if finite else 0)
    steps=[];observed=[];prefix_replies=[];prefix_kinds=[];finite_replies=[];finite_ranks=[]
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
                assert len(seen)==count+1 and seen[-1][1]() is state.child and seen[-1][2]() is state
                observed.append(id(state.child))
            if number==0:
                role,index,expected=d.route(xx)
                assert state.role==plan["role"]==role and q==expected
                assert index==plan["first_child_index"] and state.remaining==113
            if early:
                canonical,projection=canonical_early(family,state)
                assert projection==plan["early_prefix_contract"]["projection"]
                assert canonical.family_value==state.child.family_value==plan["early_prefix_contract"]["family_value"]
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
                    index=None if cp==api.d.SPECIAL else api.d.index(0,canonical.family_value,cp)
                    assert plan["H7_role"]==role and plan["child_H7_index"]==index
            elif number==1:
                if state.role=="narrow90":
                    assert plan["H7_role"]=="narrow90" and plan["child_H7_index"] is None
                else:
                    assert state.child.role==plan["H7_role"]
                    _,index,_=family._apis[state.role].d.route(xx)
                    assert index==plan["child_H7_index"]
                if scenario in ("forced","OWIN"):
                    assert plan["H7_role"] in ("primary","primary002","primary004","primary005","primary006","primary007","primary008","primary009","primary010","alternate")
                    assert q==(34 if plan["H7_role"]=="alternate" else 32)
                    assert type(state) is source._Continuation and state.remaining==111
                    assert state.child.remaining==1
            elif number==2 and scenario in ("forced","OWIN"):
                endpoint=32 if plan["H7_role"]=="alternate" else 34
                if scenario=="forced":
                    assert xp==endpoint and state.child.remaining==0
                    if type(state) is source._Continuation:assert state.remaining==109
                else:
                    assert scenario=="OWIN" and xp!=endpoint and q==endpoint
                    assert type(state) is source._Terminal and state.result=="OWIN"
            if finite and 1<=number<len(prefix):
                assert state.child.role==plan["H7_role"]
                finite_replies.append(q);finite_ranks.append(state.child.remaining)
                assert q==plan["expected_finite_O_replies"][number-1]
                assert state.child.remaining==plan["expected_finite_rank_path"][number-1]
                if number<len(prefix)-1:
                    assert type(state) is source._Continuation and state.child.child.kind=="finite"
                elif plan["expected_terminal_on_prefix"]=="OWIN":
                    assert type(state) is source._Terminal and state.result=="OWIN"
                else:
                    assert plan["expected_terminal_on_prefix"]=="CONTINUE" and type(state) is source._Continuation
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
    assert finite_replies==plan["expected_finite_O_replies"] and finite_ranks==plan["expected_finite_rank_path"]
    if scenario=="finite_OWIN":assert state.result=="OWIN" and len(steps)==len(prefix)
    if scenario=="OWIN":assert state.result=="OWIN" and len(steps)==3
    if scenario=="early_pending_OWIN":assert state.result=="OWIN" and len(steps)==4
    result={key:plan[key] for key in ("id","H5_move","X6_move","role","first_child_index","H7_role",
                                    "child_H7_index","scenario","prefix_X_moves","early_prefix_contract","finite_entry_pin")}
    result.update(X_callbacks=len(steps),O_replies=sum(row[3] is not None for row in steps),
        result=state.result,final_x=sorted(state.x),final_o=sorted(state.o),
        opaque_child_adoptions=len(observed),steps_sha256=digest(steps),
        rank_semantics="actual_free_cells",child_rank_semantics=b.RANK_SEMANTICS[plan["role"]],
        observed_prefix_O_replies=prefix_replies,observed_prefix_child_kinds=prefix_kinds,
        finite_O_replies=finite_replies,finite_remaining_path=finite_ranks)
    return result,state

def fixtures(spec,out,family,pins,selected):
    assert type(selected) is int and 0<=selected<d.FIXTURE_BATCHES
    runtime=family._public();saved=runtime.state();plan=b.expected_fixtures(spec)
    batch=plan["fixture_batches"][selected]
    assert batch["number"]==selected and batch["phase"]=="fixtures"+str(selected).zfill(3)
    rows=[plan["rows"][i] for i in batch["row_ids"]]
    assert 1<=len(rows)==batch["ordinary_fixture_count"]<=20
    assert all(row["H5_move"]==batch["H5_move"] for row in rows)
    plays=[]
    try:
        with runtime.bounded_runtime():
            for row in rows:
                value,terminal=play(family,row);plays.append(value)
    finally:assert runtime.state()==saved
    terminal=None;gc.collect()
    assert not family._handles and not family._claims
    assert len(plays)==len(rows)
    inherited(family);family._public();family.pin_check();b.recheck(pins)
    result={"format":"H5-EIGHT20-LAZY-FIXTURES-V1","frame":d.frame(),
        "fixture_batch_number":selected,"fixture_H5_move":batch["H5_move"],"fixture_ids":[row["id"] for row in rows],
        "ordinary_fixture_count":len(plays),"ordinary_fixtures":plays,
        "ordinary_terminal_kinds":sorted({p["result"] for p in plays}),
        "fixture_transcript_sha256":digest(plays),"all_child_payload_identities_preserved":True,
        "all_earlier_terminals_checked":True,"ordinary_terminal_timing_checked":True,
        "actual_free_cell_rank_checked":True,"heterogeneous_child_state_contracts_checked":True,
        "all_early_prefix_contracts_checked":True,"all_reachable_finite_prefixes_checked":True,
        "shared_family_identity_checked":True,"full_board_DRAW_guard_checked":True,"strict_public_hook_for_each_valid_callback":True,
        "verifier_public_cache_used":False,"runtime_restored":True,"child_certificates_replayed":False,
        "proof_inputs":pins,"loaded_repository_python":loaded(pins)}
    b.exact(out/("fixtures"+str(selected).zfill(3)+".json"),b.encoded(result));return result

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

@contextmanager
def mutation_barrier(family):
    original=family._public
    assert original.__func__ is source.Family._public
    def public_forbidden(*_args,**_kwargs):
        raise LookupError("Mutation reached public access")
    assert "_public" not in family.__dict__
    family._public=public_forbidden
    try:yield
    finally:
        assert family._public is public_forbidden
        del family._public
        assert family._public.__func__ is original.__func__

def premature_draw(family,state):
    provider,api=family._check_handle(state.handle)
    assert "step" not in provider.__dict__
    provider.step=lambda *_args:(None,object())
    try:reject(lambda:family.step(state,min(d.BOARD-state.x-state.o)))
    finally:del provider.step

def provider_lifetime_guards(family,plan,out):
    # Two independently issued roles stay live together; neither may be evicted.
    assert not family._handles and not family._claims
    rows=[next(r for r in plan if r["role"]==role and r["H7_role"]=="direct")
          for role in ("o30","o30_20")]
    opened=family._lifecycle["opened"];retired=family._lifecycle["retired"]
    a=prefix_state(family,rows[0],1);duplicate=prefix_state(family,rows[0],1)
    z=prefix_state(family,rows[1],1)
    assert a.handle is duplicate.handle and a.handle is not z.handle
    assert len(family._claims)==len(family._handles)==2
    previous_generation=a.handle.generation;previous_owner=a.child.owner
    exact=family._acquire(a.role)
    assert exact is a.handle and family._lifecycle["opened"]-opened==2
    exact=None
    qa,anext=family.step(a,rows[0]["prefix_X_moves"][1])
    qz,znext=family.step(z,rows[1]["prefix_X_moves"][1])
    assert anext.handle is a.handle and znext.handle is z.handle
    family._check_state(a);family._check_state(duplicate);family._check_state(z)
    family._check_state(anext);family._check_state(znext)
    # Cloning private fields must not create a registration or a usable generation.
    forged=object.__new__(source._ProviderHandle)
    for name in source._ProviderHandle.__slots__:
        if name!="__weakref__":setattr(forged,name,getattr(a.handle,name))
    mutations=0
    with mutation_barrier(family):
        for obj,name,value in (
            (a,"handle",z.handle),(a.handle,"owner",object()),
            (a.handle,"role",z.role),(a.handle,"api",z.handle.api),
            (a.handle,"provider",z.handle.provider),(a.handle,"generation",True),
            (a.handle,"generation",a.handle.generation+1),(a.handle,"closed",True),
            (a.handle,"_finalizer",z.handle._finalizer),(a,"handle",forged)):
            mutate_attr(obj,name,value,lambda:family.step(a,rows[0]["prefix_X_moves"][1]))
            mutations+=1
    assert mutations==10
    family._check_state(a);family._check_state(z)
    refs=(weakref.ref(a.handle),weakref.ref(a.handle.provider))
    a=duplicate=anext=forged=obj=value=None
    gc.collect();family._check_lifecycle()
    assert all(ref() is None for ref in refs)
    assert family._lifecycle["retired"]-retired==1 and len(family._claims)==1
    family._check_state(z);family._check_state(znext)
    renewed=prefix_state(family,rows[0],1)
    assert renewed.handle.generation==previous_generation+1
    assert renewed.child.owner is not previous_owner and renewed.handle is not z.handle
    qz,zafter=family.step(znext,min(d.BOARD-znext.x-znext.o))
    assert zafter.handle is z.handle
    family._check_state(renewed);family._check_state(zafter)
    refs=(weakref.ref(renewed.handle.provider),weakref.ref(z.handle.provider))
    renewed=z=znext=zafter=None
    gc.collect();family._check_lifecycle()
    assert all(ref() is None for ref in refs) and not family._handles and not family._claims
    assert family._lifecycle["opened"]-opened==family._lifecycle["retired"]-retired==3
    # Inactive cache entries do not determine the authenticated static role domain.
    role=b.ROLES[-1];original=family._apis.pop(role)
    try:reject(family.pin_check)
    finally:family._apis[role]=original
    # Restore declaration order as well as the exact module identity.
    family._apis={key:family._apis[key] for key in b.ROLES}
    family._apis[role]=family._apis[b.ROLES[0]]
    try:reject(family.pin_check)
    finally:family._apis[role]=original
    boundary=family._boundaries.pop(role)
    try:reject(family.pin_check)
    finally:family._boundaries[role]=boundary
    family._boundaries[role]={}
    try:reject(family.pin_check)
    finally:family._boundaries[role]=boundary
    checked=family._constructor_checked.pop()
    try:reject(family.pin_check)
    finally:family._constructor_checked.append(checked)
    family.pin_check()
    api=family._apis[role];method=api.Family.start
    api.Family.start=lambda *_args:None
    try:reject(family.pin_check)
    finally:api.Family.start=method
    family.pin_check()
    # Closing the parent invalidates both retained states and detaches heavy data.
    probe=source.Family._for_verifier(out);parent_ref=weakref.ref(probe)
    p0=prefix_state(probe,rows[0],1);p1=prefix_state(probe,rows[1],1)
    refs=(weakref.ref(p0.handle.provider),weakref.ref(p1.handle.provider))
    assert len(probe._claims)==2 and probe._constructor_checked==list(b.ROLES)
    probe.close();probe.close()
    assert probe._closed and not probe._handles and not probe._claims and not probe._issued
    for state in (p0,p1):
        assert state.handle.closed and not state.handle._finalizer.alive
        assert state.handle.provider.__dict__=={"_closed":True}
    assert probe._lifecycle["opened"]==probe._lifecycle["retired"]==11
    reject(lambda:probe.start(d.ROOTS[0]))
    reject(lambda:probe.step(p0,rows[0]["prefix_X_moves"][1]))
    reject(probe.proof_inputs);reject(probe.completed_receipt);reject(probe._public)
    state=p0=p1=probe=None;gc.collect()
    assert parent_ref() is None and all(ref() is None for ref in refs)
    assert not family._handles and not family._claims
    # Exercise the new cleanup-error channel without altering an accepted provider.
    class FailedCleanup:pass
    failed=FailedCleanup();failed.payload=object()
    failure={"opened":1,"retired":0,"peak_live":1,"errors":[]}
    def fail_close(value):raise RuntimeError("Deliberate cleanup failure")
    source._retire_provider(failed,fail_close,failure)
    assert failed.__dict__=={"_closed":True} and failure["retired"]==1
    assert failure["errors"]==[("RuntimeError","Deliberate cleanup failure")]
    error_probe=source.Family.__new__(source.Family);error_probe._lifecycle=failure
    reject(error_probe._check_lifecycle)
    failed=error_probe=None
    return {"handle_mutations_rejected_before_public":10,"inactive_static_mutations_rejected":6,
        "coexisting_provider_roles":2,"same_role_issued_states":2,"independent_role_resumptions":3,
        "retired_and_reopened_role_generations":1,"normal_provider_constructions":3,
        "normal_provider_retirements":3,"close_invalidated_retained_states":2,
        "closed_parent_API_rejections":5,"all_static_constructors_checked":9,"cleanup_error_channel_checks":1,
        "state_owned_provider_identity_checked":True,"unused_provider_graphs_collected":True,
        "parent_close_detaches_retained_provider_graphs":True,"cleanup_failures_observable":True}

def guards(spec,out,family,pins,foreign):
    assert type(foreign) is source._Wait and type(foreign.owner) is object
    assert set(vars(foreign))=={"owner","x","o","remaining"} and foreign.remaining==115
    assert type(foreign.x) is frozenset and type(foreign.o) is frozenset
    runtime=family._public();saved=runtime.state();mutations=0;outside=0
    for v in sorted(d.BOARD-d.BASE-d.BEFORE):
        if v not in d.SELECTED:
            reject(lambda v=v:family.start(d.BASE|{v}));outside+=1
    assert outside==109
    reject(lambda:family.start([0,1,14,60,120,120]))
    reject(lambda:family.start([False,1,14,60,120]))
    reject(lambda:family.start([0,1,14,60]))
    try:
        with runtime.bounded_runtime():
            _,wait=family.start(d.ROOTS[0])
            plan=b.expected_fixtures(spec)["rows"]
            with mutation_barrier(family):
                for name,value in (("owner",object()),("x",set(wait.x)),("o",frozenset()),("remaining",113)):
                    mutate_attr(wait,name,value,lambda:family.step(wait,min(d.BOARD-wait.x-wait.o)))
                    mutations+=1
            for role in d.FIXED_ROLES:
                row=next(r for r in plan if r["role"]==role and r["H7_role"]=="direct")
                first=prefix_state(family,row,1);pure=prefix_state(family,row,2)
                duplicate=prefix_state(family,row,1)
                assert first.role==pure.role==role and first.remaining==113 and pure.remaining==111
                assert pure.child.remaining==0 and pure.child.role=="direct"
                assert first.handle is pure.handle is duplicate.handle
                with mutation_barrier(family):
                    for obj,name,value,state in (
                        (first,"role","narrow90",first),(first,"child",duplicate.child,first),
                        (first.child,"owner",object(),first),(first.child,"remaining",2,first),
                        (pure,"x",set(pure.x),pure),(pure.child,"role","primary",pure)):
                        mutate_attr(obj,name,value,lambda state=state:family.step(state,min(d.BOARD-state.x-state.o)))
                        mutations+=1
                    policy=pure.child.child.child.policy;assert type(policy) is dict
                    policy["_h5_mutation_probe"]=True
                    try:reject(lambda:family.step(pure,min(d.BOARD-pure.x-pure.o)))
                    finally:del policy["_h5_mutation_probe"]
                    mutations+=1
                    replacement=source._Continuation(pure.owner,pure.role,pure.handle,pure.child,pure.x,pure.o,pure.remaining)
                    reject(lambda:family.step(replacement,min(d.BOARD-replacement.x-replacement.o)))
                    mutations+=1
                family._check_state(first);family._check_state(pure);family._check_state(duplicate)
                refs=(weakref.ref(first.handle),weakref.ref(first.handle.provider))
                first=pure=duplicate=replacement=obj=state=policy=value=None
                gc.collect();family._check_lifecycle()
                assert all(ref() is None for ref in refs) and not family._handles
            row=next(r for r in plan if r["role"]=="narrow90")
            narrow=prefix_state(family,row,1);narrowpure=prefix_state(family,row,2)
            assert narrow.remaining==113 and narrowpure.remaining==111 and narrowpure.child.remaining==0
            assert narrowpure.child.child["mode"]=="pure"
            with mutation_barrier(family):
                for obj,name,value,state in (
                    (narrow.child,"x",frozenset(),narrow),(narrow,"remaining",1,narrow),
                    (narrowpure,"o",frozenset(),narrowpure)):
                    mutate_attr(obj,name,value,lambda state=state:family.step(state,min(d.BOARD-state.x-state.o)))
                    mutations+=1
                policy=narrowpure.child.child;assert type(policy) is dict
                policy["_h5_mutation_probe"]=True
                try:reject(lambda:family.step(narrowpure,min(d.BOARD-narrowpure.x-narrowpure.o)))
                finally:del policy["_h5_mutation_probe"]
                mutations+=1
                replacement=source._Continuation(narrowpure.owner,narrowpure.role,narrowpure.handle,narrowpure.child,narrowpure.x,narrowpure.o,narrowpure.remaining)
                reject(lambda:family.step(replacement,min(d.BOARD-replacement.x-replacement.o)));mutations+=1
            assert mutations==65
            family._check_state(narrowpure);premature_draw(family,narrowpure)
            refs=(weakref.ref(narrow.handle),weakref.ref(narrow.handle.provider))
            narrow=narrowpure=replacement=obj=state=policy=value=None
            gc.collect();family._check_lifecycle()
            assert all(ref() is None for ref in refs) and not family._handles
            early=[]
            for v in d.SELECTED:
                for projection in ("canonical","xy"):
                    rows=[r for r in plan if r["H5_move"]==v and r["role"]=="shared9"
                        and r["early_prefix_contract"]["projection"]==projection]
                    if not rows:continue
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
                    expected_value=choose("early_direct")["early_prefix_contract"]["family_value"]
                    assert all(s.family_value==expected_value for s in (cs,cc,ce,cp,cd))
                    early.append(("shared9",projection,start,alternate_start,counter,equal,pending,direct,cs,cc,ce,cp,cd))
            assert len(early)==2
            assert not [row for row in plan if row["scenario"]=="finite_lowest"]
            with mutation_barrier(family):
                for role,projection,start,alternate_start,counter,equal,pending,direct,cs,cc,ce,cp,cd in early:
                    other_value=next(v for v in d.SHARED_SOURCE_VALUES if v!=cs.family_value)
                    for obj,name,value,state in (
                        (start,"remaining",111,start),(start.child,"remaining",111,start),
                        (start.child,"owner",object(),start),(start.child,"kind","single",start),
                        (start.child,"x",set(start.child.x),start),(start,"child",alternate_start.child,start),
                        (cc,"policy",list(cc.policy),counter),(cc.policy[0],"owner",object(),counter),
                        (cc.policy[0],"policy",2,counter),(cp,"policy",list(cp.policy),pending),
                        (cp.policy[2],"x",frozenset(),pending),(cd.policy,"policy",dict(cd.policy.policy),direct),
                        (start.child,"family_value",other_value,start),(cc,"family_value",other_value,counter),
                        (cc.policy[0],"family_value",other_value,counter)):
                        mutate_attr(obj,name,value,lambda state=state:family.step(state,min(d.BOARD-state.x-state.o)))
                        mutations+=1
                    for policy,state in ((ce.policy[0].policy,equal),(cp.policy[2].policy,pending)):
                        assert type(policy) is dict
                        policy["_h5_early_mutation_probe"]=True
                        try:reject(lambda state=state:family.step(state,min(d.BOARD-state.x-state.o)))
                        finally:del policy["_h5_early_mutation_probe"]
                        mutations+=1
                    api=family._apis[role];child=start.child
                    forged=api._State(child.owner,child.family_value,child.x,child.o,child.remaining,child.kind,child.policy)
                    mutate_attr(start,"child",forged,lambda:family.step(start,min(d.BOARD-start.x-start.o)))
                    mutations+=1
                    if projection=="xy":
                        forged=api._State(cs.owner,cs.family_value,cs.x,cs.o,cs.remaining,cs.kind,cs.policy)
                        mutate_attr(child,"policy",forged,lambda:family.step(start,min(d.BOARD-start.x-start.o)))
                        mutations+=1
                assert mutations==102
                reject(lambda:family.step(foreign,2))
            for row in early:
                for state in row[2:8]:family._check_state(state)
                premature_draw(family,row[7])
            refs=(weakref.ref(start.handle),weakref.ref(start.handle.provider))
            early.clear()
            row=state=start=alternate_start=counter=equal=pending=direct=cs=cc=ce=cp=cd=None
            forged=child=policy=obj=value=None
            gc.collect();family._check_lifecycle()
            assert all(ref() is None for ref in refs) and not family._handles
            for role in b.ROLES:
                handle=family._acquire(role);provider,api=family._check_handle(handle)
                if role in d.FIXED_ROLES:
                    assert provider._public() is runtime
                    direct=provider._children["direct"];pure_api=provider._public(direct)
                    assert pure_api is not runtime and pure_api.runtime is runtime
                elif role=="narrow90":assert provider._public() is runtime
                else:
                    assert role=="shared9"
                    api=provider._public()
                    assert api is provider._api and api is not runtime and api.runtime is runtime
                handle=provider=direct=pure_api=api=None
                gc.collect();family._check_lifecycle()
                assert not family._handles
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
            terminal_plan=next(r for r in plan if r["scenario"]=="OWIN")
            _,terminal=play(family,terminal_plan)
            reject(lambda:family.step(terminal,next(iter(d.BOARD-terminal.x-terminal.o),0)))
            reject(lambda:family.step(wait,True))
            reject(lambda:family.step(wait,next(iter(wait.x))))
            terminal=None;gc.collect()
            assert not family._handles and not family._claims
            lifetime=provider_lifetime_guards(family,plan,out)
    finally:assert runtime.state()==saved
    inherited(family);family._public();family.pin_check();b.recheck(pins)
    result={"format":"H5-EIGHT20-LAZY-GUARDS-V1","frame":d.frame(),"outside_start_rejections":109,
        "mutations_rejected_before_public_access":102,"issued_state_and_descendant_mutations_rejected":True,
        "early_state_projections_checked":2,"early_virtual_descendant_seals_checked":True,
        "shared_family_identity_checked":True,"finite_payload_states_checked":0,
        "actual_free_cell_rank_checked":True,"heterogeneous_child_state_contracts_checked":True,
        "closed_foreign_and_fabricated_states_rejected":True,"ordinary_terminal_states_rejected":True,
        "premature_DRAW_rejected":True,"premature_DRAW_child_roles":["narrow90","shared9"],
        "premature_DRAW_projections_checked":3,"full_board_DRAW_guard_checked":True,
        "nested_runtime_exception_restored":True,"runtime_restored_after_nested_exception":True,
        "unbound_repository_module_rejected":True,"all_role_hooks_authenticated":True,
        "inherited_policy_methods_unchanged":True,"strict_public_hook_exercised":True,
        "completed_children_required_in_verifier":True,"proof_inputs":pins,
        "loaded_repository_python":loaded(pins)}
    result["provider_lifetime"]=lifetime
    result["all_declared_boundaries_and_APIs_checked"]=True
    result["weak_observers_do_not_retain_providers"]=True
    b.exact(out/"guards.json",b.encoded(result));return result

def check_loaded(row,pins):
    names=row["loaded_repository_python"]
    assert names==sorted(set(names))
    assert all(name.endswith(".py") and name in pins for name in names)
    for filename in ("verify.py","source.py"):
        assert str((b.HERE/filename).relative_to(b.ROOT)) in names

def release_closed_family(family):
    assert type(family) is source.Family and not family._closed
    children=tuple(weakref.ref(handle.provider) for handle in family._claims)
    family.close()
    assert family._closed and not family._handles and not family._claims and not family._issued
    assert not family._constructing and not family._apis
    assert family._lifecycle["opened"]==family._lifecycle["retired"]
    family.__dict__.clear();family._closed=True
    gc.collect()
    assert all(ref() is None for ref in children),"Closed provider retained"
    family.close()  # Production close remains idempotent after disposal.

def completed_interfaces(completed,expected):
    assert completed._constructor_checked==list(b.ROLES)
    assert completed._lifecycle["opened"]==completed._lifecycle["retired"]==9
    assert not completed._handles and not completed._claims
    waits={};roles_by_root={}
    for selected,x5 in zip(d.SELECTED,d.ROOTS):
        _,wait=completed.start(x5);waits[selected]=wait
        roles=sorted({row[3] for row in expected["first_interfaces"] if row[0]==selected})
        assert roles==sorted(d.ROOT_ROLE_COUNTS[selected]);roles_by_root[selected]=roles
    count=0
    for role in b.ROLES:
        for selected,x5 in zip(d.SELECTED,d.ROOTS):
            if role not in roles_by_root[selected]:continue
            xp=next(row[1] for row in expected["first_interfaces"] if row[0]==selected and row[3]==role)
            q,state=completed.step(waits[selected],xp)
            assert type(state) is source._Continuation and state.role==role
            assert q==d.route(x5|{xp})[2] and state.remaining==113
            provider,api=completed._check_handle(state.handle)
            assert state.child in provider._issued and state.child.owner is provider._owner
            assert state.child.remaining==b.MAX_REMAINING[role]
            completed._check_state(state);count+=1
        state=provider=None;gc.collect();completed._check_lifecycle()
        assert not completed._handles and not completed._claims
    assert count==54 and len(waits)==8
    assert completed._lifecycle["opened"]==completed._lifecycle["retired"]==18
    completed.pin_check()
    return {"H5_starts_checked":8,"role_handoffs_checked":54,"static_provider_constructors_checked":9,
        "callback_provider_constructions":9,"callback_provider_retirements":9,
        "all_declared_roles_checked":True,"no_live_provider_graphs_retained":True}

def aggregate(spec,out,family,pins,failed_probes):
    assert failed_probes==[True,True]
    runtime=family._public();saved=runtime.state()
    completed_child_inputs={role:b.merge(values) for role,values in family._boundaries.items()}
    release_closed_family(family)
    assert family._closed and set(family.__dict__)=={"_closed"}
    assert not (out/"verified.json").exists() and not (b.HERE/"complete.json").exists()
    expected=b.expected_geometry(spec)
    geo=b.load(out/"geometry.json")
    assert {k:v for k,v in geo.items() if k not in ("proof_inputs","loaded_repository_python")}==expected
    assert geo["frame"]==d.frame() and geo["proof_inputs"]==pins;check_loaded(geo,pins)
    del geo
    runtime_report=b.load(out/"runtime.json")
    assert runtime_report["frame"]==d.frame() and runtime_report["proof_inputs"]==pins;check_loaded(runtime_report,pins)
    assert runtime_report["format"]=="H5-EIGHT20-LAZY-RUNTIME-V1"
    assert runtime_report["runtime_H5_starts"]==8 and runtime_report["runtime_X6_interfaces"]==920
    assert runtime_report["role_handoffs"]==d.ROLE_COUNTS and runtime_report["opaque_H6_payloads"]==920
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
    assert runtime_report["shared_family_identity_checked"] is True
    assert runtime_report["static_role_grouping_checked"] is True
    assert runtime_report["weak_adoption_observer_checked"] is True
    assert runtime_report["runtime_provider_constructions"]==runtime_report["runtime_provider_retirements"]==9
    del runtime_report
    fixture_plan=b.expected_fixtures(spec);plan=fixture_plan["rows"];assert len(plan)==392
    plays=[];batch_digests=[]
    for number in range(d.FIXTURE_BATCHES):
        fx=b.load(out/("fixtures"+str(number).zfill(3)+".json"))
        assert fx["frame"]==d.frame() and fx["proof_inputs"]==pins;check_loaded(fx,pins)
        batch=fixture_plan["fixture_batches"][number]
        rows=[plan[i] for i in batch["row_ids"]]
        assert fx["format"]=="H5-EIGHT20-LAZY-FIXTURES-V1"
        assert fx["fixture_batch_number"]==number and fx["fixture_H5_move"]==batch["H5_move"] and fx["fixture_ids"]==[row["id"] for row in rows]
        assert 1<=fx["ordinary_fixture_count"]==len(rows)==batch["ordinary_fixture_count"]<=20
        current=fx["ordinary_fixtures"];assert len(current)==len(rows)
        assert [row["id"] for row in current]==fx["fixture_ids"]
        assert fx["fixture_transcript_sha256"]==digest(current)
        assert fx["ordinary_terminal_kinds"]==sorted({p["result"] for p in current})
        for key in ("all_child_payload_identities_preserved","all_earlier_terminals_checked",
                    "ordinary_terminal_timing_checked","full_board_DRAW_guard_checked","strict_public_hook_for_each_valid_callback",
                    "actual_free_cell_rank_checked","heterogeneous_child_state_contracts_checked","all_early_prefix_contracts_checked",
                    "all_reachable_finite_prefixes_checked","shared_family_identity_checked","runtime_restored"):
            assert fx[key] is True,key
        assert fx["verifier_public_cache_used"] is False and fx["child_certificates_replayed"] is False
        plays.extend(current);batch_digests.append(fx["fixture_transcript_sha256"])
        del current,fx
    assert len(plays)==392 and [p["id"] for p in plays]==list(range(392))
    for record,item in zip(plays,plan):
        assert set(record)=={"id","H5_move","X6_move","role","first_child_index","H7_role","child_H7_index",
                            "scenario","prefix_X_moves","early_prefix_contract","finite_entry_pin","X_callbacks","O_replies","result","final_x","final_o",
                            "opaque_child_adoptions","steps_sha256","rank_semantics","child_rank_semantics",
                            "observed_prefix_O_replies","observed_prefix_child_kinds","finite_O_replies","finite_remaining_path"}
        for key in ("id","H5_move","X6_move","role","first_child_index","H7_role","child_H7_index",
                    "scenario","prefix_X_moves","early_prefix_contract","finite_entry_pin"):assert record[key]==item[key]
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
        finite=record["scenario"].startswith("finite_")
        assert finite==(record["H7_role"] in ("finite26","finite22","finite4"))
        assert record["finite_O_replies"]==item["expected_finite_O_replies"]
        assert record["finite_remaining_path"]==item["expected_finite_rank_path"]
        assert (record["finite_entry_pin"] is not None)==finite
        if finite:
            assert len(record["finite_O_replies"])==len(record["prefix_X_moves"])-1
            assert set(record["finite_O_replies"])<=oo
        if record["scenario"]=="finite_OWIN":assert record["result"]=="OWIN" and record["X_callbacks"]==len(record["prefix_X_moves"])
        if record["scenario"]=="OWIN":assert record["result"]=="OWIN" and record["X_callbacks"]==3
        if record["scenario"]=="early_pending_OWIN":assert record["result"]=="OWIN" and record["X_callbacks"]==4
        assert (record["result"]=="OWIN" and d.won(oo) and len(xx)==len(oo) and record["O_replies"]==record["X_callbacks"]) or (
            record["result"]=="DRAW" and xx|oo==d.BOARD and len(xx)==63 and len(oo)==62 and not d.won(oo) and record["O_replies"]==record["X_callbacks"]-1)
        assert len(xx)==5+record["X_callbacks"] and len(oo)==5+record["O_replies"]
        value=record["steps_sha256"];assert type(value) is str and len(value)==64 and set(value)<=set("0123456789abcdef")
    finite_plays=[r for r in plays if r["scenario"].startswith("finite_")]
    assert len(finite_plays)==0
    routes={(r["H5_move"],r["X6_move"],r["prefix_X_moves"][1],r["H7_role"],r["child_H7_index"]) for r in finite_plays}
    assert len(routes)==0 and routes=={(r["H5_move"],r["X6_move"],r["X7_move"],r["H7_role"],r["child_H7_index"]) for r in expected["finite_route_instances"]}
    assert sorted({r["child_H7_index"] for r in finite_plays})==[]
    guard=b.load(out/"guards.json")
    assert guard["frame"]==d.frame() and guard["proof_inputs"]==pins;check_loaded(guard,pins)
    assert guard["format"]=="H5-EIGHT20-LAZY-GUARDS-V1"
    assert guard["outside_start_rejections"]==109 and guard["mutations_rejected_before_public_access"]==102
    assert guard["early_state_projections_checked"]==2 and guard["finite_payload_states_checked"]==0
    assert guard["premature_DRAW_projections_checked"]==3
    assert guard["premature_DRAW_child_roles"]==["narrow90","shared9"]
    for key in ("issued_state_and_descendant_mutations_rejected","closed_foreign_and_fabricated_states_rejected",
                "ordinary_terminal_states_rejected","premature_DRAW_rejected","full_board_DRAW_guard_checked",
                "nested_runtime_exception_restored","runtime_restored_after_nested_exception",
                "unbound_repository_module_rejected","all_role_hooks_authenticated",
                "actual_free_cell_rank_checked","heterogeneous_child_state_contracts_checked","early_virtual_descendant_seals_checked","shared_family_identity_checked",
                "inherited_policy_methods_unchanged","strict_public_hook_exercised","completed_children_required_in_verifier"):
        assert guard[key] is True,key
    lifetime=guard["provider_lifetime"]
    assert lifetime=={"handle_mutations_rejected_before_public":10,"inactive_static_mutations_rejected":6,
        "coexisting_provider_roles":2,"same_role_issued_states":2,"independent_role_resumptions":3,
        "retired_and_reopened_role_generations":1,"normal_provider_constructions":3,
        "normal_provider_retirements":3,"close_invalidated_retained_states":2,
        "closed_parent_API_rejections":5,"all_static_constructors_checked":9,"cleanup_error_channel_checks":1,
        "state_owned_provider_identity_checked":True,"unused_provider_graphs_collected":True,
        "parent_close_detaches_retained_provider_graphs":True,"cleanup_failures_observable":True}
    assert guard["all_declared_boundaries_and_APIs_checked"] is True
    assert guard["weak_observers_do_not_retain_providers"] is True
    del guard
    boundary=b.receipt_inputs(spec,out);assert len(boundary)==859
    report={"format":"H5-EIGHT20-LAZY-COMPLETE-V1","complete_source":True,"complete_local_H5_controller":True,
        "frame":d.frame(),"runtime_H5_starts":8,"runtime_X6_interfaces":920,"role_handoffs":d.ROLE_COUNTS,
        "rank_semantics":"actual_free_cells","max_start_remaining":115,"child_rank_semantics":b.RANK_SEMANTICS,
        "geometric_X7_interfaces":103960,"next_roles":expected["next_roles"],
        "ordinary_fixture_count":392,"ordinary_fixtures":plays,"ordinary_terminal_kinds":sorted({p["result"] for p in plays}),
        "fixture_batches":22,"fixture_batch_H5_moves":[row["H5_move"] for row in fixture_plan["fixture_batches"]],
        "fixture_batch_sha256":batch_digests,"finite_fixture_count":0,"finite_route_instances":0,
        "finite_H7_indices":[],"finite_fixture_transcript_sha256":digest(finite_plays),
        "first_interface_sha256":expected["first_interface_sha256"],"second_interface_sha256":expected["second_interface_sha256"],
        "fixture_transcript_sha256":digest(plays),"opaque_H6_payloads":920,
        "outside_start_rejections":109,"mutation_rejection_count":102,"early_state_projections_checked":2,"finite_payload_states_checked":0,
        "strict_public_hook_for_each_valid_callback":True,"verifier_public_cache_used":False,
        "child_validity_inherited_from_completed_receipts":True,"child_certificates_replayed":False,
        "completed_child_inputs":completed_child_inputs,"gate_outputs":{str((out/name).relative_to(b.ROOT)):b.meta(out/name) for name in b.OUTPUTS},
        "whole_H5_router_complete":False,"ordinary_opening_complete":False,"concrete_Lean_instance":False,
        "provider_lifetime":lifetime,"runtime_provider_constructions":9,"runtime_provider_retirements":9,
        "failed_explicit_provider_constructors_checked":9,"failed_default_missing_descriptor_checked":1,
        "proof_inputs":boundary}
    report.update({key:True for key in b.COMPLETION_FLAGS})
    b.recheck(boundary);b.exact(out/"verified.json",b.encoded(report))
    gc.collect()
    completed=source.Family(out)
    try:
        assert completed.completed_receipt()==report and len(completed.proof_inputs())==860
        with completed._public().bounded_runtime():
            explicit_counts=completed_interfaces(completed,expected)
    finally:
        wait=state=None
        release_closed_family(completed)
        del completed
    assert not (b.HERE/"complete.json").exists()
    descriptor={"format":"H5-EIGHT20-LAZY-DEFAULT-V1","root":str(out.relative_to(b.ROOT)),
        "authority":b.meta(b.HERE/"authority.json"),"verified":b.meta(out/"verified.json")}
    b.exact(b.HERE/"complete.json",b.encoded(descriptor))
    completed=source.Family()
    try:
        assert completed.root==out and completed.completed_receipt()==report
        defaults=completed.proof_inputs();assert len(defaults)==861
        with completed._public().bounded_runtime():
            default_counts=completed_interfaces(completed,expected)
        completed.pin_check();b.recheck(defaults)
    finally:
        wait=state=None
        release_closed_family(completed)
        del completed
    assert runtime.state()==saved
    assert explicit_counts==default_counts==b.CONSTRUCTOR_CHECKS_EXPECTED
    b.exact(out/"default_contract.json",b.encoded({"format":"H5-EIGHT20-LAZY-DEFAULT-CONTRACT-V1",
        "frame":d.frame(),"real_explicit_constructor_passed":True,"real_no_argument_constructor_passed":True,
        "rank_semantics":"actual_free_cells","max_start_remaining":115,"child_rank_semantics":b.RANK_SEMANTICS,
        "all_H5_roots_and_child_roles_checked":True,"strict_public_hook_exercised":True,
        "failed_constructor_probe_disposal_checked":True,"aggregate_reduction_without_live_family":True,
        "phase_envelopes_released_after_validation":True,"explicit_constructor_checks":explicit_counts,
        "default_constructor_checks":default_counts,"all_static_provider_constructors_checked":True,
        "provider_graphs_retired_between_constructor_probes":True,"proof_inputs":defaults}))
    b.exact(out/"performance.json",b.encoded({"rss_kib":b.rss(),
        "fresh_explicit_and_no_argument_defaults_passed":True,"initial_proof_inputs":834,
        "proof_inputs":859,"explicit_proof_inputs":860,"default_proof_inputs":861}))
    return report

def reject_uncompleted_constructor(out,default=False):
    # Allocate the ordinary object explicitly only to retain its failed-construction
    # handle. Explicit failure occurs after all nine original child constructors;
    # absent default-descriptor failure occurs before any child is constructed.
    assert source.Family.__new__ is object.__new__
    probe=source.Family.__new__(source.Family);reference=weakref.ref(probe)
    try:
        if default:reject(lambda:source.Family.__init__(probe))
        else:reject(lambda:source.Family.__init__(probe,out))
        assert probe._closed and not probe._handles and not probe._claims and not probe._issued
        expected=0 if default else 9
        assert probe._constructor_checked==([] if default else list(b.ROLES))
        assert probe._lifecycle["opened"]==probe._lifecycle["retired"]==expected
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
    assert all(type(p) is int for p in foreign.x|foreign.o) and foreign.remaining==115
    release_closed_family(other)
    reject(lambda:other.start(d.ROOTS[0]))
    del other
    gc.collect()
    assert reference() is None,"Retained foreign Wait kept its Family alive"
    return foreign

def main():
    parser=argparse.ArgumentParser()
    parser.add_argument("--authority-sha256",required=True)
    parser.add_argument("--output",type=Path,required=True)
    parser.add_argument("--phase",choices=("geometry","runtime",*(f"fixtures{i:03d}" for i in range(d.FIXTURE_BATCHES)),"guards","aggregate"),required=True)
    args=parser.parse_args();spec=b.authority(args.authority_sha256);out=args.output.resolve()
    assert out.parent==b.HERE/"runs" and out.is_dir()
    assert not (out/"verified.json").exists() and not (b.HERE/"complete.json").exists()
    def expired(*_):raise TimeoutError("H5 composition phase budget")
    limit=1200 if args.phase in ("runtime","guards") else 600 if args.phase.startswith("fixtures") else 600
    old=signal.signal(signal.SIGALRM,expired);signal.setitimer(signal.ITIMER_REAL,limit)
    family=None
    try:
        failed_probes=[reject_uncompleted_constructor(out),reject_uncompleted_constructor(out,True)]
        assert failed_probes==[True,True]
        foreign=prepare_foreign_wait(out) if args.phase=="guards" else None
        family=source.Family._for_verifier(out)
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
