"""Cold leaf admission and bounded ordinary general-counter checks."""
if not __debug__:raise RuntimeError("Assertions required")
import argparse
from collections import Counter
from contextlib import contextmanager
import hashlib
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
            assert current.kind in ("counter","pending","single")
            assert current.remaining==len(d.BOARD-current.x-current.o)==previous.remaining-2
    assert current.remaining<previous.remaining
def current_data(family):
    rows=[family._row(t) for t in range(1,106)]
    bindings=[{"frame":f,"index":i,"cell":v[0],"token":v[1],"reply":v[2]}
              for (f,i),v in sorted(family._bindings.items())]
    witnesses=[{"token":t,"frame":v[0],"index":v[1],"cell":v[2]}
               for t,v in sorted(family._witnesses.items())]
    return rows,bindings,witnesses
def native(spec,out,family,pins):
    rows,bindings,witnesses=current_data(family)
    assert (out/"source.txt").read_bytes()==b.normalized(rows,bindings,witnesses)
    with tempfile.TemporaryDirectory(prefix="hard24-native-") as folder:
        exe=assemble.build_native(folder)
        process=subprocess.run([str(exe),"--check",str(out/"source.txt")],
            check=True,stdout=subprocess.PIPE,stderr=subprocess.PIPE,timeout=180)
    value=b.read(process.stdout)
    assert value["format"]=="HARD131268-EARLY24-NATIVE-V1"
    assert value["candidate_selection_only"] is False and value["complete_matching_binding_gate"] is True
    assert value["support_rows"]==105 and value["selected_bindings"]==330
    assert value["frame_rows"]==[34,33,38] and value["frame_bindings"]==[112,109,109]
    assert value["row_board_pairs_examined"]==11547 and value["unresolved"]==0 and value["used_supports"]==96
    assert value["forced_leaf_bindings"]==7 and value["actual_H7_interfaces"]==113
    assert value["special_X7"]==90 and value["special_O7"]==30
    assert value["all_initial_X7_nonwinning"] is True and value["all_selected_X_nonwinning"] is True
    assert value["saved_candidate_selector_used"] is False
    assert value["bindings"]==bindings and value["row_witnesses"]==witnesses
    report={"format":"HARD131268-EARLY24-NATIVE-RECEIPT-V1","scope":d.scope(),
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
    assert runtime.state()==saved and len(witness_rows)==105 and len(binding_rows)==330
    report={"format":"HARD131268-EARLY24-CERTIFICATES-COMPLETE-V1","scope":d.scope(),
        "fresh_rows":105,"planar_local_games":525,"actual_certificate_checks":435,
        "row_witnesses":105,"selected_bindings":330,"row_witness_sha256":digest(witness_rows),
        "binding_sha256":digest(binding_rows),"row_witness_records":witness_rows,
        "candidate_validity_inherited":False,"saved_candidate_selector_used":False,
        "virtual_policies_stop_at_O_wins":False,"runtime_access_scope":CACHE_SCOPE,
        "strict_rehash_at_every_runtime_callback":False,"proof_inputs":pins}
    b.exact(out/"certificates.json",b.encoded(report));return report
def runtime_phase(spec,out,family,pins):
    api=family._public();runtime=api.runtime;saved=runtime.state()
    initial=[];counter_records=[];pending_records=[];safe_records=[]
    cases=Counter();pure_plays=[];ordinary_plays=[];pure_steps=[];ordinary_steps=[]
    kinds=set();payload_aliases=0
    with runtime.bounded_runtime(),authenticated_public_phase(family,pins):
        q,start=family.start(d.X6)
        assert q==24 and start.kind=="start" and start.remaining==113 and start.x==d.X6 and start.o==d.O6
        special=None
        for xp in d.VARIABLES[0]:
            q,current=family.step(start,xp);inspect(family,start,xp,q,current)
            if xp==90:
                assert q==30 and current.kind=="counter" and current.remaining==111
                special=current;token=0
                assert [v.kind for v in current.policy]==["book","book"]
                assert [v.policy for v in current.policy]==[1,2]
            else:
                i=d.VARIABLES[0].index(xp);cell,token,reply=family._bindings[(0,i)]
                assert q==reply and cell==xp and current.kind=="single" and current.remaining==111
                f,row=family._row(token);assert f==0
                assert current.policy.kind=="pure" and current.policy.policy["certificate"]==row[1:]
            initial.append([xp,q,current.kind,current.remaining,token])
        assert special is not None and len(initial)==113
        for xp in sorted(d.BOARD-special.x-special.o):
            q,current=family.step(special,xp);inspect(family,special,xp,q,current)
            if xp in (d.A,d.B):
                kind="endpoint";ql=qr=None
                expected=special.policy[0 if xp==d.A else 1]
                assert q==(d.B if xp==d.A else d.A) and current.kind=="single"
                assert current.policy is expected and current.policy.kind=="book"
                payload_aliases+=1
            else:
                il=d.VARIABLES[1].index(xp);ir=d.VARIABLES[2].index(xp)
                ql=family._bindings[(1,il)][2];qr=family._bindings[(2,ir)][2]
                if ql==qr:
                    kind="equal";assert q==ql and current.kind=="counter"
                    l,r=current.policy
                    assert l.x==current.x|{d.A} and l.o==current.o|{d.B}
                    assert r.x==current.x|{d.B} and r.o==current.o|{d.A}
                else:
                    kind="unequal";assert q==d.B and current.kind=="pending"
                    assert current.policy[0]==d.A and current.policy[1]==ql
                    for t in sorted(d.BOARD-current.x-special.o):
                        assert not d.won(current.x|{t});safe_records.append([xp,t])
                    for t in sorted(d.BOARD-current.x-current.o):
                        answer,child=family.step(current,t);inspect(family,current,t,answer,child)
                        if t==d.A:
                            assert answer==ql and child.kind=="single"
                            assert child.policy is current.policy[2] and child.policy.kind=="pure"
                            payload_aliases+=1
                        else:
                            assert answer==d.A and child.kind=="OWIN" and d.won(child.o)
                            reject(lambda child=child:family.step(child,0))
                        pending_records.append([xp,t,answer,child.kind,child.remaining])
            assert current.remaining==109
            cases[kind]+=1;counter_records.append([xp,kind,q,current.kind,current.remaining,ql,qr])
        assert dict(cases)=={"endpoint":2,"equal":79,"unequal":30}
        assert len(counter_records)==111 and len(safe_records)==3300 and len(pending_records)==3270
        assert sum(v[3]=="OWIN" for v in pending_records)==3240
        assert payload_aliases==32
        # One full virtual play per actual row witness.  Ordinary play freezes at
        # its first real terminal; pure virtual play continues to a full board.
        for token in range(1,106):
            f,i,cell=family._witnesses[token];ff,row=family._row(token);assert ff==f
            x=d.decode(f,i);o=frozenset(row[0])
            payload=api.pure_policy(x,o,row[1:])
            virtual=family._virtual(x,o,"pure",payload);assert virtual.policy is payload
            current=family._ordinary(virtual);assert current.kind=="single" and current.policy is virtual
            count=real_steps=after_terminal=0;bound=63-len(x)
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
                    assert following.kind=="DRAW" and following.o==previous.o
                    assert following.x|following.o==d.BOARD
                else:
                    assert p.legal_reply(following.x,previous.o,q)
                    assert following.o==previous.o|{q} and following.kind=="pure"
                pure_steps.append([token,count,xp,q,following.kind])
                virtual=following;count+=1;assert count<=bound
            assert count==bound and bound==(56 if f==0 else 54)
            assert current.kind in ("OWIN","DRAW") and real_steps+after_terminal==bound
            if current.kind=="DRAW":
                assert current.policy is virtual and current.x|current.o==d.BOARD and not d.won(current.o)
            else:assert d.won(current.o)
            kinds.add(current.kind)
            pure_plays.append({"token":token,"frame":f,"index":i,"cell":cell,"virtual_steps":count,
                "virtual_result":"DRAW","ordinary_result":current.kind,"ordinary_steps":real_steps,
                "virtual_steps_after_actual_terminal":after_terminal})
            runtime.collect_and_check()
        assert len(pure_plays)==105 and sum(v["virtual_steps"] for v in pure_plays)==5738
        assert sum(v["virtual_steps_after_actual_terminal"] for v in pure_plays)>0
        # Actual controller fixtures cover every initial counter X move.  Their
        # length is bounded only by the strictly decreasing actual free-cell rank.
        for ordinal,first in enumerate(sorted(d.BOARD-special.x-special.o)):
            current=special;move=first;count=equal_run=max_equal=book_adoptions=0
            while current.kind not in ("OWIN","DRAW"):
                old=current;q,current=family.step(old,move);inspect(family,old,move,q,current)
                if old.kind=="counter" and current.kind=="counter":
                    equal_run+=1;max_equal=max(max_equal,equal_run)
                else:equal_run=0
                if current.kind=="single" and current.policy.kind=="book":book_adoptions+=1
                ordinary_steps.append([first,count,move,q,current.kind,current.remaining])
                count+=1;assert count<=56
                if current.kind not in ("OWIN","DRAW"):
                    free=sorted(d.BOARD-current.x-current.o,reverse=bool(ordinal%2))
                    if current.kind=="counter":
                        off=[p for p in free if p not in (d.A,d.B)]
                        move=(off or free)[0]
                    elif current.kind=="pending":move=d.A
                    else:move=free[0]
            assert current.remaining==0 and not d.won(current.x)
            if current.kind=="OWIN":assert d.won(current.o)
            else:assert current.x|current.o==d.BOARD and not d.won(current.o)
            reject(lambda current=current:family.step(current,0))
            kinds.add(current.kind)
            ordinary_plays.append({"initial_X8":first,"ordinary_steps":count,"result":current.kind,
                "max_consecutive_equal_previews":max_equal,"finite_book_adoptions":book_adoptions,
                "final_x":sorted(current.x),"final_o":sorted(current.o)})
            runtime.collect_and_check()
        assert len(ordinary_plays)==111 and sum(v["finite_book_adoptions"] for v in ordinary_plays)>=2
        assert max(v["max_consecutive_equal_previews"] for v in ordinary_plays)>=1
        family._public()
    assert runtime.state()==saved
    b.recheck(pins);family.pin_check();loaded=b.loaded_bound(pins)
    report={"format":"HARD131268-EARLY24-RUNTIME-COMPLETE-V1","scope":d.scope(),"statistics":d.statistics(),
        "runtime_H6_starts":1,"runtime_H7_interfaces":113,"runtime_initial_counter_interfaces":111,
        "initial_counter_cases":{"endpoint":2,"equal":79,"unequal":30,"full_pass":0},
        "initial_unequal_safeNext_checks":3300,"pending_counter_callbacks":3270,
        "pending_actual_OWIN":3240,"pending_pure_handoffs":30,"initial_opaque_adoptions":32,
        "initial_H7_records":initial,"initial_counter_records":counter_records,
        "initial_H7_sha256":digest(initial),"initial_counter_sha256":digest(counter_records),
        "safeNext_sha256":digest(safe_records),"pending_callbacks_sha256":digest(pending_records),
        "pure_full_board_fixtures":pure_plays,"pure_fixture_steps":5738,
        "pure_fixture_sha256":digest(pure_steps),"ordinary_counter_fixtures":ordinary_plays,
        "ordinary_fixture_sha256":digest(ordinary_steps),"ordinary_terminal_kinds":sorted(kinds),
        "actual_free_cell_rank_checked":True,"max_start_remaining":113,"rank_semantics":"actual_free_cells",
        "virtual_O_wins_do_not_stop":True,"all_initial_interfaces_replayed":True,
        "opaque_descendant_identity_preserved":True,"runtime_access_scope":CACHE_SCOPE,
        "strict_rehash_at_every_runtime_callback":False,"loaded_repository_python":loaded,"proof_inputs":pins}
    b.exact(out/"runtime.json",b.encoded(report));return report
def guards(spec,out,family,pins):
    api=family._public();runtime=api.runtime;saved=runtime.state();checks=[]
    reject(lambda:source.Family(out));reject(source.Family)
    reject(family.completed_receipt);reject(family.proof_inputs)
    q,start=family.start(d.X6);_,counter=family.step(start,90)
    _,single=family.step(start,2);assert single.kind=="single"
    _,endpoint=family.step(counter,32)
    assert endpoint.policy is counter.policy[0] and endpoint.policy.kind=="book"
    checks.append("initial_endpoint_preserves_finite_book_identity")
    with runtime.bounded_runtime():
        move=min(d.BOARD-endpoint.x-endpoint.o)
        q,child=family.step(endpoint,move);inspect(family,endpoint,move,q,child)
        assert child.kind=="single" and child.policy.kind=="pure"
        runtime.collect_and_check()
    checks.append("first_adopted_book_step_enters_pure_policy")
    attempts=[]
    def forbidden():attempts.append(True);raise AssertionError("Public access after mutation")
    def mutation(name,state,move,change,restore):
        change();family._public=forbidden
        try:
            attempts.clear();reject(lambda:family.step(state,move));assert attempts==[]
        finally:
            del family._public;restore()
        family._check_state(state);checks.append(name)
    mutation("rank_mutation",start,2,lambda:object.__setattr__(start,"remaining",111),
        lambda:object.__setattr__(start,"remaining",113))
    old=counter.policy
    mutation("equal_value_outer_container_replacement",counter,2,
        lambda:object.__setattr__(counter,"policy",list(old)),
        lambda:object.__setattr__(counter,"policy",old))
    left=counter.policy[0];old=left.policy
    mutation("virtual_book_frame_mutation",counter,2,
        lambda:object.__setattr__(left,"policy",2),lambda:object.__setattr__(left,"policy",old))
    virtual=single.policy;cert=virtual.policy["certificate"];masks=cert[1];old=masks[0]
    move=min(d.BOARD-single.x-single.o)
    mutation("pure_mask_value_mutation",single,move,lambda:masks.__setitem__(0,old^1),
        lambda:masks.__setitem__(0,old))
    mutation("equal_value_nested_list_replacement",single,move,
        lambda:cert.__setitem__(1,list(masks)),lambda:cert.__setitem__(1,masks))
    old=virtual.policy
    mutation("equal_value_payload_replacement",single,move,
        lambda:object.__setattr__(virtual,"policy",b.read(b.encoded(old))),
        lambda:object.__setattr__(virtual,"policy",old))
    old=counter.x
    mutation("set_type_replacement",counter,2,lambda:object.__setattr__(counter,"x",set(old)),
        lambda:object.__setattr__(counter,"x",old))
    forged=source._Virtual(family._owner,left.x,left.o,left.kind,left.policy)
    old=counter.policy[0]
    mutation("unissued_equal_virtual_replacement",counter,2,
        lambda:counter.policy.__setitem__(0,forged),lambda:counter.policy.__setitem__(0,old))
    for bad in (object(),source._State(object(),single.x,single.o,single.remaining,single.kind,single.policy),
                source._State(family._owner,single.x,single.o,single.remaining,single.kind,single.policy)):
        reject(lambda bad=bad:family.step(bad,move))
    checks.append("unissued_and_foreign_states_rejected")
    for bad in (True,min(single.x),min(single.o),-1,125):
        reject(lambda bad=bad:family.step(single,bad))
    for bad in ([],sorted(d.X6-{20}),sorted(d.X6-{20}|{2}),[True,1,20,60,100,120]):
        reject(lambda bad=bad:family.start(bad))
    checks.append("wrong_root_and_illegal_X_rejected")
    other=source.Family._for_verifier(out)
    try:
        _,foreign=other.start(d.X6);reject(lambda:family.step(foreign,2))
        other.close();reject(lambda:other.step(foreign,2))
    finally:other.close()
    checks.append("closed_family_rejected")
    # Synthetic transition guards test logic only; their zero-mask placeholders
    # are not certificate premises and are never added to the source corpus.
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
    fx=frozenset([0,3,4,5,6,10,13,14,15,16,19,22,23,24,26,27,29,37,40,41,42,48,50,54,55,56,57,59,60,61,62,66,67,69,70,73,75,78,79,81,85,88,89,90,92,93,94,96,99,101,106,108,110,112,113,114,115,118,120,123,124]);fo=frozenset([1,7,8,9,11,12,17,18,20,21,25,28,30,31,33,35,36,38,39,43,44,45,46,47,49,51,52,53,58,63,64,65,68,71,72,74,76,77,80,82,83,84,86,87,91,95,97,98,100,102,103,104,105,107,109,111,116,117,119,121,122])
    assert len(fx)==len(fo)==61 and d.BOARD-fx-fo==frozenset((2,32,34))
    assert not d.won(fx) and not d.won(fo)
    assert d.won(fo|{32,34}) and not d.won(fo|{32}) and not d.won(fo|{34})
    for end in (32,34):assert not d.won(fx|{2,end})
    def fake_virtual(x,o):
        payload={"mode":"pure","remaining":0,"x":sorted(x),"o":sorted(o),"certificate":[0,[0]*5]}
        return family._virtual(x,o,"pure",payload)
    fl=fake_virtual(fx|{32},fo|{34});fr=fake_virtual(fx|{34},fo|{32})
    full=family._issue(fx,fo,"counter",[fl,fr])
    assert full.remaining==3
    def full_pass(value,xp):
        assert value in (fl,fr) and xp==2
        xx=value.x|{xp};assert xx|value.o==d.BOARD
        payload={"mode":"DRAW","remaining":0,"x":sorted(xx),"o":sorted(value.o)}
        return None,family._virtual(xx,value.o,"DRAW",payload)
    family._virtual_step=full_pass
    try:
        q,pending=family.step(full,2);inspect(family,full,2,q,pending)
        assert q==34 and pending.kind=="pending" and pending.remaining==1
        q,draw=family.step(pending,32);inspect(family,pending,32,q,draw)
        assert q is None and draw.kind=="DRAW" and draw.remaining==0
        reject(lambda:family.step(draw,0))
    finally:del family._virtual_step
    checks.append("full_virtual_pass_preserves_actual_rank_3_1_0")
    def mixed(value,xp):
        q,child=full_pass(value,xp)
        return (0 if value is fr else q),child
    family._virtual_step=mixed
    try:reject(lambda:family.step(full,2))
    finally:del family._virtual_step
    checks.append("mixed_virtual_None_and_reply_rejected")
    family._virtual_step=lambda value,xp:(None,value)
    try:reject(lambda:family.step(counter,2))
    finally:del family._virtual_step
    checks.append("incomplete_virtual_pass_rejected")
    import gc,weakref
    f,row=family._row(1);ff,i,cell=family._witnesses[1]
    assert f==ff
    unused=family._virtual(d.decode(f,i),frozenset(row[0]),"pure",
        api.pure_policy(d.decode(f,i),frozenset(row[0]),row[1:]))
    weak=weakref.ref(unused);del unused;gc.collect()
    assert weak() is None
    checks.append("virtual_weak_key_has_no_self_retention")
    # Normal source authentication is restored after both nested exceptions and
    # the gate-only API cache; the parent hook remains an explicit integration seam.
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
            _,st=family.start(d.X6);_,co=family.step(st,90)
            assert co.kind=="counter" and calls
            runtime.collect_and_check()
    finally:del family._public
    assert runtime.state()==saved and family._public.__func__ is source.Family._public
    checks.append("authenticated_parent_hook_checked")
    family._public();family.pin_check();b.recheck(pins)
    report={"format":"HARD131268-EARLY24-GUARDS-COMPLETE-V1","scope":d.scope(),
        "checks":checks,"checks_count":len(checks),"mutations_rejected_before_public_access":8,
        "synthetic_transition_guards_are_not_certificate_premises":True,
        "synthetic_full_pass_rank":[3,1,0],"runtime_restored_after_nested_exception":True,
        "issued_state_mutations_rejected":True,"opaque_descendant_identity_preserved":True,
        "full_virtual_pass_guard_checked":True,"ordinary_X_before_O_checked":True,
        "ordinary_terminal_stops":True,"proof_inputs":pins}
    b.exact(out/"guards.json",b.encoded(report));return report
def aggregate(spec,out,family,pins,started):
    assert not (out/"verified.json").exists() and not (b.HERE/"complete.json").exists()
    results={name:b.load(out/name,4<<20) for name in b.RESULTS}
    expected_formats={"native.json":"HARD131268-EARLY24-NATIVE-RECEIPT-V1",
        "certificates.json":"HARD131268-EARLY24-CERTIFICATES-COMPLETE-V1",
        "runtime.json":"HARD131268-EARLY24-RUNTIME-COMPLETE-V1",
        "guards.json":"HARD131268-EARLY24-GUARDS-COMPLETE-V1"}
    for name,value in results.items():
        assert value["format"]==expected_formats[name] and value["scope"]==d.scope()
        assert value["proof_inputs"]==pins
    nn=results["native.json"]["native"];cc=results["certificates.json"]
    rr=results["runtime.json"];gg=results["guards.json"]
    rows,bindings,witnesses=current_data(family)
    assert nn["complete_matching_binding_gate"] is True and nn["candidate_selection_only"] is False
    assert nn["bindings"]==bindings and nn["row_witnesses"]==witnesses and nn["unresolved"]==0
    assert nn["used_supports"]==96 and nn["row_board_pairs_examined"]==11547
    assert cc["fresh_rows"]==105 and cc["planar_local_games"]==525 and cc["actual_certificate_checks"]==435
    assert cc["selected_bindings"]==330 and cc["row_witnesses"]==105
    binding_rows=[[v["frame"],v["index"],v["cell"],v["token"],v["reply"]] for v in bindings]
    witness_rows=[]
    for w in witnesses:
        f=w["frame"];row=rows[w["token"]-1][1];q,=frozenset(row[0])-d.BEFORES[f]
        witness_rows.append([w["token"],f,w["index"],w["cell"],q])
    assert cc["binding_sha256"]==digest(binding_rows) and cc["row_witness_records"]==witness_rows
    assert cc["row_witness_sha256"]==digest(witness_rows)
    assert cc["candidate_validity_inherited"] is False and cc["saved_candidate_selector_used"] is False
    assert rr["statistics"]==d.statistics() and rr["runtime_H6_starts"]==1 and rr["runtime_H7_interfaces"]==113
    assert rr["runtime_initial_counter_interfaces"]==111
    assert rr["initial_counter_cases"]=={"endpoint":2,"equal":79,"unequal":30,"full_pass":0}
    assert rr["initial_unequal_safeNext_checks"]==3300 and rr["pending_counter_callbacks"]==3270
    assert rr["pending_actual_OWIN"]==3240 and rr["pending_pure_handoffs"]==30 and rr["initial_opaque_adoptions"]==32
    assert len(rr["initial_H7_records"])==113 and len(rr["initial_counter_records"])==111
    assert rr["initial_H7_sha256"]==digest(rr["initial_H7_records"])
    assert rr["initial_counter_sha256"]==digest(rr["initial_counter_records"])
    assert len(rr["pure_full_board_fixtures"])==105 and rr["pure_fixture_steps"]==5738
    assert len(rr["ordinary_counter_fixtures"])==111
    assert rr["rank_semantics"]=="actual_free_cells" and rr["max_start_remaining"]==113
    for value in (cc,rr):
        assert value["runtime_access_scope"]==CACHE_SCOPE and value["strict_rehash_at_every_runtime_callback"] is False
    assert gg["checks_count"]==len(gg["checks"])==21 and len(set(gg["checks"]))==21
    assert gg["mutations_rejected_before_public_access"]==8
    assert gg["synthetic_transition_guards_are_not_certificate_premises"] is True
    assert gg["synthetic_full_pass_rank"]==[3,1,0]
    for flag in ("runtime_restored_after_nested_exception","issued_state_mutations_rejected",
                 "opaque_descendant_identity_preserved","full_virtual_pass_guard_checked",
                 "ordinary_X_before_O_checked","ordinary_terminal_stops"):
        assert gg[flag] is True
    for flag in ("actual_free_cell_rank_checked","virtual_O_wins_do_not_stop",
                 "all_initial_interfaces_replayed","opaque_descendant_identity_preserved"):
        assert rr[flag] is True
    proof_inputs=b.receipt_inputs(spec,out);assert len(proof_inputs)==41;b.recheck(proof_inputs)
    transcript_keys=("initial_H7_sha256","initial_counter_sha256","safeNext_sha256",
        "pending_callbacks_sha256","pure_fixture_sha256","ordinary_fixture_sha256")
    report={"format":"HARD131268-EARLY24-COMPLETE-V1","complete_source":True,
        "complete_local_H6_controller":True,"scope":d.scope(),"statistics":d.statistics(),
        "runtime_H6_starts":1,"runtime_H7_interfaces":113,"runtime_initial_counter_interfaces":111,
        "initial_counter_cases":rr["initial_counter_cases"],"initial_unequal_safeNext_checks":3300,
        "pending_counter_callbacks":3270,"pending_actual_OWIN":3240,"pending_pure_handoffs":30,
        "pure_bindings":330,"selected_supports":105,"used_supports":96,"planar_local_games":525,
        "rank_semantics":"actual_free_cells","max_start_remaining":113,
        "pure_full_board_fixtures":rr["pure_full_board_fixtures"],
        "ordinary_counter_fixtures":rr["ordinary_counter_fixtures"],
        "ordinary_terminal_kinds":rr["ordinary_terminal_kinds"],"pure_fixture_steps":5738,
        "binding_sha256":cc["binding_sha256"],"row_witness_sha256":cc["row_witness_sha256"],
        **{key:rr[key] for key in transcript_keys},
        **{flag:True for flag in b.COMPLETE_FLAGS},
        "runtime_access_scope":CACHE_SCOPE,"strict_rehash_at_every_runtime_callback":False,
        "candidate_validity_inherited":False,"saved_candidate_selector_used":False,
        "whole_H6_router_complete":False,"ordinary_opening_complete":False,"concrete_Lean_instance":False,
        "theorem_semantics":"CounterDefenseGeneral.two_endpoint_nonloss_of_books",
        "concrete_Lean_LocalBooks_generated_by_this_gate":False,"proof_inputs":proof_inputs}
    b.exact(out/"verified.json",b.encoded(report))
    descriptor={"format":"HARD131268-EARLY24-DEFAULT-V1","root":str(out.relative_to(b.ROOT)),
        "authority":b.meta(b.HERE/"authority.json"),"verified":b.meta(out/"verified.json")}
    b.exact(b.HERE/"complete.json",b.encoded(descriptor))
    explicit_inputs=b.merge(proof_inputs,{
        str((out/"verified.json").relative_to(b.ROOT)):b.meta(out/"verified.json")})
    default_inputs=b.merge(explicit_inputs,{
        str((b.HERE/"complete.json").relative_to(b.ROOT)):b.meta(b.HERE/"complete.json")})
    assert len(explicit_inputs)==42 and len(default_inputs)==43
    api=family._public();runtime=api.runtime;saved=runtime.state()
    for argument,expected in ((out,explicit_inputs),(None,default_inputs)):
        completed=source.Family(argument)
        try:
            assert completed.root==out and completed.completed_receipt()==report
            assert completed.proof_inputs()==expected and completed.max_remaining()==113
            with runtime.bounded_runtime():
                q,st=completed.start(d.X6);assert q==24 and st.remaining==113
                q,direct=completed.step(st,2);inspect(completed,st,2,q,direct);assert direct.kind=="single"
                q,co=completed.step(st,90);inspect(completed,st,90,q,co)
                assert q==30 and co.kind=="counter" and co.remaining==111
                q,adopted=completed.step(co,32);inspect(completed,co,32,q,adopted)
                assert q==34 and adopted.kind=="single" and adopted.policy is co.policy[0]
                assert adopted.policy.kind=="book"
                move=min(d.BOARD-adopted.x-adopted.o)
                q,leaf=completed.step(adopted,move);inspect(completed,adopted,move,q,leaf)
                assert leaf.kind=="single" and leaf.policy.kind=="pure"
                first=next(v[0] for v in rr["initial_counter_records"] if v[1]=="unequal")
                q,pending=completed.step(co,first);inspect(completed,co,first,q,pending)
                assert pending.kind=="pending"
                move=min(d.BOARD-pending.x-pending.o-{32})
                q,terminal=completed.step(pending,move);inspect(completed,pending,move,q,terminal)
                assert q==32 and terminal.kind=="OWIN";reject(lambda:completed.step(terminal,0))
                completed._public();runtime.collect_and_check()
            completed.pin_check();b.recheck(expected)
        finally:completed.close()
        assert runtime.state()==saved
    contract={"format":"HARD131268-EARLY24-DEFAULT-CONTRACT-V1","scope":d.scope(),
        "real_explicit_constructor_passed":True,"real_no_argument_constructor_passed":True,
        "rank_semantics":"actual_free_cells","max_start_remaining":113,
        "counter_and_direct_branches_checked":True,"proof_inputs":default_inputs}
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
    def expired(*_):raise TimeoutError("Hard24 "+args.phase+" budget")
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
            "H6_roots":1,"pure_bindings":330,"rank_semantics":"actual_free_cells",
            "concrete_Lean_instance":False}).decode(),end="",flush=True)
    finally:
        if family is not None:family.close()
        signal.setitimer(signal.ITIMER_REAL,0);signal.signal(signal.SIGALRM,old)
if __name__=="__main__":main()
