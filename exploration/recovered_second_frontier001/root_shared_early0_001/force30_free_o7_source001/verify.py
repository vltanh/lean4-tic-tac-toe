"""Fresh H7 certificates, finite books and every ordinary H6 interface."""
if not __debug__:raise RuntimeError("Assertions required")
import argparse
from collections import Counter
from contextlib import contextmanager
import gc
import hashlib
from pathlib import Path
import signal
import subprocess
import tempfile
import time
if __package__:
    from . import common as b
    from . import policy as p
    from . import source
    from . import h6
    from . import assemble
else:
    import common as b
    import policy as p
    import source
    import h6
    import assemble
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
def observe(family):
    child=family._child;reply=child.reply;step=child.step;last={}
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

def inspect(previous,xp,q,result,last):
    xx=previous.x|{xp}
    assert last["q"]==q and result.child is last["value"] and result.child.x==xx
    if isinstance(previous,h6._Wait):
        assert last["operation"]=="reply" and last["x"]==xx
    else:
        assert last["operation"]=="step" and last["state"] is previous.child and last["xp"]==xp
    if q is None:
        assert isinstance(result,h6._Terminal) and result.result=="DRAW" and result.child.kind=="DRAW"
        assert result.x==xx and result.o==previous.o and xx|previous.o==d.BOARD
        assert len(xx)==63 and len(previous.o)==62 and not d.won(previous.o)
    else:
        assert q in d.BOARD-xx-previous.o and result.x==xx and result.o==previous.o|{q}
        assert result.child.o==result.o
        assert isinstance(result,h6._Terminal)==d.won(result.o)
        if isinstance(result,h6._Terminal):assert result.result=="OWIN"
    if previous.remaining:assert result.remaining<previous.remaining
    else:assert result.remaining==0

def native(out,number_of_rows,finite):
    with tempfile.TemporaryDirectory(prefix="free30-verify-") as temporary:
        exe=assemble.build_native(temporary)
        result=subprocess.run([str(exe),str(out/"source.txt"),str(out/"source.coverage"),
            str(out/"flags.bin"),str(out/"multiplicity.bin")],check=True,
            stdout=subprocess.PIPE,stderr=subprocess.PIPE,timeout=600)
    value=b.read(result.stdout)
    assert value["format"]=="FORCE30-FREE-O7-NATIVE-V1"
    assert value["complete_matching_binding_gate"] is True and value["candidate_selection_only"] is False
    assert value["geometry_only"] is False and value["uncovered"]==0
    assert value["raw_positions"]==value["nonwinning_positions"]==value["quiet_positions"]==d.TOTAL
    assert value["current_fours"]==value["quiet_forks"]==value["excluded_X_wins"]==0
    assert value["direct_positions"]==value["fresh_actual_matchings"]==d.TOTAL-finite
    assert value["finite_positions"]==finite and value["used_originals"]==number_of_rows
    assert value["H6_starts"]==d.H6_ROOTS and value["H6_X7_interfaces"]==d.INTERFACES
    assert value["H7_predecessor_multiplicity"]==2 and value["actual_X7_nonwinning"] is True
    assert value["saved_matching_truth_used"] is False
    assert (out/"flags.bin").read_bytes()==bytes(d.TOTAL)
    assert (out/"multiplicity.bin").read_bytes()==bytes([2])*d.TOTAL
    python=d.census()
    assert python["counts"]==[d.TOTAL,0,0,0] and python["max_live_X7"]==3
    b.exact(out/"native.json",b.encoded({"native":value,"independent_Python":python,
        "flags":b.meta(out/"flags.bin"),"multiplicity":b.meta(out/"multiplicity.bin")}))
    return value

def first_parent(index):
    x=d.decode(index);a,z=sorted(x-d.BASE);parent=d.BASE|{a}
    assert d.admits_h6(parent)
    return parent,z

def run(spec,out):
    assert out.resolve()==out and out.is_relative_to(b.HERE/"runs") and out.is_dir()
    assert not (out/"verified.json").exists() and not (b.HERE/"complete.json").exists()
    for constructor in (lambda:source.Family(out),source.Family,lambda:h6.Family(out),h6.Family):
        reject(constructor)
    family=source.Family._for_verifier(out)
    assert family._receipt is None
    initial=b.merge(family._pins);b.recheck(initial)
    api=family._public();runtime=api.runtime;saved=runtime.state();started=time.monotonic()
    native_report=native(out,len(family._rows),len(family._entries))
    counts=Counter();statistics=p.empty_stats();binding=hashlib.sha256();terminal_digest=hashlib.sha256()
    groups={}
    for index,token in enumerate(family._tokens):
        if token:groups.setdefault(token,[]).append(index)
    assert set(groups)==set(range(1,len(family._rows)+1))
    fixtures=[(indices[0],()) for _,indices in sorted(groups.items())]
    finite_pure_paths={}
    with runtime.bounded_runtime():
        with pure_payloads(family,counts):
            for token,indices in sorted(groups.items()):
                oo,axis,masks=family._rows[token-1]
                api.v.local_setup(frozenset(oo),axis,tuple(masks))
                for index in indices:
                    x=d.decode(index);q,state=family.reply(x)
                    assert state.kind=="pure" and state.remaining==0 and state.owner is family._owner
                    assert state in family._issued and state.x==x and state.o==d.BEFORE|{q}==frozenset(oo)
                    assert state.policy["certificate"]==[axis,masks]
                    assert p.legal_reply(x,d.BEFORE,q)
                    api.v.check_cert(set(x),set(state.o),[axis,masks])
                    counts["source_replies"]+=1;counts["direct_certificates"]+=1
                    binding.update(b.encoded([index,q,token]))
                runtime.collect_and_check()
            for index,item in sorted(family._entries.items()):
                x=d.decode(index);q,state=family.reply(x)
                assert q==item["reply"] and state.kind=="finite" and state.remaining==item["remaining"]
                assert state.x==x and state.o==d.BEFORE|{q} and state.owner is family._owner
                counts["source_replies"]+=1;binding.update(b.encoded([index,q,0]))
                def check_leaf(xx,oo,cert,path):
                    api.v.check_cert(set(xx),set(oo),cert)
                    terminal_digest.update(b.encoded([index,list(path),sorted(xx),sorted(oo),cert]))
                    counts["public_finite_terminals"]+=1
                    if cert=="OWIN":counts["public_OWIN_terminals"]+=1
                    else:
                        counts["public_pure_terminals"]+=1
                        if index not in finite_pure_paths:finite_pure_paths[index]=path
                actual,signature=p.root_stats(index,{"reply":q,"node":state.policy},check_leaf)
                assert actual==item["statistics"] and signature==item["terminal_sha256"]
                p.add_stats(statistics,actual)
                before=b.encoded(state.policy)
                def walk(current):
                    assert current.kind=="finite"
                    for xp in sorted(d.BOARD-current.x-current.o):
                        expected_q,expected=current.policy["book"][str(xp)]
                        answer,child=family.step(current,xp)
                        assert answer==expected_q and child.owner is family._owner and child in family._issued
                        assert child.x==current.x|{xp} and child.o==current.o|{answer}
                        assert child.remaining<current.remaining
                        counts["finite_callbacks"]+=1
                        if isinstance(expected,dict):
                            assert child.kind=="finite" and child.policy is expected
                            walk(child)
                        else:
                            counts["finite_terminals"]+=1
                            if expected=="OWIN":
                                assert child.kind=="OWIN" and child.policy is expected and d.won(child.o)
                                reject(lambda child=child:family.step(child,0))
                            else:
                                assert child.kind=="pure" and child.policy["certificate"]==expected
                walk(state);assert b.encoded(state.policy)==before
                runtime.collect_and_check()
            assert counts["source_replies"]==d.TOTAL
            assert counts["direct_certificates"]==native_report["direct_positions"]
            assert statistics==family._index["statistics"]
            assert counts["finite_callbacks"]==statistics["callbacks"]
            assert counts["finite_terminals"]==counts["public_finite_terminals"]==statistics["terminals"]
            assert counts["public_OWIN_terminals"]==statistics["OWIN_terminals"]
            assert counts["public_pure_terminals"]==statistics["pure_terminals"]
        runtime.collect_and_check()
    assert runtime.state()==saved
    for index,path in sorted(finite_pure_paths.items()):fixtures.append((index,path))
    b.exact(out/"certificates.json",b.encoded({"format":"FORCE30-FREE-O7-CERTIFICATES-COMPLETE-V1",
        "frame":d.frame(),"direct_actual_checks":counts["direct_certificates"],
        "finite_statistics":statistics,"finite_actual_leaf_checks":counts["public_finite_terminals"],
        "direct_binding_sha256":binding.hexdigest(),"terminal_sha256":terminal_digest.hexdigest(),
        "original_local_games":len(family._rows),"candidate_validity_inherited":False}))
    wrapper=h6.Family._for_verifier(out)
    assert wrapper._child._receipt is None and b.merge(wrapper._child._pins)==initial
    hcounts=Counter();multiplicity=[0]*d.TOTAL;handoff_digest=hashlib.sha256()
    ordinary_kinds=set();plays=[];reachable_pure=None
    with runtime.bounded_runtime():
        with pure_payloads(wrapper._child,hcounts),observe(wrapper) as last:
            for value,x in d.h6_positions():
                q,wait=wrapper.start(x)
                assert q==30 and wait.owner is wrapper._owner and wait in wrapper._issued
                assert wait.x==x and wait.o==d.BEFORE
                assert wait.remaining==family.max_remaining()+1
                hcounts["domain_starts"]+=1
                for xp in sorted(d.BOARD-x-d.BEFORE):
                    answer,result=wrapper.step(wait,xp);inspect(wait,xp,answer,result,last)
                    assert result.owner is wrapper._owner and result in wrapper._issued
                    index=d.index_of(x|{xp});multiplicity[index]+=1
                    hcounts["domain_X7_interfaces"]+=1
                    child=result.child;assert child.owner is wrapper._child._owner
                    token=family._tokens[index]
                    if token:
                        assert child.kind=="pure" and child.remaining==0
                        assert child.policy["certificate"]==family._rows[token-1][1:]
                    else:
                        assert child.kind=="finite" and child.remaining==family._entries[index]["remaining"]
                    handoff_digest.update(b.encoded([value,index,xp,answer,child.kind,child.remaining]))
                runtime.collect_and_check()
            assert hcounts["domain_starts"]==114 and hcounts["domain_X7_interfaces"]==12882
            assert multiplicity==[2]*d.TOTAL
            def ordinary_start(index,path=()):
                parent,xp=first_parent(index);_,wait=wrapper.start(parent)
                q,current=wrapper.step(wait,xp);inspect(wait,xp,q,current,last)
                for move in path:
                    assert isinstance(current,h6._Continuation) and current.child.kind=="finite"
                    old=current;q,current=wrapper.step(old,move);inspect(old,move,q,current,last)
                return current
            for index,item in sorted(family._entries.items()):
                root_state=ordinary_start(index)
                assert isinstance(root_state,h6._Continuation) and root_state.child.kind=="finite"
                before=b.encoded(root_state.child.policy)
                def walk_ordinary(current,path=()):
                    nonlocal reachable_pure
                    assert isinstance(current,h6._Continuation) and current.child.kind=="finite"
                    for xp in sorted(d.BOARD-current.x-current.o):
                        expected_q,expected=current.child.policy["book"][str(xp)]
                        q,result=wrapper.step(current,xp);inspect(current,xp,q,result,last)
                        assert q==expected_q and result.owner is wrapper._owner and result in wrapper._issued
                        hcounts["finite_callbacks"]+=1
                        if isinstance(expected,dict):
                            assert isinstance(result,h6._Continuation) and result.child.policy is expected
                            walk_ordinary(result,path+(xp,))
                        else:
                            hcounts["finite_terminals"]+=1
                            if isinstance(result,h6._Terminal):
                                assert result.result=="OWIN" and d.won(result.o)
                                ordinary_kinds.add("OWIN")
                                reject(lambda result=result:wrapper.step(result,0))
                            else:
                                assert result.child.kind=="pure"
                                if reachable_pure is None:reachable_pure=(index,path+(xp,))
                            if expected=="OWIN":
                                assert isinstance(result,h6._Terminal) and result.child.kind=="OWIN"
                                assert result.child.policy is expected
                                hcounts["actual_OWIN_leaves"]+=1
                            else:
                                assert result.child.kind=="pure" and result.child.policy["certificate"]==expected
                walk_ordinary(root_state)
                assert b.encoded(root_state.child.policy)==before
                runtime.collect_and_check()
            assert hcounts["finite_callbacks"]==statistics["callbacks"]
            assert hcounts["finite_terminals"]==statistics["terminals"]
            assert hcounts["actual_OWIN_leaves"]==statistics["OWIN_terminals"]
            for ordinal,(index,path) in enumerate(fixtures):
                ordinary=ordinary_start(index,path)
                virtual=ordinary.child
                assert virtual.kind=="pure"
                if isinstance(ordinary,h6._Continuation) and reachable_pure is None:reachable_pure=(index,path)
                start_size=len(virtual.x);steps=0
                initial_ordinary_terminal=isinstance(ordinary,h6._Terminal)
                while virtual.kind!="DRAW":
                    assert virtual.kind=="pure"
                    xp=sorted(d.BOARD-virtual.x-virtual.o,reverse=bool(ordinal%2))[0]
                    old=virtual
                    if isinstance(ordinary,h6._Terminal):
                        q,virtual=wrapper._child.step(old,xp)
                    else:
                        previous=ordinary
                        q,ordinary=wrapper.step(previous,xp);inspect(previous,xp,q,ordinary,last)
                        virtual=last["value"]
                    assert virtual.owner is wrapper._child._owner and virtual.x==old.x|{xp}
                    if q is None:
                        assert virtual.kind=="DRAW" and virtual.o==old.o
                        assert virtual.x|virtual.o==d.BOARD and len(virtual.x)==63 and len(virtual.o)==62
                    else:
                        assert q in d.BOARD-virtual.x-old.o and virtual.o==old.o|{q}
                        assert virtual.kind=="pure" and virtual.remaining==0
                    steps+=1;assert steps<=63-start_size
                assert steps==63-start_size and isinstance(ordinary,h6._Terminal)
                if ordinary.result=="DRAW":
                    assert ordinary.child is virtual and ordinary.x|ordinary.o==d.BOARD
                else:assert ordinary.result=="OWIN" and d.won(ordinary.o)
                ordinary_kinds.add(ordinary.result)
                reject(lambda ordinary=ordinary:wrapper.step(ordinary,0))
                plays.append({"source_index":index,"finite_path":list(path),"initial_X_marks":start_size,
                    "virtual_steps":steps,"virtual_result":"DRAW","ordinary_result":ordinary.result,
                    "ordinary_already_terminal_at_pure_leaf":initial_ordinary_terminal})
                runtime.collect_and_check()
            assert len(plays)==len(groups)+len(finite_pure_paths)
            premature_draw_checked=False
            if reachable_pure is not None:
                index,path=reachable_pure;current=ordinary_start(index,path)
                assert isinstance(current,h6._Continuation) and current.remaining==0
                xp=min(d.BOARD-current.x-current.o)
                child=wrapper._child;real_step=child.step
                def premature(state,move):
                    xx=state.x|{move}
                    payload={"mode":"DRAW","remaining":0,"x":sorted(xx),"o":sorted(state.o)}
                    return None,child._issue(source._State(child._owner,xx,state.o,0,"DRAW",payload))
                child.step=premature
                try:reject(lambda:wrapper.step(current,xp))
                finally:child.step=real_step
                premature_draw_checked=True
            assert premature_draw_checked==(reachable_pure is not None)
            index=next(iter(groups.values()))[0] if groups else min(family._entries)
            parent,xp=first_parent(index);_,wait=wrapper.start(parent)
            for bad in (h6._Wait(object(),wait.x,wait.o,wait.remaining),
                        h6._Wait(wrapper._owner,wait.x,wait.o,wait.remaining),object()):
                reject(lambda bad=bad:wrapper.step(bad,xp))
            for bad in (True,min(wait.x),min(wait.o)):
                reject(lambda bad=bad:wrapper.step(wait,bad))
            for bad in ([],sorted(d.BASE),[True,0,1,60,90,120]):
                reject(lambda bad=bad:wrapper.start(bad))
            _,state=family.reply(d.decode(index))
            for bad in (source._State(object(),state.x,state.o,state.remaining,state.kind,state.policy),
                        source._State(family._owner,state.x,state.o,state.remaining,state.kind,state.policy)):
                reject(lambda bad=bad:family.step(bad,min(d.BOARD-state.x-state.o)))
            for bad in (True,min(state.x),min(state.o)):
                reject(lambda bad=bad:family.step(state,bad))
            for bad in ([],sorted(d.BASE),[True,0,1,2,60,90,120]):
                reject(lambda bad=bad:family.reply(bad))
            other=source.Family._for_verifier(out)
            _,foreign=other.reply(d.decode(index))
            reject(lambda:family.step(foreign,min(d.BOARD-foreign.x-foreign.o)))
            other.close()
            reject(lambda:other.step(foreign,min(d.BOARD-foreign.x-foreign.o)))
            inside=runtime.state()
            class Probe(Exception):pass
            try:
                with runtime.bounded_runtime():
                    with runtime.bounded_runtime():raise Probe()
            except Probe:pass
            assert runtime.state()==inside
            wrapper._child._public();family._public()
        runtime.collect_and_check()
    assert runtime.state()==saved
    family.pin_check();wrapper.pin_check();b.recheck(initial);loaded=b.loaded_bound(initial)
    source_remaining=family.max_remaining()
    family.close();wrapper.close();family.close();wrapper.close()
    reject(lambda:family.reply(d.decode(index)));reject(lambda:family.step(state,0))
    reject(lambda:wrapper.start(parent));reject(lambda:wrapper.step(wait,xp))
    assert runtime.state()==saved

    runtime_report={"format":"FORCE30-FREE-O7-RUNTIME-COMPLETE-V1","frame":d.frame(),
        "source_replies":counts["source_replies"],"direct_certificates":counts["direct_certificates"],
        "finite_callbacks":counts["finite_callbacks"],"finite_terminals":counts["finite_terminals"],
        "public_finite_leaf_checks":counts["public_finite_terminals"],
        "public_pure_leaf_checks":counts["public_pure_terminals"],
        "public_OWIN_leaf_checks":counts["public_OWIN_terminals"],
        "source_opaque_public_payloads":counts["opaque_public_payloads"],
        "max_reply_remaining":source_remaining,"finite_statistics":statistics,
        "all_finite_callback_payloads_preserved":True,"all_source_states_issued":True,
        "parent_policies_unmodified":True,"closed_and_foreign_states_rejected":True,
        "runtime_restored_after_nested_exception":True,
        "loaded_repository_python":loaded,"proof_inputs":initial}
    b.exact(out/"runtime.json",b.encoded(runtime_report))
    h6_report={"format":"FORCE30-FREE-O7-H6-COMPLETE-V1","frame":d.controller_frame(),
        "domain_starts":hcounts["domain_starts"],"domain_X7_interfaces":hcounts["domain_X7_interfaces"],
        "H7_predecessor_multiplicity":2,"finite_callbacks":hcounts["finite_callbacks"],
        "finite_terminals":hcounts["finite_terminals"],"actual_OWIN_leaves":hcounts["actual_OWIN_leaves"],
        "child_opaque_public_payloads":hcounts["opaque_public_payloads"],
        "max_start_remaining":source_remaining+1,"handoff_sha256":handoff_digest.hexdigest(),
        "all_actual_X7_nonwinning":True,"all_child_payload_identities_preserved":True,
        "actual_ordinary_timing_checked":True,"closed_and_foreign_states_rejected":True,
        "premature_DRAW_rejected":premature_draw_checked,
        "ordinary_pure_continuation_reachable":reachable_pure is not None,
        "virtual_full_board_plays":plays,"ordinary_terminal_kinds":sorted(ordinary_kinds),
        "ordinary_OWIN_checked_only_when_observed":True,
        "runtime_restored_after_nested_exception":True,"child_replayed_in_same_gate":True,
        "proof_inputs":initial}
    b.exact(out/"h6.json",b.encoded(h6_report))
    proof_inputs=b.receipt_inputs(spec,out)
    assert proof_inputs==b.merge(initial,{str((out/name).relative_to(b.ROOT)):b.meta(out/name) for name in b.RESULTS})
    b.recheck(proof_inputs)
    report={"format":"FORCE30-FREE-O7-COMPLETE-V1","complete_source":True,
        "complete_local_H6_controller":True,"frame":d.frame(),"controller_frame":d.controller_frame(),
        "raw_positions":d.TOTAL,"nonwinning_positions":d.TOTAL,
        "direct_positions":native_report["direct_positions"],"finite_positions":native_report["finite_positions"],
        "original_supports":len(groups),"finite_statistics":statistics,
        "runtime_source_replies":counts["source_replies"],
        "runtime_finite_callbacks":counts["finite_callbacks"],"runtime_finite_terminals":counts["finite_terminals"],
        "runtime_H6_starts":hcounts["domain_starts"],"runtime_H6_X7_interfaces":hcounts["domain_X7_interfaces"],
        "compiled_H6_X7_interfaces":native_report["H6_X7_interfaces"],"H7_predecessor_multiplicity":2,
        "max_reply_remaining":source_remaining,"max_start_remaining":source_remaining+1,
        "all_selected_matchings_fresh":True,"all_direct_certificates_public_checked":True,
        "all_finite_leaves_public_checked":True,"all_actual_X7_nonwinning":True,
        "all_child_payload_identities_preserved":True,"all_ordinary_terminal_guards_checked":True,
        "closed_and_foreign_states_rejected":True,"runtime_restored_after_nested_exception":True,
        "child_replayed_in_same_gate":True,"candidate_validity_inherited":False,
        "ordinary_terminal_kinds":sorted(ordinary_kinds),"virtual_full_board_plays":plays,
        "whole_H6_router_complete":False,"ordinary_opening_complete":False,"concrete_Lean_instance":False,
        "proof_inputs":proof_inputs}
    b.exact(out/"verified.json",b.encoded(report))
    descriptor={"format":"FORCE30-FREE-O7-DEFAULT-V1","root":str(out.relative_to(b.ROOT)),
        "authority":b.meta(b.HERE/"authority.json"),"verified":b.meta(out/"verified.json")}
    b.exact(b.HERE/"complete.json",b.encoded(descriptor))
    default_inputs=b.merge(proof_inputs,{
        str((out/"verified.json").relative_to(b.ROOT)):b.meta(out/"verified.json"),
        str((b.HERE/"complete.json").relative_to(b.ROOT)):b.meta(b.HERE/"complete.json")})
    child_default=source.Family();ordinary_default=h6.Family()
    try:
        for completed in (child_default,ordinary_default):
            assert completed.completed_receipt()==report and completed.proof_inputs()==default_inputs
            completed.pin_check()
        with runtime.bounded_runtime():
            q,child=child_default.reply(d.decode(index))
            assert child.owner is child_default._owner and p.legal_reply(child.x,d.BEFORE,q)
            q,waiting=ordinary_default.start(parent);assert q==30 and waiting.remaining==source_remaining+1
            q,ordinary=ordinary_default.step(waiting,xp)
            assert ordinary.child.owner is ordinary_default._child._owner
            assert ordinary.child.x==parent|{xp} and ordinary.child.o==d.BEFORE|{q}
            if isinstance(ordinary,h6._Terminal):assert ordinary.result=="OWIN" and d.won(ordinary.o)
            else:assert isinstance(ordinary,h6._Continuation) and not d.won(ordinary.o)
            child_default._public();ordinary_default._child._public();runtime.collect_and_check()
        assert runtime.state()==saved
        b.recheck(default_inputs)
    finally:child_default.close();ordinary_default.close()
    assert runtime.state()==saved
    b.exact(out/"performance.json",b.encoded({"seconds":time.monotonic()-started,
        "rss_kib":b.rss(),"fresh_no_argument_source_and_H6_defaults_passed":True,
        "default_proof_inputs":len(default_inputs),"proof_inputs":len(proof_inputs)}))
    print(b.encoded({"phase":"complete free-O7 force30 joint source","H7":d.TOTAL,
        "direct":native_report["direct_positions"],"finite":native_report["finite_positions"],
        "H6":d.H6_ROOTS,"interfaces":d.INTERFACES,"ordinary_terminal_kinds":sorted(ordinary_kinds),
        "whole_H6_router_complete":False}).decode(),end="",flush=True)

def main():
    parser=argparse.ArgumentParser()
    parser.add_argument("--authority-sha256",required=True);parser.add_argument("--output",type=Path,required=True)
    args=parser.parse_args();spec=b.authority(args.authority_sha256)
    def expired(*_):raise TimeoutError("Free-O7 force30 verification budget")
    old=signal.signal(signal.SIGALRM,expired);signal.setitimer(signal.ITIMER_REAL,3600)
    try:run(spec,args.output.resolve())
    finally:signal.setitimer(signal.ITIMER_REAL,0);signal.signal(signal.SIGALRM,old)

if __name__=="__main__":main()
