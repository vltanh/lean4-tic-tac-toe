"""Cold native, public-certificate and ordinary runtime checks for all 362 starts."""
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

def native(spec,out,family,pins):
    rows=[family._row(token) for token in range(1,d.SUPPORTS+1)]
    bindings=[family._bindings[index] for index in d.INDICES]
    assert (out/"source.txt").read_bytes()==b.normalized(rows,bindings)
    with tempfile.TemporaryDirectory(prefix="counter362-native-") as temporary:
        exe=assemble.build_native(temporary)
        result=subprocess.run([str(exe),"--check",str(out/"source.txt")],check=True,
            stdout=subprocess.PIPE,stderr=subprocess.PIPE,timeout=120)
    value=b.read(result.stdout)
    assert value["format"]=="ALTERNATE30-COUNTER362-NATIVE-V1"
    assert value["candidate_selection_only"] is False and value["complete_matching_binding_gate"] is True
    assert value["raw_positions"]==d.TOTAL and value["selected_positions"]==d.SELECTED
    assert value["excluded_positions"]==d.TOTAL-d.SELECTED and value["unresolved"]==0
    assert value["fresh_actual_matchings"]==value["forced_pure_handoffs"]==362
    assert value["actual_X8_callbacks"]==40182 and value["actual_OWIN_deviations"]==39820
    assert value["used_supports"]==70 and value["bindings"]==bindings
    assert value["all_selected_X7_nonwinning"] is True and value["all_actual_X8_nonwinning"] is True
    assert value["saved_candidate_selector_used"] is False
    geometry=d.census();assert value["H8_live_max"]==geometry["H8_live_max"]
    report={"format":"ALTERNATE30-COUNTER362-NATIVE-RECEIPT-V1","scope":d.scope(),
        "native":value,"independent_Python":geometry,"proof_inputs":pins}
    b.exact(out/"native.json",b.encoded(report));return report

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

def run(spec,out):
    started=time.monotonic()
    assert out.resolve()==out and out.parent==b.HERE/"runs" and out.is_dir()
    assert not (out/"verified.json").exists() and not (b.HERE/"complete.json").exists()
    reject(lambda:source.Family(out));reject(source.Family)
    family=source.Family._for_verifier(out)
    pins=b.merge(b.initial_inputs(spec),b.data_inputs(out));b.recheck(pins)
    assert family._pins==pins and len(pins)==36 and family._receipt is None
    reject(family.completed_receipt);reject(family.proof_inputs)
    api=family._public();runtime=api.runtime;saved=runtime.state()
    native_report=native(spec,out,family,pins)
    groups={}
    for index in d.INDICES:groups.setdefault(family._bindings[index]["token"],[]).append(index)
    assert set(groups)==set(range(1,71))
    counts=Counter();binding=hashlib.sha256();callbacks=hashlib.sha256();fixtures=[]
    with runtime.bounded_runtime():
        with pure_payloads(family,counts):
            for token,indices in sorted(groups.items()):
                oo,axis,masks=family._row(token)
                api.v.local_setup(frozenset(oo),axis,tuple(masks))
                for index in indices:
                    x=d.decode(index);q,state=family.reply(x)
                    item=family._bindings[index]
                    assert q==34 and state.x==x and state.o==d.H8_BEFORE
                    assert state.owner is family._owner and state in family._issued
                    assert state.kind=="counter" and state.remaining==1 and not d.won(state.o)
                    assert state.policy=={"index":index,"H8_index":d.TO_H8[index],"token":token,
                        "reply":item["reply"],"certificate":[axis,masks]}
                    before=b.encoded(state.policy);counts["source_replies"]+=1
                    for xp in sorted(d.BOARD-state.x-state.o):
                        answer,child=family.step(state,xp)
                        assert child.x==x|{xp} and child.owner is family._owner and child in family._issued
                        assert p.legal_reply(child.x,state.o,answer) and child.o==state.o|{answer}
                        assert not d.won(child.x) and child.remaining==0
                        counts["counter_callbacks"]+=1
                        callbacks.update(b.encoded([index,xp,answer,child.kind,child.remaining]))
                        if xp==32:
                            assert answer==item["reply"] and child.kind=="pure" and not d.won(child.o)
                            assert child.policy["certificate"]==[axis,masks]
                            assert child.x==x|{32} and child.o==frozenset(oo)
                            api.v.check_cert(set(child.x),set(child.o),[axis,masks])
                            counts["pure_handoffs"]+=1
                            binding.update(b.encoded([index,d.TO_H8[index],token,answer]))
                        else:
                            assert answer==32 and child.kind=="OWIN" and child.policy=="OWIN" and d.won(child.o)
                            counts["OWIN_deviations"]+=1
                            reject(lambda child=child:family.step(child,0))
                    assert b.encoded(state.policy)==before
                fixtures.append((indices[0],token))
                runtime.collect_and_check()
            for index,x in d.positions():
                if index not in d.INDEX_SET:
                    reject(lambda x=x:family.reply(x));counts["outside_domain_rejections"]+=1
            assert counts["source_replies"]==counts["pure_handoffs"]==counts["opaque_public_payloads"]==362
            assert counts["counter_callbacks"]==40182 and counts["OWIN_deviations"]==39820
            assert counts["outside_domain_rejections"]==246543
            family._public()
        runtime.collect_and_check()
    assert runtime.state()==saved
    b.exact(out/"certificates.json",b.encoded({
        "format":"ALTERNATE30-COUNTER362-CERTIFICATES-COMPLETE-V1","scope":d.scope(),
        "pure_actual_checks":362,"original_local_games":70,"binding_sha256":binding.hexdigest(),
        "candidate_validity_inherited":False,"saved_candidate_selector_used":False,"proof_inputs":pins}))
    plays=[];kinds=set();fixture_counts=Counter();fixture_digest=hashlib.sha256()
    with runtime.bounded_runtime():
        with pure_payloads(family,fixture_counts):
            for ordinal,(index,token) in enumerate(fixtures):
                _,pending=family.reply(d.decode(index));q,current=family.step(pending,32)
                assert current.kind=="pure" and current.remaining==0
                virtual=current.policy;steps=0;ordinary_steps=0;virtual_after_terminal=0
                while virtual["mode"]!="DRAW":
                    assert virtual["mode"]=="pure" and virtual["remaining"]==0
                    x,o=frozenset(virtual["x"]),frozenset(virtual["o"])
                    xp=sorted(d.BOARD-x-o,reverse=bool(ordinal%2))[0];xx=x|{xp}
                    assert not d.won(xx);before=b.encoded(virtual)
                    if current.kind=="pure":
                        old=current;q,current=family.step(old,xp);inspect(family,old,xp,q,current)
                        assert old.policy is virtual
                        following=current.policy;ordinary_steps+=1
                    else:
                        assert current.kind=="OWIN" and d.won(current.o)
                        q,following=family._public().pure_step(virtual,xp);virtual_after_terminal+=1
                    assert b.encoded(virtual)==before
                    if q is None:
                        assert following=={"mode":"DRAW","remaining":0,"x":sorted(xx),"o":sorted(o)}
                        assert xx|o==d.BOARD and len(xx)==63 and len(o)==62
                    else:
                        assert p.legal_reply(xx,o,q)
                        assert set(following)=={"mode","remaining","x","o","certificate"}
                        assert following["mode"]=="pure" and following["remaining"]==0
                        assert following["x"]==sorted(xx) and following["o"]==sorted(o|{q})
                        p.flat(following["certificate"])
                    fixture_digest.update(b.encoded([index,steps,xp,q,following["mode"]]))
                    virtual=following;steps+=1;assert steps<=55
                assert steps==55 and current.kind in ("OWIN","DRAW")
                assert ordinary_steps+virtual_after_terminal==55
                if current.kind=="OWIN":assert d.won(current.o)
                else:assert current.policy is virtual and current.x|current.o==d.BOARD and not d.won(current.o)
                kinds.add(current.kind);reject(lambda current=current:family.step(current,0))
                plays.append({"source_index":index,"token":token,"initial_pure_X_marks":8,
                    "virtual_steps":55,"virtual_result":"DRAW","ordinary_result":current.kind,
                    "ordinary_pure_steps":ordinary_steps,"virtual_steps_after_ordinary_terminal":virtual_after_terminal})
                runtime.collect_and_check()
            assert len(plays)==70
            fixture_opaque=fixture_counts["opaque_public_payloads"]
            # Each mutation is rejected before public primitive access.
            _,pending=family.reply(d.decode(d.INDICES[0]))
            _,pure=family.step(pending,32);assert pure.kind=="pure"
            hook=family._public;attempts=[]
            def forbidden():attempts.append(True);raise AssertionError("Public access after mutation")
            def rejects_before_public(state,move,mutate,restore):
                mutate();family._public=forbidden
                try:
                    attempts.clear();reject(lambda:family.step(state,move));assert attempts==[]
                finally:
                    del family._public;restore()
                family._check_state(state)
            original=pending.policy["certificate"][1][0]
            rejects_before_public(pending,32,
                lambda:pending.policy["certificate"][1].__setitem__(0,original^1),
                lambda:pending.policy["certificate"][1].__setitem__(0,original))
            original=pure.policy["certificate"][1][0];xp=min(d.BOARD-pure.x-pure.o)
            rejects_before_public(pure,xp,
                lambda:pure.policy["certificate"][1].__setitem__(0,original^1),
                lambda:pure.policy["certificate"][1].__setitem__(0,original))
            rejects_before_public(pending,32,lambda:object.__setattr__(pending,"remaining",0),
                lambda:object.__setattr__(pending,"remaining",1))
            old_policy=pending.policy
            rejects_before_public(pending,32,lambda:object.__setattr__(pending,"policy",b.read(b.encoded(old_policy))),
                lambda:object.__setattr__(pending,"policy",old_policy))
            old_x=pending.x
            rejects_before_public(pending,32,lambda:object.__setattr__(pending,"x",set(old_x)),
                lambda:object.__setattr__(pending,"x",old_x))
            assert family._public.__func__ is source.Family._public
            _,normal=family.step(pending,32);assert normal.kind=="pure"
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
                _,foreign=other.reply(d.decode(d.INDICES[0]));reject(lambda:family.step(foreign,32))
                other.close();reject(lambda:other.step(foreign,32))
            finally:other.close()
            inside=runtime.state()
            class Probe(Exception):pass
            try:
                with runtime.bounded_runtime():
                    with runtime.bounded_runtime():raise Probe()
            except Probe:pass
            assert runtime.state()==inside
            family._public()
        runtime.collect_and_check()
    assert runtime.state()==saved
    family.pin_check();b.recheck(pins);loaded=b.loaded_bound(pins)
    # The hook remains an explicit seam for a later parent with an authenticated union.
    public_calls=[];real_hook=family._public
    def parent_hook():
        public_calls.append(True);result=real_hook();assert result is api;return result
    family._public=parent_hook
    try:
        with runtime.bounded_runtime():
            _,pending=family.reply(d.decode(d.INDICES[0]))
            _,probe=family.step(pending,32);assert probe.kind=="pure" and public_calls
            runtime.collect_and_check()
    finally:del family._public
    assert runtime.state()==saved and family._public.__func__ is source.Family._public
    runtime_report={"format":"ALTERNATE30-COUNTER362-RUNTIME-COMPLETE-V1",
        "scope":d.scope(),"statistics":d.statistics(),"source_replies":362,
        "counter_callbacks":40182,"actual_OWIN_deviations":39820,"pure_handoffs":362,
        "outside_domain_rejections":246543,"opaque_public_payloads":counts["opaque_public_payloads"],
        "callback_sha256":callbacks.hexdigest(),"binding_sha256":binding.hexdigest(),
        "virtual_full_board_plays":plays,"fixture_step_sha256":fixture_digest.hexdigest(),
        "fixture_opaque_public_payloads":fixture_opaque,"ordinary_terminal_kinds":sorted(kinds),
        "max_reply_remaining":1,"all_source_states_issued":True,"all_child_payload_identities_preserved":True,
        "closed_and_foreign_states_rejected":True,"issued_state_mutations_rejected":True,
        "mutations_rejected_before_public_access":5,"premature_DRAW_rejected":True,
        "authenticated_parent_hook_checked":True,"runtime_restored_after_nested_exception":True,
        "loaded_repository_python":loaded,"proof_inputs":pins}
    b.exact(out/"runtime.json",b.encoded(runtime_report))
    family.close();family.close()
    reject(lambda:family.reply(d.decode(d.INDICES[0])));reject(lambda:family.step(probe,0))
    assert runtime.state()==saved
    proof_inputs=b.receipt_inputs(spec,out);assert len(proof_inputs)==39;b.recheck(proof_inputs)
    report={"format":"ALTERNATE30-COUNTER362-COMPLETE-V1","complete_source":True,
        "complete_declared_domain":True,"complete_ordinary_H7":True,
        "scope":d.scope(),"statistics":d.statistics(),"selected_supports":70,
        "runtime_source_replies":362,"runtime_counter_callbacks":40182,
        "runtime_actual_OWIN_deviations":39820,"runtime_pure_handoffs":362,
        "runtime_outside_domain_rejections":246543,"max_reply_remaining":1,
        "all_native_interfaces_fresh":True,"all_native_matchings_fresh":True,
        "all_pure_bindings_public_checked":True,"all_OWIN_deviations_actual":True,
        "all_runtime_counter_callbacks_replayed":True,"all_child_payload_identities_preserved":True,
        "ordinary_OWIN_stops":True,"full_board_DRAW_guard_checked":True,
        "runtime_restored_after_nested_exception":True,"issued_state_mutations_rejected":True,
        "candidate_validity_inherited":False,"saved_candidate_selector_used":False,
        "callback_sha256":callbacks.hexdigest(),"binding_sha256":binding.hexdigest(),
        "fixture_step_sha256":fixture_digest.hexdigest(),"virtual_full_board_plays":plays,
        "ordinary_terminal_kinds":sorted(kinds),"whole_H7_frame_complete":False,
        "whole_H6_router_complete":False,"ordinary_opening_complete":False,
        "concrete_Lean_instance":False,"proof_inputs":proof_inputs}
    b.exact(out/"verified.json",b.encoded(report))
    descriptor={"format":"ALTERNATE30-COUNTER362-DEFAULT-V1","root":str(out.relative_to(b.ROOT)),
        "authority":b.meta(b.HERE/"authority.json"),"verified":b.meta(out/"verified.json")}
    b.exact(b.HERE/"complete.json",b.encoded(descriptor))
    default_inputs=b.merge(proof_inputs,{
        str((out/"verified.json").relative_to(b.ROOT)):b.meta(out/"verified.json"),
        str((b.HERE/"complete.json").relative_to(b.ROOT)):b.meta(b.HERE/"complete.json")})
    assert len(default_inputs)==41
    completed=source.Family()
    try:
        assert completed.root==out and completed.completed_receipt()==report
        assert completed.proof_inputs()==default_inputs and completed.max_remaining()==1
        with runtime.bounded_runtime():
            index=d.INDICES[0];x=d.decode(index);q,state=completed.reply(x)
            assert q==34 and state.x==x and state.o==d.H8_BEFORE and state.kind=="counter"
            q,child=completed.step(state,32)
            assert child.kind=="pure" and child.remaining==0 and child.owner is completed._owner
            xp=min(d.BOARD-state.x-state.o-{32});q,terminal=completed.step(state,xp)
            assert q==32 and terminal.kind=="OWIN" and d.won(terminal.o)
            reject(lambda:completed.step(terminal,0))
            completed._public();runtime.collect_and_check()
        completed.pin_check();b.recheck(default_inputs)
    finally:completed.close()
    assert runtime.state()==saved
    b.exact(out/"default_contract.json",b.encoded({
        "format":"ALTERNATE30-COUNTER362-DEFAULT-CONTRACT-V1","scope":d.scope(),
        "real_no_argument_constructor_passed":True,"max_reply_remaining":1,
        "forced_pure_and_actual_OWIN_branches_checked":True,"proof_inputs":default_inputs}))
    b.exact(out/"performance.json",b.encoded({"seconds":time.monotonic()-started,"rss_kib":b.rss(),
        "fresh_no_argument_default_passed":True,"default_proof_inputs":41,"proof_inputs":39}))
    print(b.encoded({"phase":"complete ordinary counter362","selected_H7":362,
        "actual_X8_interfaces":40182,"actual_OWIN_deviations":39820,"pure_handoffs":362,
        "ordinary_terminal_kinds":sorted(kinds),"whole_H7_frame_complete":False,
        "whole_H6_router_complete":False}).decode(),end="",flush=True)

def main():
    parser=argparse.ArgumentParser()
    parser.add_argument("--authority-sha256",required=True);parser.add_argument("--output",type=Path,required=True)
    args=parser.parse_args();spec=b.authority(args.authority_sha256)
    def expired(*_):raise TimeoutError("Counter362 verification budget")
    old=signal.signal(signal.SIGALRM,expired);signal.setitimer(signal.ITIMER_REAL,1800)
    try:run(spec,args.output.resolve())
    finally:signal.setitimer(signal.ITIMER_REAL,0);signal.signal(signal.SIGALRM,old)

if __name__=="__main__":main()
