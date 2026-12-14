"""Fresh pair-source, owned91 finite-tree, and actual guard composition gate."""
if not __debug__:
    raise RuntimeError("Assertions required")
from collections import Counter
import argparse
import hashlib
import json
import time
if __package__:
    from . import source as s
    from . import pair_verify
else:
    import source as s
    import pair_verify
d,runtime,proof = s.d,s.runtime,s.proof


def progress(phase,**kw):
    print(json.dumps({"phase":phase,**kw,**runtime.collect_and_check()},sort_keys=True),flush=True)


def check_pure(policy,x,o):
    assert policy["mode"] == "pure" and policy["remaining"] == 0
    assert policy["x"] == sorted(x) and policy["o"] == sorted(o)
    payload = policy["payload"]
    assert payload["mode"] == "pure" and s.pair.flat(payload["certificate"])
    proof.v.check_cert(set(x),set(o),payload["certificate"])


def run(ghost,replay_pair=True):
    root,frame = s.folder(ghost),s.frame_name(ghost)
    started,original_state = time.monotonic(),runtime.state()
    if replay_pair:
        pair_report,pair_performance = pair_verify.run(frame,root/"own100")
        d.atomic(root/"own100/verified.json",pair_report)
    pair_report = s.pair.completed_receipt(frame,root/"own100")
    assert runtime.state() == original_state
    pins = s.input_pins(ghost)
    digest = hashlib.sha256()
    calls = flat_checks = virtual_wins = max_reply = max_after_h8 = 0
    usage,ordered,single_nodes,single_terminals = Counter(),Counter(),Counter(),Counter()
    plays = []
    with runtime.bounded_runtime():
        lines = pair_verify.independent_lines()
        family = s._BoundPairGuard(ghost)
        base,before = d.original(ghost)
        ownbase = base|{100}
        parameters = tuple(sorted(d.BOARD-ownbase-before))
        assert len(parameters) == 113 and 91 in parameters

        def check_owned(node,x,o):
            nonlocal flat_checks
            assert isinstance(node,dict) and set(node) == {"x","o","book","unknown"}
            assert node["x"] == sorted(x) and node["o"] == sorted(o) and node["unknown"] == []
            assert len(x) == len(o) and 7 <= len(x) <= 61 and not x&o
            entries = s.pair.indexed(node["book"])
            assert set(entries) == d.BOARD-x-o
            single_nodes[len(x)] += 1
            depth = 1
            for xp in sorted(entries):
                row = entries[xp]
                assert isinstance(row,list) and len(row) == 2
                q,entry = row
                assert type(q) is int and q in d.BOARD-x-o-{xp}
                xx,oo = x|{xp},o|{q}
                holes = pair_verify.tactical(xx,o,lines)
                assert not holes or holes == {q}
                if s.pair.flat(entry):
                    proof.v.check_cert(set(xx),set(oo),entry)
                    flat_checks += 1
                    single_terminals[len(xx)] += 1
                else:
                    depth = max(depth,1+check_owned(entry,xx,oo))
            assert depth <= 62-len(x)
            return depth

        assert check_owned(family.book,family.single_x,family.single_o) == family.single_depth
        assert single_nodes == family.single_catalog.node_counts
        assert single_terminals == family.single_catalog.terminal_counts
        s.pair.validate_tree_counts(single_nodes,single_terminals,7,1)

        def replay_finite(policy,path):
            nonlocal calls
            x,o = s.pair.cells(policy["x"]),s.pair.cells(policy["o"])
            assert policy["mode"] == "book" and 1 <= policy["remaining"] <= 62-len(x)
            for xp in sorted(d.BOARD-x-o):
                q,child = family.step(policy,xp)
                calls += 1
                xx,oo = x|{xp},o|{q}
                assert type(q) is int and q in d.BOARD-x-o-{xp}
                assert child["x"] == sorted(xx) and child["o"] == sorted(oo)
                assert child["remaining"] < policy["remaining"]
                assert not any(line <= xx for line in lines)
                expected = policy["payload"]["node"]["book"][str(xp)]
                ordered[len(xx)] += 1
                if child["mode"] == "pure":
                    assert child["remaining"] == 0 and [q,child["payload"]["certificate"]] == expected
                else:
                    assert child["mode"] == "book" and child["remaining"] >= 1
                    assert [q,child["payload"]["node"]] == expected
                    replay_finite(child,path+(xp,))
                digest.update(d.encoded([list(path),xp,q,child]))

        for n,p in enumerate(parameters,1):
            x7 = ownbase|{p}
            q7,parent = family.reply(x7)
            calls += 1
            assert q7 == (31 if p == 91 else 91) and q7 in d.BOARD-x7-before
            assert parent["x"] == sorted(x7) and parent["o"] == sorted(before|{q7})
            assert parent["mode"] in ("book","dispatch") and 1 <= parent["remaining"] <= 55
            max_reply = max(max_reply,parent["remaining"])
            children = tuple(sorted(d.BOARD-x7-(before|{q7})))
            assert len(children) == 111
            for xp in children:
                q8,child = family.step(parent,xp)
                calls += 1
                xx,oo = x7|{xp},before|{q7,q8}
                assert type(q8) is int and q8 in d.BOARD-x7-(before|{q7})-{xp}
                assert child["x"] == sorted(xx) and child["o"] == sorted(oo)
                assert child["remaining"] < parent["remaining"]
                assert not any(line <= xx for line in lines)
                virtual_wins += any(line <= oo for line in lines)
                if p == 91:
                    entry = family.book["book"][str(xp)]
                    if s.pair.flat(entry[1]):
                        assert child["mode"] == "pure" and child["remaining"] == 0
                        assert [q8,child["payload"]["certificate"]] == entry
                    else:
                        assert child["mode"] == "book" and child["remaining"] >= 1
                        assert [q8,child["payload"]["node"]] == entry
                else:
                    q,expected = family.reply_own100_h8(xx)
                    calls += 1
                    assert (q,expected) == (q8,child)
                    index = family.pair.index(xx)
                    usage[index] += 1
                    max_after_h8 = max(max_after_h8,child["remaining"])
                if child["mode"] == "book":
                    replay_finite(child,(p,xp))
                else:
                    assert child["mode"] == "pure" and child["remaining"] == 0
                digest.update(d.encoded([p,q7,xp,q8,child]))
            if n%16 == 0:
                progress("guard_bindings",ghost=ghost,parents=n,actual_calls=calls)
        assert len(usage) == 6216 and set(usage.values()) == {2} and sum(usage.values()) == 12432
        expected_ordered = Counter(s.pair.parsed_counts(pair_report["ordered_finite_bindings_by_round"],9))
        for r,count in single_nodes.items():
            if r >= 8:
                expected_ordered[r+1] += (125-2*r)*count
        assert ordered == expected_ordered
        pair_depth = pair_report["source_response_depth"]
        assert max_reply == max(pair_depth,family.single_depth) and max_after_h8 == pair_depth-1

        # Continued pure play ignores O lines and reaches the full board. These
        # fixtures also take a deepest finite branch in each source origin.
        start_roots = [family.single_x,ownbase|{family.pair.variables[0]}]
        if family.pair.late:
            deepest = max(family.pair.late,key=lambda i:(family.pair.late_depths[i],-i))
            two = sorted(family.pair.roots[deepest]-ownbase)
            start_roots.append(ownbase|{two[0]})
        else:
            start_roots.append(ownbase|{family.pair.variables[-1]})
        for number,x7 in enumerate(start_roots):
            q,policy = family.reply(x7)
            history = []
            pending = next(iter(family.pair.roots[deepest]-x7)) if number == 2 and family.pair.late else None
            while policy["mode"] != "DRAW":
                x,o = s.pair.cells(policy["x"]),s.pair.cells(policy["o"])
                free = sorted(d.BOARD-x-o)
                if pending is not None:
                    xp = pending
                elif policy["mode"] == "book" and policy["remaining"] > 1:
                    catalog = family.single_catalog if policy["guard_origin"] == "owned91" else family.pair.catalog
                    choices = [(catalog.depths[d.encoded(row[1])],-int(k),int(k))
                               for k,row in policy["payload"]["node"]["book"].items() if isinstance(row[1],dict)]
                    xp = max(choices)[2]
                else:
                    xp = free[-1] if number%2 else free[0]
                pending = None
                assert xp in free
                q,child = family.step(policy,xp)
                calls += 1
                assert not any(line <= s.pair.cells(child["x"]) for line in lines)
                if child["mode"] == "pure":
                    check_pure(child,s.pair.cells(child["x"]),s.pair.cells(child["o"]))
                    flat_checks += 1
                history.append([xp,q,child["mode"],child["remaining"]])
                policy = child
                assert len(history) <= 56
            assert len(history) == 56 and policy["remaining"] == 0
            assert s.pair.cells(policy["x"])|s.pair.cells(policy["o"]) == d.BOARD
            plays.append({"initial_x7":sorted(x7),"source_result":"DRAW",
                          "history_sha256":hashlib.sha256(d.encoded(history)).hexdigest(),"calls":len(history)})
        assert s.input_pins(ghost) == pins
    assert runtime.state() == original_state
    try:
        with runtime.bounded_runtime():
            with runtime.bounded_runtime():
                raise LookupError("restoration probe")
    except LookupError:
        pass
    assert runtime.state() == original_state and s.input_pins(ghost) == pins
    report = {
        "format":s.FORMAT,"ghost":ghost,"complete_guard_source":True,
        "complete_early104_source":False,"complete_third":False,
        "original_base_x5":sorted(base),"before_o6":sorted(before),
        "own100_H7_parents":113,"own100_H8_pair_states":6216,
        "owned91_finite_nodes_by_round":s.pair.count_map(single_nodes),
        "owned91_pure_terminals_by_round":s.pair.count_map(single_terminals),
        "ordered_initial_H7_H8_bindings":12543,
        "ordered_finite_bindings_by_round":s.pair.count_map(ordered),
        "max_reply_remaining":max_reply,"max_own100_h8_remaining":max_after_h8,
        "maximum_source_handoff_round":7+max_reply,
        "pair_source_freshly_replayed":bool(replay_pair),
        "all_final_terminals_flat_pure":True,"virtual_OWIN_never_accepted":True,
        "virtual_O_win_positions":virtual_wins,"actual_source_calls":calls,
        "fresh_owned91_and_continuation_checks":flat_checks,
        "pure_full_board_plays":plays,"binding_sha256":digest.hexdigest(),
        "runtime_restoration_checked":True,"proof_inputs":pins}
    progress("guard_complete",ghost=ghost,seconds=time.monotonic()-started,
             actual_calls=calls,max_reply_remaining=max_reply)
    return report


if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument("--ghost",type=int,choices=(63,123),required=True)
    parser.add_argument("--reuse-completed-pair",action="store_true")
    a = parser.parse_args()
    report = run(a.ghost,not a.reuse_completed_pair)
    d.atomic(s.folder(a.ghost)/"verified.json",report)
    assert s.completed_receipt(a.ghost) == report
    family = s.GuardFamily(a.ghost)
    family.pin_check()
    print(json.dumps({"complete_guard_source":True,"ghost":a.ghost,
                      "receipt":d.meta(s.folder(a.ghost)/"verified.json")},sort_keys=True))
