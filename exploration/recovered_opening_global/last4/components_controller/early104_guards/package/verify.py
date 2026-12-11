"""Fresh own100 pair-source and owned91 actual guard composition gate."""
if not __debug__:raise RuntimeError("Assertions required")
from collections import Counter
from pathlib import Path
from copy import deepcopy
import argparse,hashlib,json,time
if __package__:
    from . import source as s
    from . import pair_verify
else:
    import source as s
    import pair_verify
d,runtime,proof=s.d,s.runtime,s.proof

def progress(phase,**kw):
    print(json.dumps({"phase":phase,**kw,**runtime.collect_and_check()},sort_keys=True),flush=True)

def check_pure(policy,x,o):
    assert policy["mode"]=="pure" and policy["remaining"]==0
    assert policy["x"]==sorted(x) and policy["o"]==sorted(o)
    payload=policy["payload"]
    assert payload["mode"]=="pure" and s.pair.flat(payload["certificate"])
    proof.v.check_cert(set(x),set(o),payload["certificate"])

def run(ghost,replay_pair=True):
    root=s.folder(ghost);frame=s.frame_name(ghost)
    started=time.monotonic();original_state=runtime.state()
    if replay_pair:
        pair_report,pair_performance=pair_verify.run(frame,root/"own100")
        d.atomic(root/"own100/verified.json",pair_report)
    pair_report=s.pair.completed_receipt(frame,root/"own100")
    assert runtime.state()==original_state
    pins=s.input_pins(ghost)
    digest=hashlib.sha256()
    calls=flat_checks=late_calls=0
    usage=Counter();virtual_wins=0;max_reply=max_after_h8=0
    plays=[]
    with runtime.bounded_runtime():
        lines=pair_verify.independent_lines()
        family=s._BoundPairGuard(ghost)
        base,before=d.original(ghost)
        ownbase=base|{100}
        parameters=tuple(sorted(d.BOARD-ownbase-before))
        assert len(parameters)==113 and 91 in parameters
        # The special book has its own fresh actual flat terminal checks.
        for xp in family.single_children:
            q,cert=family.book["book"][str(xp)]
            x,o=family.single_x|{xp},family.single_o|{q}
            assert q in d.BOARD-family.single_x-family.single_o-{xp}
            assert not any(line<=x for line in lines)
            proof.v.check_cert(set(x),set(o),cert)
            flat_checks+=1
        assert flat_checks==111
        for n,p in enumerate(parameters,1):
            x7=ownbase|{p}
            q7,parent=family.reply(x7);calls+=1
            assert q7==(31 if p==91 else 91) and q7 in d.BOARD-x7-before
            assert parent["x"]==sorted(x7) and parent["o"]==sorted(before|{q7})
            assert parent["mode"]in("book","dispatch")
            assert parent["remaining"]in(1,2)
            max_reply=max(max_reply,parent["remaining"])
            children=tuple(sorted(d.BOARD-x7-(before|{q7})))
            assert len(children)==111
            for xp in children:
                q8,child=family.step(parent,xp);calls+=1
                xx,oo=x7|{xp},before|{q7,q8}
                assert type(q8)is int and q8 in d.BOARD-x7-(before|{q7})-{xp}
                assert child["x"]==sorted(xx) and child["o"]==sorted(oo)
                assert child["remaining"]<parent["remaining"]
                assert not any(line<=xx for line in lines)
                virtual_wins+=any(line<=oo for line in lines)
                if p==91:
                    assert child["mode"]=="pure" and child["remaining"]==0
                    assert [q8,child["payload"]["certificate"]]==family.book["book"][str(xp)]
                else:
                    q,expected=family.reply_own100_h8(xx);calls+=1
                    assert (q,expected)==(q8,child)
                    index=family.pair.index(xx)
                    usage[index]+=1
                    max_after_h8=max(max_after_h8,child["remaining"])
                if child["mode"]=="book":
                    assert child["remaining"]==1 and p!=91
                    for yp in sorted(d.BOARD-xx-oo):
                        q9,terminal=family.step(child,yp);calls+=1;late_calls+=1
                        xxx,ooo=xx|{yp},oo|{q9}
                        assert terminal["mode"]=="pure" and terminal["remaining"]==0
                        assert terminal["x"]==sorted(xxx) and terminal["o"]==sorted(ooo)
                        assert not any(line<=xxx for line in lines)
                        assert [q9,terminal["payload"]["certificate"]]==child["payload"]["node"]["book"][str(yp)]
                        digest.update(d.encoded([p,xp,yp,q9,terminal["payload"]["certificate"]]))
                else:
                    assert child["mode"]=="pure" and child["remaining"]==0
                digest.update(d.encoded([p,q7,xp,q8,child]))
            if n%16==0:progress("guard_bindings",ghost=ghost,parents=n,actual_calls=calls)
        assert len(usage)==6216 and set(usage.values())=={2}
        assert sum(usage.values())==12432
        late=pair_report["complete_H9_books"]
        assert late_calls==218*late
        expected_depth=2 if late else 1
        assert max_reply==expected_depth and max_after_h8==expected_depth-1
        # Pure-source continuation deliberately ignores O lines and runs
        # to the full board; this is an interface check, not an ordinary draw claim.
        start_roots=[family.single_x,ownbase|{family.pair.variables[0]}]
        if family.pair.late:
            index=min(family.pair.late);two=sorted(family.pair.roots[index]-ownbase)
            start_roots.append(ownbase|{two[0]})
        else:start_roots.append(ownbase|{family.pair.variables[-1]})
        for number,x7 in enumerate(start_roots):
            q,policy=family.reply(x7)
            history=[]
            if number==2 and family.pair.late:
                index=min(family.pair.late)
                pending=next(iter(family.pair.roots[index]-x7))
            else:pending=None
            while policy["mode"]!="DRAW":
                x,o=s.pair.cells(policy["x"]),s.pair.cells(policy["o"])
                free=sorted(d.BOARD-x-o)
                xp=pending if pending is not None else (free[-1]if number%2 else free[0])
                pending=None
                assert xp in free
                q,child=family.step(policy,xp);calls+=1
                assert not any(line<=s.pair.cells(child["x"])for line in lines)
                if child["mode"]=="pure":
                    check_pure(child,s.pair.cells(child["x"]),s.pair.cells(child["o"]))
                    flat_checks+=1
                history.append([xp,q,child["mode"],child["remaining"]])
                policy=child
                assert len(history)<=57
            assert policy["remaining"]==0
            assert s.pair.cells(policy["x"])|s.pair.cells(policy["o"])==d.BOARD
            plays.append({"initial_x7":sorted(x7),"source_result":"DRAW",
                          "history_sha256":hashlib.sha256(d.encoded(history)).hexdigest(),
                          "calls":len(history)})
        assert s.input_pins(ghost)==pins
    assert runtime.state()==original_state
    try:
        with runtime.bounded_runtime():
            with runtime.bounded_runtime():
                raise LookupError("restoration probe")
    except LookupError:
        pass
    assert runtime.state()==original_state and s.input_pins(ghost)==pins
    report={
        "format":s.FORMAT,"ghost":ghost,"complete_guard_source":True,
        "complete_early104_source":False,"complete_third":False,
        "original_base_x5":sorted(base),"before_o6":sorted(before),
        "own100_H7_parents":113,"own100_H8_pair_states":6216,
        "owned91_flat_H8_children":111,"ordered_initial_H7_H8_bindings":12543,
        "ordered_H8_H9_bindings":late_calls,
        "max_reply_remaining":max_reply,"max_own100_h8_remaining":max_after_h8,
        "pair_source_freshly_replayed":bool(replay_pair),
        "all_final_terminals_flat_pure":True,"virtual_OWIN_never_accepted":True,
        "virtual_O_win_positions":virtual_wins,"actual_source_calls":calls,
        "fresh_owned91_and_continuation_checks":flat_checks,
        "pure_full_board_plays":plays,"binding_sha256":digest.hexdigest(),
        "runtime_restoration_checked":True,"proof_inputs":pins,
    }
    progress("guard_complete",ghost=ghost,seconds=time.monotonic()-started,
             actual_calls=calls,max_reply_remaining=max_reply)
    return report

if __name__=="__main__":
    parser=argparse.ArgumentParser()
    parser.add_argument("--ghost",type=int,choices=(63,123),required=True)
    parser.add_argument("--reuse-completed-pair",action="store_true")
    a=parser.parse_args()
    report=run(a.ghost,not a.reuse_completed_pair)
    d.atomic(s.folder(a.ghost)/"verified.json",report)
    assert s.completed_receipt(a.ghost)==report
    family=s.GuardFamily(a.ghost);family.pin_check()
    print(json.dumps({"complete_guard_source":True,"ghost":a.ghost,
                      "receipt":d.meta(s.folder(a.ghost)/"verified.json")},sort_keys=True))
