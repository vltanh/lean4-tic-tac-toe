"""Cold admission for canonical H5=91/X6=109 with six forced-response branches."""
if not __debug__:raise RuntimeError("Assertions required")
import argparse
from collections import Counter
from contextlib import contextmanager
import hashlib
import gc
import weakref
from pathlib import Path
import signal
import subprocess
import tempfile
import time
from types import SimpleNamespace
if __package__:
    from . import common as b
    from . import policy as p
    from . import source,assemble
else:
    import common as b
    import policy as p
    import source,assemble
d=b.d
CACHE_SCOPE="authenticated_cache_inside_bounded_phases"
def reject(action):
    try:action()
    except (AssertionError,FileNotFoundError,ValueError):return
    raise AssertionError("Invalid call accepted")
def digest(rows):
    h=hashlib.sha256()
    for row in rows:h.update(b.encoded(row))
    return h.hexdigest()
@contextmanager
def authenticated_public_phase(family,pins):
    """Gate-only authenticated API cache; normal source calls retain strict checks."""
    assert "_public" not in family.__dict__ and type(family) is source.Family
    original=family._public;api=original();runtime=api.runtime
    names=("start","reply","step","_virtual","_virtual_step","_ordinary","_issue",
           "_check_state","_check_virtual","_state_seal","_virtual_seal","_row","_leaf")
    methods=tuple(getattr(source.Family,n) for n in names)
    primitives=(api.pure_policy,api.pure_step,api.flat,api.v.local_setup,api.v.check_cert)
    family.pin_check();b.loaded_bound(pins);b.recheck(pins)
    def cached():
        assert not family._closed and family._api is api and api.runtime is runtime
        assert tuple(getattr(source.Family,n) for n in names)==methods
        assert family.start.__func__ is methods[0] and family.step.__func__ is methods[2]
        assert (api.pure_policy,api.pure_step,api.flat,api.v.local_setup,api.v.check_cert)==primitives
        return api
    family._public=cached
    try:yield api
    finally:
        installed=family.__dict__.get("_public") is cached
        if "_public" in family.__dict__:del family._public
        assert installed and family._public.__func__ is source.Family._public
        assert tuple(getattr(source.Family,n) for n in names)==methods and original() is api
        family.pin_check();b.loaded_bound(pins);b.recheck(pins)
def inspect(family,previous,xp,q,current):
    family._check_state(previous);family._check_state(current)
    assert current.x==previous.x|{xp} and not d.won(current.x)
    if q is None:
        assert current.kind=="DRAW" and current.o==previous.o and current.remaining==0
        assert current.x|current.o==d.BOARD and len(current.x)==63 and len(current.o)==62
        assert not d.won(current.o)
    else:
        assert p.legal_reply(current.x,previous.o,q) and current.o==previous.o|{q}
        if d.won(current.o):assert current.kind=="OWIN" and current.remaining==0
        else:
            assert current.kind in ("single","pending")
            assert current.remaining==len(d.BOARD-current.x-current.o)==previous.remaining-2
    assert current.remaining<previous.remaining
def current_data(family):
    rows=[family._row(t) for t in range(1,38)]
    bindings=[{"frame":f,"index":i,"cell":v[0],"token":v[1],"reply":v[2]}
              for (f,i),v in sorted(family._bindings.items())]
    witnesses=[{"token":t,"frame":v[0],"index":v[1],"cell":v[2]}
               for t,v in sorted(family._witnesses.items())]
    return rows,bindings,witnesses
def native(spec,out,family,pins):
    rows,bindings,witnesses=current_data(family)
    assert (out/"source.txt").read_bytes()==b.normalized(rows,bindings,witnesses)
    with tempfile.TemporaryDirectory(prefix="exceptional6-native-") as folder:
        exe=assemble.build_native(folder)
        process=subprocess.run([str(exe),"--check",str(out/"source.txt")],
            check=True,stdout=subprocess.PIPE,stderr=subprocess.PIPE,timeout=180)
    value=b.read(process.stdout)
    assert value["format"]=="EXCEPTIONAL-H5-ADAPTIVE6-NATIVE-V1"
    assert value["candidate_selection_only"] is False and value["complete_matching_binding_gate"] is True
    assert value["support_rows"]==37 and value["selected_bindings"]==113
    assert value["frame_rows"]==[31,1,1,1,1,1,1] and value["frame_bindings"]==[107,1,1,1,1,1,1]
    assert value["row_board_pairs_examined"]==3323 and value["unresolved"]==0 and value["used_supports"]==37
    assert value["forced_leaf_bindings"]==0 and value["actual_H7_interfaces"]==113
    assert value["actual_H6_roots"]==1 and value["actual_counter_H8_interfaces"]==666
    assert value["counter_immediate_OWIN"]==660 and value["forced_handoffs"]==6
    assert value["all_counter_X8_nonwinning"] is True
    assert value["all_initial_X7_nonwinning"] is True and value["all_selected_X_nonwinning"] is True
    assert value["saved_candidate_selector_used"] is False
    assert value["bindings"]==bindings and value["row_witnesses"]==witnesses
    report={"format":"EXCEPTIONAL-H5-ADAPTIVE6-NATIVE-RECEIPT-V1","scope":d.scope(),
        "native":value,"independent_Python":d.census(),"proof_inputs":pins}
    b.exact(out/"native.json",b.encoded(report));return report
def public(spec,out,family,pins):
    api=family._public();runtime=api.runtime;saved=runtime.state()
    rows,bindings,witnesses=current_data(family);witness_rows=[];binding_rows=[]
    with runtime.bounded_runtime(),authenticated_public_phase(family,pins):
        for token,(f,row) in enumerate(rows,1):
            oo,axis,masks=row
            local,_=api.v.local_setup(frozenset(oo),axis,tuple(masks))
            assert not local&(d.BASES[f]|frozenset(oo))
            ff,i,cell=family._witnesses[token];assert ff==f
            x=d.decode(f,i);assert not local&x
            api.v.check_cert(set(x),set(oo),[axis,masks])
            q,=frozenset(oo)-d.BEFORES[f]
            payload=api.pure_policy(x,frozenset(oo),[axis,masks])
            value=family._virtual(x,frozenset(oo),"pure",payload)
            assert value.policy is payload and value.kind=="pure"
            witness_rows.append([token,f,i,cell,q])
            runtime.collect_and_check()
        for item in bindings:
            f,i,token=item["frame"],item["index"],item["token"];ff,row=rows[token-1]
            assert ff==f
            x=d.decode(f,i);oo,axis,masks=row
            api.v.check_cert(set(x),set(oo),[axis,masks])
            q,value=family._leaf(f,i)
            assert q==item["reply"] and value.x==x and value.o==frozenset(oo)
            assert value.kind=="pure" and value.policy["certificate"]==[axis,masks]
            binding_rows.append([f,i,item["cell"],token,q])
            runtime.collect_and_check()
    assert runtime.state()==saved and len(witness_rows)==37 and len(binding_rows)==113
    report={"format":"EXCEPTIONAL-H5-ADAPTIVE6-CERTIFICATES-COMPLETE-V1","scope":d.scope(),
        "fresh_rows":37,"planar_local_games":185,"actual_certificate_checks":150,
        "row_witnesses":37,"selected_bindings":113,"row_witness_sha256":digest(witness_rows),
        "binding_sha256":digest(binding_rows),"row_witness_records":witness_rows,
        "candidate_validity_inherited":False,"saved_candidate_selector_used":False,
        "virtual_policies_stop_at_O_wins":False,"runtime_access_scope":CACHE_SCOPE,
        "strict_rehash_at_every_runtime_callback":False,"proof_inputs":pins}
    b.exact(out/"certificates.json",b.encoded(report));return report
def runtime_phase(spec,out,family,pins):
    api=family._public();runtime=api.runtime;saved=runtime.state()
    initial=[];counter=[];pure_plays=[];ordinary_plays=[];pure_steps=[];ordinary_steps=[]
    kinds=set();payload_aliases=0
    with runtime.bounded_runtime(),authenticated_public_phase(family,pins):
        starts={}
        for root in range(d.ROOT_COUNT):
            q,start=family.start(d.BASES[root])
            assert q==20 and start.kind=="start" and start.remaining==113
            assert start.x==d.BASES[root] and start.o==d.BEFORES[root] and start.policy==root
            starts[root]=start
            for i,xp in enumerate(d.VARIABLES[root]):
                q,current=family.step(start,xp);inspect(family,start,xp,q,current)
                forced_frame=d.COUNTER_FRAMES.get((root,xp))
                if forced_frame is not None:
                    assert q==d.B and current.kind=="pending" and current.remaining==111
                    assert current.policy[:2]==[d.A,d.FORCED_REPLIES[forced_frame]]
                    future=current.policy[2];family._check_virtual(future)
                    assert future.x==d.BASES[forced_frame]|{d.A} and future.o==d.BEFORES[forced_frame]|{d.FORCED_REPLIES[forced_frame]}
                    token=0
                else:
                    cell,token,reply=family._bindings[(root,i)]
                    assert q==reply and cell==xp and current.kind=="single" and current.remaining==111
                    ff,row=family._row(token);assert ff==root
                    assert current.policy.kind=="pure" and current.policy.policy["certificate"]==row[1:]
                initial.append([root,xp,q,current.kind,current.remaining,token])
        assert len(initial)==113
        for root,first,f in d.COUNTERS:
            _,pending=family.step(starts[root],first);future=pending.policy[2]
            forced_token=family._bindings[(f,d.SELECTED[f][0])][1]
            for xp in d.VARIABLES[f]:
                q,current=family.step(pending,xp);inspect(family,pending,xp,q,current)
                if xp==d.A:
                    assert q==d.FORCED_REPLIES[f] and current.kind=="single" and current.remaining==109
                    assert current.policy is future and current.policy.kind=="pure"
                    token=forced_token
                else:
                    assert q==d.A and current.kind=="OWIN" and current.remaining==0
                    assert current.policy is None and d.won(current.o)
                    reject(lambda current=current:family.step(current,0));token=0
                counter.append([root,first,xp,q,current.kind,current.remaining,token])
        assert len(counter)==666 and sum(v[4]=="OWIN" for v in counter)==660
        # Every row witness continues to the full virtual board, including
        # any suffix after the paired actual ordinary game has already ended.
        for token in range(1,38):
            f,i,cell=family._witnesses[token];ff,row=family._row(token);assert ff==f
            x=d.decode(f,i);o=frozenset(row[0])
            payload=api.pure_policy(x,o,row[1:])
            virtual=family._virtual(x,o,"pure",payload);assert virtual.policy is payload
            current=family._ordinary(virtual);assert current.kind=="single" and current.policy is virtual
            payload_aliases+=1
            expected_steps=56 if f<d.ROOT_COUNT else 55;count=real_steps=after_terminal=0
            while virtual.kind!="DRAW":
                xp=sorted(d.BOARD-virtual.x-virtual.o,reverse=bool(token%2))[0]
                previous=virtual
                if current.kind=="single":
                    old=current;q,current=family.step(old,xp);inspect(family,old,xp,q,current)
                    assert old.policy is previous and type(current.policy) is source._Virtual
                    following=current.policy;real_steps+=1
                else:
                    assert current.kind=="OWIN" and d.won(current.o)
                    q,following=family._virtual_step(previous,xp);after_terminal+=1
                family._check_virtual(previous);family._check_virtual(following)
                assert following.x==previous.x|{xp} and not d.won(following.x)
                if q is None:
                    assert following.kind=="DRAW" and following.o==previous.o and following.x|following.o==d.BOARD
                else:
                    assert p.legal_reply(following.x,previous.o,q)
                    assert following.o==previous.o|{q} and following.kind=="pure"
                pure_steps.append([token,count,xp,q,following.kind])
                virtual=following;count+=1;assert count<=expected_steps
            assert count==expected_steps and current.kind in ("OWIN","DRAW")
            assert real_steps+after_terminal==expected_steps
            if current.kind=="DRAW":
                assert current.policy is virtual and current.x|current.o==d.BOARD and not d.won(current.o)
            else:assert d.won(current.o)
            reject(lambda current=current:family.step(current,0));kinds.add(current.kind)
            pure_plays.append({"token":token,"frame":f,"index":i,"cell":cell,"virtual_steps":count,
                "virtual_result":"DRAW","ordinary_result":current.kind,"ordinary_steps":real_steps,
                "virtual_steps_after_actual_terminal":after_terminal})
            runtime.collect_and_check()
        assert len(pure_plays)==37 and sum(v["virtual_steps"] for v in pure_plays)==2066
        assert payload_aliases==37 and sum(v["virtual_steps_after_actual_terminal"] for v in pure_plays)>0
        # All107 direct choices and all666 counter choices start at their
        # actual H6 roots and run to actual terminals, with no horizon truncation.
        scenarios=[]
        for root in range(d.ROOT_COUNT):
            scenarios.extend((root,i,xp,None) for i,xp in enumerate(d.VARIABLES[root])
                if (root,xp) not in d.COUNTER_FRAMES)
            for r,first,f in d.COUNTERS:
                if r==root:scenarios.extend((root,i,first,xp) for i,xp in enumerate(d.VARIABLES[f]))
        assert len(scenarios)==773
        for root,parity,first,second in scenarios:
            q,current=family.start(d.BASES[root]);assert q==20
            opening=[first] if second is None else [first,second]
            move=first;count=0
            while current.kind not in ("OWIN","DRAW"):
                old=current;q,current=family.step(old,move);inspect(family,old,move,q,current)
                ordinary_steps.append([root,first,second,count,move,q,current.kind,current.remaining])
                count+=1;assert count<=57
                if current.kind not in ("OWIN","DRAW"):
                    move=opening[count] if count<len(opening) else sorted(
                        d.BOARD-current.x-current.o,reverse=bool(parity%2))[0]
            assert current.remaining==0 and not d.won(current.x) and count>=2
            if current.kind=="OWIN":assert d.won(current.o)
            else:assert current.x|current.o==d.BOARD and not d.won(current.o)
            if second is not None:
                forced_frame=d.COUNTER_FRAMES[(root,first)]
                if second!=d.A:
                    assert count==2 and current.kind=="OWIN" and current.o==d.BEFORES[forced_frame]|{d.A}
                else:assert count>=3 and d.FORCED_REPLIES[forced_frame] in current.o
            reject(lambda current=current:family.step(current,0));kinds.add(current.kind)
            ordinary_plays.append({"frame":root,"initial_X7":first,"initial_X8":second,
                "ordinary_steps":count,"result":current.kind,"final_x":sorted(current.x),"final_o":sorted(current.o)})
            runtime.collect_and_check()
        assert len(ordinary_plays)==773
        family._public()
    assert runtime.state()==saved
    b.recheck(pins);family.pin_check();loaded=b.loaded_bound(pins)
    report={"format":"EXCEPTIONAL-H5-ADAPTIVE6-RUNTIME-COMPLETE-V1","scope":d.scope(),"statistics":d.statistics(),
        "runtime_H6_starts":1,"runtime_H7_interfaces":113,"runtime_counter_H8_interfaces":666,
        "initial_H7_records":initial,"initial_H7_sha256":digest(initial),
        "counter_H8_records":counter,"counter_H8_sha256":digest(counter),
        "pure_full_board_fixtures":pure_plays,"pure_fixture_steps":2066,
        "pure_fixture_sha256":digest(pure_steps),"ordinary_root_fixtures":ordinary_plays,
        "ordinary_root_fixture_count":773,"ordinary_fixture_sha256":digest(ordinary_steps),
        "ordinary_fixture_steps":sum(v["ordinary_steps"] for v in ordinary_plays),
        "ordinary_terminal_kinds":sorted(kinds),"pure_policy_aliases_checked":37,
        "actual_free_cell_rank_checked":True,"max_start_remaining":113,"rank_semantics":"actual_free_cells",
        "virtual_O_wins_do_not_stop":True,"all_initial_interfaces_replayed":True,
        "literal_H6_start_checked":True,"all_counter_H8_interfaces_replayed":True,
        "forced_handoff_identity_preserved":True,"actual_counter_OWIN_checked":True,
        "opaque_descendant_identity_preserved":True,
        "runtime_access_scope":CACHE_SCOPE,"strict_rehash_at_every_runtime_callback":False,
        "loaded_repository_python":loaded,"proof_inputs":pins}
    b.exact(out/"runtime.json",b.encoded(report));return report
GUARD_CHECKS=("incomplete_constructors_disposed_and_collected","uncompleted_receipt_interfaces_rejected","literal_start_checked","single_hole_counter_issued_state_and_identity","counter_specific_forced_reply_checked","counter_OWIN_stops","invalid_pending_constructor_rejected","issued_actual_rank_change","issued_root_selector_change","actual_x_container_type_replacement","unissued_equal_virtual_replacement","pure_certificate_bit_change","pure_certificate_equal_container_replacement","pure_x_list_change","pure_kind_change","pending_endpoint_change","pending_reply_change","pending_equal_container_replacement","pending_unissued_future_replacement","pending_other_counter_issued_future_replacement","pending_future_x_change","pending_future_certificate_bit_change","pending_rank_change","unissued_and_foreign_states_rejected","wrong_root_and_illegal_X_rejected","closed_family_rejected","actual_X_win_rejected_before_O_or_public_access","premature_pure_pass_rejected","full_pure_pass_preserves_actual_rank_1_0","actual_OWIN_terminal_stops","virtual_weak_key_has_no_self_retention","nested_runtime_and_gate_cache_exception_restoration","authenticated_parent_hook_checked")
def guards(spec,out,family,pins):
    api=family._public();runtime=api.runtime;saved=runtime.state();checks=[]
    for argument in (out,None):
        probe=source.Family.__new__(source.Family);failed=False
        try:probe._open(argument,True)
        except (AssertionError,FileNotFoundError,ValueError):failed=True
        finally:probe.close()
        assert failed and probe._closed
        reference=weakref.ref(probe);del probe;gc.collect();assert reference() is None
    checks.append("incomplete_constructors_disposed_and_collected")
    reject(family.completed_receipt);reject(family.proof_inputs)
    checks.append("uncompleted_receipt_interfaces_rejected")
    for f in range(d.ROOT_COUNT):
        q,st=family.start(d.BASES[f])
        assert q==20 and st.policy==f and st.x==d.BASES[f] and st.o==d.BEFORES[f] and st.remaining==113
    checks.append("literal_start_checked")
    pending_states={};futures={}
    for root,first,f in d.COUNTERS:
        _,st=family.start(d.BASES[root]);_,pending=family.step(st,first);future=pending.policy[2]
        assert pending.kind=="pending" and pending.remaining==111
        q,forced=family.step(pending,d.A);inspect(family,pending,d.A,q,forced)
        assert q==d.FORCED_REPLIES[f] and forced.kind=="single" and forced.remaining==109
        assert forced.policy is future and forced.x==d.BASES[f]|{d.A}
        pending_states[f]=pending;futures[f]=future
    checks.append("single_hole_counter_issued_state_and_identity")
    assert d.FORCED_REPLIES=={1:41,2:43,3:41,4:41,5:41,6:41}
    for _,first,f in d.COUNTERS:
        q=d.FORCED_REPLIES[f];assert q==(43 if first==53 else 41)
        other_reply=41 if q==43 else 43
        reject(lambda f=f,other_reply=other_reply:family._issue(
            d.BASES[f],d.BEFORES[f],"pending",[d.A,other_reply,futures[f]]))
    checks.append("counter_specific_forced_reply_checked")
    for _,_,f in d.COUNTERS:
        pending=pending_states[f];other_X8=d.VARIABLES[f][0];q,win=family.step(pending,other_X8)
        inspect(family,pending,other_X8,q,win)
        assert other_X8!=d.A and q==d.A and win.kind=="OWIN" and win.remaining==0
        assert win.o==d.BEFORES[f]|{d.A};reject(lambda:family.step(win,0))
    checks.append("counter_OWIN_stops")
    for root,_,f in d.COUNTERS:
        future=futures[f]
        reject(lambda:family._issue(d.BASES[f],d.BEFORES[f],"pending",[d.A,None,future]))
        reject(lambda:family._issue(d.BASES[f],d.BEFORES[f],"pending",[d.A+1,d.FORCED_REPLIES[f],future]))
        reject(lambda:family._issue(d.BASES[root],d.BEFORES[root],"pending",[d.A,d.FORCED_REPLIES[f],future]))
        for g,other_future in futures.items():
            if g!=f:reject(lambda:family._issue(d.BASES[f],d.BEFORES[f],"pending",[d.A,d.FORCED_REPLIES[f],other_future]))
    checks.append("invalid_pending_constructor_rejected")
    pending=pending_states[2];future=futures[2]
    _,start=family.start(d.BASES[0]);xp=d.VARIABLES[0][0]
    q,single=family.step(start,xp);inspect(family,start,xp,q,single)
    assert single.kind=="single" and single.policy.kind=="pure"
    move=min(d.BOARD-single.x-single.o)
    attempts=[]
    def forbidden():attempts.append(True);raise AssertionError("Public access after mutation")
    def mutation(name,state,chosen,change,restore):
        change();family._public=forbidden
        try:
            attempts.clear();reject(lambda:family.step(state,chosen));assert attempts==[]
        finally:
            restore();del family._public
        family._check_state(state);checks.append(name)
    old=start.remaining
    mutation("issued_actual_rank_change",start,xp,
        lambda:object.__setattr__(start,"remaining",old-2),lambda:object.__setattr__(start,"remaining",old))
    old=start.policy
    mutation("issued_root_selector_change",start,xp,
        lambda:object.__setattr__(start,"policy",1),lambda:object.__setattr__(start,"policy",old))
    old=single.x
    mutation("actual_x_container_type_replacement",single,move,
        lambda:object.__setattr__(single,"x",set(old)),lambda:object.__setattr__(single,"x",old))
    old=single.policy
    forged=source._Virtual(family._owner,old.x,old.o,old.kind,old.policy)
    mutation("unissued_equal_virtual_replacement",single,move,
        lambda:object.__setattr__(single,"policy",forged),lambda:object.__setattr__(single,"policy",old))
    payload=single.policy.policy;masks=payload["certificate"][1];old=masks[0]
    mutation("pure_certificate_bit_change",single,move,
        lambda:masks.__setitem__(0,old^1),lambda:masks.__setitem__(0,old))
    old=payload["certificate"]
    mutation("pure_certificate_equal_container_replacement",single,move,
        lambda:payload.__setitem__("certificate",[old[0],list(old[1])]),
        lambda:payload.__setitem__("certificate",old))
    old=payload["x"][0]
    mutation("pure_x_list_change",single,move,
        lambda:payload["x"].__setitem__(0,124),lambda:payload["x"].__setitem__(0,old))
    value=single.policy;old=value.kind
    mutation("pure_kind_change",single,move,
        lambda:object.__setattr__(value,"kind","DRAW"),lambda:object.__setattr__(value,"kind",old))
    payload=pending.policy;old=payload[0]
    mutation("pending_endpoint_change",pending,d.A,
        lambda:payload.__setitem__(0,35),lambda:payload.__setitem__(0,old))
    old=payload[1]
    mutation("pending_reply_change",pending,d.A,
        lambda:payload.__setitem__(1,41),lambda:payload.__setitem__(1,old))
    old=pending.policy
    mutation("pending_equal_container_replacement",pending,d.A,
        lambda:object.__setattr__(pending,"policy",list(old)),
        lambda:object.__setattr__(pending,"policy",old))
    payload=pending.policy;old=payload[2]
    forged=source._Virtual(family._owner,old.x,old.o,old.kind,old.policy)
    mutation("pending_unissued_future_replacement",pending,d.A,
        lambda:payload.__setitem__(2,forged),lambda:payload.__setitem__(2,old))
    old=payload[2]
    mutation("pending_other_counter_issued_future_replacement",pending,d.A,
        lambda:payload.__setitem__(2,futures[1]),lambda:payload.__setitem__(2,old))
    old=future.x
    mutation("pending_future_x_change",pending,d.A,
        lambda:object.__setattr__(future,"x",old|{2}),lambda:object.__setattr__(future,"x",old))
    masks=future.policy["certificate"][1];old=masks[0]
    mutation("pending_future_certificate_bit_change",pending,d.A,
        lambda:masks.__setitem__(0,old^1),lambda:masks.__setitem__(0,old))
    old=pending.remaining
    mutation("pending_rank_change",pending,d.A,
        lambda:object.__setattr__(pending,"remaining",109),lambda:object.__setattr__(pending,"remaining",old))
    for bad in (object(),source._State(object(),single.x,single.o,single.remaining,single.kind,single.policy),
                source._State(family._owner,single.x,single.o,single.remaining,single.kind,single.policy)):
        reject(lambda bad=bad:family.step(bad,move))
    checks.append("unissued_and_foreign_states_rejected")
    for bad in (True,min(single.x),min(single.o),-1,125):
        reject(lambda bad=bad:family.step(single,bad))
    for bad in ([],sorted(d.BASES[0]-{109}),sorted(d.BASES[0]-{109}|{2}),[True,1,60,91,109,120]):
        reject(lambda bad=bad:family.start(bad))
    checks.append("wrong_root_and_illegal_X_rejected")
    other=source.Family._for_verifier(out)
    try:
        _,foreign=other.start(d.BASES[0]);reject(lambda:family.step(foreign,xp))
        other.close();reject(lambda:other.step(foreign,xp))
    finally:other.close()
    checks.append("closed_family_rejected")
    # These synthetic shapes exercise transition guards only. Their zero-mask
    # placeholders supply no certificate premise and never enter the corpus.
    sx=frozenset((0,1,2,3,40,60));so=frozenset((5,6,7,8,30,31))
    fake={"mode":"pure","remaining":0,"x":sorted(sx),"o":sorted(so),"certificate":[0,[0]*5]}
    vv=family._virtual(sx,so,"pure",fake);ss=family._ordinary(vv)
    family._public=forbidden
    try:
        attempts.clear();reject(lambda:family.step(ss,4));assert attempts==[]
    finally:del family._public
    checks.append("actual_X_win_rejected_before_O_or_public_access")
    def premature(payload,xp):
        return None,{"mode":"DRAW","remaining":0,"x":sorted(set(payload["x"])|{xp}),"o":payload["o"]}
    family._public=lambda:SimpleNamespace(pure_step=premature)
    try:reject(lambda:family.step(single,move))
    finally:del family._public
    checks.append("premature_pure_pass_rejected")
    fx=frozenset([0,3,4,5,6,10,13,14,15,16,19,22,23,24,26,27,29,37,40,41,42,48,50,54,55,56,57,59,60,61,62,66,67,69,70,73,75,78,79,81,85,88,89,90,92,93,94,96,99,101,106,108,110,112,113,114,115,118,120,123,124])
    fo=frozenset([1,7,8,9,11,12,17,18,20,21,25,28,30,31,33,35,36,38,39,43,44,45,46,47,49,51,52,53,58,63,64,65,68,71,72,74,76,77,80,82,83,84,86,87,91,95,97,98,100,102,103,104,105,107,109,111,116,117,119,121,122])
    sx,so=fx|{32},fo|{34}
    assert len(sx)==len(so)==62 and d.BOARD-sx-so==frozenset((2,))
    assert not d.won(sx) and not d.won(so) and not d.won(sx|{2})
    pp={"mode":"pure","remaining":0,"x":sorted(sx),"o":sorted(so),"certificate":[0,[0]*5]}
    one=family._ordinary(family._virtual(sx,so,"pure",pp));assert one.remaining==1
    def full_pass(payload,xp):
        assert payload is pp and xp==2
        return None,{"mode":"DRAW","remaining":0,"x":sorted(sx|{2}),"o":sorted(so)}
    family._public=lambda:SimpleNamespace(pure_step=full_pass)
    try:
        q,draw=family.step(one,2);inspect(family,one,2,q,draw)
        assert q is None and draw.kind=="DRAW" and draw.remaining==0
        reject(lambda:family.step(draw,0))
    finally:del family._public
    checks.append("full_pure_pass_preserves_actual_rank_1_0")
    terminal=family._issue(frozenset((5,6,7,8,10)),frozenset((0,1,2,3,4)),"OWIN",None)
    assert terminal.kind=="OWIN" and terminal.remaining==0 and d.won(terminal.o)
    reject(lambda:family.step(terminal,11))
    checks.append("actual_OWIN_terminal_stops")
    f,row=family._row(1);ff,i,cell=family._witnesses[1];assert f==ff
    unused=family._virtual(d.decode(f,i),frozenset(row[0]),"pure",
        api.pure_policy(d.decode(f,i),frozenset(row[0]),row[1:]))
    reference=weakref.ref(unused);del unused;gc.collect();assert reference() is None
    checks.append("virtual_weak_key_has_no_self_retention")
    class Probe(Exception):pass
    try:
        with runtime.bounded_runtime():
            inside=runtime.state()
            try:
                with runtime.bounded_runtime():
                    with runtime.bounded_runtime():raise Probe()
            except Probe:pass
            assert runtime.state()==inside
            with authenticated_public_phase(family,pins):raise Probe()
    except Probe:pass
    assert runtime.state()==saved and family._public.__func__ is source.Family._public
    checks.append("nested_runtime_and_gate_cache_exception_restoration")
    calls=[];original=family._public
    def parent_hook():
        calls.append(True);value=original();assert value is api;return value
    family._public=parent_hook
    try:
        with runtime.bounded_runtime():
            for f in range(d.ROOT_COUNT):
                _,st=family.start(d.BASES[f]);q,child=family.step(st,d.VARIABLES[f][0])
                assert child.kind=="single" and calls
            for root,first,f in d.COUNTERS:
                _,st=family.start(d.BASES[root]);_,pending=family.step(st,first)
                q,child=family.step(pending,d.A)
                assert q==d.FORCED_REPLIES[f] and child.kind=="single" and child.remaining==109
                q,child=family.step(pending,d.VARIABLES[f][0])
                assert q==d.A and child.kind=="OWIN" and child.remaining==0
            runtime.collect_and_check()
    finally:del family._public
    assert runtime.state()==saved and family._public.__func__ is source.Family._public
    checks.append("authenticated_parent_hook_checked")
    assert tuple(checks)==GUARD_CHECKS and len(checks)==33
    family._public();family.pin_check();b.recheck(pins)
    report={"format":"EXCEPTIONAL-H5-ADAPTIVE6-GUARDS-COMPLETE-V1","scope":d.scope(),
        "checks":checks,"checks_count":33,"mutations_rejected_before_public_access":16,
        "synthetic_transition_guards_are_not_certificate_premises":True,
        "synthetic_full_pass_rank":[1,0],"runtime_restored_after_nested_exception":True,
        "issued_state_mutations_rejected":True,"opaque_descendant_identity_preserved":True,
        "ordinary_X_before_O_checked":True,"ordinary_terminal_stops":True,
        "literal_H6_start_checked":True,"forced_handoff_identity_preserved":True,
        "actual_counter_OWIN_checked":True,"failed_constructor_probe_disposal_checked":True,
        "proof_inputs":pins}
    b.exact(out/"guards.json",b.encoded(report));return report
def aggregate(spec,out,family,pins,started):
    assert not (out/"verified.json").exists() and not (b.HERE/"complete.json").exists()
    rows,bindings,witnesses=current_data(family)
    api=family._public();runtime=api.runtime;saved=runtime.state()
    # The verification Family is closed before phase receipts are loaded.
    family.close();gc.collect();assert family._closed and family._stream is None
    def envelope(name,fmt):
        value=b.load(out/name,4<<20)
        assert value["format"]==fmt and value["scope"]==d.scope() and value["proof_inputs"]==pins
        return value
    nn=envelope("native.json","EXCEPTIONAL-H5-ADAPTIVE6-NATIVE-RECEIPT-V1")
    assert nn["independent_Python"]==d.census()
    nv=nn["native"]
    assert nv["format"]=="EXCEPTIONAL-H5-ADAPTIVE6-NATIVE-V1"
    assert nv["complete_matching_binding_gate"] is True and nv["candidate_selection_only"] is False
    assert nv["bindings"]==bindings and nv["row_witnesses"]==witnesses and nv["unresolved"]==0
    assert nv["support_rows"]==37 and nv["used_supports"]==37 and nv["selected_bindings"]==113
    assert nv["row_board_pairs_examined"]==3323 and nv["forced_leaf_bindings"]==0
    assert nv["frame_rows"]==[31,1,1,1,1,1,1] and nv["frame_bindings"]==[107,1,1,1,1,1,1]
    assert nv["actual_H6_roots"]==1 and nv["actual_H7_interfaces"]==113
    assert nv["actual_counter_H8_interfaces"]==666 and nv["counter_immediate_OWIN"]==660
    assert nv["forced_handoffs"]==6 and nv["all_counter_X8_nonwinning"] is True
    for flag in ("all_initial_X7_nonwinning","all_selected_X_nonwinning"):assert nv[flag] is True
    assert nv["saved_candidate_selector_used"] is False
    del nv,nn;gc.collect()
    cc=envelope("certificates.json","EXCEPTIONAL-H5-ADAPTIVE6-CERTIFICATES-COMPLETE-V1")
    assert cc["fresh_rows"]==37 and cc["planar_local_games"]==185 and cc["actual_certificate_checks"]==150
    assert cc["selected_bindings"]==113 and cc["row_witnesses"]==37
    binding_rows=[[v["frame"],v["index"],v["cell"],v["token"],v["reply"]] for v in bindings]
    witness_rows=[]
    for w in witnesses:
        f=w["frame"];row=rows[w["token"]-1][1];q,=frozenset(row[0])-d.BEFORES[f]
        witness_rows.append([w["token"],f,w["index"],w["cell"],q])
    assert cc["binding_sha256"]==digest(binding_rows) and cc["row_witness_records"]==witness_rows
    assert cc["row_witness_sha256"]==digest(witness_rows)
    assert cc["candidate_validity_inherited"] is False and cc["saved_candidate_selector_used"] is False
    assert cc["virtual_policies_stop_at_O_wins"] is False
    assert cc["runtime_access_scope"]==CACHE_SCOPE and cc["strict_rehash_at_every_runtime_callback"] is False
    certificate_summary={k:cc[k] for k in ("binding_sha256","row_witness_sha256")}
    del cc;gc.collect()
    rr=envelope("runtime.json","EXCEPTIONAL-H5-ADAPTIVE6-RUNTIME-COMPLETE-V1")
    assert rr["statistics"]==d.statistics() and rr["runtime_H6_starts"]==1 and rr["runtime_H7_interfaces"]==113
    assert rr["runtime_counter_H8_interfaces"]==666 and rr["ordinary_root_fixture_count"]==773
    direct={(v["frame"],v["cell"]):v for v in bindings if v["frame"]<d.ROOT_COUNT}
    forced={v["frame"]:v for v in bindings if v["frame"]>=d.ROOT_COUNT}
    assert len(direct)==107 and set(forced)=={1,2,3,4,5,6}
    expected_initial=[]
    for root in range(d.ROOT_COUNT):
        for xp in d.VARIABLES[root]:
            if (root,xp) in d.COUNTER_FRAMES:expected_initial.append([root,xp,d.B,"pending",111,0])
            else:
                v=direct[(root,xp)];expected_initial.append([root,xp,v["reply"],"single",111,v["token"]])
    assert rr["initial_H7_records"]==expected_initial and rr["initial_H7_sha256"]==digest(expected_initial)
    expected_counter=[]
    for root,first,f in d.COUNTERS:
        expected_counter.extend([root,first,xp,d.FORCED_REPLIES[f],"single",109,forced[f]["token"]] if xp==d.A else
            [root,first,xp,d.A,"OWIN",0,0] for xp in d.VARIABLES[f])
    assert rr["counter_H8_records"]==expected_counter and rr["counter_H8_sha256"]==digest(expected_counter)
    pure=rr["pure_full_board_fixtures"];ordinary=rr["ordinary_root_fixtures"]
    assert len(pure)==37 and rr["pure_fixture_steps"]==2066 and rr["pure_policy_aliases_checked"]==37
    for w,v in zip(witnesses,pure):
        assert all(v[k]==w[k] for k in ("token","frame","index","cell"))
        bound=56 if v["frame"]<d.ROOT_COUNT else 55
        assert v["virtual_steps"]==bound and v["virtual_result"]=="DRAW"
        assert v["ordinary_result"] in ("OWIN","DRAW")
        assert type(v["ordinary_steps"]) is int and 1<=v["ordinary_steps"]<=bound
        assert type(v["virtual_steps_after_actual_terminal"]) is int and v["virtual_steps_after_actual_terminal"]>=0
        assert v["ordinary_steps"]+v["virtual_steps_after_actual_terminal"]==bound
        if v["ordinary_result"]=="DRAW":assert v["ordinary_steps"]==bound and v["virtual_steps_after_actual_terminal"]==0
    assert sum(v["virtual_steps_after_actual_terminal"] for v in pure)>0
    expected_keys=[]
    for root in range(d.ROOT_COUNT):
        expected_keys.extend((root,p,None) for p in d.VARIABLES[root] if (root,p) not in d.COUNTER_FRAMES)
        for r,first,f in d.COUNTERS:
            if r==root:expected_keys.extend((root,first,p) for p in d.VARIABLES[f])
    assert len(ordinary)==773 and [(v["frame"],v["initial_X7"],v["initial_X8"]) for v in ordinary]==expected_keys
    for v in ordinary:
        x,o=d.cells(v["final_x"]),d.cells(v["final_o"]);root=v["frame"]
        prefix=d.BASES[root]|{v["initial_X7"]}
        if v["initial_X8"] is not None:prefix=prefix|{v["initial_X8"]}
        assert not x&o and not d.won(x) and prefix<=x and d.BEFORES[root]<=o
        assert type(v["ordinary_steps"]) is int and 2<=v["ordinary_steps"]<=57
        if v["initial_X8"] is not None:
            f=d.COUNTER_FRAMES[(root,v["initial_X7"])]
            assert v["ordinary_steps"]>=2 and d.BEFORES[f]<=o
            if v["initial_X8"]!=d.A:
                assert v["ordinary_steps"]==2 and v["result"]=="OWIN" and o==d.BEFORES[f]|{d.A}
            else:assert v["ordinary_steps"]>=3 and d.FORCED_REPLIES[f] in o
        if v["result"]=="OWIN":
            assert d.won(o) and len(x)==len(o)==6+v["ordinary_steps"]
        else:
            assert v["result"]=="DRAW" and not d.won(o) and x|o==d.BOARD
            assert len(x)==63 and len(o)==62 and v["ordinary_steps"]==57
    assert rr["ordinary_fixture_steps"]==sum(v["ordinary_steps"] for v in ordinary)
    assert rr["ordinary_terminal_kinds"]==sorted({v["result"] for v in ordinary}|{v["ordinary_result"] for v in pure})
    assert rr["rank_semantics"]=="actual_free_cells" and rr["max_start_remaining"]==113
    assert rr["runtime_access_scope"]==CACHE_SCOPE and rr["strict_rehash_at_every_runtime_callback"] is False
    for flag in ("actual_free_cell_rank_checked","virtual_O_wins_do_not_stop","all_initial_interfaces_replayed",
                 "opaque_descendant_identity_preserved","literal_H6_start_checked","all_counter_H8_interfaces_replayed",
                 "forced_handoff_identity_preserved","actual_counter_OWIN_checked"):assert rr[flag] is True
    transcript_keys=("initial_H7_sha256","counter_H8_sha256","pure_fixture_sha256","ordinary_fixture_sha256")
    runtime_summary={k:rr[k] for k in (*transcript_keys,"pure_full_board_fixtures","ordinary_root_fixtures",
        "ordinary_terminal_kinds","ordinary_fixture_steps")}
    del pure,ordinary,rr;gc.collect()
    gg=envelope("guards.json","EXCEPTIONAL-H5-ADAPTIVE6-GUARDS-COMPLETE-V1")
    assert tuple(gg["checks"])==GUARD_CHECKS and gg["checks_count"]==33
    assert gg["mutations_rejected_before_public_access"]==16
    assert gg["synthetic_transition_guards_are_not_certificate_premises"] is True
    assert gg["synthetic_full_pass_rank"]==[1,0]
    for flag in ("runtime_restored_after_nested_exception","issued_state_mutations_rejected",
                 "opaque_descendant_identity_preserved","ordinary_X_before_O_checked","ordinary_terminal_stops",
                 "literal_H6_start_checked","forced_handoff_identity_preserved","actual_counter_OWIN_checked",
                 "failed_constructor_probe_disposal_checked"):assert gg[flag] is True
    del gg;gc.collect()
    proof_inputs=b.receipt_inputs(spec,out);assert len(proof_inputs)==41;b.recheck(proof_inputs)
    report={"format":"EXCEPTIONAL-H5-ADAPTIVE6-COMPLETE-V1","complete_source":True,
        "complete_local_H6_controller":True,"scope":d.scope(),"statistics":d.statistics(),
        "runtime_H6_starts":1,"runtime_H7_interfaces":113,"runtime_counter_H8_interfaces":666,
        "ordinary_root_fixture_count":773,
        "pure_bindings":113,"selected_supports":37,"used_supports":37,"planar_local_games":185,
        "rank_semantics":"actual_free_cells","max_start_remaining":113,"pure_fixture_steps":2066,
        **runtime_summary,**certificate_summary,**{flag:True for flag in b.COMPLETE_FLAGS},
        "runtime_access_scope":CACHE_SCOPE,"strict_rehash_at_every_runtime_callback":False,
        "candidate_validity_inherited":False,"saved_candidate_selector_used":False,
        "whole_H6_router_complete":False,"ordinary_opening_complete":False,"concrete_Lean_instance":False,
        "controller_semantics":"canonical_H5_91_X6_109_book_with107_direct_pure_children_and_six_single_hole_counters",
        "concrete_Lean_LocalBooks_generated_by_this_gate":False,"proof_inputs":proof_inputs}
    b.exact(out/"verified.json",b.encoded(report))
    descriptor={"format":"EXCEPTIONAL-H5-ADAPTIVE6-DEFAULT-V1","root":str(out.relative_to(b.ROOT)),
        "authority":b.meta(b.HERE/"authority.json"),"verified":b.meta(out/"verified.json")}
    b.exact(b.HERE/"complete.json",b.encoded(descriptor))
    explicit_inputs=b.merge(proof_inputs,{
        str((out/"verified.json").relative_to(b.ROOT)):b.meta(out/"verified.json")})
    default_inputs=b.merge(explicit_inputs,{
        str((b.HERE/"complete.json").relative_to(b.ROOT)):b.meta(b.HERE/"complete.json")})
    assert len(explicit_inputs)==42 and len(default_inputs)==43
    for argument,expected in ((out,explicit_inputs),(None,default_inputs)):
        completed=source.Family(argument)
        try:
            assert completed.root==out and completed.completed_receipt()==report
            assert completed.proof_inputs()==expected and completed.max_remaining()==113
            with runtime.bounded_runtime():
                for f in range(d.ROOT_COUNT):
                    q,st=completed.start(d.BASES[f]);assert q==20 and st.remaining==113 and st.policy==f
                    move=d.VARIABLES[f][0]
                    q,leaf=completed.step(st,move);inspect(completed,st,move,q,leaf)
                    assert leaf.kind=="single" and leaf.remaining==111 and leaf.policy.kind=="pure"
                    move=min(d.BOARD-leaf.x-leaf.o)
                    q,child=completed.step(leaf,move);inspect(completed,leaf,move,q,child)
                    assert child.kind in ("single","OWIN")
                    if child.kind=="OWIN":reject(lambda:completed.step(child,0))
                for root,first,f in d.COUNTERS:
                    _,st=completed.start(d.BASES[root]);_,pending=completed.step(st,first)
                    assert pending.kind=="pending" and pending.remaining==111
                    future=pending.policy[2]
                    q,forced=completed.step(pending,d.A);inspect(completed,pending,d.A,q,forced)
                    assert q==d.FORCED_REPLIES[f] and forced.kind=="single" and forced.remaining==109
                    assert forced.policy is future
                    next_X=min(d.BOARD-forced.x-forced.o)
                    q,child=completed.step(forced,next_X);inspect(completed,forced,next_X,q,child)
                    off=d.VARIABLES[f][0];q,terminal=completed.step(pending,off)
                    inspect(completed,pending,off,q,terminal)
                    assert off!=d.A and q==d.A and terminal.kind=="OWIN" and terminal.remaining==0
                    reject(lambda:completed.step(terminal,0))
                    completed._public();runtime.collect_and_check()
            completed.pin_check();b.recheck(expected)
        finally:completed.close()
        reference=weakref.ref(completed);del completed;gc.collect();assert reference() is None
        assert runtime.state()==saved
    contract={"format":"EXCEPTIONAL-H5-ADAPTIVE6-DEFAULT-CONTRACT-V1","scope":d.scope(),
        "real_explicit_constructor_passed":True,"real_no_argument_constructor_passed":True,
        "rank_semantics":"actual_free_cells","max_start_remaining":113,
        "literal_H6_start_checked":True,"all_direct_and_counter_branches_checked":True,
        "forced_handoff_identity_preserved":True,"actual_counter_OWIN_checked":True,
        "aggregate_reduction_without_live_family":True,"phase_envelopes_released_after_validation":True,
        "failed_constructor_probe_disposal_checked":True,"proof_inputs":default_inputs}
    b.exact(out/"default_contract.json",b.encoded(contract))
    b.exact(out/"performance.json",b.encoded({"seconds":time.monotonic()-started,"rss_kib":b.rss(),
        "fresh_no_argument_default_passed":True,"fresh_explicit_constructor_passed":True,
        "proof_inputs":41,"default_proof_inputs":43}))
    return report
def main():
    parser=argparse.ArgumentParser()
    parser.add_argument("--authority-sha256",required=True)
    parser.add_argument("--output",type=Path,required=True)
    parser.add_argument("--phase",choices=("native","public","runtime","guards","aggregate"),required=True)
    args=parser.parse_args();spec=b.authority(args.authority_sha256);out=args.output.resolve()
    assert out.parent==b.HERE/"runs" and out.is_dir() and not (out/"verified.json").exists()
    started=time.monotonic()
    def expired(*_):raise TimeoutError("Exceptional6 "+args.phase+" budget")
    old=signal.signal(signal.SIGALRM,expired)
    signal.setitimer(signal.ITIMER_REAL,1800 if args.phase=="runtime" else 600)
    family=None
    try:
        family=source.Family._for_verifier(out)
        pins=b.merge(b.initial_inputs(spec),b.data_inputs(out));assert len(pins)==37 and family._pins==pins
        b.recheck(pins)
        if args.phase=="native":result=native(spec,out,family,pins)
        elif args.phase=="public":result=public(spec,out,family,pins)
        elif args.phase=="runtime":result=runtime_phase(spec,out,family,pins)
        elif args.phase=="guards":result=guards(spec,out,family,pins)
        else:result=aggregate(spec,out,family,pins,started)
        b.rss()
        print(b.encoded({"phase":args.phase,"complete_source":result.get("complete_source",False),
            "H6_roots":1,"pure_bindings":113,"rank_semantics":"actual_free_cells",
            "concrete_Lean_instance":False}).decode(),end="",flush=True)
    finally:
        if family is not None:family.close()
        signal.setitimer(signal.ITIMER_REAL,0);signal.signal(signal.SIGALRM,old)
if __name__=="__main__":main()
