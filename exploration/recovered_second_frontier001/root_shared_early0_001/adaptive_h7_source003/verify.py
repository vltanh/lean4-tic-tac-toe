"""Fresh native, public-certificate and ordinary runtime gates for literal adaptive H7 roots."""
if not __debug__:raise RuntimeError("Assertions required")
import argparse
from collections import Counter
from contextlib import contextmanager
import hashlib
from pathlib import Path
import subprocess
import tempfile
import time
from types import SimpleNamespace
if __package__:
    from . import common as b
    from . import policy as p
    from . import source
    from . import assemble
else:
    import common as b
    import policy as p
    import source
    import assemble
d=b.d

def reject(action):
    try:action()
    except (AssertionError,FileNotFoundError):return
    raise AssertionError("Invalid call accepted")

def prepared(spec,out):
    assert out.resolve()==out and out.is_relative_to(b.HERE/"runs") and out.is_dir()
    b.data(spec,out)
    pins=b.merge(b.initial_inputs(spec),b.data_inputs(out));b.recheck(pins);return pins

def record(family,index):
    row,item=family._row(index)
    stats,digest=p.root_stats(index,{"reply":row["reply"],"node":row["node"]})
    assert stats==item["statistics"] and digest==item["terminal_sha256"]
    return row,item

def public_root(spec,out,index):
    assert type(index) is int and index in d.INDICES
    pins=prepared(spec,out);family=source.Family._for_verifier(out)
    try:
        assert family._pins==pins and family._receipt is None
        row,item=record(family,index);api=family._public();runtime=api.runtime
        saved=runtime.state();counts=Counter();digest=hashlib.sha256();rows=set()
        with runtime.bounded_runtime():
            def leaf(x,o,cert,path):
                api.v.check_cert(set(x),set(o),cert)
                digest.update(b.encoded([index,list(path),sorted(x),sorted(o),cert]))
                counts["terminals"]+=1
                if cert=="OWIN":
                    assert d.won(o);counts["OWIN_terminals"]+=1
                else:
                    assert not d.won(o);counts["pure_terminals"]+=1
                    rows.add(b.encoded([sorted(o),*cert]))
                if counts["terminals"]%16==0:runtime.collect_and_check()
            actual,signature=p.root_stats(index,{"reply":row["reply"],"node":row["node"]},leaf)
            assert actual==item["statistics"] and signature==item["terminal_sha256"]
            runtime.collect_and_check()
        assert runtime.state()==saved
        for key in ("terminals","pure_terminals","OWIN_terminals"):assert counts[key]==actual[key]
        family.pin_check();b.recheck(pins);loaded=b.loaded_bound(pins)
        report={"format":"ADAPTIVE-H7-FINITE-PUBLIC-ROOT-V1","scope":d.scope(),"index":index,
            "statistics":actual,"terminal_sha256":signature,"actual_leaf_sha256":digest.hexdigest(),
            "unique_flat_rows":len(rows),"all_leaves_public_checked":True,
            "all_OWIN_leaves_actual":True,"candidate_validity_inherited":False,
            "bounded_runtime_restored":True,"proof_inputs":pins,"loaded_repository_python":loaded}
        b.exact(out/("public-"+str(index)+".json"),b.encoded(report));return report
    finally:family.close()

def native(spec,out):
    pins=prepared(spec,out);family=source.Family._for_verifier(out)
    try:
        records=[record(family,index)[0] for index in d.INDICES]
        expected=assemble.normalized(records)
        assert (out/"source.txt").read_bytes()==expected
        with tempfile.TemporaryDirectory(prefix="adaptive-h7-native-") as temporary:
            exe=assemble.build_native(temporary)
            result=subprocess.run([str(exe),str(out/"source.txt")],check=True,
                stdout=subprocess.PIPE,stderr=subprocess.PIPE,timeout=180)
        value=b.read(result.stdout)
        assert value["format"]=="ADAPTIVE-H7-FINITE-NATIVE-V1"
        assert value["root_count"]==len(d.INDICES) and value["lines"]==109
        for key in ("finite_nodes","callbacks","terminals","pure_terminals","OWIN_terminals","max_remaining"):
            assert value[key]==d.statistics()[key]
        assert value["fresh_actual_matchings"]==d.statistics()["pure_terminals"]
        assert value["all_actual_X_moves_nonwinning"] is True
        assert value["all_OWIN_leaves_actual"] is True
        assert value["saved_matching_truth_used"] is False and value["local_games_checked"] is False
        assert [row["index"] for row in value["roots"]]==list(d.INDICES)
        for row in value["roots"]:
            for key in ("finite_nodes","callbacks","pure_terminals","OWIN_terminals","max_remaining"):
                assert row[key]==family._entries[row["index"]]["statistics"][key]
        family.pin_check();b.recheck(pins)
        report={"format":"ADAPTIVE-H7-FINITE-NATIVE-RECEIPT-V1","scope":d.scope(),
            "native":value,"serialized_actual_books_reconstructed":True,"proof_inputs":pins}
        b.exact(out/"native.json",b.encoded(report));return report
    finally:family.close()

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

def runtime_gate(spec,out):
    pins=prepared(spec,out)
    assert not (out/"verified.json").exists() and not (b.HERE/"complete.json").exists()
    reject(lambda:source.Family(out));reject(source.Family)
    family=source.Family._for_verifier(out);api=family._public();runtime=api.runtime
    saved=runtime.state();counts=Counter();statistics=p.empty_stats()
    callbacks=hashlib.sha256();terminals=hashlib.sha256();fixtures={};plays=[];kinds=set()
    first_pure=None
    try:
        assert family._pins==pins and family._receipt is None
        reject(family.completed_receipt);reject(family.proof_inputs)
        with runtime.bounded_runtime():
            with pure_payloads(family,counts):
                for index in d.INDICES:
                    row,item=record(family,index);x=d.decode(index);q,state=family.reply(x)
                    assert q==row["reply"] and state.policy==row["node"]
                    assert state.kind=="finite" and state.remaining==item["remaining"]
                    assert state.x==x and state.o==d.BEFORE|{q}
                    assert state.owner is family._owner and state in family._issued
                    counts["source_replies"]+=1;p.add_stats(statistics,item["statistics"])
                    before=b.encoded(state.policy)
                    def walk(current,path=()):
                        nonlocal first_pure
                        assert current.kind=="finite"
                        for xp in sorted(d.BOARD-current.x-current.o):
                            expected_q,expected=current.policy["book"][str(xp)]
                            answer,child=family.step(current,xp)
                            assert answer==expected_q and p.legal_reply(current.x|{xp},current.o,answer)
                            assert child.x==current.x|{xp} and child.o==current.o|{answer}
                            assert child.owner is family._owner and child in family._issued
                            assert child.remaining<current.remaining
                            child_path=path+(xp,)
                            callbacks.update(b.encoded([index,list(child_path),answer,child.kind,child.remaining]))
                            counts["finite_callbacks"]+=1
                            if isinstance(expected,dict):
                                assert child.kind=="finite" and child.policy is expected
                                walk(child,child_path)
                            else:
                                counts["finite_terminals"]+=1
                                terminals.update(b.encoded([index,list(child_path),sorted(child.x),sorted(child.o),expected]))
                                if expected=="OWIN":
                                    assert child.kind=="OWIN" and child.policy is expected and d.won(child.o)
                                    counts["OWIN_terminals"]+=1
                                    reject(lambda child=child:family.step(child,0))
                                else:
                                    assert child.kind=="pure" and child.remaining==0 and not d.won(child.o)
                                    assert child.policy["certificate"]==expected
                                    counts["pure_terminals"]+=1
                                    key=b.encoded([sorted(child.o),*expected])
                                    fixtures.setdefault(key,(index,child_path))
                                    if first_pure is None:first_pure=(index,child_path)
                    walk(state);assert b.encoded(state.policy)==before
                    runtime.collect_and_check()
                assert counts["source_replies"]==len(d.INDICES) and statistics==d.statistics()
                assert counts["finite_callbacks"]==d.statistics()["callbacks"] and counts["finite_terminals"]==d.statistics()["terminals"]
                assert counts["pure_terminals"]==d.statistics()["pure_terminals"] and counts["OWIN_terminals"]==d.statistics()["OWIN_terminals"]
                assert len(fixtures)==d.UNIQUE_FLAT_ROWS and first_pure is not None

                def start(index,path):
                    _,current=family.reply(d.decode(index))
                    for xp in path:
                        assert current.kind=="finite";_,current=family.step(current,xp)
                    return current

                for ordinal,(index,path) in enumerate(fixtures.values()):
                    current=start(index,path);assert current.kind=="pure"
                    initial=len(current.x);assert initial==9;steps=0
                    while current.kind=="pure":
                        xp=sorted(d.BOARD-current.x-current.o,reverse=bool(ordinal%2))[0]
                        old=current;q,current=family.step(old,xp)
                        assert current.x==old.x|{xp} and current.owner is family._owner
                        assert current in family._issued and current.remaining==0
                        if q is None:
                            assert current.kind=="DRAW" and current.o==old.o
                            assert current.x|current.o==d.BOARD and len(current.x)==63 and len(current.o)==62
                            assert not d.won(current.x) and not d.won(current.o)
                        else:
                            assert p.legal_reply(current.x,old.o,q) and current.o==old.o|{q}
                            assert (current.kind=="OWIN")==d.won(current.o)
                            assert current.kind in ("pure","OWIN")
                        steps+=1;assert steps<=63-initial
                    assert ((current.kind=="DRAW" and steps==54)
                            or (current.kind=="OWIN" and 1<=steps<=53))
                    kinds.add(current.kind);reject(lambda current=current:family.step(current,0))
                    plays.append({"source_index":index,"finite_path":list(path),"initial_X_marks":initial,
                        "ordinary_steps":steps,"ordinary_result":current.kind,
                        "terminal_board_sha256":hashlib.sha256(b.encoded([sorted(current.x),sorted(current.o)])).hexdigest()})
                    runtime.collect_and_check()

                # Exercise the full-board guard itself using an explicitly isolated bad primitive.
                # No successful strategy call or public receipt is based on this temporary hook.
                index,path=first_pure;current=start(index,path);xp=min(d.BOARD-current.x-current.o)
                called=[]
                def premature(policy,move):
                    called.append(True);xx=current.x|{move}
                    return None,{"mode":"DRAW","remaining":0,"x":sorted(xx),"o":sorted(current.o)}
                assert "_public" not in family.__dict__
                family._public=lambda:SimpleNamespace(pure_step=premature)
                try:reject(lambda:family.step(current,xp));assert called==[True]
                finally:del family._public
                assert family._public.__func__ is source.Family._public
                assert family._public() is api

                # Issued payloads keep their identity, but any client mutation must fail
                # before the public primitive or an unrelated valid branch is followed.
                def mutation_probe(current,xp,change,restore):
                    calls=[];real_public=family._public
                    assert "_public" not in family.__dict__
                    def counted_public():
                        calls.append(True);return real_public()
                    family._public=counted_public
                    try:
                        change();reject(lambda:family.step(current,xp));assert calls==[]
                    finally:
                        restore();del family._public
                    family._check_state(current)
                    q,child=family.step(current,xp)
                    assert child.owner is family._owner and child.x==current.x|{xp}
                    return q,child
                _,mutable_finite=family.reply(d.decode(d.INDICES[0]))
                free=sorted(d.BOARD-mutable_finite.x-mutable_finite.o)
                unrelated=mutable_finite.policy["book"][str(free[1])];old_q=unrelated[0]
                mutation_probe(mutable_finite,free[0],
                    lambda:unrelated.__setitem__(0,old_q^1),lambda:unrelated.__setitem__(0,old_q))
                mutable_pure=start(*first_pure)
                masks=mutable_pure.policy["certificate"][1];old_mask=masks[0]
                mutation_probe(mutable_pure,min(d.BOARD-mutable_pure.x-mutable_pure.o),
                    lambda:masks.__setitem__(0,old_mask^1),lambda:masks.__setitem__(0,old_mask))
                old_remaining=mutable_finite.remaining
                mutation_probe(mutable_finite,free[0],
                    lambda:object.__setattr__(mutable_finite,"remaining",old_remaining+1),
                    lambda:object.__setattr__(mutable_finite,"remaining",old_remaining))

                _,state=family.reply(d.decode(d.INDICES[0]));xp=min(d.BOARD-state.x-state.o)
                for bad in (source._State(object(),state.x,state.o,state.remaining,state.kind,state.policy),
                            source._State(family._owner,state.x,state.o,state.remaining,state.kind,state.policy),object()):
                    reject(lambda bad=bad:family.step(bad,xp))
                for bad in (True,min(state.x),min(state.o)):reject(lambda bad=bad:family.step(state,bad))
                for bad in ([],sorted(d.BASE),[True,0,1,2,60,90,120],sorted(d.decode(0))):
                    reject(lambda bad=bad:family.reply(bad))
                other=source.Family._for_verifier(out)
                try:
                    _,foreign=other.reply(d.decode(d.INDICES[0]))
                    reject(lambda:family.step(foreign,min(d.BOARD-foreign.x-foreign.o)))
                finally:other.close()
                reject(lambda:other.step(foreign,0))
                inside=runtime.state()
                class Probe(Exception):pass
                try:
                    with runtime.bounded_runtime():
                        with runtime.bounded_runtime():raise Probe()
                except Probe:pass
                assert runtime.state()==inside
                family._public();runtime.collect_and_check()
        assert runtime.state()==saved
        family.pin_check();b.recheck(pins);loaded=b.loaded_bound(pins)
        assert family.max_remaining()==2
        family.close();family.close()
        reject(lambda:family.reply(d.decode(d.INDICES[0])));reject(lambda:family.step(state,0))
        assert runtime.state()==saved
        report={"format":"ADAPTIVE-H7-FINITE-RUNTIME-V1","scope":d.scope(),"statistics":statistics,
            "source_replies":counts["source_replies"],"finite_callbacks":counts["finite_callbacks"],
            "finite_terminals":counts["finite_terminals"],"pure_terminals":counts["pure_terminals"],
            "OWIN_terminals":counts["OWIN_terminals"],"opaque_public_payloads":counts["opaque_public_payloads"],
            "callback_sha256":callbacks.hexdigest(),"terminal_sha256":terminals.hexdigest(),
            "unique_flat_rows":len(fixtures),"ordinary_plays":plays,"ordinary_terminal_kinds":sorted(kinds),
            "all_child_payload_identities_preserved":True,"all_source_states_issued":True,
            "parent_policies_unmodified":True,"closed_and_foreign_states_rejected":True,
            "ordinary_OWIN_stops":True,"full_board_DRAW_guard_checked":True,
            "issued_state_mutations_rejected":True,
            "runtime_restored_after_nested_exception":True,"loaded_repository_python":loaded,
            "proof_inputs":pins}
        b.exact(out/"runtime.json",b.encoded(report));return report
    finally:family.close()

def aggregate(spec,out):
    pins=prepared(spec,out)
    assert not (out/"verified.json").exists() and not (b.HERE/"complete.json").exists()
    reject(lambda:source.Family(out));reject(source.Family)
    family=source.Family._for_verifier(out)
    try:
        records=[record(family,index)[0] for index in d.INDICES]
        assert (out/"source.txt").read_bytes()==assemble.normalized(records)
        candidate=b.load(b.safe(spec["candidate_input"]["path"]),2<<20)
        assert candidate["entries"]==records==assemble.expected_records(spec)
        native_report=b.load(out/"native.json")
        assert native_report["format"]=="ADAPTIVE-H7-FINITE-NATIVE-RECEIPT-V1"
        assert native_report["scope"]==d.scope() and native_report["proof_inputs"]==pins
        assert native_report["serialized_actual_books_reconstructed"] is True
        nv=native_report["native"]
        assert nv["format"]=="ADAPTIVE-H7-FINITE-NATIVE-V1" and nv["root_count"]==len(d.INDICES) and nv["lines"]==109
        assert nv["fresh_actual_matchings"]==d.statistics()["pure_terminals"] and nv["saved_matching_truth_used"] is False
        assert nv["all_actual_X_moves_nonwinning"] is True and nv["all_OWIN_leaves_actual"] is True
        for key in ("finite_nodes","callbacks","terminals","pure_terminals","OWIN_terminals","max_remaining"):
            assert nv[key]==d.statistics()[key]
        combined=p.empty_stats();terminal=hashlib.sha256();callback=hashlib.sha256();flat_rows={}
        for row in records:
            index=row["index"];item=family._entries[index];public=b.load(out/("public-"+str(index)+".json"))
            assert public["format"]=="ADAPTIVE-H7-FINITE-PUBLIC-ROOT-V1"
            assert public["scope"]==d.scope() and public["index"]==index and public["proof_inputs"]==pins
            assert public["all_leaves_public_checked"] is True and public["all_OWIN_leaves_actual"] is True
            assert public["bounded_runtime_restored"] is True and public["candidate_validity_inherited"] is False
            assert public["statistics"]==item["statistics"] and public["terminal_sha256"]==item["terminal_sha256"]
            local=hashlib.sha256();keys=set()
            def leaf(x,o,cert,path):
                raw=b.encoded([index,list(path),sorted(x),sorted(o),cert])
                local.update(raw);terminal.update(raw)
                if cert!="OWIN":
                    key=b.encoded([sorted(o),*cert]);keys.add(key);flat_rows.setdefault(key,(index,path))
            actual,signature=p.root_stats(index,{"reply":row["reply"],"node":row["node"]},leaf)
            assert actual==public["statistics"] and signature==public["terminal_sha256"]
            assert local.hexdigest()==public["actual_leaf_sha256"] and len(keys)==public["unique_flat_rows"]
            p.add_stats(combined,actual)
            def edges(node,remaining,path=()):
                for xp in sorted(map(int,node["book"])):
                    q,child=node["book"][str(xp)];child_path=path+(xp,)
                    kind="finite" if isinstance(child,dict) else "OWIN" if child=="OWIN" else "pure"
                    depth=remaining-1 if isinstance(child,dict) else 0
                    callback.update(b.encoded([index,list(child_path),q,kind,depth]))
                    if isinstance(child,dict):edges(child,depth,child_path)
            edges(row["node"],item["remaining"])
        assert combined==d.statistics() and len(flat_rows)==d.UNIQUE_FLAT_ROWS
        rt=b.load(out/"runtime.json")
        assert rt["format"]=="ADAPTIVE-H7-FINITE-RUNTIME-V1" and rt["scope"]==d.scope()
        assert rt["proof_inputs"]==pins and rt["statistics"]==d.statistics()
        assert rt["source_replies"]==len(d.INDICES) and rt["finite_callbacks"]==d.statistics()["callbacks"] and rt["finite_terminals"]==d.statistics()["terminals"]
        assert rt["pure_terminals"]==d.statistics()["pure_terminals"] and rt["OWIN_terminals"]==d.statistics()["OWIN_terminals"]
        assert rt["terminal_sha256"]==terminal.hexdigest() and rt["callback_sha256"]==callback.hexdigest()
        assert rt["unique_flat_rows"]==d.UNIQUE_FLAT_ROWS and rt["opaque_public_payloads"]>=d.statistics()["pure_terminals"]
        for flag in ("all_child_payload_identities_preserved","all_source_states_issued",
                     "parent_policies_unmodified","closed_and_foreign_states_rejected",
                     "ordinary_OWIN_stops","full_board_DRAW_guard_checked","issued_state_mutations_rejected",
                     "runtime_restored_after_nested_exception"):
            assert rt[flag] is True,flag
        expected=[(i,list(path)) for i,path in flat_rows.values()]
        plays=rt["ordinary_plays"]
        assert [(row["source_index"],row["finite_path"]) for row in plays]==expected
        assert len(plays)==d.UNIQUE_FLAT_ROWS
        for play in plays:
            assert play["initial_X_marks"]==9 and 0<play["ordinary_steps"]<=63-play["initial_X_marks"]
            assert ((play["ordinary_result"]=="DRAW" and play["ordinary_steps"]==54)
                    or (play["ordinary_result"]=="OWIN" and 1<=play["ordinary_steps"]<=53))
            assert len(play["terminal_board_sha256"])==64
        assert rt["ordinary_terminal_kinds"]==sorted({play["ordinary_result"] for play in plays})
        proof=b.receipt_inputs(spec,out);b.recheck(proof)
        report={"format":"ADAPTIVE-H7-FINITE-COMPLETE-V1","complete_source":True,
            "complete_declared_domain":True,"scope":d.scope(),"statistics":d.statistics(),
            "local_H7_only":True,"base_x":sorted(d.BASE),"before_o6":sorted(d.BEFORE),
            "runtime_source_replies":len(d.INDICES),"runtime_finite_callbacks":d.statistics()["callbacks"],"runtime_finite_terminals":d.statistics()["terminals"],
            "max_reply_remaining":2,"all_native_interfaces_fresh":True,"all_native_matchings_fresh":True,
            "all_pure_leaves_public_checked":True,"all_OWIN_leaves_actual":True,
            "all_runtime_callbacks_replayed":True,"all_child_payload_identities_preserved":True,
            "ordinary_OWIN_stops":True,"full_board_DRAW_guard_checked":True,
            "runtime_restored_after_nested_exception":True,"all_adaptive_books_reconstructed":True,
            "all_selected_H9_rows_reconstructed":True,
            "all_donor_selectors_fresh":True,"fresh_donor_priority_match_attempts":d.FIRST_FIT_CHECKS,
            "closed_and_foreign_states_rejected":True,"issued_state_mutations_rejected":True,
            "candidate_validity_inherited":False,
            "public_pure_leaf_checks":d.statistics()["pure_terminals"],"public_OWIN_leaf_checks":d.statistics()["OWIN_terminals"],
            "unique_flat_rows":d.UNIQUE_FLAT_ROWS,"ordinary_fixture_count":d.UNIQUE_FLAT_ROWS,
            "ordinary_terminal_kinds":rt["ordinary_terminal_kinds"],
            "callback_sha256":callback.hexdigest(),"terminal_sha256":terminal.hexdigest(),
            "complete_broad_H7_source":False,"whole_H6_router_complete":False,
            "ordinary_opening_complete":False,"concrete_Lean_instance":False,"proof_inputs":proof}
        family.close()
        b.exact(out/"verified.json",b.encoded(report))
        descriptor={"format":"ADAPTIVE-H7-FINITE-DEFAULT-V1","root":str(out.relative_to(b.ROOT)),
            "authority":b.meta(b.HERE/"authority.json"),"verified":b.meta(out/"verified.json")}
        b.exact(b.HERE/"complete.json",b.encoded(descriptor))
        explicit_inputs=b.merge(proof,{str((out/"verified.json").relative_to(b.ROOT)):b.meta(out/"verified.json")})
        default_inputs=b.merge(explicit_inputs,{str((b.HERE/"complete.json").relative_to(b.ROOT)):b.meta(b.HERE/"complete.json")})
        explicit=source.Family(out);default=source.Family()
        try:
            assert explicit.completed_receipt()==default.completed_receipt()==report
            assert explicit.proof_inputs()==explicit_inputs and default.proof_inputs()==default_inputs
            api=default._public();saved=api.runtime.state()
            probes=Counter()
            with api.runtime.bounded_runtime():
                for label,completed in (("explicit",explicit),("no_argument",default)):
                    for index in d.INDICES:
                        q,state=completed.reply(d.decode(index))
                        assert q==family_reply(records,index)==32 and state.owner is completed._owner
                        assert state.kind=="finite" and state.remaining==2
                        probes[label+"_root_replies"]+=1
                        xp=min(d.BOARD-state.x-state.o-{34});answer,terminal=completed.step(state,xp)
                        assert answer==34 and terminal.kind=="OWIN" and terminal.remaining==0
                        assert terminal.x==state.x|{xp} and terminal.o==state.o|{34} and d.won(terminal.o)
                        reject(lambda:completed.step(terminal,0));probes[label+"_offhole_OWIN"]+=1
                        answer,child=completed.step(state,34)
                        assert answer==d.ROOT_O8[index] and child.kind=="finite" and child.remaining==1
                        assert child.owner is completed._owner and child.x==state.x|{34} and child.o==state.o|{answer}
                        probes[label+"_forced_X8_handoffs"]+=1
                        xp=min(d.BOARD-child.x-child.o);answer,pure=completed.step(child,xp)
                        assert pure.kind=="pure" and pure.remaining==0 and pure.owner is completed._owner
                        assert pure.x==child.x|{xp} and pure.o==child.o|{answer} and not d.won(pure.o)
                        probes[label+"_adaptive_X9_handoffs"]+=1
                        xp=min(d.BOARD-pure.x-pure.o);answer,following=completed.step(pure,xp)
                        assert answer is not None and following.kind in ("pure","OWIN") and following.remaining==0
                        assert following.owner is completed._owner and following.x==pure.x|{xp} and following.o==pure.o|{answer}
                        probes[label+"_pure_steps"]+=1
                    completed.pin_check();completed._public()
                api.runtime.collect_and_check()
            assert dict(probes)=={label+"_"+kind:len(d.INDICES)
                for label in ("explicit","no_argument")
                for kind in ("root_replies","offhole_OWIN","forced_X8_handoffs","adaptive_X9_handoffs","pure_steps")}
            assert api.runtime.state()==saved;b.recheck(default_inputs)
        finally:explicit.close();default.close()
        b.exact(out/"performance.json",b.encoded({"fresh_explicit_and_no_argument_defaults_passed":True,
            "constructor_probes":dict(sorted(probes.items())),
            "proof_inputs":len(proof),"explicit_proof_inputs":len(explicit_inputs),
            "default_proof_inputs":len(default_inputs),"rss_kib":b.rss()}))
        return report
    finally:family.close()

def family_reply(records,index):
    return next(row["reply"] for row in records if row["index"]==index)

def main():
    parser=argparse.ArgumentParser()
    parser.add_argument("--authority-sha256",required=True)
    parser.add_argument("--output",type=Path,required=True)
    parser.add_argument("--phase",choices=("native","public","runtime","aggregate"),required=True)
    parser.add_argument("--index",type=int)
    args=parser.parse_args();spec=b.authority(args.authority_sha256);out=args.output.resolve()
    started=time.monotonic()
    if args.phase=="native":result=native(spec,out)
    elif args.phase=="public":
        assert args.index in d.INDICES;result=public_root(spec,out,args.index)
    elif args.phase=="runtime":result=runtime_gate(spec,out)
    else:result=aggregate(spec,out)
    print(b.encoded({"phase":args.phase,"index":args.index,"seconds":time.monotonic()-started,
        "complete_source":result.get("complete_source",False),"rss_kib":b.rss()}).decode(),end="",flush=True)

if __name__=="__main__":main()
