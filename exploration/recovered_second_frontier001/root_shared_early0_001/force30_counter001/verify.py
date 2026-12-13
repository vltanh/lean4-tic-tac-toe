"""Fresh public policy checks and exhaustive ordinary force30 interfaces."""
if not __debug__:raise RuntimeError("Assertions required")
from contextlib import contextmanager
from collections import Counter
import argparse
import hashlib
from pathlib import Path
import signal
import subprocess
import tempfile
import time
if __package__:
    from . import common as b
    from . import source
else:
    import common as b
    import source
d=b.d

def reject(action):
    try:action()
    except (AssertionError,FileNotFoundError):return
    raise AssertionError("Invalid controller call accepted")

@contextmanager
def observe(family):
    last={};saved=[]
    for label,provider in (("endpoint",family._pure),("collision",family._collision)):
        assert "policy" not in provider.__dict__ and "step" not in provider.__dict__
        old_policy,old_step=provider.policy,provider.step
        def policy(x,o,cert,_old=old_policy,_label=label):
            value=_old(x,o,cert)
            last.clear();last.update(operation="policy",provider=_label,x=d.cells(x),o=d.cells(o),value=value)
            return value
        def step(value,xp,_old=old_step,_label=label):
            q,result=_old(value,xp)
            last.clear();last.update(operation="step",provider=_label,argument=value,xp=xp,q=q,value=result)
            return q,result
        provider.policy=policy;provider.step=step;saved.append((provider,old_policy,old_step))
    try:yield last
    finally:
        for provider,old_policy,old_step in saved:
            del provider.policy;del provider.step
            assert provider.policy.__func__ is old_policy.__func__
            assert provider.step.__func__ is old_step.__func__

def native():
    with tempfile.TemporaryDirectory(prefix="force30-counter-native-") as temporary:
        exe=Path(temporary)/"geometry"
        subprocess.run(["g++","-O3","-std=c++20",str(b.HERE/"geometry_check.cpp"),"-o",str(exe)],
            check=True,timeout=120)
        result=subprocess.run([str(exe)],check=True,stdout=subprocess.PIPE,stderr=subprocess.PIPE,timeout=600)
    value=b.read(result.stdout)
    assert value["format"]=="FORCE30-H6-NATIVE-GEOMETRY-V1" and value["geometry_only"] is True
    assert {key:value[key] for key in d.COUNTS}==d.COUNTS
    assert value["root_bounds"]==d.census()["root_bounds"]
    assert {frozenset(line) for line in value["lines"]}==set(d.LINES)
    assert len(value["lines"])==109 and value["distinct_delayed_X8"]==6216
    assert value["all_actual_X7_X8_nonwinning"] is True and value["all_actual_O8_wins_checked"] is True
    assert value["complete_controller"] is False
    return value

def run(spec,out):
    assert out.resolve()==out and out.is_relative_to(b.HERE/"runs") and (out/"source.json").is_file()
    assert not (out/"verified.json").exists() and not (b.HERE/"complete.json").exists()
    reject(source.Family);reject(lambda:source.Family(out))
    family=source.Family._for_verifier(out)
    assert family._receipt is None and family._collision.kind=="pure"
    reject(family.completed_receipt);reject(family.proof_inputs)
    initial=b.merge(family._pins);b.recheck(initial)
    api=family._api;runtime=api.runtime;saved=runtime.state();started=time.monotonic()
    census=b.check_census(spec);compiled=native()
    geometry={"format":"FORCE30-H6-GEOMETRY-COMPLETE-V1","geometry_only":True,
        "frame":d.frame(),"independent_python_census":census,"native":compiled,
        "pinned_prior_censuses_agree":True,"proof_inputs":initial}
    b.exact(out/"geometry.json",b.encoded(geometry))
    rows=family._data["supports"];targets=family._data["targets"]
    counts=Counter();digest=hashlib.sha256();ordinary_kinds=set();fixtures=[]
    first={}
    for key,record in targets.items():
        if record["token"] not in first:first[record["token"]]=key
    assert set(first)==set(range(1,len(rows)+1))
    cert_digest=hashlib.sha256()
    def check_result(previous,xp,q,result,last,operation,argument=None,replayed=None):
        xx=previous.x|{xp}
        assert last["operation"]==operation
        if operation=="step":
            assert last["argument"] is argument and last["xp"]==replayed and last["q"]==q
        assert result.payload is last["value"]
        assert result.provider is (family._pure if last["provider"]=="endpoint" else family._collision)
        assert result.x==xx and result.o==(previous.o if q is None else previous.o|{q})
        if q is None:
            assert isinstance(result,source._Terminal) and result.result=="DRAW"
            assert len(xx)==63 and len(previous.o)==62 and xx|previous.o==d.BOARD
        else:
            assert q in d.BOARD-xx-previous.o
            assert isinstance(result,source._Terminal)==d.won(result.o)
            if isinstance(result,source._Terminal):assert result.result=="OWIN"
        if previous.remaining:assert result.remaining<previous.remaining
        else:assert result.remaining==0
    with runtime.bounded_runtime():
        for row in rows:
            oo,axis,masks=row
            api.v.local_setup.cache_clear()
            api.v.local_setup(frozenset(oo),axis,tuple(masks))
            counts["fresh_local_allocations"]+=1
        for key,record in targets.items():
            oo,axis,masks=rows[record["token"]-1]
            assert record["o"]==oo
            api.v.check_cert(set(record["x"]),set(oo),[axis,list(masks)])
            cert_digest.update(b.encoded([key,record["x"],oo,axis,masks]))
            counts["initial_certificates"]+=1
        assert counts["initial_certificates"]==225 and counts["fresh_local_allocations"]==len(rows)
        with observe(family) as last:
            for value,x in d.positions():
                q,wait=family.start(x);counts["roots"]+=1
                assert q==30 and wait.x==x and wait.o==d.AFTER and wait.remaining==2
                assert wait.owner is family._owner and wait in family._issued
                legal=sorted(d.BOARD-x-d.AFTER);assert len(legal)==113
                for p in legal:
                    last.clear();q,result=family.step(wait,p);counts["X7_interfaces"]+=1
                    if isinstance(result,source._Pending):
                        assert value in d.REGULAR and p not in d.ENDPOINTS and q==32
                        assert result.x==x|{p} and result.o==d.AFTER|{32}
                        assert result.variable==value and result.saved_move==p and result.remaining==1
                        assert last["operation"]=="policy" and last["provider"]=="endpoint"
                        assert result.virtual is last["value"]
                        assert last["x"]==d.BASE|{value,34} and last["o"]==d.AFTER|{32}
                        counts["delayed_states"]+=1
                        virtual_before=b.encoded(result.virtual)
                        reply,child=family.step(result,34)
                        check_result(result,34,reply,child,last,"step",result.virtual,p)
                        assert b.encoded(result.virtual)==virtual_before
                        assert child.x==d.BASE|{value,p,34} and child.o==result.o|{reply}
                        api.v.check_cert(set(child.x),set(child.o),child.payload["certificate"])
                        counts["delayed_handoffs"]+=1;counts["delayed_certificates"]+=1
                        digest.update(b.encoded(["delayed",value,p,reply,child.payload]))
                        deviation=min(d.BOARD-result.x-result.o-{34})
                        last.clear();win,terminal=family.step(result,deviation)
                        assert last=={} and win==34 and isinstance(terminal,source._Terminal)
                        assert terminal.result=="OWIN" and terminal.payload is None and terminal.provider is None
                        assert terminal.x==result.x|{deviation} and terminal.o==result.o|{34}
                        assert d.won(terminal.o) and not d.won(terminal.x) and terminal.remaining==0
                        counts["O8_OWIN_samples"]+=1;ordinary_kinds.add("OWIN")
                    else:
                        check_result(wait,p,q,result,last,"policy")
                        if value in d.ENDPOINTS and p==66-value:
                            key="collision";counts["collision_bindings"]+=1
                        elif value in d.ENDPOINTS:
                            key=d.endpoint_key(p,value);counts["exceptional_endpoint_bindings"]+=1
                        else:
                            assert p in d.ENDPOINTS
                            key=d.endpoint_key(value,p);counts["immediate_endpoint_bindings"]+=1
                        record=targets[key]
                        assert result.x==d.cells(record["x"]) and result.o==d.cells(record["o"])
                        assert q==record["reply"] and result.payload["certificate"]==rows[record["token"]-1][1:]
                        digest.update(b.encoded([key,value,p,q,result.payload]))
                    if counts["X7_interfaces"]%128==0:runtime.collect_and_check()
                print(b.encoded({"phase":"force30 interfaces","roots":counts["roots"],
                    "X7":counts["X7_interfaces"],"delayed":counts["delayed_handoffs"]}).decode(),end="",flush=True)
            for key in ("roots","X7_interfaces","immediate_endpoint_bindings",
                "exceptional_endpoint_bindings","collision_bindings","delayed_states","delayed_handoffs"):
                assert counts[key]==d.COUNTS[key],(key,counts[key])
            assert counts["O8_OWIN_samples"]==12432 and counts["delayed_certificates"]==12432
            route_counts={key:(compiled[key] if key=="O8_win_branches" else counts[key]) for key in d.COUNTS}
            assert route_counts==d.COUNTS
            # Each retained support is played to a pure full-board draw. The actual
            # ordinary wrapper stops on its first O win and is never reused after it.
            for token,key in sorted(first.items()):
                if key=="collision":value,first_xp=32,34
                else:value,first_xp=d.TARGETS[key]["root_variable"],d.TARGETS[key]["endpoint"]
                _,wait=family.start(d.BASE|{value})
                q,ordinary=family.step(wait,first_xp)
                assert not isinstance(ordinary,source._Pending)
                check_result(wait,first_xp,q,ordinary,last,"policy")
                provider=ordinary.provider;policy=ordinary.payload
                steps=cert_checks=continued=0;ordinary_moves=1
                while True:
                    px,po=provider.boards(policy)
                    legal=sorted(d.BOARD-px-po,reverse=bool(token%2));assert legal
                    xp=legal[0];old_policy=policy;before=b.encoded(old_policy)
                    if isinstance(ordinary,source._Continuation):
                        answer,next_state=family.step(ordinary,xp)
                        check_result(ordinary,xp,answer,next_state,last,"step",old_policy,xp)
                        policy=next_state.payload;ordinary=next_state;ordinary_moves+=1
                    else:
                        assert isinstance(ordinary,source._Terminal) and ordinary.result=="OWIN"
                        answer,policy=provider.step(old_policy,xp);continued+=1
                        assert last["argument"] is old_policy and last["value"] is policy and last["xp"]==xp
                    assert b.encoded(old_policy)==before
                    xx,oo=provider.boards(policy);steps+=1
                    assert xx==px|{xp} and oo==(po if answer is None else po|{answer})
                    if answer is None:
                        assert xx|oo==d.BOARD and len(xx)==63 and len(oo)==62 and steps==56
                        break
                    assert answer in d.BOARD-xx-po
                    api.v.check_cert(set(xx),set(oo),policy["certificate"]);cert_checks+=1
                    assert steps<=55
                assert isinstance(ordinary,source._Terminal)
                ordinary_kinds.add(ordinary.result)
                if ordinary.result=="DRAW":
                    assert continued==0 and ordinary_moves==57 and ordinary.x|ordinary.o==d.BOARD
                else:assert ordinary.result=="OWIN" and d.won(ordinary.o)
                reject(lambda ordinary=ordinary:family.step(ordinary,0))
                fixtures.append({"support_token":token,"target":key,"pure_steps":steps,
                    "fresh_pure_child_certificates":cert_checks,"ordinary_result":ordinary.result,
                    "ordinary_X_moves":ordinary_moves,"virtual_steps_after_ordinary_OWIN":continued})
                runtime.collect_and_check()
            assert len(fixtures)==len(rows) and all(item["pure_steps"]==56 for item in fixtures)
            value,x=next(d.positions());_,wait=family.start(x);p=min(d.BOARD-wait.x-wait.o)
            foreign=source._Wait(object(),wait.x,wait.o,value,2)
            fabricated=source._Wait(family._owner,wait.x,wait.o,value,2)
            for invalid in (foreign,fabricated,object()):
                reject(lambda invalid=invalid:family.step(invalid,p))
            for invalid in (True,min(wait.x),min(wait.o)):
                reject(lambda invalid=invalid:family.step(wait,invalid))
            for invalid in ([],sorted(d.BASE),sorted(d.BASE|{30}),[0,1,True,60,90,120]):
                reject(lambda invalid=invalid:family.start(invalid))
            inside=runtime.state()
            class Probe(Exception):pass
            try:
                with runtime.bounded_runtime():
                    with runtime.bounded_runtime():raise Probe()
            except Probe:pass
            assert runtime.state()==inside
        runtime.collect_and_check()
    assert runtime.state()==saved
    family.pin_check();b.recheck(initial);loaded=b.loaded_bound(initial)
    collision_boundary=family._collision_boundary;collision_kind=family._collision.kind
    family.close();family.close()
    reject(lambda:family.start(x));reject(lambda:family.step(wait,p))
    assert runtime.state()==saved
    cert_report={"format":"FORCE30-H6-INITIAL-CERTIFICATES-COMPLETE-V1",
        "frame":d.frame(),"fresh_local_allocations":counts["fresh_local_allocations"],
        "fresh_actual_target_matchings":225,"supports":len(rows),
        "target_certificate_sha256":cert_digest.hexdigest(),"flat_certificates_only":True,
        "candidate_diagnostics_used_for_validity":False,"proof_inputs":initial}
    b.exact(out/"certificates.json",b.encoded(cert_report))
    runtime_report={"format":"FORCE30-H6-RUNTIME-COMPLETE-V1","frame":d.frame(),
        "route_counts":route_counts,"actual_wrapper_H6_starts":114,"actual_wrapper_X7_steps":12882,
        "actual_wrapper_delayed_handoffs":12432,"actual_wrapper_O8_OWIN_samples":12432,
        "native_O8_win_branches":1367520,"fresh_delayed_child_certificates":12432,
        "preserved_exact_primitive_payloads":True,"replayed_saved_p_not_virtual34":True,
        "pure_input_payloads_unchanged":True,"transition_sha256":digest.hexdigest(),
        "pure_full_board_fixtures":fixtures,"ordinary_terminal_kinds":sorted(ordinary_kinds),
        "runtime_restored_after_nested_exception":True,"invalid_states_rejected":True,
        "loaded_repository_python":loaded,"proof_inputs":initial}
    b.exact(out/"runtime.json",b.encoded(runtime_report))
    outputs={str((out/name).relative_to(b.ROOT)):b.meta(out/name)
        for name in ("geometry.json","certificates.json","runtime.json")}
    inputs=b.merge(initial,outputs);b.recheck(inputs)
    report={"format":"FORCE30-H6-COUNTER-COMPLETE-V1","complete_controller":True,
        "frame":d.frame(),"whole_H6_router_complete":False,"ordinary_opening_complete":False,
        "concrete_Lean_instance":False,"route_counts":route_counts,
        "runtime_H6_starts":114,"runtime_X7_interfaces":12882,"runtime_delayed_handoffs":12432,
        "runtime_O8_OWIN_samples":12432,"native_O8_win_branches":1367520,
        "fresh_initial_certificates":225,"fresh_delayed_child_certificates":12432,
        "collision":{"kind":collision_kind,"proof_inputs":collision_boundary},"max_start_remaining":2,
        "fresh_all_initial_local_games":True,"fresh_all_initial_actual_matchings":True,
        "all_delayed_actual_child_matchings_checked":True,"native_all_O8_win_deviations_checked":True,
        "exact_pure_payload_identity_preserved":True,"saved_move_replayed_on_virtual_endpoint34":True,
        "actual_ordinary_timing_checked":True,"foreign_fabricated_closed_terminal_reuse_rejected":True,
        "runtime_restored_after_nested_exception":True,"pure_virtual_full_board_DRAW_checked":True,
        "loaded_python_inputs_bound":True,"candidate_inputs_supply_no_validity":True,
        "ordinary_terminal_kinds":sorted(ordinary_kinds),"pure_full_board_fixtures":fixtures,
        "gate_outputs":outputs,"proof_inputs":inputs}
    b.exact(out/"verified.json",b.encoded(report))
    descriptor={"format":"FORCE30-H6-DEFAULT-V1","root":str(out.relative_to(b.ROOT)),
        "authority":b.meta(b.HERE/"authority.json"),"verified":b.meta(out/"verified.json")}
    b.exact(b.HERE/"complete.json",b.encoded(descriptor))
    default=source.Family()
    try:
        assert default.completed_receipt()==report
        q,state=default.start(x);assert q==30 and state.remaining==2
        default.pin_check()
    finally:default.close()
    b.exact(out/"default_contract.json",b.encoded({"fresh_no_argument_default_passed":True,
        "descriptor":b.meta(b.HERE/"complete.json"),"verified":b.meta(out/"verified.json")}))
    b.exact(out/"performance.json",b.encoded({"seconds":time.monotonic()-started,"rss_kib":b.rss()}))
    print(b.encoded({"phase":"force30 controller complete","roots":114,"X7":12882,
        "delayed":12432,"actual_O8_geometry_wins":1367520,"ordinary_terminal_kinds":sorted(ordinary_kinds),
        "whole_H6_router_complete":False}).decode(),end="",flush=True)

def main():
    parser=argparse.ArgumentParser();parser.add_argument("--authority-sha256",required=True)
    parser.add_argument("--output",type=Path,required=True);args=parser.parse_args()
    spec=b.authority(args.authority_sha256)
    def expired(*_):raise TimeoutError("Force30 exhaustive gate budget")
    old=signal.signal(signal.SIGALRM,expired);signal.setitimer(signal.ITIMER_REAL,7200)
    try:run(spec,args.output.resolve())
    finally:signal.setitimer(signal.ITIMER_REAL,0);signal.signal(signal.SIGALRM,old)

if __name__=="__main__":main()
