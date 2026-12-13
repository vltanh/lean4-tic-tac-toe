"""Fresh complete-source gates, split into bounded independent processes."""
if not __debug__:
    raise RuntimeError("Assertions required")
import argparse
import gc
import hashlib
from pathlib import Path
import subprocess
import sys
import tempfile
import time
if __package__:
    from . import common as b
    from . import policy as p
    from . import source
else:
    import common as b
    import policy as p
    import source
d=b.d

def progress(phase,**value):
    print(b.encoded({"phase":phase,**value,"rss_kib":b.rss()}).decode(),end="",flush=True)

def base(spec,out):
    plan=b.premises(spec);pins=b.data_inputs(spec,plan,out)
    assembly=b.load(out/"assembly.json",8<<20)
    assert assembly["format"]=="MAIN60-WHOLE-ASSEMBLY-V1"
    assert assembly["candidate_only"] is True and assembly["complete_source"] is False
    assert assembly["inputs"]==b.prepared_inputs(spec,plan)
    assert assembly["finite_statistics"]==p.FINITE_EXPECTED
    assert assembly["direct_positions"]==p.DIRECT_ROOTS and assembly["finite_positions"]==p.FINITE_ROOTS
    assert assembly["all_policy_values_preserved"] is True and assembly["retained_nested_nodes"]==110
    assert set(assembly["outputs"])==set(b.DATA)-{"assembly.json"}
    for name,pin in assembly["outputs"].items():assert b.meta(out/name)==pin
    return plan,pins,assembly

def native(family,plan,out):
    with tempfile.TemporaryDirectory(prefix="main60-whole-native-") as temporary:
        folder=Path(temporary);normalized=folder/"source.txt";exe=folder/"checker";flags=folder/"flags.bin"
        with normalized.open("w") as stream:
            stream.write(str(len(family._rows))+" "+str(len(family._entries))+"\n")
            for row in family._rows:
                oo,axis,masks=row;q,=frozenset(oo)-d.BEFORE
                stream.write(" ".join(map(str,[q,axis,*masks]))+"\n")
            for index,item in sorted(family._entries.items()):
                stream.write(str(index)+" "+str(item["reply"])+"\n")
        subprocess.run(["g++","-O3","-std=c++20","-I",str(b.CASE),str(b.HERE/"source_check.cpp"),
                        "-o",str(exe)],check=True,timeout=120)
        result=subprocess.run([str(exe),str(normalized),str(out/"source.coverage"),str(flags)],
                              check=True,stdout=subprocess.PIPE,stderr=subprocess.PIPE,timeout=1500)
        report=b.read(result.stdout)
        assert report["complete_matching_binding_gate"] is True and report["geometry_only"] is False
        assert report["raw_positions"]==d.TOTAL and report["nonwinning_positions"]==d.NONWINNING
        assert report["direct_positions"]==report["fresh_actual_matchings"]==p.DIRECT_ROOTS
        assert report["late_positions"]==p.FINITE_ROOTS and report["used_originals"]==len(family._rows)
        assert report["forced_replies_checked"]==d.COUNTS[2]
        assert report["saved_matching_truth_used"] is False
        assert flags.read_bytes()==d.flags()==family._flags
        return {"native":report,"geometry":d.geometry(),"native_geometry_matches_python":True}

def local(family,plan,out):
    runtime=family._public();saved=runtime.state();first={}
    for index,token in enumerate(family._tokens):
        if token and token not in first:first[token]=index
    assert set(first)==set(range(1,len(family._rows)+1))
    signature=hashlib.sha256();axes=set()
    with runtime.bounded_runtime():
        for token in sorted(first):
            index=first[token];x=d.decode(index);oo,axis,masks=family._rows[token-1]
            q,=frozenset(oo)-d.BEFORE
            assert q in d.BOARD-x-d.BEFORE and p.safe_reply(x,d.BEFORE,q)
            runtime.proof.v.check_cert(set(x),set(oo),[axis,masks])
            signature.update(b.encoded([token,index,sorted(x),oo,axis,masks]));axes.add(axis)
            if token%200==0:
                runtime.collect_and_check();progress("local",checked=token,total=len(first))
    assert runtime.state()==saved
    return {"fresh_originals":len(first),"fresh_all_original_local_games":True,
            "local_signature_sha256":signature.hexdigest(),"axes":sorted(axes)}

def finite(family,plan,out,name):
    providers=[v for v in plan["finite_providers"] if v["name"]==name]
    assert len(providers)==1
    provider=providers[0];candidate,entries=b.provider_data(plan,provider)
    runtime=family._public();saved=runtime.state()
    total=p.empty_stats();signature=hashlib.sha256();details=[]
    def walk(state,node,x,o,stats,digest,level=0):
        assert state.owner is family._owner and state.x==x and state.o==o and state.policy==node
        assert not x&o and not d.won(x)
        if isinstance(node,list):
            p.flat(node);assert state.remaining==0
            runtime.proof.v.check_cert(set(x),set(o),node)
            stats["terminals"]+=1;digest.update(b.encoded([sorted(x),sorted(o),node]))
            return 0
        assert isinstance(node,dict) and set(node)=={"x","o","book","unknown"}
        assert node["x"]==sorted(x) and node["o"]==sorted(o) and node["unknown"]==[]
        assert level<2 and state.remaining in (1,2)
        legal=d.BOARD-x-o
        assert len(legal)==111-2*level and set(node["book"])==set(map(str,legal))
        stats["finite_nodes"]+=1;depth=1
        for xp in sorted(legal):
            q,child=family.step(state,xp);expected_q,expected_child=node["book"][str(xp)]
            assert type(q) is int and q==expected_q and p.safe_reply(x|{xp},o,q)
            xx,oo=x|{xp},o|{q}
            assert child.x==xx and child.o==oo and child.policy==expected_child
            assert child.remaining<state.remaining
            stats["callbacks"]+=1
            if level==0:stats["root_child_bindings"]+=1
            depth=max(depth,1+walk(child,expected_child,xx,oo,stats,digest,level+1))
        assert depth==state.remaining
        return depth
    with runtime.bounded_runtime():
        for ordinal,index in enumerate(provider["indices"],1):
            entry=entries[str(index)];row,item=family._row(index)
            assert item["provider"]==name and row=={"index":index,"reply":entry["reply"],"node":entry["node"]}
            x=d.decode(index);q,state=family.reply(x)
            assert q==entry["reply"] and p.safe_reply(x,d.BEFORE,q)
            stats=p.empty_stats();stats["roots"]=1;digest=hashlib.sha256()
            stats["max_remaining"]=walk(state,entry["node"],x,d.BEFORE|{q},stats,digest)
            detail={**stats,"terminal_sha256":digest.hexdigest()}
            assert detail==item["statistics"] and item["remaining"]==stats["max_remaining"]
            signature.update(b.encoded([index,digest.hexdigest()]));p.add_stats(total,stats)
            details.append({"index":index,"statistics":detail})
            if ordinal%16==0:
                runtime.collect_and_check();progress("finite-"+name,checked=ordinal,total=len(provider["indices"]))
    assert runtime.state()==saved
    return {"provider":name,"indices":provider["indices"],"statistics":total,"roots":details,
            "root_signatures_sha256":signature.hexdigest(),
            "fresh_every_actual_terminal":True,"all_policy_values_preserved":True,
            "all_runtime_callbacks_checked":True}

def interface(family,plan,out):
    runtime=family._public();saved=runtime.state();looked_up=rejected=forced=0
    digest=hashlib.sha256();samples={};axes=set();stride=max(1,d.NONWINNING//32)
    def rejects(action):
        try:action()
        except (AssertionError,FileNotFoundError):return
        raise AssertionError("An invalid source call was accepted")
    rejects(lambda:source.Family(out))
    for raw in ([],sorted(d.BASE),sorted(d.BASE|d.BEFORE),[True,0,1,2,3,4,120]):
        rejects(lambda raw=raw:family.reply(raw))
    with runtime.bounded_runtime():
        for index,x in d.positions():
            assert d.index_of(x)==index and d.decode(index)==x
            flag=family._flags[index]
            if flag==1:
                rejects(lambda:family.reply(x));rejected+=1;continue
            q,state=family.reply(x);token=family._tokens[index]
            assert q in d.BOARD-x-d.BEFORE and state.owner is family._owner
            assert state.x==x and state.o==d.BEFORE|{q}
            if token:
                row=family._rows[token-1]
                assert state.remaining==0 and state.policy==row[1:] and row[0]==sorted(state.o)
                axis=row[1]
                if (looked_up%stride==0 and looked_up//stride<32) or axis not in axes:
                    samples[index]=axis
                axes.add(axis)
            else:
                row,item=family._row(index)
                assert q==row["reply"] and state.policy==row["node"]
                assert state.remaining==item["remaining"]
            if flag in (2,3):assert p.safe_reply(x,d.BEFORE,q)
            if flag==2:
                assert d.holes(x,d.BEFORE)=={q};forced+=1
            digest.update(b.encoded([index,token,q,state.remaining]));looked_up+=1
            if looked_up%250000==0:
                runtime.collect_and_check();progress("interface",checked=looked_up,total=d.NONWINNING)
        assert looked_up==d.NONWINNING and rejected==len(d.WINS) and forced==d.COUNTS[2]
        assert axes=={row[1] for row in family._rows}
        sampled=0
        for index in sorted(samples):
            q,state=family.reply(d.decode(index));xp=min(d.BOARD-state.x-state.o)
            reply,child=family.step(state,xp)
            assert reply in d.BOARD-state.x-state.o-{xp} and child.remaining==0
            runtime.proof.v.check_cert(set(child.x),set(child.o),child.policy);sampled+=1
        deepest=min(family._entries,key=lambda i:(-family._entries[i]["remaining"],i))
        fixture_indices=sorted(set([min(samples),max(samples),min(family._entries),deepest]))
        fixtures=[]
        for ordinal,index in enumerate(fixture_indices):
            q,state=family.reply(d.decode(index));steps=checks=owins=nested=0
            while True:
                legal=sorted(d.BOARD-state.x-state.o,reverse=bool(ordinal%2));assert legal
                if isinstance(state.policy,dict):
                    candidates=[xp for xp in legal if isinstance(state.policy["book"][str(xp)][1],dict)]
                    xp=candidates[0] if candidates else legal[0];nested+=bool(candidates)
                else:xp=legal[0]
                xx=state.x|{xp};reply,child=family.step(state,xp);steps+=1
                if reply is None:
                    assert child=="DRAW" and xx|state.o==d.BOARD
                    assert len(xx)==63 and len(state.o)==62 and not d.won(xx)
                    break
                assert reply in d.BOARD-xx-state.o
                state=child;owins+=d.won(state.o)
                if isinstance(state.policy,list):
                    runtime.proof.v.check_cert(set(state.x),set(state.o),state.policy);checks+=1
                assert steps<=56
            assert steps==56
            fixtures.append({"index":index,"steps":steps,"continued_checks":checks,
                "continued_after_O_wins":owins,"nested_finite_steps":nested,"result":"DRAW"})
        assert any(v["nested_finite_steps"] for v in fixtures)
        q,state=family.reply(d.decode(min(samples)))
        rejects(lambda:family.step(source._State(object(),state.x,state.o,state.remaining,state.policy),min(d.BOARD-state.x-state.o)))
        for xp in (True,min(state.x),min(state.o)):
            rejects(lambda xp=xp:family.step(state,xp))
        inside=runtime.state()
        class Probe(Exception):pass
        try:
            with runtime.bounded_runtime():
                with runtime.bounded_runtime():raise Probe()
        except Probe:pass
        assert runtime.state()==inside
        runtime.collect_and_check()
    assert runtime.state()==saved
    family.pin_check();family.close();family.close()
    rejects(lambda:family.reply(d.decode(min(samples))))
    rejects(lambda:family.step(state,min(d.BOARD-state.x-state.o)))
    return {"runtime_safe_replies":looked_up,"runtime_X_win_rejections":rejected,
        "forced_initial_replies_checked":forced,"fork_positions_included":d.COUNTS[3],
        "runtime_binding_sha256":digest.hexdigest(),"sampled_pure_continuations":sampled,
        "sample_indices":sorted(samples),"sample_axes":sorted(axes),"full_board_plays":fixtures,
        "full_board_DRAW_tested":True,"no_virtual_OWIN":True,
        "runtime_restored_after_normal_and_nested_exception":True,
        "closed_instances_reject_reply_and_step":True,"incomplete_default_rejected":True,
        "actual_frame_and_owner_guards_checked":True}

def run(spec,out,phase):
    plan,pins,assembly=base(spec,out)
    assert phase in b.phase_names(plan) and not (out/"checks"/(phase+".json")).exists()
    assert not (out/"verified.json").exists()
    started=time.monotonic();family=source.Family._for_verifier(out)
    try:
        if phase=="native":result=native(family,plan,out)
        elif phase=="local":result=local(family,plan,out)
        elif phase=="interface":result=interface(family,plan,out)
        else:result=finite(family,plan,out,phase.removeprefix("finite-"))
        if not family._closed:family.pin_check()
        b.recheck(pins);loaded=b.loaded_bound(pins)
    finally:family.close()
    report={"format":"MAIN60-WHOLE-PHASE-COMPLETE-V1","phase":phase,"complete_source":False,
        "phase_complete":True,"proof_inputs":pins,"result":result,
        "loaded_repository_python":loaded,"local_H7_only":True,"ordinary_opening_complete":False}
    b.exact(out/"checks"/(phase+".json"),b.encoded(report))
    b.exact(out/"checks"/(phase+".performance.json"),b.encoded({"seconds":time.monotonic()-started,
        "rss_kib":b.rss()}))
    progress(phase,complete=True,seconds=time.monotonic()-started)

def aggregate(spec,out):
    plan,pins,assembly=base(spec,out);phases={}
    assert not (out/"verified.json").exists()
    for name in b.phase_names(plan):
        report=b.load(out/"checks"/(name+".json"),16<<20)
        assert report["format"]=="MAIN60-WHOLE-PHASE-COMPLETE-V1" and report["phase"]==name
        assert report["phase_complete"] is True and report["complete_source"] is False
        assert report["proof_inputs"]==pins
        phases[name]=report["result"]
    native_result=phases["native"];local_result=phases["local"];inter=phases["interface"]
    assert native_result["native_geometry_matches_python"] is True
    assert native_result["native"]["fresh_actual_matchings"]==p.DIRECT_ROOTS
    assert local_result["fresh_originals"]==assembly["supports"]
    assert local_result["fresh_all_original_local_games"] is True
    totals=p.empty_stats();root_union=set();records=[]
    for provider,declared in zip(plan["finite_providers"],assembly["finite_providers"]):
        name=provider["name"];result=phases["finite-"+name]
        assert result["provider"]==name and result["indices"]==provider["indices"]
        assert not root_union&set(result["indices"]);root_union.update(result["indices"])
        assert declared=={"name":name,"indices":result["indices"],"statistics":result["statistics"],
                          "root_signatures_sha256":result["root_signatures_sha256"]}
        for key in ("fresh_every_actual_terminal","all_policy_values_preserved","all_runtime_callbacks_checked"):
            assert result[key] is True
        p.add_stats(totals,result["statistics"]);records.append(declared)
    assert totals==p.FINITE_EXPECTED and root_union==set(b.finite_indices(plan))
    assert inter["runtime_safe_replies"]==d.NONWINNING and inter["runtime_X_win_rejections"]==len(d.WINS)
    for key in ("full_board_DRAW_tested","no_virtual_OWIN","runtime_restored_after_normal_and_nested_exception",
                "closed_instances_reject_reply_and_step","incomplete_default_rejected","actual_frame_and_owner_guards_checked"):
        assert inter[key] is True
    before=b.receipt_inputs(spec,plan,out);b.recheck(before);loaded=b.loaded_bound(before)
    report={"format":"MAIN60-WHOLE-COMPLETE-V1","complete_source":True,
        "local_H7_only":True,"ordinary_opening_complete":False,"concrete_Lean_instance":False,
        "base_x":sorted(d.BASE),"before_o6":sorted(d.BEFORE),**d.geometry(),
        "direct_positions":p.DIRECT_ROOTS,"finite_positions":p.FINITE_ROOTS,
        "finite_statistics":totals,"finite_provider_transcripts":records,"max_reply_remaining":2,
        "local_originals":local_result["fresh_originals"],"native":native_result["native"],
        "fresh_all_original_local_games":True,"fresh_every_direct_matching":True,
        "fresh_every_finite_terminal":True,"native_geometry_matches_python":True,
        "all_policy_values_preserved":True,"all_runtime_interfaces_checked":True,
        "runtime_interface_callbacks_checked":totals["callbacks"],
        "runtime_terminal_occurrences_checked":totals["terminals"],
        "loaded_repository_python_inputs_bound":True,"loaded_repository_python":loaded,
        "new_search_queries":0,"candidate_or_old_receipt_validity_adopted":False,
        **inter,"proof_inputs":before}
    b.exact(out/"verified.json",b.encoded(report))
    descriptor={"format":"MAIN60-WHOLE-DEFAULT-V1","root":str(out.relative_to(b.ROOT)),
        "authority":b.meta(b.HERE/"authority.json"),"verified":b.meta(out/"verified.json")}
    b.exact(b.HERE/"complete.json",b.encoded(descriptor))
    default=source.Family()
    try:
        assert default.completed_receipt()==report
        for index in (0,min(root_union),max(root_union)):
            if index not in d.WINS:default.reply(d.decode(index))
        default.pin_check()
    finally:default.close()
    b.exact(out/"default_contract.json",b.encoded({"format":"MAIN60-WHOLE-DEFAULT-CONTRACT-V1",
        "verified":b.meta(out/"verified.json"),"fresh_default_contract_passed":True,
        "no_argument_default_passed":True,"descriptor":b.meta(b.HERE/"complete.json")}))
    progress("aggregate",complete_source=True,direct=p.DIRECT_ROOTS,finite=p.FINITE_ROOTS)

def main():
    parser=argparse.ArgumentParser()
    parser.add_argument("--authority-sha256",required=True);parser.add_argument("--output",type=Path,required=True)
    parser.add_argument("--phase",required=True)
    args=parser.parse_args();spec=b.authority(args.authority_sha256);out=args.output.resolve()
    assert out.is_relative_to(b.HERE/"runs") and out!=b.HERE/"runs"
    with b.deadline(b.LIMITS["aggregate_seconds"] if args.phase=="aggregate" else b.LIMITS["phase_seconds"]):
        if args.phase=="aggregate":aggregate(spec,out)
        else:run(spec,out,args.phase)

if __name__=="__main__":main()
