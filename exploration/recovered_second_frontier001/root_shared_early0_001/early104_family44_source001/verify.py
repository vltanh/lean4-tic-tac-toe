"""Cold leaf admission and bounded ordinary general-counter checks."""
if not __debug__:raise RuntimeError("Assertions required")
import argparse
from collections import Counter
from contextlib import contextmanager
import gc
import hashlib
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
           "_check_state","_check_virtual","_state_seal","_virtual_seal","_row","_leaf","_project")
    methods=tuple(getattr(source.Family,n) for n in names)
    primitives=(api.pure_policy,api.pure_step,api.flat,api.v.local_setup,api.v.check_cert)
    projection=(source._State,source._Virtual,d.xy_cell,d.xy_cells,d.xy_row,d.root_x,d.family_base,d.index,d.family_for_index)
    family.pin_check();b.loaded_bound(pins);b.recheck(pins)
    def cached():
        assert not family._closed and family._api is api and api.runtime is runtime
        assert tuple(getattr(source.Family,n) for n in names)==methods
        assert family.start.__func__ is methods[0] and family.step.__func__ is methods[2]
        assert (api.pure_policy,api.pure_step,api.flat,api.v.local_setup,api.v.check_cert)==primitives
        assert (source._State,source._Virtual,d.xy_cell,d.xy_cells,d.xy_row,d.root_x,d.family_base,d.index,d.family_for_index)==projection
        return api
    family._public=cached
    try:yield api
    finally:
        installed=family.__dict__.get("_public") is cached
        if "_public" in family.__dict__:del family._public
        assert installed and family._public.__func__ is source.Family._public
        assert tuple(getattr(source.Family,n) for n in names)==methods and original() is api
        assert (source._State,source._Virtual,d.xy_cell,d.xy_cells,d.xy_row,d.root_x,d.family_base,d.index,d.family_for_index)==projection
        family.pin_check();b.loaded_bound(pins);b.recheck(pins)
def inspect(family,previous,xp,q,current):
    family._check_state(previous);family._check_state(current)
    assert current.family_value==previous.family_value
    assert current.x==previous.x|{xp} and not d.won(current.x)
    if q is None:
        assert current.kind=="DRAW" and current.o==previous.o and current.remaining==0
        assert current.x|current.o==d.BOARD and len(current.x)==63 and len(current.o)==62
        assert not d.won(current.o)
    else:
        assert p.legal_reply(current.x,previous.o,q) and current.o==previous.o|{q}
        if d.won(current.o):assert current.kind=="OWIN" and current.remaining==0
        else:
            assert current.kind in ("counter","pending","single","mirror")
            assert current.remaining==len(d.BOARD-current.x-current.o)==previous.remaining-2
    assert current.remaining<previous.remaining
def declared_tokens(family):
    tokens=tuple(range(1,sum(d.ROW_COUNTS)+1))
    assert set(family._rows)==set(tokens)==set(family._witnesses)
    return tokens
def current_data(family):
    rows=[family._row(t) for t in declared_tokens(family)]
    bindings=[{"frame":f,"index":i,"cells":list(v[0]),"token":v[1],"reply":v[2]}
              for (f,i),v in sorted(family._bindings.items())]
    witnesses=[{"token":t,"frame":v[0],"index":v[1],"cells":list(v[2])}
               for t,v in sorted(family._witnesses.items())]
    return rows,bindings,witnesses
def native(spec,out,family,pins):
    rows,bindings,witnesses=current_data(family)
    assert (out/"source.txt").read_bytes()==b.normalized(rows,bindings,witnesses)
    with tempfile.TemporaryDirectory(prefix="family44-native-") as folder:
        exe=assemble.build_native(folder)
        process=subprocess.run([str(exe),"--check",str(out/"source.txt")],
            check=False,stdout=subprocess.PIPE,stderr=subprocess.PIPE,timeout=180)
    if process.returncode:
        print(process.stderr.decode("utf-8","replace"),flush=True)
        process.check_returncode()
    value=b.read(process.stdout)
    assert value["format"]=="EARLY104-FAMILY44-NATIVE-V1"
    assert value["candidate_selection_only"] is False and value["complete_matching_binding_gate"] is True
    assert value["support_rows"]==d.SUPPORTS and value["selected_bindings"]==d.BINDINGS
    assert value["family_bindings"]==d.FAMILY_BINDINGS
    assert value["frame_rows"]==list(d.ROW_COUNTS) and value["frame_bindings"]==[112,109,109]
    assert value["row_board_pairs_examined"]==d.MATCHING_PAIRS and value["unresolved"]==0
    assert value["used_supports"]==d.SUPPORTS and value["forced_leaf_bindings"]==1
    assert value["actual_H7_interfaces"]==113 and value["special_X7"]==90 and value["special_O7"]==30
    assert value["all_initial_X7_nonwinning"] is True and value["all_selected_X_nonwinning"] is True
    assert value["saved_candidate_selector_used"] is False and value["XY_line_automorphism_checked"] is True
    assert value["mirrored_actual_matching_checks"]==d.CERTIFICATE_CHECKS
    assert value["mirrored_matching_gate_complete"] is True
    assert value["initial_and_pending_actual_geometry_checked"] is True
    assert value["ordinary_geometry"]==[{"orientation":orientation,"first":113,"counter":111,
        "endpoint":2,"equal":74,"unequal":35,"safe_next":3850,"pending":3815,
        "OWIN":3780,"pure_handoff":35} for orientation in ("canonical","XY")]
    assert value["bindings"]==bindings and value["row_witnesses"]==witnesses
    report={"format":"EARLY104-FAMILY44-NATIVE-RECEIPT-V1","scope":d.scope(),
        "native":value,"independent_Python":d.census(),"proof_inputs":pins}
    b.exact(out/"native.json",b.encoded(report));return report
def public(spec,out,family,pins,batch):
    api=family._public();runtime=api.runtime;saved=runtime.state()
    rows,bindings,witnesses=current_data(family);witness_rows=[];binding_rows=[]
    mirrored_witness_rows=[];mirrored_binding_rows=[]
    tokens=d.public_tokens(batch);token_set=set(tokens)
    with runtime.bounded_runtime(),authenticated_public_phase(family,pins):
        for token in tokens:
            f,row=rows[token-1];oo,axis,masks=row
            local,_=api.v.local_setup(frozenset(oo),axis,tuple(masks))
            assert not local&(d.BASES[f]|frozenset(oo))
            ff,i,cells=family._witnesses[token];assert ff==f and cells==d.PAIRS[f][i]
            value=d.family_for_index(f,i);x=d.decode(f,i);assert not local&x
            api.v.check_cert(set(x),set(oo),[axis,masks])
            q,=frozenset(oo)-d.BEFORES[f]
            payload=api.pure_policy(x,frozenset(oo),[axis,masks])
            virtual=family._virtual(value,x,frozenset(oo),"pure",payload)
            assert virtual.family_value==value and virtual.policy is payload and virtual.kind=="pure"
            witness_rows.append([token,f,i,list(cells),q])
            mirror=d.xy_row(row);mo,ma,mm=mirror;mx=d.xy_cells(x)
            assert d.xy_row(mirror)==row and frozenset(mo)==d.xy_cells(oo)
            mlocal,_=api.v.local_setup(frozenset(mo),ma,tuple(mm))
            assert mlocal==d.xy_cells(local) and not mlocal&(mx|frozenset(mo))
            api.v.check_cert(set(mx),set(mo),[ma,mm])
            mirrored_witness_rows.append([token,f,i,[d.xy_cell(c) for c in cells],d.xy_cell(q)])
            runtime.collect_and_check()
        for item in bindings:
            f,i,token=item["frame"],item["index"],item["token"]
            if token not in token_set:continue
            ff,row=rows[token-1];assert ff==f
            value=d.family_for_index(f,i);x=d.decode(f,i);oo,axis,masks=row
            api.v.check_cert(set(x),set(oo),[axis,masks])
            q,virtual=family._leaf(value,f,i)
            assert q==item["reply"] and virtual.x==x and virtual.o==frozenset(oo)
            assert virtual.family_value==value and virtual.kind=="pure" and virtual.policy["certificate"]==[axis,masks]
            binding_rows.append([f,i,item["cells"],token,q])
            mirror=d.xy_row(row);mo,ma,mm=mirror;mx=d.xy_cells(x)
            before=d.xy_cells(d.BEFORES[f]);mq=d.xy_cell(q)
            assert p.legal_reply(mx,before,mq) and frozenset(mo)==before|{mq}
            mh=d.holes(mx,before);assert not mh or mh==frozenset((mq,))
            api.v.check_cert(set(mx),set(mo),[ma,mm])
            mirrored_binding_rows.append([f,i,[d.xy_cell(c) for c in item["cells"]],token,mq])
            runtime.collect_and_check()
    expected_bindings=sum(item["token"] in token_set for item in bindings)
    assert runtime.state()==saved and len(witness_rows)==len(tokens) and len(binding_rows)==expected_bindings
    assert len(mirrored_witness_rows)==len(tokens) and len(mirrored_binding_rows)==expected_bindings
    report={"format":"EARLY104-FAMILY44-CERTIFICATES-BATCH-V1","scope":d.scope(),
        "batch_id":batch,"batch_count":d.PUBLIC_BATCHES,"tokens":list(tokens),
        "fresh_rows":len(tokens),"planar_local_games":5*len(tokens),
        "actual_certificate_checks":len(tokens)+expected_bindings,
        "row_witnesses":len(tokens),"selected_bindings":expected_bindings,
        "row_witness_sha256":digest(witness_rows),"binding_sha256":digest(binding_rows),
        "row_witness_records":witness_rows,"binding_records":binding_rows,
        "mirrored_fresh_rows":len(tokens),"mirrored_planar_local_games":5*len(tokens),
        "mirrored_actual_certificate_checks":len(tokens)+expected_bindings,
        "mirrored_selected_bindings":expected_bindings,"mirrored_row_witnesses":len(tokens),
        "mirrored_binding_sha256":digest(mirrored_binding_rows),
        "mirrored_row_witness_sha256":digest(mirrored_witness_rows),
        "mirrored_row_witness_records":mirrored_witness_rows,"mirrored_binding_records":mirrored_binding_rows,
        "mirrored_certificates_fresh":True,"candidate_validity_inherited":False,
        "saved_candidate_selector_used":False,"virtual_policies_stop_at_O_wins":False,
        "runtime_access_scope":CACHE_SCOPE,"strict_rehash_at_every_runtime_callback":False,"proof_inputs":pins}
    b.exact(out/("certificates%03d.json"%batch),b.encoded(report));return report
def mirrored_runtime(family,value,initial,counter_records,pending_records,safe_records,ordinary_plays,ordinary_steps):
    """Replay the issued-state XY projection on both complete initial interfaces."""
    first_rows=[];counter_rows=[];pending_rows=[];safe_rows=[];plays=[];steps=[]
    unequal=d.counter_counts(value)["unequal"]
    q,start=family.start(d.xy_cells(d.root_x(value)))
    assert q==24 and start.kind=="mirror" and start.remaining==113 and start.family_value==value
    assert start.x==d.xy_cells(d.root_x(value)) and start.o==d.XY_O6 and start.policy.kind=="start"
    special=None
    for canonical_xp in d.initial_moves(value):
        xp=d.xy_cell(canonical_xp);q,child=family.step(start,xp);inspect(family,start,xp,q,child)
        assert child.kind=="mirror" and type(child.policy) is source._State
        inner=child.policy
        if canonical_xp==90:
            assert q==30 and inner.kind=="counter";special=child;token=0
        else:
            index=d.index(0,value,canonical_xp);_,token,reply=family._bindings[(0,index)]
            assert q==d.xy_cell(reply) and inner.kind=="single"
        first_rows.append([xp,q,inner.kind,child.remaining,token])
    assert special is not None
    for canonical_xp in sorted(d.BOARD-d.counter_x(value)-d.O7):
        xp=d.xy_cell(canonical_xp);q,child=family.step(special,xp);inspect(family,special,xp,q,child)
        inner=child.policy
        if canonical_xp in (d.A,d.B):
            kind="endpoint";ql=qr=None
            assert inner.kind=="single" and inner.policy.kind=="book"
        else:
            il=d.index(1,value,canonical_xp);ir=d.index(2,value,canonical_xp)
            ql=d.xy_cell(family._bindings[(1,il)][2]);qr=d.xy_cell(family._bindings[(2,ir)][2])
            if ql==qr:
                kind="equal";assert inner.kind=="counter" and q==ql
            else:
                kind="unequal";assert inner.kind=="pending" and q==d.B
                for canonical_t in sorted(d.BOARD-inner.x-d.O7):
                    t=d.xy_cell(canonical_t);assert not d.won(child.x|{t})
                    safe_rows.append([xp,t])
                for canonical_t in sorted(d.BOARD-inner.x-inner.o):
                    t=d.xy_cell(canonical_t);answer,following=family.step(child,t);inspect(family,child,t,answer,following)
                    if t==d.A:
                        assert following.kind=="mirror" and following.policy.kind=="single" and answer==ql
                    else:
                        assert following.kind=="OWIN" and answer==d.A and d.won(following.o)
                        reject(lambda following=following:family.step(following,0))
                    pending_rows.append([xp,t,answer,following.policy.kind,following.remaining])
        counter_rows.append([xp,kind,q,inner.kind,child.remaining,ql,qr])
    mapped=lambda value:None if value is None else d.xy_cell(value)
    assert first_rows==[[mapped(v[0]),mapped(v[1]),*v[2:]] for v in initial]
    assert counter_rows==[[mapped(v[0]),v[1],mapped(v[2]),v[3],v[4],mapped(v[5]),mapped(v[6])] for v in counter_records]
    assert pending_rows==[[mapped(v[0]),mapped(v[1]),mapped(v[2]),*v[3:]] for v in pending_records]
    assert safe_rows==[[mapped(v[0]),mapped(v[1])] for v in safe_records]
    assert (len(first_rows),len(counter_rows),len(pending_rows),len(safe_rows))==(113,111,109*unequal,110*unequal)
    for ordinal,canonical_first in enumerate(sorted(d.BOARD-d.counter_x(value)-d.O7)):
        current=special;move=d.xy_cell(canonical_first);count=equal_run=max_equal=book_adoptions=0
        while current.kind not in ("OWIN","DRAW"):
            old=current;old_inner=old.policy
            q,current=family.step(old,move);inspect(family,old,move,q,current);inner=current.policy
            assert type(inner) is source._State
            if old_inner.kind=="counter" and inner.kind=="counter":
                equal_run+=1;max_equal=max(max_equal,equal_run)
            else:equal_run=0
            if inner.kind=="single" and inner.policy.kind=="book":book_adoptions+=1
            steps.append([d.xy_cell(canonical_first),count,move,q,inner.kind,current.remaining])
            count+=1;assert count<=56
            if current.kind not in ("OWIN","DRAW"):
                free=sorted(d.BOARD-inner.x-inner.o,reverse=bool(ordinal%2))
                if inner.kind=="counter":
                    off=[p for p in free if p not in (d.A,d.B)]
                    move=d.xy_cell((off or free)[0])
                elif inner.kind=="pending":move=d.A
                else:move=d.xy_cell(free[0])
        assert current.remaining==0 and not d.won(current.x)
        assert (current.kind=="OWIN" and d.won(current.o)) or (current.kind=="DRAW" and current.x|current.o==d.BOARD and not d.won(current.o))
        reject(lambda current=current:family.step(current,0))
        plays.append({"initial_X8":d.xy_cell(canonical_first),"ordinary_steps":count,"result":current.kind,
            "max_consecutive_equal_previews":max_equal,"finite_book_adoptions":book_adoptions,
            "final_x":sorted(current.x),"final_o":sorted(current.o)})
        family._public().runtime.collect_and_check()
    assert steps==[[mapped(v[0]),v[1],mapped(v[2]),mapped(v[3]),*v[4:]] for v in ordinary_steps]
    expected=[{**v,"initial_X8":mapped(v["initial_X8"]),"final_x":sorted(map(d.xy_cell,v["final_x"])),
        "final_o":sorted(map(d.xy_cell,v["final_o"]))} for v in ordinary_plays]
    assert plays==expected and len(plays)==111
    return {"runtime_H6_starts":1,"runtime_H7_interfaces":113,"runtime_initial_counter_interfaces":111,
        "pending_callbacks":109*unequal,"safeNext_checks":110*unequal,"ordinary_counter_fixtures":plays,
        "initial_H7_records":first_rows,"initial_counter_records":counter_rows,
        "initial_H7_sha256":digest(first_rows),"initial_counter_sha256":digest(counter_rows),
        "pending_callbacks_sha256":digest(pending_rows),"safeNext_sha256":digest(safe_rows),
        "ordinary_fixture_sha256":digest(steps),"exact_XY_state_projection_checked":True,
        "all_mirrored_actual_X_before_O_checked":True,"actual_free_cell_rank_checked":True}

def runtime_phase(spec,out,family,pins,batch):
    assert type(batch) is int and 0<=batch<d.RUNTIME_BATCHES
    value=d.VALUES[batch];expected_cases=d.counter_counts(value);unequal=expected_cases["unequal"]
    api=family._public();runtime=api.runtime;saved=runtime.state()
    initial=[];counter_records=[];pending_records=[];safe_records=[]
    cases=Counter();pure_plays=[];ordinary_plays=[];pure_steps=[];ordinary_steps=[]
    kinds=set();payload_aliases=0
    with runtime.bounded_runtime(),authenticated_public_phase(family,pins):
        q,start=family.start(d.root_x(value))
        assert q==104 and start.kind=="start" and start.remaining==113 and start.x==d.root_x(value) and start.o==d.O6 and start.family_value==value
        special=None
        for xp in d.initial_moves(value):
            q,current=family.step(start,xp);inspect(family,start,xp,q,current)
            if xp==90:
                assert q==30 and current.kind=="counter" and current.remaining==111
                special=current;token=0
                assert [v.kind for v in current.policy]==["book","book"]
                assert [v.policy for v in current.policy]==[1,2]
            else:
                i=d.index(0,value,xp);cells,token,reply=family._bindings[(0,i)]
                assert q==reply and cells==tuple(sorted((value,xp))) and current.kind=="single" and current.remaining==111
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
                il=d.index(1,value,xp);ir=d.index(2,value,xp)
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
        assert dict(cases)=={k:v for k,v in expected_cases.items() if k!="full_pass"}
        assert len(counter_records)==111 and len(safe_records)==110*unequal and len(pending_records)==109*unequal
        assert sum(v[3]=="OWIN" for v in pending_records)==108*unequal
        assert payload_aliases==unequal+2
        # One full virtual play per actual row witness.  Ordinary play freezes at
        # its first real terminal; pure virtual play continues to a full board.
        for token in declared_tokens(family):
            f,i,cells=family._witnesses[token]
            if d.family_for_index(f,i)!=value:continue
            ff,row=family._row(token);assert ff==f and cells==d.PAIRS[f][i]
            x=d.decode(f,i);o=frozenset(row[0])
            payload=api.pure_policy(x,o,row[1:])
            virtual=family._virtual(value,x,o,"pure",payload);assert virtual.policy is payload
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
            pure_plays.append({"token":token,"frame":f,"index":i,"cells":list(cells),"family_value":value,"virtual_steps":count,
                "virtual_result":"DRAW","ordinary_result":current.kind,"ordinary_steps":real_steps,
                "virtual_steps_after_actual_terminal":after_terminal})
            runtime.collect_and_check()
        assert len(pure_plays)==d.PURE_FIXTURES[value] and sum(v["virtual_steps"] for v in pure_plays)==d.PURE_STEPS[value]
        assert all(v["virtual_steps_after_actual_terminal"]>=0 for v in pure_plays)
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
        mirrored=mirrored_runtime(family,value,initial,counter_records,pending_records,safe_records,ordinary_plays,ordinary_steps)
        family._public()
    assert runtime.state()==saved
    b.recheck(pins);family.pin_check();loaded=b.loaded_bound(pins)
    report={"format":"EARLY104-FAMILY44-RUNTIME-BATCH-V1","scope":d.scope(),"statistics":d.statistics(),
        "batch_id":batch,"batch_count":d.RUNTIME_BATCHES,"family":d.family_scope(value),
        "runtime_H6_starts":2,"runtime_H7_interfaces":226,"runtime_initial_counter_interfaces":222,
        "canonical_H6_starts":1,"canonical_H7_interfaces":113,"canonical_initial_counter_interfaces":111,
        "mirrored":mirrored,"initial_counter_case_scope":"one_canonical_family",
        "initial_counter_cases":expected_cases,
        "initial_unequal_safeNext_checks":110*unequal,"pending_counter_callbacks":109*unequal,
        "pending_actual_OWIN":108*unequal,"pending_pure_handoffs":unequal,"initial_opaque_adoptions":unequal+2,
        "initial_H7_records":initial,"initial_counter_records":counter_records,
        "initial_H7_sha256":digest(initial),"initial_counter_sha256":digest(counter_records),
        "safeNext_sha256":digest(safe_records),"pending_callbacks_sha256":digest(pending_records),
        "pure_full_board_fixtures":pure_plays,"pure_fixture_steps":d.PURE_STEPS[value],
        "pure_fixture_sha256":digest(pure_steps),"ordinary_counter_fixtures":ordinary_plays,
        "ordinary_fixture_sha256":digest(ordinary_steps),"ordinary_terminal_kinds":sorted(kinds),
        "actual_free_cell_rank_checked":True,"max_start_remaining":113,"rank_semantics":"actual_free_cells",
        "virtual_O_wins_do_not_stop":True,"all_initial_interfaces_replayed":True,
        "XY_projection_checked":True,"mirrored_initial_interfaces_replayed":True,
        "mirrored_ordinary_fullplays_checked":True,
        "opaque_descendant_identity_preserved":True,"family_identity_checked":True,"runtime_access_scope":CACHE_SCOPE,
        "strict_rehash_at_every_runtime_callback":False,"loaded_repository_python":loaded,"proof_inputs":pins}
    b.exact(out/("runtime%03d.json"%batch),b.encoded(report));return report
def guards(spec,out,family,pins):
    value=d.VALUES[0]
    api=family._public();runtime=api.runtime;saved=runtime.state();checks=[]
    reject(lambda:source.Family(out));reject(source.Family)
    reject(family.completed_receipt);reject(family.proof_inputs)
    q,start=family.start(d.root_x(value));_,counter=family.step(start,90)
    _,single=family.step(start,2);assert single.kind=="single"
    _,endpoint=family.step(counter,32)
    assert endpoint.policy is counter.policy[0] and endpoint.policy.kind=="book"
    checks.append("initial_endpoint_preserves_finite_book_identity")
    mq,mstart=family.start(d.xy_cells(d.root_x(value)));mq,mcounter=family.step(mstart,90)
    assert mstart.kind==mcounter.kind=="mirror" and mstart.remaining==113 and mcounter.remaining==111
    assert mstart.policy.kind=="start" and mcounter.policy.kind=="counter"
    assert mstart.x==d.xy_cells(d.root_x(value)) and mstart.o==d.XY_O6 and mq==30
    reject(lambda:family._project(mstart))
    checks.append("mirrored_root_and_nested_projection_guard")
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
    forged=source._Virtual(family._owner,value,left.x,left.o,left.kind,left.policy)
    old=counter.policy[0]
    mutation("unissued_equal_virtual_replacement",counter,2,
        lambda:counter.policy.__setitem__(0,forged),lambda:counter.policy.__setitem__(0,old))
    inner=mcounter.policy;old=inner.remaining
    mutation("mirrored_canonical_rank_mutation",mcounter,2,
        lambda:object.__setattr__(inner,"remaining",old-2),
        lambda:object.__setattr__(inner,"remaining",old))
    forged_inner=source._State(family._owner,value,inner.x,inner.o,inner.remaining,inner.kind,inner.policy)
    mutation("mirrored_unissued_canonical_replacement",mcounter,2,
        lambda:object.__setattr__(mcounter,"policy",forged_inner),
        lambda:object.__setattr__(mcounter,"policy",inner))
    old=inner.policy
    mutation("mirrored_descendant_cycle_rejected",mcounter,2,
        lambda:object.__setattr__(inner,"policy",mcounter),
        lambda:object.__setattr__(inner,"policy",old))
    other_value=45;assert other_value not in d.VALUE_SET
    mutation("actual_family_identity_mutation",start,2,
        lambda:object.__setattr__(start,"family_value",other_value),
        lambda:object.__setattr__(start,"family_value",value))
    mutation("virtual_family_identity_mutation",counter,2,
        lambda:object.__setattr__(left,"family_value",other_value),
        lambda:object.__setattr__(left,"family_value",value))
    mutation("mirrored_family_identity_mutation",mcounter,2,
        lambda:object.__setattr__(inner,"family_value",other_value),
        lambda:object.__setattr__(inner,"family_value",value))
    _,same_left=family.step(start,2);_,same_right=family.step(start,2)
    assert same_left.x==same_right.x and same_left.o==same_right.o
    assert same_left.family_value==same_right.family_value==value
    assert same_left.policy is not same_right.policy
    retained=same_left.policy;move2=min(d.BOARD-same_left.x-same_left.o)
    mutation("same_family_issued_same_board_payload_rejected",same_left,move2,
        lambda:object.__setattr__(same_left,"policy",same_right.policy),
        lambda:object.__setattr__(same_left,"policy",retained))
    rows=family._rows
    try:
        family._rows=type(rows)({t:r for t,r in rows.items() if t!=d.SUPPORTS})
        reject(lambda:declared_tokens(family))
    finally:family._rows=rows
    assert len(declared_tokens(family))==d.SUPPORTS
    checks.append("exact_declared_support_and_witness_roster")
    for mapping in (d.CANONICAL_ROOTS,d.MIRRORED_ROOTS,*d.PAIR_INDEX):
        key=next(iter(mapping))
        try:mapping[key]=mapping[key]
        except TypeError:pass
        else:raise AssertionError("Mutable shared family geometry")
    checks.append("shared_family_geometry_maps_immutable")
    for bad in (object(),source._State(object(),value,single.x,single.o,single.remaining,single.kind,single.policy),
                source._State(family._owner,value,single.x,single.o,single.remaining,single.kind,single.policy)):
        reject(lambda bad=bad:family.step(bad,move))
    checks.append("unissued_and_foreign_states_rejected")
    for bad in (True,min(single.x),min(single.o),-1,125):
        reject(lambda bad=bad:family.step(single,bad))
    for bad in ([],sorted(d.root_x(value)-{20}),sorted(d.root_x(value)-{20}|{2}),[True,1,20,60,100,120]):
        reject(lambda bad=bad:family.start(bad))
    checks.append("wrong_root_and_illegal_X_rejected")
    other=source.Family._for_verifier(out)
    try:
        _,foreign=other.start(d.root_x(value));reject(lambda:family.step(foreign,2))
        other.close();reject(lambda:other.step(foreign,2))
    finally:other.close()
    checks.append("closed_family_rejected")
    # Synthetic transition guards test logic only; their zero-mask placeholders
    # are not certificate premises and are never added to the source corpus.
    sx=frozenset((0,1,2,3,40,60));so=frozenset((5,6,7,8,30,31))
    fake={"mode":"pure","remaining":0,"x":sorted(sx),"o":sorted(so),"certificate":[0,[0]*5]}
    vv=family._virtual(value,sx,so,"pure",fake);ss=family._ordinary(vv)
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
        return family._virtual(value,x,o,"pure",payload)
    fl=fake_virtual(fx|{32},fo|{34});fr=fake_virtual(fx|{34},fo|{32})
    full=family._issue(value,fx,fo,"counter",[fl,fr])
    assert full.remaining==3
    def full_pass(value,xp):
        assert value in (fl,fr) and xp==2
        xx=value.x|{xp};assert xx|value.o==d.BOARD
        payload={"mode":"DRAW","remaining":0,"x":sorted(xx),"o":sorted(value.o)}
        return None,family._virtual(value.family_value,xx,value.o,"DRAW",payload)
    family._virtual_step=full_pass
    try:
        q,pending=family.step(full,2);inspect(family,full,2,q,pending)
        assert q==34 and pending.kind=="pending" and pending.remaining==1
        q,draw=family.step(pending,32);inspect(family,pending,32,q,draw)
        assert q is None and draw.kind=="DRAW" and draw.remaining==0
        reject(lambda:family.step(draw,0))
        mfull=family._project(full)
        q,mpending=family.step(mfull,d.xy_cell(2));inspect(family,mfull,d.xy_cell(2),q,mpending)
        assert q==34 and mpending.kind=="mirror" and mpending.remaining==1
        q,mdraw=family.step(mpending,32);inspect(family,mpending,32,q,mdraw)
        assert q is None and mdraw.kind=="DRAW" and mdraw.remaining==0
        assert mdraw.x==d.xy_cells(draw.x) and mdraw.o==d.xy_cells(draw.o)
        reject(lambda:family.step(mdraw,0))
    finally:del family._virtual_step
    checks.append("full_virtual_pass_preserves_actual_rank_3_1_0")
    checks.append("mirrored_full_virtual_pass_preserves_actual_rank_3_1_0")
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
    f,row=family._row(1);ff,i,cells=family._witnesses[1]
    assert f==ff
    unused=family._virtual(d.family_for_index(f,i),d.decode(f,i),frozenset(row[0]),"pure",
        api.pure_policy(d.decode(f,i),frozenset(row[0]),row[1:]))
    weak=weakref.ref(unused);del unused;gc.collect()
    assert weak() is None
    checks.append("virtual_weak_key_has_no_self_retention")
    unused=family._project(family._issue(value,d.root_x(value),d.O6,"start",None))
    weak_outer,weak_inner=weakref.ref(unused),weakref.ref(unused.policy)
    del unused;gc.collect()
    assert weak_outer() is None and weak_inner() is None
    checks.append("mirrored_weak_keys_have_no_self_retention")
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
            _,st=family.start(d.root_x(value));_,co=family.step(st,90)
            assert co.kind=="counter" and calls
            runtime.collect_and_check()
    finally:del family._public
    assert runtime.state()==saved and family._public.__func__ is source.Family._public
    checks.append("authenticated_parent_hook_checked")
    family._public();family.pin_check();b.recheck(pins)
    assert len(checks)==33 and len(set(checks))==33
    report={"format":"EARLY104-FAMILY44-GUARDS-COMPLETE-V1","scope":d.scope(),
        "checks":checks,"checks_count":len(checks),"mutations_rejected_before_public_access":15,
        "synthetic_transition_guards_are_not_certificate_premises":True,
        "synthetic_full_pass_rank":[3,1,0],"runtime_restored_after_nested_exception":True,
        "issued_state_mutations_rejected":True,"family_identity_checked":True,"opaque_descendant_identity_preserved":True,
        "full_virtual_pass_guard_checked":True,"ordinary_X_before_O_checked":True,
        "mirrored_issued_state_guards_checked":True,"mirrored_full_pass_rank":[3,1,0],
        "ordinary_terminal_stops":True,"proof_inputs":pins}
    b.exact(out/"guards.json",b.encoded(report));return report
def expected_interfaces(value,bindings):
    table={(row["frame"],row["index"]):row for row in bindings}
    initial=[];counter=[];safe=[];pending=[]
    for xp in d.initial_moves(value):
        if xp==90:q,kind,token=30,"counter",0
        else:
            row=table[(0,d.index(0,value,xp))]
            assert row["cells"]==sorted((value,xp));q,kind,token=row["reply"],"single",row["token"]
        assert p.legal_reply(d.root_x(value)|{xp},d.O6,q) and not d.won(d.O6|{q})
        initial.append([xp,q,kind,111,token])
    for xp in sorted(d.BOARD-d.counter_x(value)-d.O7):
        ql=qr=None
        if xp in (d.A,d.B):kind="endpoint";q=d.B if xp==d.A else d.A;state_kind="single"
        else:
            ql=table[(1,d.index(1,value,xp))]["reply"];qr=table[(2,d.index(2,value,xp))]["reply"]
            if ql==qr:kind="equal";q=ql;state_kind="counter"
            else:
                kind="unequal";q=d.B;state_kind="pending";xx=d.counter_x(value)|{xp};oo=d.O7|{d.B}
                for t in sorted(d.BOARD-xx-d.O7):
                    assert not d.won(xx|{t});safe.append([xp,t])
                for t in sorted(d.BOARD-xx-oo):
                    reply=ql if t==d.A else d.A;terminal=t!=d.A
                    assert p.legal_reply(xx|{t},oo,reply) and d.won(oo|{reply})==terminal
                    pending.append([xp,t,reply,"OWIN" if terminal else "single",0 if terminal else 107])
        assert p.legal_reply(d.counter_x(value)|{xp},d.O7,q) and not d.won(d.O7|{q})
        counter.append([xp,kind,q,state_kind,109,ql,qr])
    counts=d.counter_counts(value)
    assert Counter(row[1] for row in counter)=={k:v for k,v in counts.items() if k!="full_pass"}
    assert len(initial)==113 and len(counter)==111
    assert len(safe)==110*counts["unequal"] and len(pending)==109*counts["unequal"]
    return initial,counter,safe,pending

def terminal_fixture(value,row):
    assert set(row)=={"initial_X8","ordinary_steps","result","max_consecutive_equal_previews",
        "finite_book_adoptions","final_x","final_o"}
    xx,oo=frozenset(row["final_x"]),frozenset(row["final_o"])
    assert len(xx)==len(row["final_x"]) and len(oo)==len(row["final_o"])
    assert xx<=d.BOARD and oo<=d.BOARD and not xx&oo and not d.won(xx)
    assert d.counter_x(value)|{row["initial_X8"]}<=xx and d.O7<=oo
    assert type(row["ordinary_steps"]) is int and 1<=row["ordinary_steps"]<=56
    assert len(xx)==len(d.counter_x(value))+row["ordinary_steps"]
    assert type(row["max_consecutive_equal_previews"]) is int and 0<=row["max_consecutive_equal_previews"]<=row["ordinary_steps"]
    assert type(row["finite_book_adoptions"]) is int and 0<=row["finite_book_adoptions"]<=2
    if row["result"]=="OWIN":assert d.won(oo) and len(xx)==len(oo)
    else:assert row["result"]=="DRAW" and xx|oo==d.BOARD and not d.won(oo) and len(xx)==len(oo)+1

def release_closed_family(family):
    """Verifier-only disposal between independent completed constructors."""
    assert type(family) is source.Family and not family._closed
    stream=weakref.ref(family._stream) if family._stream is not None else None
    family.close()
    assert family._closed and not family._issued and not family._virtual_issued
    family.__dict__.clear();family._closed=True
    gc.collect()
    assert stream is None or stream() is None
    family.close()

def aggregate(spec,out,family,pins,started):
    assert not (out/"verified.json").exists() and not (b.HERE/"complete.json").exists()
    results={name:b.load(out/name,4<<20) for name in b.RESULTS}
    expected_formats={"native.json":"EARLY104-FAMILY44-NATIVE-RECEIPT-V1",
        "guards.json":"EARLY104-FAMILY44-GUARDS-COMPLETE-V1",
        **{f"certificates{i:03}.json":"EARLY104-FAMILY44-CERTIFICATES-BATCH-V1" for i in range(d.PUBLIC_BATCHES)},
        **{f"runtime{i:03}.json":"EARLY104-FAMILY44-RUNTIME-BATCH-V1" for i in range(d.RUNTIME_BATCHES)}}
    assert set(results)==set(expected_formats) and len(results)==len(b.RESULTS)==4
    for name,item in results.items():
        assert item["format"]==expected_formats[name] and item["scope"]==d.scope()
        assert item["proof_inputs"]==pins
    nn=results["native.json"]["native"];gg=results["guards.json"]
    rows,bindings,witnesses=current_data(family)
    assert nn["complete_matching_binding_gate"] is True and nn["candidate_selection_only"] is False
    assert nn["bindings"]==bindings and nn["row_witnesses"]==witnesses and nn["unresolved"]==0
    assert nn["support_rows"]==nn["used_supports"]==d.SUPPORTS
    assert nn["selected_bindings"]==d.BINDINGS and nn["family_bindings"]==d.FAMILY_BINDINGS
    assert nn["frame_rows"]==list(d.ROW_COUNTS) and nn["frame_bindings"]==[112,109,109]
    assert nn["row_board_pairs_examined"]==d.MATCHING_PAIRS and nn["forced_leaf_bindings"]==1
    assert nn["XY_line_automorphism_checked"] is True and nn["mirrored_actual_matching_checks"]==d.CERTIFICATE_CHECKS
    assert nn["mirrored_matching_gate_complete"] is True and nn["initial_and_pending_actual_geometry_checked"] is True
    assert nn["ordinary_geometry"]==[{"orientation":orientation,"first":113,"counter":111,
        "endpoint":2,"equal":74,"unequal":35,"safe_next":3850,"pending":3815,
        "OWIN":3780,"pure_handoff":35} for orientation in ("canonical","XY")]
    assert results["native.json"]["independent_Python"]==d.census()
    binding_rows=[[v["frame"],v["index"],v["cells"],v["token"],v["reply"]] for v in bindings]
    witness_rows=[]
    for w in witnesses:
        f=w["frame"];row=rows[w["token"]-1][1];q,=frozenset(row[0])-d.BEFORES[f]
        witness_rows.append([w["token"],f,w["index"],w["cells"],q])
    mapped=lambda v:None if v is None else d.xy_cell(v)
    mirrored_witness_rows=[[t,f,i,[mapped(c) for c in cells],mapped(q)] for t,f,i,cells,q in witness_rows]
    mirrored_binding_rows=[[f,i,[mapped(c) for c in cells],t,mapped(q)] for f,i,cells,t,q in binding_rows]
    public_summaries=[];seen_tokens=[];seen_bindings=[]
    for batch in range(d.PUBLIC_BATCHES):
        cc=results[f"certificates{batch:03}.json"];tokens=d.public_tokens(batch);selected=set(tokens)
        ww=[r for r in witness_rows if r[0] in selected];bb=[r for r in binding_rows if r[3] in selected]
        mw=[r for r in mirrored_witness_rows if r[0] in selected];mb=[r for r in mirrored_binding_rows if r[3] in selected]
        assert cc["batch_id"]==batch and cc["batch_count"]==d.PUBLIC_BATCHES and cc["tokens"]==list(tokens)
        assert cc["fresh_rows"]==cc["row_witnesses"]==len(ww)==len(tokens)
        assert cc["selected_bindings"]==len(bb) and cc["planar_local_games"]==5*len(tokens)
        assert cc["actual_certificate_checks"]==len(ww)+len(bb)
        assert cc["row_witness_records"]==ww and cc["binding_records"]==bb
        assert cc["row_witness_sha256"]==digest(ww) and cc["binding_sha256"]==digest(bb)
        assert cc["mirrored_fresh_rows"]==cc["mirrored_row_witnesses"]==len(mw)==len(tokens)
        assert cc["mirrored_selected_bindings"]==len(mb) and cc["mirrored_planar_local_games"]==5*len(tokens)
        assert cc["mirrored_actual_certificate_checks"]==len(mw)+len(mb)
        assert cc["mirrored_row_witness_records"]==mw and cc["mirrored_binding_records"]==mb
        assert cc["mirrored_row_witness_sha256"]==digest(mw) and cc["mirrored_binding_sha256"]==digest(mb)
        assert cc["mirrored_certificates_fresh"] is True
        assert cc["candidate_validity_inherited"] is False and cc["saved_candidate_selector_used"] is False
        assert cc["virtual_policies_stop_at_O_wins"] is False
        assert cc["runtime_access_scope"]==CACHE_SCOPE and cc["strict_rehash_at_every_runtime_callback"] is False
        seen_tokens.extend(tokens);seen_bindings.extend((r[0],r[1]) for r in bb)
        public_summaries.append({k:cc[k] for k in ("batch_id","fresh_rows","selected_bindings",
            "row_witness_sha256","binding_sha256","mirrored_row_witness_sha256","mirrored_binding_sha256")})
    assert seen_tokens==list(declared_tokens(family))
    assert sorted(seen_bindings)==sorted(family._bindings) and len(seen_bindings)==d.BINDINGS
    family_summaries=[];runtime_summaries=[];all_pure=[];all_ordinary=[];terminal_kinds=set()
    transcript_keys=("initial_H7_sha256","initial_counter_sha256","safeNext_sha256",
        "pending_callbacks_sha256","pure_fixture_sha256","ordinary_fixture_sha256")
    for batch,value in enumerate(d.VALUES):
        rr=results[f"runtime{batch:03}.json"];mirrored=rr["mirrored"];counts=d.counter_counts(value);unequal=counts["unequal"]
        assert rr["batch_id"]==batch and rr["batch_count"]==d.RUNTIME_BATCHES and rr["family"]==d.family_scope(value)
        assert rr["statistics"]==d.statistics() and rr["runtime_H6_starts"]==2 and rr["runtime_H7_interfaces"]==226
        assert rr["runtime_initial_counter_interfaces"]==222 and rr["canonical_H6_starts"]==1
        assert rr["canonical_H7_interfaces"]==113 and rr["canonical_initial_counter_interfaces"]==111
        assert rr["initial_counter_case_scope"]=="one_canonical_family" and rr["initial_counter_cases"]==counts
        assert rr["initial_unequal_safeNext_checks"]==110*unequal and rr["pending_counter_callbacks"]==109*unequal
        assert rr["pending_actual_OWIN"]==108*unequal and rr["pending_pure_handoffs"]==unequal
        assert rr["initial_opaque_adoptions"]==unequal+2
        ii,cc,ss,pp=expected_interfaces(value,bindings)
        assert rr["initial_H7_records"]==ii and rr["initial_counter_records"]==cc
        for key,records in (("initial_H7_sha256",ii),("initial_counter_sha256",cc),("safeNext_sha256",ss),("pending_callbacks_sha256",pp)):
            assert rr[key]==digest(records),key
        mi=[[mapped(v[0]),mapped(v[1]),*v[2:]] for v in ii]
        mc=[[mapped(v[0]),v[1],mapped(v[2]),v[3],v[4],mapped(v[5]),mapped(v[6])] for v in cc]
        ms=[[mapped(v[0]),mapped(v[1])] for v in ss]
        mp=[[mapped(v[0]),mapped(v[1]),mapped(v[2]),*v[3:]] for v in pp]
        assert mirrored["runtime_H6_starts"]==1 and mirrored["runtime_H7_interfaces"]==113
        assert mirrored["runtime_initial_counter_interfaces"]==111
        assert mirrored["pending_callbacks"]==109*unequal and mirrored["safeNext_checks"]==110*unequal
        assert mirrored["initial_H7_records"]==mi and mirrored["initial_counter_records"]==mc
        for key,records in (("initial_H7_sha256",mi),("initial_counter_sha256",mc),("safeNext_sha256",ms),("pending_callbacks_sha256",mp)):
            assert mirrored[key]==digest(records),key
        pure=rr["pure_full_board_fixtures"];ordinary=rr["ordinary_counter_fixtures"]
        expected_tokens=[w["token"] for w in witnesses if d.family_for_index(w["frame"],w["index"])==value]
        assert [r["token"] for r in pure]==expected_tokens and len(pure)==d.PURE_FIXTURES[value]
        assert rr["pure_fixture_steps"]==sum(r["virtual_steps"] for r in pure)==d.PURE_STEPS[value]
        for record in pure:
            witness=witnesses[record["token"]-1];bound=56 if witness["frame"]==0 else 54
            assert record["family_value"]==value
            assert {k:record[k] for k in ("token","frame","index","cells")}==witness
            assert record["virtual_result"]=="DRAW" and record["virtual_steps"]==bound
            assert record["ordinary_result"] in ("OWIN","DRAW")
            assert type(record["ordinary_steps"]) is int and 1<=record["ordinary_steps"]<=bound
            assert record["virtual_steps_after_actual_terminal"]==bound-record["ordinary_steps"]
            if record["ordinary_result"]=="DRAW":assert record["ordinary_steps"]==bound
        assert [r["initial_X8"] for r in ordinary]==sorted(d.BOARD-d.counter_x(value)-d.O7)
        for record in ordinary:terminal_fixture(value,record)
        assert len(ordinary)==111 and sum(r["finite_book_adoptions"] for r in ordinary)>=2
        assert max(r["max_consecutive_equal_previews"] for r in ordinary)>=1
        expected_plays=[{**v,"initial_X8":mapped(v["initial_X8"]),
            "final_x":sorted(map(d.xy_cell,v["final_x"])),"final_o":sorted(map(d.xy_cell,v["final_o"]))} for v in ordinary]
        assert mirrored["ordinary_counter_fixtures"]==expected_plays
        assert len(mirrored["ordinary_fixture_sha256"])==64 and len(rr["ordinary_fixture_sha256"])==64
        for flag in ("exact_XY_state_projection_checked","all_mirrored_actual_X_before_O_checked","actual_free_cell_rank_checked"):
            assert mirrored[flag] is True
        assert rr["rank_semantics"]=="actual_free_cells" and rr["max_start_remaining"]==113
        assert rr["runtime_access_scope"]==CACHE_SCOPE and rr["strict_rehash_at_every_runtime_callback"] is False
        for flag in ("actual_free_cell_rank_checked","virtual_O_wins_do_not_stop","all_initial_interfaces_replayed",
            "opaque_descendant_identity_preserved","XY_projection_checked","mirrored_initial_interfaces_replayed",
            "mirrored_ordinary_fullplays_checked","family_identity_checked"):
            assert rr[flag] is True
        kinds=sorted({r["ordinary_result"] for r in pure}|{r["result"] for r in ordinary})
        assert rr["ordinary_terminal_kinds"]==kinds;terminal_kinds.update(kinds)
        all_pure.extend(pure);all_ordinary.extend({"family_value":value,**r} for r in ordinary)
        family_summaries.append({"family_value":value,"counter_cases":counts,"pure_fixtures":len(pure),
            "pure_steps":rr["pure_fixture_steps"],"ordinary_fixtures":len(ordinary),"mirrored_ordinary_fixtures":111})
        runtime_summaries.append({"batch_id":batch,"family_value":value,**{key:rr[key] for key in transcript_keys},
            "mirrored":{key:mirrored[key] for key in ("initial_H7_sha256","initial_counter_sha256",
                "safeNext_sha256","pending_callbacks_sha256","ordinary_fixture_sha256")}})
    assert sorted(r["token"] for r in all_pure)==list(range(1,d.SUPPORTS+1))
    assert sum(r["virtual_steps"] for r in all_pure)==6508
    assert sum(r["virtual_steps_after_actual_terminal"] for r in all_pure)>0
    assert len(all_ordinary)==111
    assert gg["checks_count"]==len(gg["checks"])==33 and len(set(gg["checks"]))==33
    assert gg["mutations_rejected_before_public_access"]==15
    assert gg["mirrored_issued_state_guards_checked"] is True and gg["mirrored_full_pass_rank"]==[3,1,0]
    assert gg["synthetic_transition_guards_are_not_certificate_premises"] is True and gg["synthetic_full_pass_rank"]==[3,1,0]
    for flag in ("runtime_restored_after_nested_exception","issued_state_mutations_rejected","opaque_descendant_identity_preserved",
        "full_virtual_pass_guard_checked","ordinary_X_before_O_checked","ordinary_terminal_stops","family_identity_checked"):
        assert gg[flag] is True
    proof_inputs=b.receipt_inputs(spec,out);assert len(proof_inputs)==d.EXPECTED_CLOSURES["receipt"];b.recheck(proof_inputs)
    report={"format":"EARLY104-FAMILY44-COMPLETE-V1","complete_source":True,"complete_local_H6_controller":True,
        "scope":d.scope(),"statistics":d.statistics(),"runtime_H6_starts":2,"runtime_H7_interfaces":226,
        "runtime_initial_counter_interfaces":222,"canonical_H6_starts":1,"canonical_H7_interfaces":113,
        "canonical_initial_counter_interfaces":111,"initial_counter_case_scope":"the_single_canonical_root",
        "initial_counter_cases":{"endpoint":2,"equal":74,"unequal":35,"full_pass":0},
        "initial_unequal_safeNext_checks":3850,"pending_counter_callbacks":3815,"pending_actual_OWIN":3780,
        "pending_pure_handoffs":35,"initial_opaque_adoptions":37,
        "pure_bindings":d.BINDINGS,"family_pure_bindings":d.FAMILY_BINDINGS,"selected_supports":d.SUPPORTS,
        "used_supports":d.SUPPORTS,"planar_local_games":5*d.SUPPORTS,
        "mirrored_pure_bindings":d.BINDINGS,"mirrored_actual_certificate_checks":d.CERTIFICATE_CHECKS,
        "mirrored_planar_local_games":5*d.SUPPORTS,
        "mirrored":{"runtime_H6_starts":1,"runtime_H7_interfaces":113,"runtime_initial_counter_interfaces":111,
            "pending_callbacks":3815,"safeNext_checks":3850,"ordinary_counter_fixture_count":111,
            "actual_free_cell_rank_checked":True,"all_mirrored_actual_X_before_O_checked":True,
            "exact_XY_state_projection_checked":True},
        "pure_full_board_fixture_count":119,"ordinary_counter_fixture_count":111,"pure_fixture_steps":6508,
        "ordinary_terminal_kinds":sorted(terminal_kinds),"public_batches":d.PUBLIC_BATCHES,"runtime_batches":d.RUNTIME_BATCHES,
        "family_runtime_summaries":family_summaries,"public_batch_records":public_summaries,"runtime_batch_records":runtime_summaries,
        "binding_sha256":digest(binding_rows),"row_witness_sha256":digest(witness_rows),
        "mirrored_binding_sha256":digest(mirrored_binding_rows),"mirrored_row_witness_sha256":digest(mirrored_witness_rows),
        "rank_semantics":"actual_free_cells","max_start_remaining":113,
        **{flag:True for flag in b.COMPLETE_FLAGS},
        "runtime_access_scope":CACHE_SCOPE,"strict_rehash_at_every_runtime_callback":False,
        "candidate_validity_inherited":False,"saved_candidate_selector_used":False,
        "whole_H6_router_complete":False,"ordinary_opening_complete":False,"concrete_Lean_instance":False,
        "theorem_semantics":"FiveCube.CounterDefense.two_endpoint_nonloss_of_books",
        "concrete_Lean_LocalBooks_generated_by_this_gate":False,"proof_inputs":proof_inputs}
    b.complete_scope(report)
    b.exact(out/"verified.json",b.encoded(report))
    descriptor={"format":"EARLY104-FAMILY44-DEFAULT-V1","root":str(out.relative_to(b.ROOT)),
        "authority":b.meta(b.HERE/"authority.json"),"verified":b.meta(out/"verified.json")}
    b.exact(b.HERE/"complete.json",b.encoded(descriptor))
    explicit_inputs=b.merge(proof_inputs,{str((out/"verified.json").relative_to(b.ROOT)):b.meta(out/"verified.json")})
    default_inputs=b.merge(explicit_inputs,{str((b.HERE/"complete.json").relative_to(b.ROOT)):b.meta(b.HERE/"complete.json")})
    assert len(explicit_inputs)==d.EXPECTED_CLOSURES["explicit"] and len(default_inputs)==d.EXPECTED_CLOSURES["default"]
    # Release consumed phase documents before opening either completed family.
    results.clear()
    del nn,gg,cc,rr,mirrored,pure,ordinary,all_pure,all_ordinary,item
    gc.collect()
    runtime=family._public().runtime;saved=runtime.state()
    release_closed_family(family)
    for argument,expected in ((out,explicit_inputs),(None,default_inputs)):
        completed=source.Family(argument)
        try:
            assert completed.root==out and completed.completed_receipt()==report
            assert completed.proof_inputs()==expected and completed.max_remaining()==113
            with runtime.bounded_runtime():
                for value in d.VALUES:
                    ii,cc,_,_=expected_interfaces(value,bindings)
                    for mirror in (False,True):
                        transform=d.xy_cell if mirror else (lambda cell:cell)
                        unwrap=(lambda state:state.policy) if mirror else (lambda state:state)
                        root=d.xy_cells(d.root_x(value)) if mirror else d.root_x(value)
                        q,st=completed.start(root)
                        assert q==transform(104) and st.remaining==113 and unwrap(st).kind=="start" and st.family_value==value
                        move=transform(2);q,direct=completed.step(st,move);inspect(completed,st,move,q,direct)
                        assert unwrap(direct).kind=="single"
                        q,co=completed.step(st,90);inspect(completed,st,90,q,co)
                        assert q==30 and unwrap(co).kind=="counter" and co.remaining==111
                        q,adopted=completed.step(co,32);inspect(completed,co,32,q,adopted)
                        assert q==34 and unwrap(adopted).kind=="single"
                        assert unwrap(adopted).policy is unwrap(co).policy[0] and unwrap(adopted).policy.kind=="book"
                        move=transform(min(d.BOARD-unwrap(adopted).x-unwrap(adopted).o))
                        q,leaf=completed.step(adopted,move);inspect(completed,adopted,move,q,leaf)
                        assert unwrap(leaf).kind=="single" and unwrap(leaf).policy.kind=="pure"
                        first=transform(next(row[0] for row in cc if row[1]=="unequal"))
                        q,pending=completed.step(co,first);inspect(completed,co,first,q,pending)
                        assert unwrap(pending).kind=="pending"
                        move=transform(min(d.BOARD-unwrap(pending).x-unwrap(pending).o-{32}))
                        q,terminal=completed.step(pending,move);inspect(completed,pending,move,q,terminal)
                        assert q==32 and terminal.kind=="OWIN";reject(lambda:completed.step(terminal,0))
                        completed._public();runtime.collect_and_check()
            completed.pin_check();b.recheck(expected)
        finally:release_closed_family(completed)
        assert runtime.state()==saved
    contract={"format":"EARLY104-FAMILY44-DEFAULT-CONTRACT-V1","scope":d.scope(),
        "real_explicit_constructor_passed":True,"real_no_argument_constructor_passed":True,
        "rank_semantics":"actual_free_cells","max_start_remaining":113,
        "counter_and_direct_branches_checked":True,"mirrored_counter_and_direct_branches_checked":True,
        "XY_projection_checked":True,"family_identity_checked":True,"supported_H6_roots":2,
        "sequential_closed_family_disposal_checked":True,"proof_inputs":default_inputs}
    b.exact(out/"default_contract.json",b.encoded(contract))
    b.exact(out/"performance.json",b.encoded({"seconds":time.monotonic()-started,"rss_kib":b.rss(),
        "fresh_no_argument_default_passed":True,"fresh_explicit_constructor_passed":True,
        "sequential_closed_family_disposal_checked":True,"proof_inputs":d.EXPECTED_CLOSURES["receipt"],"default_proof_inputs":d.EXPECTED_CLOSURES["default"]}))
    return report
def main():
    parser=argparse.ArgumentParser()
    parser.add_argument("--authority-sha256",required=True)
    parser.add_argument("--output",type=Path,required=True)
    parser.add_argument("--phase",choices=b.PHASES[1:],required=True)
    args=parser.parse_args();spec=b.authority(args.authority_sha256);out=args.output.resolve()
    assert out.parent==b.HERE/"runs" and out.is_dir() and not (out/"verified.json").exists()
    started=time.monotonic()
    def expired(*_):raise TimeoutError("Family44 "+args.phase+" budget")
    old=signal.signal(signal.SIGALRM,expired)
    signal.setitimer(signal.ITIMER_REAL,1800 if args.phase.startswith("runtime") else 600)
    family=None
    try:
        family=source.Family._for_verifier(out)
        pins=b.merge(b.initial_inputs(spec),b.data_inputs(out));assert len(pins)==37 and family._pins==pins
        b.recheck(pins)
        if args.phase=="native":result=native(spec,out,family,pins)
        elif args.phase.startswith("public"):result=public(spec,out,family,pins,int(args.phase[6:]))
        elif args.phase.startswith("runtime"):result=runtime_phase(spec,out,family,pins,int(args.phase[7:]))
        elif args.phase=="guards":result=guards(spec,out,family,pins)
        else:result=aggregate(spec,out,family,pins,started)
        b.rss()
        print(b.encoded({"phase":args.phase,"complete_source":result.get("complete_source",False),
            "H6_roots":2,"pure_bindings":d.BINDINGS,"mirrored_pure_bindings":d.BINDINGS,"rank_semantics":"actual_free_cells",
            "concrete_Lean_instance":False}).decode(),end="",flush=True)
    finally:
        if family is not None:family.close()
        signal.setitimer(signal.ITIMER_REAL,0);signal.signal(signal.SIGALRM,old)
if __name__=="__main__":main()
