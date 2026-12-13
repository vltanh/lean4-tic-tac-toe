"""Cold selected-board certificates and the ordinary H7 continuation boundary."""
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
if __package__:
    from . import common as b
    from . import policy as p
    from . import source,ordinary,assemble
else:
    import common as b
    import policy as p
    import source,ordinary,assemble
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

@contextmanager
def observe(wrapper):
    child=wrapper._child;reply=child.reply;step=child.step;last={}
    assert "reply" not in child.__dict__ and "step" not in child.__dict__
    def do_reply(x):
        q,value=reply(x);last.clear();last.update(operation="reply",x=x,q=q,value=value)
        return q,value
    def do_step(state,xp):
        q,value=step(state,xp);last.clear();last.update(operation="step",state=state,xp=xp,q=q,value=value)
        return q,value
    child.reply=do_reply;child.step=do_step
    try:yield last
    finally:
        del child.reply;del child.step
        assert child.reply.__func__ is source.Family.reply
        assert child.step.__func__ is source.Family.step

def inspect(wrapper,x,o,q,result,last,previous=None,xp=None):
    assert result.owner is wrapper._owner and result in wrapper._issued
    assert last["q"]==q and result.child is last["value"]
    child=result.child
    assert child.owner is wrapper._child._owner and child in wrapper._child._issued
    assert child.x==result.x==x and child.remaining==result.remaining==0
    if previous is None:
        assert last["operation"]=="reply" and last["x"]==x and q is not None
    else:
        assert last["operation"]=="step" and last["state"] is previous.child and last["xp"]==xp
        assert x==previous.x|{xp} and not d.won(x)
    if q is None:
        assert isinstance(result,ordinary._Terminal) and result.result=="DRAW" and child.kind=="DRAW"
        assert child.o==result.o==o and x|o==d.BOARD and len(x)==63 and len(o)==62
        assert not d.won(o)
    else:
        assert p.legal_reply(x,o,q)
        assert child.o==result.o==o|{q} and child.kind=="pure"
        assert isinstance(result,ordinary._Terminal)==d.won(result.o)
        if isinstance(result,ordinary._Terminal):assert result.result=="OWIN"

def native(spec,out,rows,mask):
    assert (out/"source.txt").read_bytes()==assemble.normalized(rows)
    with tempfile.TemporaryDirectory(prefix="alternate30-direct-verify-") as temporary:
        exe=assemble.build_native(temporary)
        result=subprocess.run([str(exe),"--check",str(out/"source.txt"),str(out/"source.mask"),
            str(out/"source.coverage"),str(out/"flags.bin")],check=True,
            stdout=subprocess.PIPE,stderr=subprocess.PIPE,timeout=900)
    value=b.read(result.stdout)
    assert value["format"]=="ALTERNATE30-DIRECT-H7-NATIVE-V1"
    assert value["complete_matching_binding_gate"] is True and value["candidate_selection_only"] is False
    assert value["uncovered"]==0 and value["raw_positions"]==d.TOTAL
    assert value["selected_positions"]==value["direct_positions"]==value["fresh_actual_matchings"]==d.SELECTED
    assert value["excluded_positions"]==d.TOTAL-d.SELECTED and value["used_originals"]==len(rows)
    assert value["forced_initial_replies_checked"]==4
    assert value["all_selected_X7_nonwinning"] is True and value["saved_matching_truth_used"] is False
    python,flags=d.census(mask)
    assert value["raw_counts"]==python["raw_counts"] and value["selected_counts"]==python["selected_counts"]
    assert (out/"flags.bin").read_bytes()==flags
    b.exact(out/"native.json",b.encoded({"native":value,"independent_Python":python,
        "flags":b.meta(out/"flags.bin"),"selected_mask":spec["selected_mask_bytes"]}))
    return value,python

def run(spec,out):
    assert out.resolve()==out and out.parent==b.HERE/"runs" and out.is_dir()
    assert not (out/"verified.json").exists() and not (b.HERE/"complete.json").exists()
    for constructor in (lambda:source.Family(out),source.Family,lambda:ordinary.Family(out),ordinary.Family):
        reject(constructor)
    wrapper=ordinary.Family._for_verifier(out);family=wrapper._child
    assert family._receipt is None
    initial=b.merge(family._pins);b.recheck(initial)
    api=wrapper._public();assert api is family._public()
    runtime=api.runtime;saved=runtime.state();started=time.monotonic()
    native_report,geometry=native(spec,out,family._rows,family._mask)
    assert wrapper._child_public.__self__ is family and wrapper._child_public.__func__ is source.Family._public
    bridge_calls=[];base_hook=wrapper._public
    def observed_hook():
        bridge_calls.append(True);return base_hook()
    wrapper._public=observed_hook
    try:assert family._public() is api and bridge_calls==[True]
    finally:del wrapper._public
    assert wrapper._public.__func__ is ordinary.Family._public
    groups={}
    for index,token in enumerate(family._tokens):
        if token:groups.setdefault(token,[]).append(index)
    assert set(groups)==set(range(1,len(family._rows)+1))
    counts=Counter();binding=hashlib.sha256();forced=[];fixtures=[]
    with runtime.bounded_runtime():
        with pure_payloads(family,counts),observe(wrapper) as last:
            for token,indices in sorted(groups.items()):
                oo,axis,masks=family._rows[token-1]
                api.v.local_setup(frozenset(oo),axis,tuple(masks))
                for index in indices:
                    x=d.decode(index);q,state=wrapper.reply(x)
                    inspect(wrapper,x,d.BEFORE,q,state,last)
                    child=state.child
                    assert child.policy["certificate"]==[axis,masks]
                    assert child.x==x and child.o==frozenset(oo)
                    current=d.holes(x,d.BEFORE)
                    assert len(current)<=1 and (not current or current=={q})
                    if current:forced.append({"index":index,"hole":q})
                    api.v.check_cert(set(x),set(child.o),[axis,masks])
                    counts["source_replies"]+=1;counts["ordinary_replies"]+=1
                    counts["direct_certificates"]+=1
                    binding.update(b.encoded([index,q,token]))
                fixtures.append((indices[0],token))
                runtime.collect_and_check()
            for index,x in d.positions():
                if not d.selected(family._mask,index):
                    reject(lambda x=x:wrapper.reply(x))
                    counts["outside_domain_rejections"]+=1
            assert counts["source_replies"]==counts["ordinary_replies"]==counts["direct_certificates"]==d.SELECTED
            assert counts["opaque_public_payloads"]==d.SELECTED
            assert counts["outside_domain_rejections"]==d.TOTAL-d.SELECTED
            assert sorted(forced,key=lambda v:v["index"])==geometry["selected_forced"]
            family._public();wrapper._public()
        runtime.collect_and_check()
    assert runtime.state()==saved
    b.exact(out/"certificates.json",b.encoded({"format":"ALTERNATE30-DIRECT-H7-CERTIFICATES-COMPLETE-V1",
        "scope":b.scope(spec),"direct_actual_checks":counts["direct_certificates"],
        "direct_binding_sha256":binding.hexdigest(),"original_local_games":len(groups),
        "forced_initial_replies":sorted(forced,key=lambda v:v["index"]),
        "candidate_validity_inherited":False,"saved_candidate_selector_used":False}))
    plays=[];ordinary_kinds=set();fixture_counts=Counter();fixture_digest=hashlib.sha256()
    first_continuation=None
    with runtime.bounded_runtime():
        with pure_payloads(family,fixture_counts),observe(wrapper) as last:
            for ordinal,(index,token) in enumerate(fixtures):
                x=d.decode(index);q,current=wrapper.reply(x)
                inspect(wrapper,x,d.BEFORE,q,current,last)
                virtual=current.child;steps=0
                initial_terminal=isinstance(current,ordinary._Terminal)
                if not initial_terminal and first_continuation is None:first_continuation=index
                while virtual.kind!="DRAW":
                    assert virtual.kind=="pure"
                    xp=sorted(d.BOARD-virtual.x-virtual.o,reverse=bool(ordinal%2))[0]
                    old=virtual
                    if isinstance(current,ordinary._Terminal):
                        q,virtual=family.step(old,xp)
                    else:
                        previous=current;q,current=wrapper.step(previous,xp)
                        inspect(wrapper,old.x|{xp},old.o,q,current,last,previous,xp)
                        virtual=current.child
                    assert virtual.owner is family._owner and virtual.x==old.x|{xp}
                    if q is None:
                        assert virtual.kind=="DRAW" and virtual.o==old.o
                        assert virtual.x|virtual.o==d.BOARD and len(virtual.x)==63 and len(virtual.o)==62
                    else:
                        assert q in d.BOARD-virtual.x-old.o and virtual.o==old.o|{q}
                        assert virtual.kind=="pure" and virtual.remaining==0
                    fixture_digest.update(b.encoded([index,steps,xp,q,virtual.kind]))
                    steps+=1;assert steps<=56
                assert steps==56 and isinstance(current,ordinary._Terminal)
                if current.result=="DRAW":assert current.child is virtual and current.x|current.o==d.BOARD
                else:assert current.result=="OWIN" and d.won(current.o)
                ordinary_kinds.add(current.result)
                reject(lambda current=current:wrapper.step(current,0))
                reject(lambda virtual=virtual:family.step(virtual,0))
                plays.append({"source_index":index,"token":token,"initial_X_marks":7,
                    "virtual_steps":steps,"virtual_result":"DRAW","ordinary_result":current.result,
                    "ordinary_already_terminal_at_reply":initial_terminal})
                runtime.collect_and_check()
            assert len(plays)==len(groups) and first_continuation is not None
            q,current=wrapper.reply(d.decode(first_continuation))
            assert isinstance(current,ordinary._Continuation)
            xp=min(d.BOARD-current.x-current.o)
            real_step=family.step
            def premature(state,move):
                xx=state.x|{move}
                payload={"mode":"DRAW","remaining":0,"x":sorted(xx),"o":sorted(state.o)}
                return None,family._issue(source._State(family._owner,xx,state.o,0,"DRAW",payload))
            family.step=premature
            try:reject(lambda:wrapper.step(current,xp))
            finally:family.step=real_step
            for bad in (ordinary._Continuation(object(),current.child),
                        ordinary._Continuation(wrapper._owner,current.child),object()):
                reject(lambda bad=bad:wrapper.step(bad,xp))
            for bad in (source._State(object(),current.x,current.o,0,"pure",current.child.policy),
                        source._State(family._owner,current.x,current.o,0,"pure",current.child.policy)):
                reject(lambda bad=bad:family.step(bad,xp))
            for bad in (True,min(current.x),min(current.o)):
                reject(lambda bad=bad:wrapper.step(current,bad))
                reject(lambda bad=bad:family.step(current.child,bad))
            for bad in ([],sorted(d.BASE),[True,0,1,2,3,60,120]):
                reject(lambda bad=bad:wrapper.reply(bad))
            other=ordinary.Family._for_verifier(out)
            _,foreign=other.reply(d.decode(first_continuation))
            reject(lambda:wrapper.step(foreign,min(d.BOARD-foreign.x-foreign.o)))
            reject(lambda:family.step(foreign.child,min(d.BOARD-foreign.x-foreign.o)))
            other.close()
            reject(lambda:other.step(foreign,0))
            inside=runtime.state()
            class Probe(Exception):pass
            try:
                with runtime.bounded_runtime():
                    with runtime.bounded_runtime():raise Probe()
            except Probe:pass
            assert runtime.state()==inside
            family._public();wrapper._public()
        runtime.collect_and_check()
    assert runtime.state()==saved
    wrapper.pin_check();b.recheck(initial);loaded=b.loaded_bound(initial)
    runtime_report={"format":"ALTERNATE30-DIRECT-H7-RUNTIME-COMPLETE-V1","scope":b.scope(spec),
        "source_replies":counts["source_replies"],"direct_certificates":counts["direct_certificates"],
        "outside_domain_rejections":counts["outside_domain_rejections"],
        "source_opaque_public_payloads":counts["opaque_public_payloads"],"max_reply_remaining":0,
        "all_source_states_issued":True,"closed_and_foreign_states_rejected":True,
        "runtime_restored_after_nested_exception":True,"loaded_repository_python":loaded,"proof_inputs":initial}
    b.exact(out/"runtime.json",b.encoded(runtime_report))
    ordinary_report={"format":"ALTERNATE30-DIRECT-H7-ORDINARY-COMPLETE-V1","scope":b.scope(spec),
        "domain_replies":counts["ordinary_replies"],"outside_domain_rejections":counts["outside_domain_rejections"],
        "all_selected_X7_nonwinning":True,"all_initial_forced_holes_blocked":True,
        "all_child_payload_identities_preserved":True,"actual_ordinary_timing_checked":True,
        "closed_and_foreign_states_rejected":True,"premature_DRAW_rejected":True,
        "virtual_full_board_plays":plays,"fixture_step_sha256":fixture_digest.hexdigest(),
        "ordinary_terminal_kinds":sorted(ordinary_kinds),"ordinary_OWIN_checked_only_when_observed":True,
        "runtime_restored_after_nested_exception":True,"authenticated_parent_bridge_checked":True,"proof_inputs":initial}
    b.exact(out/"ordinary.json",b.encoded(ordinary_report))
    wrapper.close();wrapper.close()
    reject(lambda:wrapper.reply(d.decode(first_continuation)))
    reject(lambda:wrapper.step(current,xp));reject(lambda:family.step(current.child,xp))
    assert runtime.state()==saved
    proof_inputs=b.receipt_inputs(spec,out);b.recheck(proof_inputs)
    report={"format":"ALTERNATE30-DIRECT-H7-COMPLETE-V1","complete_source":True,"complete_ordinary_H7":True,
        "scope":b.scope(spec),"raw_positions":d.TOTAL,"selected_positions":d.SELECTED,
        "direct_positions":d.SELECTED,"excluded_positions":d.TOTAL-d.SELECTED,
        "original_supports":len(groups),"forced_initial_replies_checked":4,
        "runtime_source_replies":counts["source_replies"],"runtime_ordinary_replies":counts["ordinary_replies"],
        "runtime_outside_domain_rejections":counts["outside_domain_rejections"],"max_reply_remaining":0,
        "all_selected_matchings_fresh":True,"all_direct_certificates_public_checked":True,
        "all_selected_X7_nonwinning":True,"all_initial_forced_holes_blocked":True,
        "all_child_payload_identities_preserved":True,"all_ordinary_terminal_guards_checked":True,
        "closed_and_foreign_states_rejected":True,"runtime_restored_after_nested_exception":True,
        "candidate_validity_inherited":False,"saved_candidate_selector_used":False,
        "ordinary_terminal_kinds":sorted(ordinary_kinds),"virtual_full_board_plays":plays,
        "whole_H7_frame_complete":False,"whole_H6_router_complete":False,
        "ordinary_opening_complete":False,"concrete_Lean_instance":False,"proof_inputs":proof_inputs}
    b.exact(out/"verified.json",b.encoded(report))
    descriptor={"format":"ALTERNATE30-DIRECT-H7-DEFAULT-V1","root":str(out.relative_to(b.ROOT)),
        "authority":b.meta(b.HERE/"authority.json"),"verified":b.meta(out/"verified.json")}
    b.exact(b.HERE/"complete.json",b.encoded(descriptor))
    default_inputs=b.merge(proof_inputs,{
        str((out/"verified.json").relative_to(b.ROOT)):b.meta(out/"verified.json"),
        str((b.HERE/"complete.json").relative_to(b.ROOT)):b.meta(b.HERE/"complete.json")})
    direct_default=source.Family();ordinary_default=ordinary.Family()
    try:
        for completed in (direct_default,ordinary_default):
            assert completed.completed_receipt()==report and completed.proof_inputs()==default_inputs
            completed.pin_check()
        with runtime.bounded_runtime():
            x=d.decode(first_continuation);q,child=direct_default.reply(x)
            assert child.owner is direct_default._owner and p.legal_reply(x,d.BEFORE,q)
            q,actual=ordinary_default.reply(x)
            assert actual.child.owner is ordinary_default._child._owner
            assert actual.x==x and actual.o==d.BEFORE|{q}
            if isinstance(actual,ordinary._Terminal):assert actual.result=="OWIN" and d.won(actual.o)
            else:assert isinstance(actual,ordinary._Continuation) and not d.won(actual.o)
            direct_default._public();ordinary_default._public();runtime.collect_and_check()
        assert runtime.state()==saved;b.recheck(default_inputs)
    finally:direct_default.close();ordinary_default.close()
    assert runtime.state()==saved
    b.exact(out/"performance.json",b.encoded({"seconds":time.monotonic()-started,
        "rss_kib":b.rss(),"fresh_no_argument_source_and_ordinary_defaults_passed":True,
        "default_proof_inputs":len(default_inputs),"proof_inputs":len(proof_inputs)}))
    print(b.encoded({"phase":"complete literal direct H7 source","selected_H7":d.SELECTED,
        "outside_domain":d.TOTAL-d.SELECTED,"forced_replies":4,"ordinary_terminal_kinds":sorted(ordinary_kinds),
        "whole_H7_frame_complete":False,"whole_H6_router_complete":False}).decode(),end="",flush=True)

def main():
    parser=argparse.ArgumentParser()
    parser.add_argument("--authority-sha256",required=True);parser.add_argument("--output",type=Path,required=True)
    args=parser.parse_args();spec=b.authority(args.authority_sha256)
    def expired(*_):raise TimeoutError("Literal direct H7 verification budget")
    old=signal.signal(signal.SIGALRM,expired);signal.setitimer(signal.ITIMER_REAL,5400)
    try:run(spec,args.output.resolve())
    finally:signal.setitimer(signal.ITIMER_REAL,0);signal.signal(signal.SIGALRM,old)

if __name__=="__main__":main()
