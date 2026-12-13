"""Cold bounded support checks and actual ordinary counter interfaces."""
if not __debug__:raise RuntimeError("Assertions required")
import argparse
from collections import Counter
from contextlib import contextmanager
import hashlib
from pathlib import Path
import signal
import subprocess
import sys
import tempfile
import time
import types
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

def reject(action):
    try:action()
    except (AssertionError,FileNotFoundError):return
    raise AssertionError("Invalid call accepted")

@contextmanager
def pure_payloads(family,counter):
    assert "_pure_state" not in family.__dict__
    old=family._pure_state
    def accept(x,o,payload):
        result=old(x,o,payload)
        assert result.policy is payload and result.owner is family._owner
        counter["opaque_public_payloads"]+=1
        return result
    family._pure_state=accept
    try:yield
    finally:
        del family._pure_state
        assert family._pure_state.__func__ is source.Family._pure_state

def inspect(family,previous,xp,q,current):
    assert current.owner is family._owner and current in family._issued
    assert current.x==previous.x|{xp} and not d.won(current.x)
    assert current.remaining==0
    if q is None:
        assert current.kind=="DRAW" and current.o==previous.o
        assert current.x|current.o==d.BOARD and len(current.x)==63 and len(current.o)==62
        assert not d.won(current.o)
    else:
        assert p.legal_reply(current.x,previous.o,q) and current.o==previous.o|{q}
        assert current.kind==("OWIN" if d.won(current.o) else "pure")


@contextmanager
def authenticated_public_phase(family,pins):
    """Cache only the authenticated API lookup within one isolated gate phase."""
    assert "_public" not in family.__dict__ and type(family) is source.Family
    original=family._public;api=original();runtime=api.runtime
    names=("reply","step","_pure_state","_issue","_check_state","_fingerprint","_row")
    methods=tuple(getattr(source.Family,name) for name in names)
    primitives=(api.pure_policy,api.pure_step,api.flat,api.v.local_setup,api.v.check_cert)
    family.pin_check();b.loaded_bound(pins);b.recheck(pins)
    def cached():
        assert not family._closed and family._api is api and api.runtime is runtime
        assert tuple(getattr(source.Family,name) for name in names)==methods
        assert family.reply.__func__ is methods[0] and family.step.__func__ is methods[1]
        assert (api.pure_policy,api.pure_step,api.flat,api.v.local_setup,api.v.check_cert)==primitives
        return api
    family._public=cached
    try:yield api
    finally:
        installed=family.__dict__.get("_public") is cached
        if "_public" in family.__dict__:del family._public
        assert installed and family._public.__func__ is source.Family._public
        assert tuple(getattr(source.Family,name) for name in names)==methods
        assert original() is api
        family.pin_check();b.loaded_bound(pins);b.recheck(pins)

def digest_rows(rows):
    h=hashlib.sha256()
    for row in rows:h.update(b.encoded(row))
    return h.hexdigest()

def witnesses(family):
    result={}
    for index in d.INDICES:result.setdefault(family._bindings[index]["token"],index)
    assert set(result)==set(range(1,d.SUPPORTS+1))
    return result

def native(spec,out,family,pins):
    rows=[family._row(token) for token in range(1,d.SUPPORTS+1)]
    bindings=[family._bindings[index] for index in d.INDICES]
    assert (out/"source.txt").read_bytes()==b.normalized(rows,bindings)
    with tempfile.TemporaryDirectory(prefix="primary32-native-") as temporary:
        exe=assemble.build_native(temporary)
        result=subprocess.run([str(exe),"--check",str(out/"source.txt")],check=True,
            stdout=subprocess.PIPE,stderr=subprocess.PIPE,timeout=180)
    value=b.read(result.stdout)
    assert value["format"]=="PRIMARY32-COUNTER-NATIVE-V1"
    assert value["candidate_selection_only"] is False and value["complete_matching_binding_gate"] is True
    assert value["raw_positions"]==d.TOTAL and value["selected_positions"]==d.SELECTED
    assert value["excluded_positions"]==d.TOTAL-d.SELECTED and value["unresolved"]==0
    assert value["fresh_actual_matchings"]==value["forced_pure_handoffs"]==d.SELECTED
    assert value["actual_X8_callbacks"]==111*d.SELECTED and value["actual_OWIN_deviations"]==110*d.SELECTED
    assert value["used_supports"]==d.SUPPORTS and value["bindings"]==bindings
    assert value["all_selected_X7_nonwinning"] is True and value["all_actual_X8_nonwinning"] is True
    assert value["saved_candidate_selector_used"] is False
    geometry=d.census()
    assert value["H8_live_max"]==geometry["H8_live_max"]
    assert value["H7_live_max"]==geometry["H7_live_max"]
    report={"format":"PRIMARY32-COUNTER-NATIVE-RECEIPT-V1","scope":d.scope(),
        "native":value,"independent_Python":geometry,"proof_inputs":pins}
    b.recheck(pins);b.exact(out/"native.json",b.encoded(report));return report

def public_batch(spec,out,number,family,pins):
    tokens=list(d.public_range(number));first=witnesses(family)
    api=family._public();runtime=api.runtime;saved=runtime.state()
    counts=Counter();certificate_rows=[];plays=[];fixture_digest=hashlib.sha256()
    with runtime.bounded_runtime(), authenticated_public_phase(family,pins):
        with pure_payloads(family,counts):
            for token in tokens:
                index=first[token];item=family._bindings[index]
                x=d.decode(index);xx=x|{d.FORCED_X8};oo,axis,masks=family._row(token)
                local,_=api.v.local_setup(frozenset(oo),axis,tuple(masks))
                assert not local&(xx|frozenset(oo))
                api.v.check_cert(set(xx),set(oo),[axis,masks])
                certificate_rows.append([token,index,item["H8_index"],item["reply"]])
                q,pending=family.reply(x)
                assert q==d.O7 and pending.kind=="counter" and pending.remaining==1
                q,current=family.step(pending,d.FORCED_X8)
                assert q==item["reply"] and current.kind=="pure" and current.remaining==0
                assert current.x==xx and current.o==frozenset(oo)
                assert current.policy["certificate"]==[axis,masks]
                virtual=current.policy;steps=ordinary_steps=virtual_after_terminal=0
                while virtual["mode"]!="DRAW":
                    assert virtual["mode"]=="pure" and virtual["remaining"]==0
                    vx,vo=frozenset(virtual["x"]),frozenset(virtual["o"])
                    xp=sorted(d.BOARD-vx-vo,reverse=bool((token-1)%2))[0];next_x=vx|{xp}
                    assert not d.won(next_x);before=b.encoded(virtual)
                    if current.kind=="pure":
                        old=current;q,current=family.step(old,xp);inspect(family,old,xp,q,current)
                        assert old.policy is virtual
                        following=current.policy;ordinary_steps+=1
                    else:
                        assert current.kind=="OWIN" and d.won(current.o)
                        q,following=family._public().pure_step(virtual,xp);virtual_after_terminal+=1
                    assert b.encoded(virtual)==before
                    if q is None:
                        assert following=={"mode":"DRAW","remaining":0,"x":sorted(next_x),"o":sorted(vo)}
                        assert next_x|vo==d.BOARD and len(next_x)==63 and len(vo)==62
                    else:
                        assert p.legal_reply(next_x,vo,q)
                        assert set(following)=={"mode","remaining","x","o","certificate"}
                        assert following["mode"]=="pure" and following["remaining"]==0
                        assert following["x"]==sorted(next_x) and following["o"]==sorted(vo|{q})
                        p.flat(following["certificate"])
                    fixture_digest.update(b.encoded([token,index,steps,xp,q,following["mode"]]))
                    virtual=following;steps+=1;assert steps<=55
                assert steps==55 and current.kind in ("OWIN","DRAW")
                assert ordinary_steps+virtual_after_terminal==55
                if current.kind=="OWIN":
                    assert d.won(current.o) and ordinary_steps<=54
                else:
                    assert current.policy is virtual and current.x|current.o==d.BOARD and not d.won(current.o)
                    assert ordinary_steps==55
                reject(lambda current=current:family.step(current,0))
                plays.append({"source_index":index,"token":token,"initial_pure_X_marks":8,
                    "virtual_steps":55,"virtual_result":"DRAW","ordinary_result":current.kind,
                    "ordinary_pure_steps":ordinary_steps,"virtual_steps_after_ordinary_terminal":virtual_after_terminal})
                runtime.collect_and_check()
            assert len(plays)==len(tokens)
            assert counts["opaque_public_payloads"]==sum(1+f["ordinary_pure_steps"]-(f["ordinary_result"]=="DRAW") for f in plays)
            family._public()
        runtime.collect_and_check()
    assert runtime.state()==saved
    family.pin_check();b.recheck(pins);loaded=b.loaded_bound(pins)
    report={"format":"PRIMARY32-COUNTER-PUBLIC-BATCH-V1","scope":d.scope(),"batch":number,
        "tokens":tokens,"public_certificate_witnesses":len(tokens),"local_game_supports":len(tokens),
        "certificate_transcript_sha256":digest_rows(certificate_rows),
        "virtual_full_board_plays":plays,"fixture_step_sha256":fixture_digest.hexdigest(),
        "ordinary_terminal_kinds":sorted({f["ordinary_result"] for f in plays}),
        "opaque_public_payloads":counts["opaque_public_payloads"],
        "all_selected_supports_in_batch_public_checked":True,"all_child_payload_identities_preserved":True,
        "ordinary_OWIN_stops":True,"full_board_DRAW_guard_checked":True,
        "runtime_restored":True,"authenticated_public_cache_phase_boundaries_checked":True,
        "public_lookup_mode":"bounded_authenticated_cache","strict_original_public_at_phase_boundaries":True,
        "all_callback_strict_rehash_claimed":False,
        "candidate_validity_inherited":False,
        "loaded_repository_python":loaded,"proof_inputs":pins}
    b.exact(out/f"public-{number:03d}.json",b.encoded(report));return report

def runtime_batch(spec,out,number,family,pins):
    ordinal_range=d.runtime_range(number);indices=[d.INDICES[i] for i in ordinal_range]
    api=family._public();runtime=api.runtime;saved=runtime.state()
    counts=Counter();bindings=[];samples=[]
    with runtime.bounded_runtime(), authenticated_public_phase(family,pins):
        with pure_payloads(family,counts):
            for ordinal,index in enumerate(indices):
                x=d.decode(index);item=family._bindings[index]
                oo,axis,masks=family._row(item["token"])
                q,state=family.reply(x)
                assert q==d.O7 and state.x==x and state.o==d.H8_BEFORE
                assert state.owner is family._owner and state in family._issued
                assert state.kind=="counter" and state.remaining==1 and not d.won(state.o)
                assert state.policy=={"index":index,"H8_index":d.TO_H8[index],"token":item["token"],
                    "reply":item["reply"],"certificate":[axis,masks]}
                before=b.encoded(state.policy);counts["source_replies"]+=1
                answer,child=family.step(state,d.FORCED_X8);inspect(family,state,d.FORCED_X8,answer,child)
                assert answer==item["reply"] and child.kind=="pure" and not d.won(child.o)
                assert child.policy["certificate"]==[axis,masks] and child.x==x|{d.FORCED_X8}
                assert child.o==frozenset(oo)
                counts["pure_handoffs"]+=1;counts["counter_callbacks"]+=1
                bindings.append([index,d.TO_H8[index],item["token"],answer])
                samples.append([index,d.FORCED_X8,answer,child.kind,child.remaining])
                xp=min(d.BOARD-state.x-state.o-{d.FORCED_X8})
                answer,terminal=family.step(state,xp)
                assert terminal.x==x|{xp} and terminal.o==state.o|{d.FORCED_X8}
                assert p.legal_reply(terminal.x,state.o,answer) and not d.won(terminal.x)
                assert answer==d.FORCED_X8 and terminal.kind=="OWIN" and terminal.policy=="OWIN"
                assert terminal.owner is family._owner and terminal in family._issued and terminal.remaining==0
                assert d.won(terminal.o)
                reject(lambda terminal=terminal:family.step(terminal,0))
                counts["actual_OWIN_samples"]+=1;counts["counter_callbacks"]+=1
                samples.append([index,xp,answer,terminal.kind,terminal.remaining])
                assert b.encoded(state.policy)==before
                if ordinal%128==0:runtime.collect_and_check()
            assert counts["source_replies"]==counts["pure_handoffs"]==counts["opaque_public_payloads"]==len(indices)
            assert counts["counter_callbacks"]==2*len(indices) and counts["actual_OWIN_samples"]==len(indices)
            family._public()
        runtime.collect_and_check()
    assert runtime.state()==saved
    family.pin_check();b.recheck(pins);loaded=b.loaded_bound(pins)
    report={"format":"PRIMARY32-COUNTER-RUNTIME-BATCH-V1","scope":d.scope(),"batch":number,
        "first_ordinal":ordinal_range.start,"end_ordinal":ordinal_range.stop,
        "source_replies":len(indices),"pure_handoffs":len(indices),"counter_callbacks":2*len(indices),
        "actual_OWIN_samples":len(indices),"opaque_public_payloads":counts["opaque_public_payloads"],
        "binding_sha256":digest_rows(bindings),"sample_callback_sha256":digest_rows(samples),
        "sample_rule":"forced34_then_smallest_legal_non34","all_source_states_issued":True,
        "all_child_payload_identities_preserved":True,"all_forced_handoffs_replayed":True,
        "all_sampled_OWIN_boards_actual":True,"ordinary_OWIN_stops":True,"runtime_restored":True,
        "all110_deviations_per_root_checked_by_native":True,"Python_all110_deviations_claimed":False,
        "authenticated_public_cache_phase_boundaries_checked":True,
        "public_lookup_mode":"bounded_authenticated_cache","strict_original_public_at_phase_boundaries":True,
        "all_callback_strict_rehash_claimed":False,
        "loaded_repository_python":loaded,"proof_inputs":pins}
    b.exact(out/f"runtime-{number:03d}.json",b.encoded(report));return report

def guards(spec,out,family,pins):
    api=family._public();runtime=api.runtime;saved=runtime.state();outside=0
    with runtime.bounded_runtime():
        for index,x in d.positions():
            if index not in d.INDEX_SET:
                reject(lambda x=x:family.reply(x));outside+=1
        assert outside==d.TOTAL-d.SELECTED
        _,pending=family.reply(d.decode(d.INDICES[0]))
        _,pure=family.step(pending,d.FORCED_X8);assert pure.kind=="pure"
        attempts=[]
        def forbidden():
            attempts.append(True);raise AssertionError("Public access after mutation")
        def rejects_before_public(state,move,mutate,restore):
            mutate();family._public=forbidden
            try:
                attempts.clear();reject(lambda:family.step(state,move));assert attempts==[]
            finally:
                del family._public;restore()
            family._check_state(state)
        original=pending.policy["certificate"][1][0]
        rejects_before_public(pending,d.FORCED_X8,
            lambda:pending.policy["certificate"][1].__setitem__(0,original^1),
            lambda:pending.policy["certificate"][1].__setitem__(0,original))
        original=pure.policy["certificate"][1][0];xp=min(d.BOARD-pure.x-pure.o)
        rejects_before_public(pure,xp,
            lambda:pure.policy["certificate"][1].__setitem__(0,original^1),
            lambda:pure.policy["certificate"][1].__setitem__(0,original))
        rejects_before_public(pending,d.FORCED_X8,lambda:object.__setattr__(pending,"remaining",0),
            lambda:object.__setattr__(pending,"remaining",1))
        old_policy=pending.policy
        rejects_before_public(pending,d.FORCED_X8,
            lambda:object.__setattr__(pending,"policy",b.read(b.encoded(old_policy))),
            lambda:object.__setattr__(pending,"policy",old_policy))
        old_x=pending.x
        rejects_before_public(pending,d.FORCED_X8,lambda:object.__setattr__(pending,"x",set(old_x)),
            lambda:object.__setattr__(pending,"x",old_x))
        assert family._public.__func__ is source.Family._public
        _,normal=family.step(pending,d.FORCED_X8);assert normal.kind=="pure"
        def premature(payload,move):
            return None,{"mode":"DRAW","remaining":0,"x":sorted(set(payload["x"])|{move}),"o":payload["o"]}
        family._public=lambda:SimpleNamespace(pure_step=premature)
        try:reject(lambda:family.step(pure,xp))
        finally:del family._public
        for bad in (object(),source._State(object(),pure.x,pure.o,0,"pure",pure.policy),
                    source._State(family._owner,pure.x,pure.o,0,"pure",pure.policy)):
            reject(lambda bad=bad:family.step(bad,xp))
        for bad in (True,min(pure.x),min(pure.o)):
            reject(lambda bad=bad:family.step(pure,bad))
        for bad in ([],sorted(d.BASE),[True,0,1,2,3,60,120]):
            reject(lambda bad=bad:family.reply(bad))
        other=source.Family._for_verifier(out)
        try:
            _,foreign=other.reply(d.decode(d.INDICES[0]))
            reject(lambda:family.step(foreign,d.FORCED_X8))
            other.close();reject(lambda:other.step(foreign,d.FORCED_X8))
        finally:other.close()
        inside=runtime.state();original_public=family._public
        class Probe(Exception):pass
        try:
            with authenticated_public_phase(family,pins):
                assert "_public" in family.__dict__
                with runtime.bounded_runtime():
                    with runtime.bounded_runtime():raise Probe()
        except Probe:pass
        assert runtime.state()==inside and "_public" not in family.__dict__
        assert family._public.__func__ is original_public.__func__ is source.Family._public
        assert family._public() is api
        name="_primary32_deliberately_unbound_probe"
        assert name not in sys.modules
        module=types.ModuleType(name);module.__file__=str(b.HERE/"unbound_probe.py")
        sys.modules[name]=module
        try:reject(family._public)
        finally:del sys.modules[name]
        assert family._public() is api
        calls=[];real_hook=family._public
        def parent_hook():
            calls.append(True);result=real_hook();assert result is api;return result
        family._public=parent_hook
        try:
            _,state=family.reply(d.decode(d.INDICES[0]))
            _,probe=family.step(state,d.FORCED_X8);assert probe.kind=="pure" and calls
        finally:del family._public
        assert family._public.__func__ is source.Family._public
        runtime.collect_and_check()
    assert runtime.state()==saved
    family.pin_check();b.recheck(pins);loaded=b.loaded_bound(pins)
    family.close();family.close()
    reject(lambda:family.reply(d.decode(d.INDICES[0])));reject(lambda:family.step(probe,0))
    report={"format":"PRIMARY32-COUNTER-GUARDS-COMPLETE-V1","scope":d.scope(),
        "outside_domain_rejections":outside,"mutations_rejected_before_public_access":5,
        "issued_state_mutations_rejected":True,"closed_foreign_and_fabricated_states_rejected":True,
        "premature_DRAW_rejected":True,"cached_public_unbound_module_rejected":True,
        "authenticated_parent_hook_checked":True,"runtime_restored_after_nested_exception":True,
        "authenticated_cache_restored_after_nested_exception":True,"strict_public_hook_exercised":True,
        "loaded_repository_python":loaded,"proof_inputs":pins}
    b.exact(out/"guards.json",b.encoded(report));return report

def check_loaded(report,pins):
    loaded=report["loaded_repository_python"]
    assert isinstance(loaded,list) and loaded==sorted(set(loaded))
    assert all(isinstance(name,str) and name.endswith(".py") and name in pins for name in loaded)
    assert str((b.HERE/"verify.py").relative_to(b.ROOT)) in loaded
    assert str((b.HERE/"source.py").relative_to(b.ROOT)) in loaded

def aggregate(spec,out,family,pins):
    assert not (out/"verified.json").exists() and not (b.HERE/"complete.json").exists()
    first=witnesses(family);all_bindings=[family._bindings[index] for index in d.INDICES]
    native_report=b.load(out/"native.json",8<<20)
    assert native_report["format"]=="PRIMARY32-COUNTER-NATIVE-RECEIPT-V1"
    assert native_report["scope"]==d.scope() and native_report["proof_inputs"]==pins
    n=native_report["native"]
    assert n["format"]=="PRIMARY32-COUNTER-NATIVE-V1"
    assert n["candidate_selection_only"] is False and n["complete_matching_binding_gate"] is True
    assert n["raw_positions"]==d.TOTAL and n["selected_positions"]==d.SELECTED
    assert n["excluded_positions"]==d.TOTAL-d.SELECTED and n["unresolved"]==0
    assert n["fresh_actual_matchings"]==n["forced_pure_handoffs"]==d.SELECTED
    assert n["actual_X8_callbacks"]==111*d.SELECTED and n["actual_OWIN_deviations"]==110*d.SELECTED
    assert n["used_supports"]==d.SUPPORTS and n["bindings"]==all_bindings
    assert n["H7_live_max"]==[0,5461,44260,3541,0] and n["H8_live_max"]==[0,4063,45548,3651,0]
    assert n["all_selected_X7_nonwinning"] is True and n["all_actual_X8_nonwinning"] is True
    assert n["saved_candidate_selector_used"] is False
    geometry=native_report["independent_Python"]
    assert geometry=={"scope":d.scope(),"statistics":d.statistics(),"H7_live_max":n["H7_live_max"],
        "H8_live_max":n["H8_live_max"],"all_selected_X7_nonwinning":True,"all_counter_endpoints_legal":True}
    plays=[];public_counts=Counter();public_hashes=[]
    for number in range(d.PUBLIC_BATCHES):
        row=b.load(out/f"public-{number:03d}.json")
        assert row["format"]=="PRIMARY32-COUNTER-PUBLIC-BATCH-V1"
        assert row["scope"]==d.scope() and row["batch"]==number and row["proof_inputs"]==pins
        tokens=list(d.public_range(number));assert row["tokens"]==tokens
        assert row["public_certificate_witnesses"]==row["local_game_supports"]==len(tokens)
        expected=[[token,first[token],d.TO_H8[first[token]],family._bindings[first[token]]["reply"]] for token in tokens]
        assert row["certificate_transcript_sha256"]==digest_rows(expected)
        for flag in ("all_selected_supports_in_batch_public_checked","all_child_payload_identities_preserved",
                     "ordinary_OWIN_stops","full_board_DRAW_guard_checked","runtime_restored",
                     "authenticated_public_cache_phase_boundaries_checked"):
            assert row[flag] is True,flag
        assert row["public_lookup_mode"]=="bounded_authenticated_cache"
        assert row["strict_original_public_at_phase_boundaries"] is True and row["all_callback_strict_rehash_claimed"] is False
        assert row["candidate_validity_inherited"] is False
        check_loaded(row,pins);batch_plays=row["virtual_full_board_plays"]
        assert isinstance(batch_plays,list) and len(batch_plays)==len(tokens)
        for token,play in zip(tokens,batch_plays):
            assert set(play)=={"source_index","token","initial_pure_X_marks","virtual_steps","virtual_result",
                "ordinary_result","ordinary_pure_steps","virtual_steps_after_ordinary_terminal"}
            assert play["source_index"]==first[token] and play["token"]==token
            assert play["initial_pure_X_marks"]==8 and play["virtual_steps"]==55 and play["virtual_result"]=="DRAW"
            steps=play["ordinary_pure_steps"];after=play["virtual_steps_after_ordinary_terminal"]
            assert type(steps) is int and type(after) is int and steps+after==55
            assert (play["ordinary_result"]=="DRAW" and steps==55 and after==0) or (
                play["ordinary_result"]=="OWIN" and 1<=steps<=54 and after==55-steps)
        assert row["ordinary_terminal_kinds"]==sorted({play["ordinary_result"] for play in batch_plays})
        assert row["opaque_public_payloads"]==sum(1+f["ordinary_pure_steps"]-(f["ordinary_result"]=="DRAW") for f in batch_plays)
        digest=row["fixture_step_sha256"]
        assert isinstance(digest,str) and len(digest)==64 and set(digest)<=set("0123456789abcdef")
        public_hashes.append([number,row["certificate_transcript_sha256"],digest])
        plays.extend(batch_plays);public_counts["public_certificate_witnesses"]+=len(tokens)
    assert len(plays)==public_counts["public_certificate_witnesses"]==d.SUPPORTS
    assert [f["token"] for f in plays]==list(range(1,d.SUPPORTS+1))
    counters=Counter();runtime_hashes=[];binding_rows=[]
    for number in range(d.RUNTIME_BATCHES):
        row=b.load(out/f"runtime-{number:03d}.json")
        assert row["format"]=="PRIMARY32-COUNTER-RUNTIME-BATCH-V1"
        assert row["scope"]==d.scope() and row["batch"]==number and row["proof_inputs"]==pins
        ordinal_range=d.runtime_range(number);indices=[d.INDICES[i] for i in ordinal_range];size=len(indices)
        assert row["first_ordinal"]==ordinal_range.start and row["end_ordinal"]==ordinal_range.stop
        assert row["source_replies"]==row["pure_handoffs"]==row["actual_OWIN_samples"]==row["opaque_public_payloads"]==size
        assert row["counter_callbacks"]==2*size
        expected=[];samples=[]
        for index in indices:
            item=family._bindings[index];q=item["reply"]
            expected.append([index,d.TO_H8[index],item["token"],q])
            xp=min(d.BOARD-d.decode(index)-d.H8_BEFORE-{d.FORCED_X8})
            samples.extend(([index,d.FORCED_X8,q,"pure",0],[index,xp,d.FORCED_X8,"OWIN",0]))
        assert row["binding_sha256"]==digest_rows(expected)
        assert row["sample_callback_sha256"]==digest_rows(samples)
        assert row["sample_rule"]=="forced34_then_smallest_legal_non34"
        for flag in ("all_source_states_issued","all_child_payload_identities_preserved",
                     "all_forced_handoffs_replayed","all_sampled_OWIN_boards_actual",
                     "ordinary_OWIN_stops","runtime_restored","all110_deviations_per_root_checked_by_native",
                     "authenticated_public_cache_phase_boundaries_checked"):
            assert row[flag] is True,flag
        assert row["Python_all110_deviations_claimed"] is False
        assert row["public_lookup_mode"]=="bounded_authenticated_cache"
        assert row["strict_original_public_at_phase_boundaries"] is True and row["all_callback_strict_rehash_claimed"] is False
        check_loaded(row,pins);binding_rows.extend(expected)
        runtime_hashes.append([number,row["binding_sha256"],row["sample_callback_sha256"]])
        for key in ("source_replies","pure_handoffs","actual_OWIN_samples","counter_callbacks","opaque_public_payloads"):
            counters[key]+=row[key]
    assert counters["source_replies"]==counters["pure_handoffs"]==counters["actual_OWIN_samples"]==counters["opaque_public_payloads"]==d.SELECTED
    assert counters["counter_callbacks"]==2*d.SELECTED
    guard=b.load(out/"guards.json")
    assert guard["format"]=="PRIMARY32-COUNTER-GUARDS-COMPLETE-V1" and guard["scope"]==d.scope()
    assert guard["proof_inputs"]==pins and guard["outside_domain_rejections"]==d.TOTAL-d.SELECTED
    assert guard["mutations_rejected_before_public_access"]==5
    for flag in ("issued_state_mutations_rejected","closed_foreign_and_fabricated_states_rejected",
                 "premature_DRAW_rejected","cached_public_unbound_module_rejected",
                 "authenticated_parent_hook_checked","runtime_restored_after_nested_exception",
                 "authenticated_cache_restored_after_nested_exception","strict_public_hook_exercised"):
        assert guard[flag] is True,flag
    check_loaded(guard,pins)
    proof_inputs=b.receipt_inputs(spec,out);assert len(proof_inputs)==67;b.recheck(proof_inputs)
    report={"format":"PRIMARY32-COUNTER-COMPLETE-V1","complete_source":True,
        "complete_declared_domain":True,"complete_ordinary_H7":True,
        "scope":d.scope(),"statistics":d.statistics(),"selected_supports":d.SUPPORTS,
        "raw_candidate_rows":d.CANDIDATE_SUPPORTS,"unused_candidate_rows":d.CANDIDATE_SUPPORTS-d.SUPPORTS,
        "public_batches":d.PUBLIC_BATCHES,"runtime_batches":d.RUNTIME_BATCHES,
        "public_certificate_witnesses":d.SUPPORTS,
        "native_counter_callbacks":111*d.SELECTED,"native_actual_OWIN_deviations":110*d.SELECTED,
        "runtime_source_replies":d.SELECTED,"runtime_counter_callbacks":2*d.SELECTED,
        "runtime_actual_OWIN_samples":d.SELECTED,"runtime_pure_handoffs":d.SELECTED,
        "runtime_outside_domain_rejections":d.TOTAL-d.SELECTED,"max_reply_remaining":1,
        "all_native_interfaces_fresh":True,"all_native_matchings_fresh":True,
        "all_selected_supports_public_checked":True,"all_OWIN_deviations_actual":True,
        "all_runtime_forced_handoffs_replayed":True,"all_runtime_OWIN_samples_actual":True,
        "Python_all110_deviations_per_root_claimed":False,
        "all_child_payload_identities_preserved":True,"ordinary_OWIN_stops":True,
        "full_board_DRAW_guard_checked":True,"runtime_restored_after_nested_exception":True,
        "issued_state_mutations_rejected":True,"all_required_batches_complete":True,
        "fresh_explicit_and_no_argument_defaults_checked":True,
        "bounded_authenticated_public_cache_used":True,"production_public_hook_unchanged":True,
        "cached_phases":["public","runtime"],"strict_phases":["guards","aggregate"],
        "all_runtime_callback_strict_rehash_claimed":False,
        "candidate_validity_inherited":False,"saved_candidate_selector_used":False,
        "retained_proposal_values_unchanged":True,"binding_sha256":digest_rows(binding_rows),
        "public_batch_transcript_sha256":digest_rows(public_hashes),
        "runtime_batch_transcript_sha256":digest_rows(runtime_hashes),
        "virtual_full_board_plays":plays,"ordinary_terminal_kinds":sorted({f["ordinary_result"] for f in plays}),
        "whole_H7_frame_complete":False,"whole_H6_router_complete":False,"ordinary_opening_complete":False,
        "concrete_Lean_instance":False,"proof_inputs":proof_inputs}
    # Completion is exported only after these real constructors and their actual branches pass.
    b.exact(out/"verified.json",b.encoded(report))
    api=family._public();runtime=api.runtime;saved=runtime.state()
    def exercise(completed,index):
        assert completed.max_remaining()==1
        with runtime.bounded_runtime():
            q,state=completed.reply(d.decode(index))
            assert q==d.O7 and state.kind=="counter" and state.remaining==1
            q,child=completed.step(state,d.FORCED_X8)
            assert child.kind=="pure" and child.remaining==0 and child.owner is completed._owner
            xp=min(d.BOARD-state.x-state.o-{d.FORCED_X8})
            q,terminal=completed.step(state,xp)
            assert q==d.FORCED_X8 and terminal.kind=="OWIN" and d.won(terminal.o)
            reject(lambda:completed.step(terminal,0))
            completed._public();runtime.collect_and_check()
        assert runtime.state()==saved
    explicit=source.Family(out)
    try:
        assert explicit.completed_receipt()==report
        expected=b.merge(proof_inputs,{str((out/"verified.json").relative_to(b.ROOT)):b.meta(out/"verified.json")})
        assert len(expected)==68 and explicit.proof_inputs()==expected
        exercise(explicit,d.INDICES[0])
    finally:explicit.close()
    descriptor={"format":"PRIMARY32-COUNTER-DEFAULT-V1","root":str(out.relative_to(b.ROOT)),
        "authority":b.meta(b.HERE/"authority.json"),"verified":b.meta(out/"verified.json")}
    b.exact(b.HERE/"complete.json",b.encoded(descriptor))
    defaults=b.merge(expected,{str((b.HERE/"complete.json").relative_to(b.ROOT)):b.meta(b.HERE/"complete.json")})
    assert len(defaults)==69
    completed=source.Family()
    try:
        assert completed.root==out and completed.completed_receipt()==report
        assert completed.proof_inputs()==defaults
        exercise(completed,d.INDICES[-1]);completed.pin_check();b.recheck(defaults)
    finally:completed.close()
    assert runtime.state()==saved
    b.exact(out/"default_contract.json",b.encoded({
        "format":"PRIMARY32-COUNTER-DEFAULT-CONTRACT-V1","scope":d.scope(),
        "real_explicit_constructor_passed":True,"real_no_argument_constructor_passed":True,
        "max_reply_remaining":1,"forced_pure_and_actual_OWIN_branches_checked":True,
        "strict_public_hook_exercised":True,"proof_inputs":defaults}))
    b.exact(out/"performance.json",b.encoded({
        "rss_kib":b.rss(),"fresh_explicit_and_no_argument_defaults_passed":True,
        "prepared_proof_inputs":38,"proof_inputs":67,"explicit_proof_inputs":68,"default_proof_inputs":69}))
    return report

def main():
    parser=argparse.ArgumentParser()
    parser.add_argument("--authority-sha256",required=True)
    parser.add_argument("--output",type=Path,required=True)
    parser.add_argument("--phase",choices=("native","public","runtime","guards","aggregate"),required=True)
    parser.add_argument("--batch",type=int)
    args=parser.parse_args();spec=b.authority(args.authority_sha256);out=args.output.resolve()
    assert out.parent==b.HERE/"runs" and out.is_dir()
    assert not (out/"verified.json").exists() and not (b.HERE/"complete.json").exists()
    assert (args.batch is not None)==(args.phase in ("public","runtime"))
    def expired(*_):raise TimeoutError("Primary32 verification phase budget")
    limit=600 if args.phase in ("native","public","aggregate") else 300
    old=signal.signal(signal.SIGALRM,expired);signal.setitimer(signal.ITIMER_REAL,limit)
    family=None
    try:
        reject(lambda:source.Family(out));reject(source.Family)
        family=source.Family._for_verifier(out)
        pins=b.merge(b.initial_inputs(spec),b.data_inputs(out))
        assert family._pins==pins and len(pins)==38 and family._receipt is None
        b.recheck(pins);reject(family.completed_receipt);reject(family.proof_inputs)
        if args.phase=="native":result=native(spec,out,family,pins)
        elif args.phase=="public":result=public_batch(spec,out,args.batch,family,pins)
        elif args.phase=="runtime":result=runtime_batch(spec,out,args.batch,family,pins)
        elif args.phase=="guards":result=guards(spec,out,family,pins)
        else:result=aggregate(spec,out,family,pins)
        print(b.encoded({"phase":args.phase,"batch":args.batch,"format":result["format"],
            "complete_source":result.get("complete_source",False)}).decode(),end="",flush=True)
    finally:
        if family is not None:family.close()
        signal.setitimer(signal.ITIMER_REAL,0);signal.signal(signal.SIGALRM,old)

if __name__=="__main__":main()
