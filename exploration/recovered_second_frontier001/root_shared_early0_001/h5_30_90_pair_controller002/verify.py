"""Fresh 30/90 ordinary composition with retimed starts and separate provider ranks."""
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

def finite_summary(row,pin,expected_pure):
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
    depth=walk(row["node"]);assert counts["pure"]==expected_pure
    assert b.part(pin)=={"bytes":len(b.encoded(row)),"sha256":digest(row)}
    return {"height":depth,"entry_pin":b.part(pin),**counts}

def geometry(spec,out,family,pins):
    first=[];second=[];starts=[];unique=set();roles=Counter();next_roles=Counter();nested=Counter()
    finite_routes=[];finite_entries={}
    for v,x5 in zip(d.SELECTED,d.ROOTS):
        o5=d.after(x5)
        assert d.start(x5)==x5 and not d.won(d.BEFORE) and not d.won(o5)
        legal=sorted(d.BOARD-x5-o5);assert len(legal)==115
        starts.append([v,sorted(x5),d.o5(x5)])
        for xp in legal:
            x6=x5|{xp};role,index,q,canonical=d.route(x6);o6=o5|{q}
            assert not d.won(x6) and q in d.BOARD-x6-o5 and not d.won(o6)
            assert not d.holes(x6,o6)
            api=family._apis[role]
            if role=="o30":
                assert api.d.start(x6)==x6 and api.d.global_index(x6)==index
            elif role=="narrow90":
                assert api.d.admits(x6) and api.d.VARIABLES[index]==xp
                assert api.d.holes(x6,api.d.BEFORE)=={90}
            else:
                assert role in d.EARLY_ROLES and api.d.root_index(x6)==index==0
                assert api.d.BASES[0]==x6 and api.d.BEFORES[0]==o6
            if role in d.RETIMED_ROLES:
                assert canonical in o5 and q==91 and api.d.BEFORE==d.CANONICAL_BEFORE
                assert api.d.AFTER==d.CANONICAL_BEFORE|{canonical}==o6
            else:assert canonical==q==20
            first.append([v,xp,index,role,q,113,b.MAX_REMAINING[role],b.RANK_SEMANTICS[role],canonical])
            unique.add((x6,o6));roles[role]+=1
            legal7=sorted(d.BOARD-x6-o6);assert len(legal7)==113
            for x7p in legal7:
                x7=x6|{x7p};assert not d.won(x7)
                if role=="o30":
                    child_role,child_index,native=api.d.route(x7)
                    assert child_role in ("direct","narrow")
                elif role=="narrow90":
                    child_index=api.d.child_index(x7);native=child_index
                    child_role="narrow90_finite" if child_index==14 else "narrow90_direct"
                else:
                    special=role=="exceptional4" and x7p==api.d.SPECIAL
                    child_role=role+("_counter" if special else "_direct")
                    child_index=None if special else api.d.VARIABLES[0].index(x7p)
                    native=api.d.VARIABLES[0].index(x7p)
                    if not special:assert api.d.decode(0,child_index)==x7
                if child_role in ("narrow90_finite","narrow"):
                    finite_routes.append({"H5_move":v,"X6_move":xp,"H6_index":index,"X7_move":x7p,
                        "role":role,"H7_role":child_role,"child_H7_index":child_index,"native_child_index":native})
                    if role=="narrow90":
                        key="narrow90/14"
                        row=family._children[role]._child.late["14"]
                        pin={"bytes":len(b.encoded(row)),"sha256":digest(row)}
                        if key not in finite_entries:finite_entries[key]=finite_summary(row,pin,111)
                    else:
                        key="o30/narrow/4022";assert child_index==124823 and native==4022
                        row,item=family._children[role]._children["narrow"]._row(native)
                        if key not in finite_entries:finite_entries[key]=finite_summary(row,item,109)
                second.append([v,xp,index,x7p,role,child_role,child_index])
                next_roles[child_role]+=1;nested[role+"/"+child_role]+=1
    assert len(finite_routes)==4 and len(finite_entries)==2
    result={"format":"H5-30-90-PAIR2-GEOMETRY-V1","frame":d.frame(),"lines":len(d.LINES),
        "all_start_boards_and_O5_legal":True,"all_legal_X6_nonwinning":True,
        "all_child_O6_legal":True,"all_legal_X7_nonwinning":True,"H5_starts":2,
        "X6_interfaces":230,"distinct_H6_children":len(unique),"child_roles":dict(roles),
        "geometric_X7_interfaces":len(second),"next_roles":dict(next_roles),
        "next_roles_by_H6_role":dict(nested),"all_reached_O30_H7_assigned":True,
        "rank_semantics":"actual_free_cells","max_start_remaining":115,"rank_after_first_O6":113,
        "child_rank_semantics":b.RANK_SEMANTICS,"child_max_remaining":b.MAX_REMAINING,
        "start_rows":starts,"first_interfaces":first,"first_interface_sha256":digest(first),
        "second_interface_sha256":digest(second),"finite_route_instances":finite_routes,
        "finite_entries":finite_entries,"retimed_provider_starts":228,"exceptional_provider_starts":2,
        "canonical_reply_not_exposed":True,"actual_and_canonical_child_boards_equal":True,
        "child_source_validity_replayed":False}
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

def exceptional_child(family,state):
    assert state.role in d.EARLY_ROLES
    api=family._apis[state.role];provider=family._children[state.role];child=state.child
    assert type(child) is api._State and child.owner is provider._owner
    provider._check_state(child)
    assert child.x==state.x and child.o==state.o and child.remaining==state.remaining
    if child.kind=="start":assert type(child.policy) is int and child.policy==0
    return child

def runtime_gate(spec,out,family,pins):
    runtime=family._public();saved=runtime.state()
    rows=[];roles=Counter();payloads=0;retimed=0
    inherited(family);family.pin_check()
    try:
        with runtime.bounded_runtime():
            with observe_adoption(family) as seen:
                for v,x5 in zip(d.SELECTED,d.ROOTS):
                    o5=d.after(x5);q,wait=family.start(x5)
                    assert q==d.o5(x5) and type(wait) is source._Wait
                    assert wait.owner is family._owner and wait.x==x5 and wait.o==o5 and wait.remaining==115
                    for xp in sorted(d.BOARD-x5-o5):
                        before=len(seen);reply,state=family.step(wait,xp)
                        role,index,expected,canonical=d.route(x5|{xp})
                        assert reply==expected and type(state) is source._Continuation
                        assert state.owner is family._owner and state in family._issued
                        assert state.role==role and state.x==x5|{xp} and state.o==o5|{reply}
                        assert len(seen)==before+1 and seen[-1][0]==role and seen[-1][1] is state.child and seen[-1][2] is state
                        api=family._apis[role];provider=family._children[role]
                        assert state.child in provider._issued and state.child.owner is provider._owner
                        assert state.child.x==state.x and state.child.o==state.o
                        assert state.remaining==113==wait.remaining-2 and state.child.remaining==b.MAX_REMAINING[role]
                        if role in d.EARLY_ROLES:
                            child=exceptional_child(family,state)
                            assert child.kind=="start" and child.policy==0
                            assert child.x==api.d.BASES[0] and child.o==api.d.BEFORES[0]
                        else:
                            assert type(state.child) is api._Wait and role in d.RETIMED_ROLES
                            assert canonical in o5 and reply==91 and reply not in wait.x|wait.o
                            assert state.o==d.CANONICAL_BEFORE|{canonical}==api.d.AFTER
                            retimed+=1
                        family._check_state(state)
                        rows.append([v,xp,index,role,reply,state.remaining,state.child.remaining,b.RANK_SEMANTICS[role],canonical])
                        roles[role]+=1;payloads+=1
    finally:assert runtime.state()==saved
    expected=b.expected_geometry(spec)
    assert rows==expected["first_interfaces"] and dict(roles)==d.ROLE_COUNTS and payloads==230 and retimed==228
    inherited(family);family._public();family.pin_check();b.recheck(pins)
    result={"format":"H5-30-90-PAIR2-RUNTIME-V1","frame":d.frame(),"runtime_H5_starts":2,
        "runtime_X6_interfaces":230,"role_handoffs":dict(roles),"first_interfaces":rows,
        "first_interface_sha256":digest(rows),"opaque_H6_payloads":payloads,"retimed_provider_starts":retimed,
        "exceptional_provider_starts":2,"rank_semantics":"actual_free_cells","max_start_remaining":115,
        "rank_after_first_O6":113,"child_rank_semantics":b.RANK_SEMANTICS,"child_max_remaining":b.MAX_REMAINING,
        "actual_free_cell_rank_checked":True,"heterogeneous_child_state_contracts_checked":True,
        "exceptional_book_identity_checked":True,"retimed_provider_replies_checked":True,
        "canonical_actual_child_boards_equal":True,
        "all_start_boards_and_O5_legal":True,"all_legal_X6_interfaces_checked":True,
        "all_earlier_terminals_checked":True,"all_child_payload_identities_preserved":True,
        "inherited_policy_methods_unchanged":True,"ordinary_terminal_timing_checked":True,
        "strict_public_hook_for_each_valid_callback":True,"verifier_public_cache_used":False,
        "adoption_observer_calls_original_method_unchanged":True,
        "runtime_restored":True,"child_certificates_replayed":False,
        "proof_inputs":pins,"loaded_repository_python":loaded(pins)}
    b.exact(out/"runtime.json",b.encoded(result));return result

def play(family,plan):
    x5=d.BASE|{plan["H5_move"]};q,state=family.start(x5);assert q==d.o5(x5) and state.remaining==115
    prefix=plan["prefix_X_moves"];scenario=plan["scenario"];early=plan["role"] in d.EARLY_ROLES
    assert type(prefix) is list and len(prefix) in (2,3,4) and prefix[0]==plan["X6_move"]
    finite=scenario.startswith("finite_")
    assert finite==(plan["finite_entry_pin"] is not None)
    assert (len(plan["expected_prefix_O_replies"])==len(plan["expected_child_rank_path"])==len(prefix)) if finite or scenario.startswith("exceptional_") else (plan["expected_prefix_O_replies"]==plan["expected_child_rank_path"]==[])
    steps=[];observed=[];prefix_replies=[];prefix_ranks=[];prefix_kinds=[];forced_future=None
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
                role,index,expected,canonical=d.route(xx)
                assert state.role==plan["role"]==role and q==expected
                assert index==plan["first_child_index"] and state.remaining==113
                assert state.child.remaining==b.MAX_REMAINING[role]
                if role in d.RETIMED_ROLES:
                    assert canonical in before.o and q==91 and state.o==d.CANONICAL_BEFORE|{canonical}
            if early:
                child=exceptional_child(family,state)
                if number==1 and scenario.startswith("exceptional_"):
                    assert state.role=="exceptional4" and xp==93 and child.kind=="pending"
                    assert child.policy[:2]==[34,41];forced_future=child.policy[2]
                if number==2 and scenario.startswith("exceptional_"):
                    if xp==34:
                        assert q==41 and child.kind=="single" and child.policy is forced_future and state.remaining==109
                    else:assert q==34 and child.kind=="OWIN" and state.remaining==0
                child_kind=child.kind
            else:child_kind=type(state.child).__name__
            if number==1:
                if state.role=="o30":
                    role,index,native=family._apis[state.role].d.route(xx)
                    assert state.child.role==role==plan["H7_role"]
                    assert index==plan["child_H7_index"] and native==plan["native_child_index"]
                elif state.role=="narrow90":
                    index=family._apis[state.role].d.child_index(xx)
                    assert plan["child_H7_index"]==plan["native_child_index"]==index
                    assert plan["H7_role"]==("narrow90_finite" if index==14 else "narrow90_direct")
                else:
                    api=family._apis[state.role];special=state.role=="exceptional4" and xp==93
                    index=api.d.VARIABLES[0].index(xp)
                    assert plan["H7_role"]==state.role+("_counter" if special else "_direct")
                    assert plan["child_H7_index"]==(None if special else index) and plan["native_child_index"]==index
            if number<len(prefix):
                prefix_replies.append(q);prefix_ranks.append(state.child.remaining);prefix_kinds.append(child_kind)
                if plan["expected_prefix_O_replies"]:
                    assert q==plan["expected_prefix_O_replies"][number]
                    assert state.child.remaining==plan["expected_child_rank_path"][number]
                if plan["expected_child_kinds"]:assert child_kind==plan["expected_child_kinds"][number]
                if finite and 1<=number<len(prefix)-1:
                    assert type(state) is source._Continuation and state.child.remaining>0
                    if state.role=="narrow90":assert state.child.child["mode"]=="book"
                    else:assert state.child.role=="narrow" and state.child.child.kind=="finite"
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
    if plan["expected_terminal_on_prefix"]=="OWIN":assert state.result=="OWIN" and len(steps)==len(prefix)
    result={key:plan[key] for key in ("id","H5_move","X6_move","role","first_child_index","H7_role",
        "child_H7_index","native_child_index","scenario","prefix_X_moves","finite_entry_pin")}
    result.update(X_callbacks=len(steps),O_replies=sum(row[3] is not None for row in steps),
        result=state.result,final_x=sorted(state.x),final_o=sorted(state.o),
        opaque_child_adoptions=len(observed),steps_sha256=digest(steps),
        rank_semantics="actual_free_cells",child_rank_semantics=b.RANK_SEMANTICS[plan["role"]],
        observed_prefix_O_replies=prefix_replies,observed_prefix_child_kinds=prefix_kinds,
        observed_prefix_child_ranks=prefix_ranks)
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
                value,_=play(family,row);plays.append(value)
    finally:assert runtime.state()==saved
    assert len(plays)==len(rows)
    inherited(family);family._public();family.pin_check();b.recheck(pins)
    result={"format":"H5-30-90-PAIR2-FIXTURES-V1","frame":d.frame(),
        "fixture_batch_number":selected,"fixture_H5_move":batch["H5_move"],"fixture_ids":[row["id"] for row in rows],
        "ordinary_fixture_count":len(plays),"ordinary_fixtures":plays,
        "ordinary_terminal_kinds":sorted({p["result"] for p in plays}),
        "fixture_transcript_sha256":digest(plays),"all_child_payload_identities_preserved":True,
        "all_earlier_terminals_checked":True,"ordinary_terminal_timing_checked":True,
        "actual_free_cell_rank_checked":True,"heterogeneous_child_state_contracts_checked":True,
        "all_early_prefix_contracts_checked":True,"all_reachable_finite_prefixes_checked":True,
        "exceptional_book_identity_checked":True,"full_board_DRAW_guard_checked":True,"strict_public_hook_for_each_valid_callback":True,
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

def guards(spec,out,family,pins,foreign):
    assert type(foreign) is source._Wait and type(foreign.owner) is object
    assert set(vars(foreign))=={"owner","x","o","remaining"} and foreign.remaining==115
    assert type(foreign.x) is frozenset and type(foreign.o) is frozenset
    runtime=family._public();saved=runtime.state();mutations=0;outside=0;retiming_rejections=0
    for v in sorted(d.BOARD-d.BASE-d.BEFORE):
        if v not in d.SELECTED:
            reject(lambda v=v:family.start(d.BASE|{v}));outside+=1
    assert outside==115
    reject(lambda:family.start([0,1,30,60,120,120]))
    reject(lambda:family.start([False,1,30,60,120]))
    reject(lambda:family.start([0,1,30,60]))
    try:
        with runtime.bounded_runtime():
            _,wait=family.start(d.ROOTS[0]);plan=b.expected_fixtures(spec)["rows"]
            choose=lambda role:next(r for r in plan if r["role"]==role and r["scenario"]=="first_branch")
            row=choose("o30")
            fixed=prefix_state(family,row,1);fixedpure=prefix_state(family,row,2);duplicate=prefix_state(family,row,1)
            assert fixed.remaining==113 and fixedpure.remaining==111 and fixedpure.child.remaining==0
            assert fixedpure.child.role=="direct"
            row=choose("narrow90")
            narrow=prefix_state(family,row,1);narrowpure=prefix_state(family,row,2)
            assert narrow.remaining==113 and narrowpure.remaining==111 and narrowpure.child.remaining==0
            assert narrowpure.child.child["mode"]=="pure"
            early=[]
            for role in d.EARLY_ROLES:
                row=choose(role);start=prefix_state(family,row,1);alternate=prefix_state(family,row,1)
                direct=prefix_state(family,row,2);cs=exceptional_child(family,start);cd=exceptional_child(family,direct)
                assert cs.kind=="start" and cs.policy==0 and cd.kind=="single" and cd.policy.kind=="pure"
                early.append((role,start,alternate,direct,cs,cd))
            pending_plan=next(r for r in plan if r["scenario"]=="exceptional_forced")
            pending=prefix_state(family,pending_plan,2);cp=exceptional_child(family,pending);future=cp.policy[2]
            assert cp.kind=="pending" and cp.policy[:2]==[34,41] and future.kind=="pure"
            finite=[]
            for row in plan:
                if row["scenario"]!="finite_lowest":continue
                for length in range(2,len(row["prefix_X_moves"])):
                    state=prefix_state(family,row,length)
                    assert state.child.remaining==row["expected_child_rank_path"][length-1]>0
                    if state.role=="narrow90":assert state.child.child["mode"]=="book"
                    else:assert state.child.role=="narrow" and state.child.child.kind=="finite"
                    finite.append(state)
            assert len(finite)==6
            original=family._public
            def public_forbidden(*_args,**_kwargs):raise LookupError("Mutation reached public access")
            family._public=public_forbidden
            try:
                for name,value in (("owner",object()),("x",set(wait.x)),("o",frozenset()),("remaining",113)):
                    mutate_attr(wait,name,value,lambda:family.step(wait,min(d.BOARD-wait.x-wait.o)));mutations+=1
                for obj,name,value,state in (
                    (fixed,"role","narrow90",fixed),(fixed,"child",duplicate.child,fixed),
                    (fixed.child,"owner",object(),fixed),(fixed.child,"remaining",2,fixed),
                    (fixedpure,"x",set(fixedpure.x),fixedpure),(fixedpure.child,"role","primary",fixedpure)):
                    mutate_attr(obj,name,value,lambda state=state:family.step(state,min(d.BOARD-state.x-state.o)));mutations+=1
                policy=fixedpure.child.child.child.policy;assert type(policy) is dict
                policy["_pair_mutation"]=True
                try:reject(lambda:family.step(fixedpure,min(d.BOARD-fixedpure.x-fixedpure.o)))
                finally:del policy["_pair_mutation"]
                mutations+=1
                forged=source._Continuation(fixedpure.owner,fixedpure.role,fixedpure.child,fixedpure.x,fixedpure.o,fixedpure.remaining)
                reject(lambda:family.step(forged,min(d.BOARD-forged.x-forged.o)));mutations+=1
                for obj,name,value,state in (
                    (narrow.child,"x",frozenset(),narrow),(narrow,"remaining",1,narrow),
                    (narrowpure,"o",frozenset(),narrowpure)):
                    mutate_attr(obj,name,value,lambda state=state:family.step(state,min(d.BOARD-state.x-state.o)));mutations+=1
                policy=narrowpure.child.child;policy["_pair_mutation"]=True
                try:reject(lambda:family.step(narrowpure,min(d.BOARD-narrowpure.x-narrowpure.o)))
                finally:del policy["_pair_mutation"]
                mutations+=1
                forged=source._Continuation(narrowpure.owner,narrowpure.role,narrowpure.child,narrowpure.x,narrowpure.o,narrowpure.remaining)
                reject(lambda:family.step(forged,min(d.BOARD-forged.x-forged.o)));mutations+=1
                assert mutations==17
                for role,start,alternate,direct,cs,cd in early:
                    api=family._apis[role];virtual=cd.policy
                    forged_virtual=api._Virtual(virtual.owner,virtual.x,virtual.o,virtual.kind,virtual.policy)
                    for obj,name,value,state in (
                        (start,"remaining",111,start),(cs,"remaining",111,start),(cs,"owner",object(),start),
                        (cs,"kind","single",start),(cs,"policy",1,start),(cs,"x",set(cs.x),start),
                        (start,"child",alternate.child,start),(virtual,"owner",object(),direct),
                        (virtual,"policy",dict(virtual.policy),direct),(cd,"policy",forged_virtual,direct)):
                        mutate_attr(obj,name,value,lambda state=state:family.step(state,min(d.BOARD-state.x-state.o)));mutations+=1
                    policy=virtual.policy;policy["_pair_mutation"]=True
                    try:reject(lambda state=direct:family.step(state,min(d.BOARD-state.x-state.o)))
                    finally:del policy["_pair_mutation"]
                    mutations+=1
                    forged=api._State(cs.owner,cs.x,cs.o,cs.remaining,cs.kind,cs.policy)
                    mutate_attr(start,"child",forged,lambda:family.step(start,min(d.BOARD-start.x-start.o)));mutations+=1
                assert mutations==41
                for obj,name,value in (
                    (cp,"policy",list(cp.policy)),(future,"x",frozenset()),(future,"owner",object()),
                    (cp,"remaining",1),(pending,"remaining",1),(future,"policy",dict(future.policy))):
                    mutate_attr(obj,name,value,lambda:family.step(pending,34));mutations+=1
                policy=future.policy;policy["_pair_pending_mutation"]=True
                try:reject(lambda:family.step(pending,34))
                finally:del policy["_pair_pending_mutation"]
                mutations+=1
                for state in finite:
                    payload=state.child.child
                    policy=payload if state.role=="narrow90" else payload.policy
                    assert type(policy) is dict;policy["_pair_finite_mutation"]=True
                    try:reject(lambda state=state:family.step(state,min(d.BOARD-state.x-state.o)))
                    finally:del policy["_pair_finite_mutation"]
                    mutations+=1
                    if state.role=="narrow90":obj,name=state.child,"child"
                    else:obj,name=payload,"policy"
                    mutate_attr(obj,name,b.read(b.encoded(policy)),lambda state=state:family.step(state,min(d.BOARD-state.x-state.o)));mutations+=1
                reject(lambda:family.step(foreign,2))
            finally:
                assert family._public is public_forbidden
                del family._public
                assert family._public.__func__ is original.__func__
            assert mutations==60
            for state in (wait,fixed,fixedpure,narrow,narrowpure,pending,*finite):
                family._check_state(state)
            for row in early:
                for state in row[1:4]:family._check_state(state)
            # Narrow negative probes exercise each retimed provider boundary.
            for role,v in (("narrow90",30),("o30",90)):
                provider=family._children[role];api=family._apis[role];row=choose(role)
                _,wait2=family.start(d.BASE|{v});xp=row["X6_move"];x6=wait2.x|{xp}
                canonical,issued=provider.start(x6)
                assert canonical==d.route(x6)[3] and "start" not in provider.__dict__
                provider.start=lambda _x,issued=issued:(91,issued)
                try:reject(lambda:family.step(wait2,xp));retiming_rejections+=1
                finally:del provider.start
                forged=api._Wait(issued.owner,issued.x,issued.o,issued.remaining)
                provider.start=lambda _x,canonical=canonical,forged=forged:(canonical,forged)
                try:reject(lambda:family.step(wait2,xp));retiming_rejections+=1
                finally:del provider.start
                wrong_o=frozenset((issued.o-{91})|{2})
                provider.start=lambda _x,canonical=canonical,issued=issued:(canonical,issued)
                try:
                    mutate_attr(issued,"o",wrong_o,lambda:family.step(wait2,xp));retiming_rejections+=1
                finally:del provider.start
                family._check_state(wait2)
            assert retiming_rejections==6
            draw_states=[fixedpure,narrowpure,*[r[3] for r in early]]
            assert len(draw_states)==4
            for state in draw_states:
                provider=family._children[state.role];assert "step" not in provider.__dict__
                provider.step=lambda *_args:(None,object())
                try:reject(lambda state=state:family.step(state,min(d.BOARD-state.x-state.o)))
                finally:del provider.step
            # A structurally issued synthetic guard state tests the final X/no-O transition.
            # Its placeholder certificate is not a certificate premise or a game fixture.
            provider=family._children["exceptional4"]
            fx=frozenset([0,3,4,5,6,10,13,14,15,16,19,22,23,24,26,27,29,37,40,41,42,48,50,54,55,56,57,59,60,61,62,66,67,69,70,73,75,78,79,81,85,88,89,90,92,93,94,96,99,101,106,108,110,112,113,114,115,118,120,123,124])
            fo=frozenset([1,7,8,9,11,12,17,18,20,21,25,28,30,31,33,35,36,38,39,43,44,45,46,47,49,51,52,53,58,63,64,65,68,71,72,74,76,77,80,82,83,84,86,87,91,95,97,98,100,102,103,104,105,107,109,111,116,117,119,121,122])
            sx,so=fx|{32},fo|{34}
            assert len(sx)==len(so)==62 and d.BOARD-sx-so==frozenset((2,))
            assert not d.won(sx) and not d.won(so) and not d.won(sx|{2})
            pp={"mode":"pure","remaining":0,"x":sorted(sx),"o":sorted(so),"certificate":[0,[0]*5]}
            one_child=provider._ordinary(provider._virtual(sx,so,"pure",pp))
            one=family._adopt("exceptional4",one_child,sx,so);assert one.remaining==1
            payload={"mode":"DRAW","remaining":0,"x":sorted(sx|{2}),"o":sorted(so)}
            draw_child=provider._ordinary(provider._virtual(sx|{2},so,"DRAW",payload))
            def full_pass(child,xp):
                assert child is one_child and xp==2
                return None,draw_child
            provider.step=full_pass
            try:
                q,draw=family.step(one,2)
                assert q is None and type(draw) is source._Terminal and draw.result=="DRAW"
                assert draw.remaining==0 and draw.child is draw_child and draw.o==so
                reject(lambda:family.step(draw,0))
            finally:del provider.step
            sx=frozenset((0,1,2,3,40,60));so=frozenset((5,6,7,8,30,31))
            pp={"mode":"pure","remaining":0,"x":sorted(sx),"o":sorted(so),"certificate":[0,[0]*5]}
            child=provider._ordinary(provider._virtual(sx,so,"pure",pp))
            threat=family._adopt("exceptional4",child,sx,so)
            assert d.won(sx|{4}) and not d.won(sx) and not d.won(so)
            family._public=public_forbidden
            try:reject(lambda:family.step(threat,4))
            finally:del family._public
            fixed_provider=family._children["o30"]
            assert fixed_provider._public() is runtime
            for name in ("direct","narrow"):
                result=fixed_provider._public(fixed_provider._children[name])
                assert result is not runtime and result.runtime is runtime
            assert family._children["narrow90"]._public() is runtime
            for role in d.EARLY_ROLES:
                provider=family._children[role];api=provider._public()
                assert api is provider._api and api is not runtime and api.runtime is runtime
            before=runtime.state()
            class NestedStop(Exception):pass
            try:
                with runtime.bounded_runtime():
                    family._public();raise NestedStop()
            except NestedStop:pass
            assert runtime.state()==before
            name="_h5_pair_unbound_guard_module";assert name not in sys.modules
            module=types.ModuleType(name);module.__file__=str(b.HERE/"unbound_guard_probe.py");sys.modules[name]=module
            try:reject(family._public)
            finally:sys.modules.pop(name,None)
            terminal_plan=next(r for r in plan if r["scenario"]=="exceptional_OWIN")
            _,terminal=play(family,terminal_plan)
            reject(lambda:family.step(terminal,next(iter(d.BOARD-terminal.x-terminal.o),0)))
            reject(lambda:family.step(wait,True));reject(lambda:family.step(wait,next(iter(wait.x))))
    finally:assert runtime.state()==saved
    inherited(family);family._public();family.pin_check();b.recheck(pins)
    result={"format":"H5-30-90-PAIR2-GUARDS-V1","frame":d.frame(),"outside_start_rejections":115,
        "mutations_rejected_before_public_access":60,"issued_state_and_descendant_mutations_rejected":True,
        "early_state_projections_checked":2,"early_virtual_descendant_seals_checked":True,
        "exceptional_book_identity_checked":True,"finite_payload_states_checked":6,
        "retimed_provider_reply_rejections":6,"retimed_provider_replies_checked":True,
        "canonical_actual_child_boards_equal":True,
        "actual_free_cell_rank_checked":True,"heterogeneous_child_state_contracts_checked":True,
        "closed_foreign_and_fabricated_states_rejected":True,"ordinary_terminal_states_rejected":True,
        "premature_DRAW_rejected":True,"premature_DRAW_child_roles":sorted(d.ROLES),
        "premature_DRAW_projections_checked":4,"full_board_DRAW_guard_checked":True,
        "synthetic_full_pass_rank":[1,0],"synthetic_transition_guards_are_not_certificate_premises":True,
        "X_before_O_positive_guard_checked":True,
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
    assert geo["frame"]==d.frame() and geo["proof_inputs"]==pins;check_loaded(geo,pins);del geo
    rr=b.load(out/"runtime.json")
    assert rr["frame"]==d.frame() and rr["proof_inputs"]==pins;check_loaded(rr,pins)
    assert rr["format"]=="H5-30-90-PAIR2-RUNTIME-V1"
    assert rr["runtime_H5_starts"]==2 and rr["runtime_X6_interfaces"]==rr["opaque_H6_payloads"]==230
    assert rr["role_handoffs"]==d.ROLE_COUNTS
    assert rr["retimed_provider_starts"]==228 and rr["exceptional_provider_starts"]==2
    assert rr["first_interfaces"]==expected["first_interfaces"]
    assert rr["first_interface_sha256"]==expected["first_interface_sha256"]
    assert rr["rank_semantics"]=="actual_free_cells" and rr["max_start_remaining"]==115 and rr["rank_after_first_O6"]==113
    assert rr["child_rank_semantics"]==b.RANK_SEMANTICS and rr["child_max_remaining"]==b.MAX_REMAINING
    for key in ("all_start_boards_and_O5_legal","all_legal_X6_interfaces_checked","all_earlier_terminals_checked",
                "all_child_payload_identities_preserved","inherited_policy_methods_unchanged",
                "ordinary_terminal_timing_checked","strict_public_hook_for_each_valid_callback",
                "actual_free_cell_rank_checked","heterogeneous_child_state_contracts_checked",
                "adoption_observer_calls_original_method_unchanged","runtime_restored",
                "exceptional_book_identity_checked","retimed_provider_replies_checked","canonical_actual_child_boards_equal"):
        assert rr[key] is True,key
    assert rr["verifier_public_cache_used"] is False and rr["child_certificates_replayed"] is False;del rr
    fixture_plan=b.expected_fixtures(spec);plan=fixture_plan["rows"];assert len(plan)==351
    plays=[];batch_digests=[]
    for number in range(d.FIXTURE_BATCHES):
        fx=b.load(out/("fixtures"+str(number).zfill(3)+".json"))
        assert fx["frame"]==d.frame() and fx["proof_inputs"]==pins;check_loaded(fx,pins)
        batch=fixture_plan["fixture_batches"][number];rows=[plan[i] for i in batch["row_ids"]]
        assert fx["format"]=="H5-30-90-PAIR2-FIXTURES-V1"
        assert fx["fixture_batch_number"]==number and fx["fixture_H5_move"]==batch["H5_move"]
        assert fx["fixture_ids"]==[row["id"] for row in rows]
        assert 1<=fx["ordinary_fixture_count"]==len(rows)==batch["ordinary_fixture_count"]<=20
        current=fx["ordinary_fixtures"];assert len(current)==len(rows)
        assert [row["id"] for row in current]==fx["fixture_ids"]
        assert fx["fixture_transcript_sha256"]==digest(current)
        assert fx["ordinary_terminal_kinds"]==sorted({p["result"] for p in current})
        for key in ("all_child_payload_identities_preserved","all_earlier_terminals_checked",
                    "ordinary_terminal_timing_checked","full_board_DRAW_guard_checked","strict_public_hook_for_each_valid_callback",
                    "actual_free_cell_rank_checked","heterogeneous_child_state_contracts_checked","all_early_prefix_contracts_checked",
                    "all_reachable_finite_prefixes_checked","exceptional_book_identity_checked","runtime_restored"):
            assert fx[key] is True,key
        assert fx["verifier_public_cache_used"] is False and fx["child_certificates_replayed"] is False
        plays.extend(current);batch_digests.append(fx["fixture_transcript_sha256"]);del current,fx
    assert len(plays)==351 and [p["id"] for p in plays]==list(range(351))
    copied=("id","H5_move","X6_move","role","first_child_index","H7_role","child_H7_index",
            "native_child_index","scenario","prefix_X_moves","finite_entry_pin")
    for record,item in zip(plays,plan):
        assert set(record)==set(copied)|{"X_callbacks","O_replies","result","final_x","final_o",
            "opaque_child_adoptions","steps_sha256","rank_semantics","child_rank_semantics",
            "observed_prefix_O_replies","observed_prefix_child_kinds","observed_prefix_child_ranks"}
        for key in copied:assert record[key]==item[key]
        assert record["rank_semantics"]=="actual_free_cells"
        assert record["child_rank_semantics"]==b.RANK_SEMANTICS[record["role"]]
        assert type(record["X_callbacks"]) is int and len(record["prefix_X_moves"])<=record["X_callbacks"]<=58
        assert type(record["O_replies"]) is int and record["O_replies"]==record["opaque_child_adoptions"]
        xx,oo=d.cells(record["final_x"]),d.cells(record["final_o"]);assert not xx&oo and not d.won(xx)
        x5=d.BASE|{record["H5_move"]};first_x6=x5|{record["X6_move"]}
        assert x5|set(record["prefix_X_moves"])<=xx
        role,index,reply,canonical=d.route(first_x6)
        assert role==record["role"] and index==record["first_child_index"] and d.after(x5)|{reply}<=oo
        n=len(record["prefix_X_moves"]);qs=record["observed_prefix_O_replies"]
        ranks=record["observed_prefix_child_ranks"];kinds=record["observed_prefix_child_kinds"]
        assert len(qs)==len(ranks)==len(kinds)==n and qs[0]==reply and ranks[0]==b.MAX_REMAINING[role]
        assert all(type(q) is int for q in qs) and len(set(qs))==len(qs) and set(qs)<=oo
        assert all(type(r) is int and 0<=r<=b.MAX_REMAINING[role] for r in ranks)
        assert all(type(k) is str for k in kinds)
        if role in d.EARLY_ROLES:assert kinds[0]=="start"
        else:
            assert kinds[0]=="_Wait" and reply==91 and canonical in d.after(x5)
            assert d.CANONICAL_BEFORE|{canonical}==d.after(x5)|{reply}
        if item["expected_prefix_O_replies"]:
            assert qs==item["expected_prefix_O_replies"] and ranks==item["expected_child_rank_path"]
        if item["expected_child_kinds"]:assert kinds==item["expected_child_kinds"]
        finite=record["scenario"].startswith("finite_")
        assert (record["finite_entry_pin"] is not None)==finite
        if finite and item["expected_terminal_on_prefix"]=="CONTINUE":
            assert ranks[-1]==0 and record["X_callbacks"]>n
        if item["expected_terminal_on_prefix"]=="OWIN":
            assert record["result"]=="OWIN" and record["X_callbacks"]==n and ranks[-1]==0
        if record["scenario"]=="exceptional_forced":
            assert record["prefix_X_moves"]==[91,93,34] and qs==[20,32,41] and ranks==[113,111,109]
            assert kinds==["start","pending","single"] and record["X_callbacks"]>3
        assert (record["result"]=="OWIN" and d.won(oo) and len(xx)==len(oo) and record["O_replies"]==record["X_callbacks"]) or (
            record["result"]=="DRAW" and xx|oo==d.BOARD and len(xx)==63 and len(oo)==62 and not d.won(oo) and record["O_replies"]==record["X_callbacks"]-1)
        assert len(xx)==5+record["X_callbacks"] and len(oo)==5+record["O_replies"]
        value=record["steps_sha256"];assert type(value) is str and len(value)==64 and set(value)<=set("0123456789abcdef")
    first_plays=[r for r in plays if r["scenario"]=="first_branch"];assert len(first_plays)==230
    assert {(r["H5_move"],r["X6_move"]) for r in first_plays}=={(r[0],r[1]) for r in expected["first_interfaces"]}
    finite_plays=[r for r in plays if r["scenario"].startswith("finite_")];assert len(finite_plays)==10
    routes={(r["H5_move"],r["X6_move"],r["prefix_X_moves"][1],r["H7_role"],r["native_child_index"]) for r in finite_plays}
    assert len(routes)==4 and routes=={(r["H5_move"],r["X6_move"],r["X7_move"],r["H7_role"],r["native_child_index"]) for r in expected["finite_route_instances"]}
    counter_plays=[r for r in plays if r["scenario"].startswith("exceptional_")];assert len(counter_plays)==111
    assert {r["prefix_X_moves"][2] for r in counter_plays}==d.BOARD-(d.BASE|{90,91,93})-(d.BEFORE|{30,20,32})
    assert sum(r["scenario"]=="exceptional_OWIN" for r in counter_plays)==110
    guard=b.load(out/"guards.json")
    assert guard["frame"]==d.frame() and guard["proof_inputs"]==pins;check_loaded(guard,pins)
    assert guard["format"]=="H5-30-90-PAIR2-GUARDS-V1"
    for key,value in {"outside_start_rejections":115,"mutations_rejected_before_public_access":60,
                      "early_state_projections_checked":2,"finite_payload_states_checked":6,
                      "retimed_provider_reply_rejections":6,"premature_DRAW_projections_checked":4}.items():
        assert guard[key]==value,key
    assert guard["premature_DRAW_child_roles"]==sorted(d.ROLES) and guard["synthetic_full_pass_rank"]==[1,0]
    for key in ("issued_state_and_descendant_mutations_rejected","closed_foreign_and_fabricated_states_rejected",
                "ordinary_terminal_states_rejected","premature_DRAW_rejected","full_board_DRAW_guard_checked",
                "nested_runtime_exception_restored","runtime_restored_after_nested_exception",
                "unbound_repository_module_rejected","all_role_hooks_authenticated",
                "actual_free_cell_rank_checked","heterogeneous_child_state_contracts_checked","early_virtual_descendant_seals_checked",
                "exceptional_book_identity_checked","retimed_provider_replies_checked","canonical_actual_child_boards_equal",
                "inherited_policy_methods_unchanged","strict_public_hook_exercised","completed_children_required_in_verifier",
                "synthetic_transition_guards_are_not_certificate_premises","X_before_O_positive_guard_checked"):
        assert guard[key] is True,key
    del guard
    boundary=b.receipt_inputs(spec,out);assert len(boundary)==b.EXPECTED_RECEIPT_COUNT
    report={"format":"H5-30-90-PAIR2-COMPLETE-V1","complete_source":True,"complete_local_H5_controller":True,
        "frame":d.frame(),"runtime_H5_starts":2,"runtime_X6_interfaces":230,"role_handoffs":d.ROLE_COUNTS,
        "retimed_provider_starts":228,"exceptional_provider_starts":2,
        "rank_semantics":"actual_free_cells","max_start_remaining":115,"child_rank_semantics":b.RANK_SEMANTICS,
        "geometric_X7_interfaces":25990,"next_roles":expected["next_roles"],
        "ordinary_fixture_count":351,"ordinary_fixtures":plays,"ordinary_terminal_kinds":sorted({p["result"] for p in plays}),
        "fixture_batches":18,"fixture_batch_H5_moves":[row["H5_move"] for row in fixture_plan["fixture_batches"]],
        "fixture_batch_sha256":batch_digests,"first_branch_fixture_count":230,
        "finite_fixture_count":10,"finite_route_instances":4,"finite_native_indices":[14,4022],
        "finite_fixture_transcript_sha256":digest(finite_plays),
        "exceptional_counter_fixture_count":111,"exceptional_counter_OWIN_prefixes":110,
        "exceptional_forced_handoff_prefixes":1,"counter_fixture_transcript_sha256":digest(counter_plays),
        "first_interface_sha256":expected["first_interface_sha256"],"second_interface_sha256":expected["second_interface_sha256"],
        "fixture_transcript_sha256":digest(plays),"opaque_H6_payloads":230,
        "outside_start_rejections":115,"mutation_rejection_count":60,"early_state_projections_checked":2,
        "finite_payload_states_checked":6,"retimed_provider_reply_rejections":6,
        "synthetic_full_pass_rank":[1,0],"synthetic_transition_guards_are_not_certificate_premises":True,
        "strict_public_hook_for_each_valid_callback":True,"verifier_public_cache_used":False,
        "child_validity_inherited_from_completed_receipts":True,"child_certificates_replayed":False,
        "completed_child_inputs":completed_child_inputs,"gate_outputs":{str((out/name).relative_to(b.ROOT)):b.meta(out/name) for name in b.OUTPUTS},
        "whole_H5_router_complete":False,"ordinary_opening_complete":False,"concrete_Lean_instance":False,
        "proof_inputs":boundary}
    report.update({key:True for key in b.COMPLETION_FLAGS})
    b.recheck(boundary);b.exact(out/"verified.json",b.encoded(report));gc.collect()
    completed=source.Family(out)
    try:
        assert completed.completed_receipt()==report and len(completed.proof_inputs())==b.EXPECTED_EXPLICIT_COUNT
        with completed._public().bounded_runtime():
            for x5 in d.ROOTS:
                q,wait=completed.start(x5);assert q==d.o5(x5)
                selected=d.selected(x5);roles=sorted({row[3] for row in expected["first_interfaces"] if row[0]==selected})
                assert roles==sorted(("narrow90","exceptional3") if selected==30 else ("o30","exceptional4"))
                for role in roles:
                    xp=next(row[1] for row in expected["first_interfaces"] if row[0]==selected and row[3]==role)
                    q,state=completed.step(wait,xp)
                    assert state.role==role and q==d.route(x5|{xp})[2] and state.remaining==113
                    assert state.child in completed._children[role]._issued
    finally:
        wait=state=None;release_closed_family(completed);del completed
    assert not (b.HERE/"complete.json").exists()
    descriptor={"format":"H5-30-90-PAIR2-DEFAULT-V1","root":str(out.relative_to(b.ROOT)),
        "authority":b.meta(b.HERE/"authority.json"),"verified":b.meta(out/"verified.json")}
    b.exact(b.HERE/"complete.json",b.encoded(descriptor))
    completed=source.Family()
    try:
        assert completed.root==out and completed.completed_receipt()==report
        defaults=completed.proof_inputs();assert len(defaults)==b.EXPECTED_DEFAULT_COUNT
        with completed._public().bounded_runtime():
            for x5 in d.ROOTS:
                q,wait=completed.start(x5);assert q==d.o5(x5)
                selected=d.selected(x5);roles=sorted({row[3] for row in expected["first_interfaces"] if row[0]==selected})
                assert roles==sorted(("narrow90","exceptional3") if selected==30 else ("o30","exceptional4"))
                for role in roles:
                    xp=next(row[1] for row in expected["first_interfaces"] if row[0]==selected and row[3]==role)
                    q,state=completed.step(wait,xp)
                    assert state.role==role and q==d.route(x5|{xp})[2] and state.remaining==113
                    assert state.child in completed._children[role]._issued
        completed.pin_check();b.recheck(defaults)
    finally:
        wait=state=None;release_closed_family(completed);del completed
    assert runtime.state()==saved
    b.exact(out/"default_contract.json",b.encoded({"format":"H5-30-90-PAIR2-DEFAULT-CONTRACT-V1",
        "frame":d.frame(),"real_explicit_constructor_passed":True,"real_no_argument_constructor_passed":True,
        "rank_semantics":"actual_free_cells","max_start_remaining":115,"child_rank_semantics":b.RANK_SEMANTICS,
        "all_H5_roots_and_child_roles_checked":True,"strict_public_hook_exercised":True,
        "failed_constructor_probe_disposal_checked":True,"aggregate_reduction_without_live_family":True,
        "phase_envelopes_released_after_validation":True,"proof_inputs":defaults}))
    b.exact(out/"performance.json",b.encoded({"rss_kib":b.rss(),
        "fresh_explicit_and_no_argument_defaults_passed":True,"initial_proof_inputs":b.EXPECTED_INITIAL_COUNT,
        "proof_inputs":b.EXPECTED_RECEIPT_COUNT,"explicit_proof_inputs":b.EXPECTED_EXPLICIT_COUNT,
        "default_proof_inputs":b.EXPECTED_DEFAULT_COUNT}))
    return report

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
