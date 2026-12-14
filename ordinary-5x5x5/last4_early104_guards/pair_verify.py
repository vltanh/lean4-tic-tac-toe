"""Fresh finite pure-source and actual-interface gate.

Selectors are only original-row references. Every direct H8 matching and every
flat terminal is checked on its actual occupied sets, independently of the
candidate coverage kernel. All ordered source calls are bound to those leaves.
"""
if not __debug__:
    raise RuntimeError("Assertions required.")
from collections import Counter
from itertools import combinations
from pathlib import Path
import argparse
import hashlib
import json
import resource
import time
if __package__:
    from . import pair_source as s
else:
    import pair_source as s
d,runtime,proof = s.d,s.runtime,s.proof

def independent_lines():
    coordinates = [(p//25,p//5%5,p%5) for p in range(125)]
    lines = set()
    for a,b in combinations(range(125),2):
        aa,bb = coordinates[a],coordinates[b]
        delta = tuple(bb[j]-aa[j] for j in range(3))
        if not all(v in (-4,0,4) for v in delta):
            continue
        line = frozenset(sum((aa[j]+k*delta[j]//4)*(25,5,1)[j]
                             for j in range(3)) for k in range(5))
        assert len(line) == 5 and line <= d.BOARD
        lines.add(line)
    assert len(lines) == 109
    assert lines == set(d.LINES) == set(map(frozenset,proof.v.LINES))
    return tuple(sorted(lines,key=lambda e:tuple(sorted(e))))

def tactical(x,o,lines):
    live = [line for line in lines if not line&o]
    assert not any(line <= x for line in live)
    holes = {next(iter(line-x)) for line in live if len(line&x) == 4}
    tails = [line-x for line in live if len(line&x) == 3]
    assert len(holes) <= 1
    # Quiet forks are admitted only by a freshly checked actual defense.
    return holes

def progress(phase,**values):
    print(json.dumps({"phase":phase,**values,**runtime.collect_and_check()},
                     sort_keys=True),flush=True)

def update(digest,value):
    digest.update(d.encoded(value))

def pure(policy,x,o):
    assert policy["mode"] == "pure" and policy["remaining"] == 0
    assert policy["x"] == sorted(x) and policy["o"] == sorted(o)
    assert len(x) == len(o) and not x&o and s.flat(policy["certificate"])
    assert not proof.v.won(x)
    proof.v.check_cert(set(x),set(o),policy["certificate"])

def run(frame,root):
    root = Path(root).resolve()
    started = time.monotonic()
    pins = s.proof_inputs(frame,root)
    original_state = runtime.state()
    seen,distinct,usage = set(),set(),Counter()
    source_digest,ordered_digest,terminal_digest = hashlib.sha256(),hashlib.sha256(),hashlib.sha256()
    forced,quiet_forks = {},set()
    calls = first_checks = start_calls = continuation_calls = virtual_O_win_positions = dispatch_parents = 0
    nodes,terminals,ordered = Counter(),Counter(),Counter()
    full_board_plays = []
    with runtime.bounded_runtime():
        lines = independent_lines()
        family = s._RawFamily(frame,root)
        base,before = family.base,family.before
        variables = tuple(sorted(d.BOARD-base-before))
        assert len(variables) == 112 and variables == family.variables
        roots = tuple(base|{variables[i],variables[j]}
                      for j in range(1,len(variables)) for i in range(j))
        assert len(roots) == len(set(roots)) == 6216 and roots == family.roots
        assert set(family.late) == {i for i,t in enumerate(family.coverage) if not t}

        def check_node(index,node,x,o,path=()):
            assert isinstance(node,dict) and set(node) == {"x","o","book","unknown"}
            assert node["x"] == sorted(x) and node["o"] == sorted(o) and node["unknown"] == []
            assert len(x) == len(o) and 8 <= len(x) <= 61 and not x&o
            assert not any(line <= x for line in lines)
            entries = s.indexed(node["book"])
            assert set(entries) == d.BOARD-x-o and len(entries) == 125-2*len(x)
            nodes[len(x)] += 1
            depth = 1
            for xp in sorted(entries):
                row = entries[xp]
                assert isinstance(row,list) and len(row) == 2
                q,entry = row
                assert type(q) is int and q in d.BOARD-x-o-{xp}
                xx,oo = x|{xp},o|{q}
                holes = tactical(xx,o,lines)
                assert not holes or holes == {q}
                if s.flat(entry):
                    proof.v.check_cert(set(xx),set(oo),entry)
                    terminals[len(xx)] += 1
                else:
                    depth = max(depth,1+check_node(index,entry,xx,oo,path+(xp,)))
                update(terminal_digest,[index,list(path),sorted(x),xp,q,entry])
            assert depth <= 62-len(x)
            return depth

        def replay_finite(policy,path):
            x,o = s.cells(policy["x"]),s.cells(policy["o"])
            assert policy["mode"] == "book" and 1 <= policy["remaining"] <= 62-len(x)
            for xp in sorted(d.BOARD-x-o):
                q,child = family.step(policy,xp)
                xx,oo = s.cells(child["x"]),s.cells(child["o"])
                assert type(q) is int and q in d.BOARD-x-o-{xp}
                assert xx == x|{xp} and oo == o|{q}
                assert not any(line <= xx for line in lines)
                assert child["remaining"] < policy["remaining"]
                ordered[len(xx)] += 1
                expected = policy["node"]["book"][str(xp)]
                if child["mode"] == "pure":
                    assert child["remaining"] == 0 and [q,child["certificate"]] == expected
                else:
                    assert child["mode"] == "book" and child["remaining"] >= 1
                    assert [q,child["node"]] == expected
                    replay_finite(child,path+(xp,))
                update(ordered_digest,[list(path),xp,q,child])

        for index,x in enumerate(roots):
            holes = tactical(x,before,lines)
            if holes:
                forced[index] = next(iter(holes))
            elif d.status(x,before)["fork"]:
                quiet_forks.add(index)
            q,policy = family.reply(x)
            o = before|{q}
            assert type(q) is int and q in d.BOARD-x-before and (not holes or holes == {q})
            assert policy["x"] == sorted(x) and policy["o"] == sorted(o)
            assert len(x) == len(o) == 8 and not x&o
            token = family.coverage[index]
            if token:
                if token not in seen:
                    proof.v.local_setup.cache_clear()
                    seen.add(token)
                    first_checks += 1
                pure(policy,x,o)
                terminals[8] += 1
            else:
                assert index in family.late
                assert policy["mode"] == "book" and policy["frame"] == frame
                assert policy["node"] == family.late[index]["node"]
                depth = check_node(index,policy["node"],x,o)
                assert depth == policy["remaining"] == family.late_depths[index]
            calls += 1
            virtual_O_win_positions += any(line <= o for line in lines)
            update(source_digest,[index,q,policy])
            if (index+1)%128 == 0:
                progress("fresh_sources",frame=frame,H8=index+1,
                         pure_terminals=s.count_map(terminals),originals=len(seen))
        assert first_checks == len(family.rows)
        assert terminals[8] == 6216-len(family.late)
        assert nodes == family.catalog.node_counts
        assert Counter({k:v for k,v in terminals.items() if k > 8}) == family.catalog.terminal_counts
        s.validate_tree_counts(nodes,{k:v for k,v in terminals.items() if k > 8},8,len(family.late))
        assert len(forced) == 15 and forced == family.domain["forced"]
        assert len(quiet_forks) == 4
        progress("fresh_sources_done",frame=frame,pure_terminals=s.count_map(terminals),originals=first_checks)

        affected = set().union(*(roots[i]-base for i in family.late)) if family.late else set()
        assert affected == family.late_markers
        for n,p in enumerate(variables,1):
            x7 = base|{p}
            assert not tactical(x7,before,lines)
            parent = family.start(x7)
            start_calls += 1
            assert parent["x"] == sorted(x7) and parent["o"] == sorted(before)
            assert parent["frame"] == frame
            if p in affected:
                assert parent["mode"] == "dispatch" and parent["remaining"] == family.marker_depth[p]
                assert set(parent) == {"mode","remaining","frame","x","o"}
                dispatch_parents += 1
            else:
                assert parent["mode"] == "book" and parent["remaining"] == 1
                assert len(parent["node"]["book"]) == 111 and parent["node"]["unknown"] == []
            for xp in sorted(d.BOARD-x7-before):
                q,child = family.step(parent,xp)
                xx,oo = s.cells(child["x"]),s.cells(child["o"])
                assert q in d.BOARD-x7-before-{xp}
                assert xx == x7|{xp} and oo == before|{q}
                index = family.index(xx)
                assert (q,child) == family.reply(xx)
                assert child["remaining"] < parent["remaining"]
                if index in family.late:
                    assert child["mode"] == "book" and child["remaining"] == family.late_depths[index]
                    replay_finite(child,(p,xp))
                else:
                    assert child["mode"] == "pure" and child["remaining"] == 0
                    assert s.flat(child["certificate"]) and not any(line <= xx for line in lines)
                usage[index] += 1
                distinct.add(d.encoded(child))
                update(ordered_digest,[p,xp,q,child])
                calls += 1
            if n%16 == 0:
                progress("actual_H7_H8",frame=frame,parents=n,H8_bindings=sum(usage.values()),
                         finite_bindings=s.count_map(ordered))
        assert len(usage) == len(distinct) == 6216
        assert set(usage) == set(range(6216)) and set(usage.values()) == {2}
        assert sum(usage.values()) == 12432
        assert ordered == Counter({r+1:2*(125-2*r)*count for r,count in nodes.items()})
        assert dispatch_parents == len(affected)

        fixtures = [("smallest",variables[0],None),("largest",variables[-1],None)]
        if family.late:
            deepest = max(family.late,key=lambda i:(family.late_depths[i],-i))
            extras = sorted(roots[deepest]-base)
            fixtures.append(("deepest_then_alternating",extras[0],extras[1]))
        else:
            fixtures.append(("alternating",variables[len(variables)//2],None))
        for style,p,first in fixtures:
            policy = family.start(base|{p})
            start_calls += 1
            steps = o_wins = finite_children = 0
            while policy["mode"] != "DRAW":
                x,o = s.cells(policy["x"]),s.cells(policy["o"])
                available = sorted(d.BOARD-x-o)
                assert available and len(x) == len(o) and not x&o
                if first is not None and steps == 0:
                    xp = first
                elif policy["mode"] == "book" and policy["remaining"] > 1:
                    choices = [(family.catalog.depths[d.encoded(row[1])],-int(k),int(k))
                               for k,row in policy["node"]["book"].items() if isinstance(row[1],dict)]
                    xp = max(choices)[2]
                else:
                    xp = available[-1] if style == "largest" or ("alternating" in style and steps%2) else available[0]
                assert xp in available
                q,child = family.step(policy,xp)
                xx,oo = s.cells(child["x"]),s.cells(child["o"])
                assert xx == x|{xp} and not any(line <= xx for line in lines)
                if q is None:
                    assert child["mode"] == "DRAW" and oo == o and xx|oo == d.BOARD
                    assert len(xx) == 63 and len(oo) == 62
                else:
                    assert q in d.BOARD-xx-o and oo == o|{q}
                    assert child["remaining"] < policy["remaining"] or policy["remaining"] == child["remaining"] == 0
                    if child["mode"] == "pure":
                        pure(child,xx,oo)
                    else:
                        assert child["mode"] == "book" and child["remaining"] >= 1
                        finite_children += 1
                    o_wins += any(line <= oo for line in lines)
                policy = child
                steps += 1
                continuation_calls += 1
                assert steps <= 56
            assert steps == 56
            if first is not None:
                assert finite_children >= family.late_depths[deepest]
            full_board_plays.append({"style":style,"initial_extra":p,
                                    "first_arrival":first,"source_calls":steps,
                                    "finite_children":finite_children,"full_board_no_X_win":True,
                                    "positions_with_virtual_O_win":o_wins})
        progress("fiber_complete",frame=frame,
                 source_calls=calls+start_calls+sum(ordered.values())+continuation_calls)
    assert runtime.state() == original_state
    try:
        with runtime.bounded_runtime():
            with runtime.bounded_runtime():
                raise LookupError("restoration probe")
    except LookupError:
        pass
    assert runtime.state() == original_state and pins == s.proof_inputs(frame,root)
    report = {
        "format":s.FORMAT,"frame":frame,"complete_source":True,"complete_third":False,
        "base_x6":sorted(base),"before_o7":sorted(before),"H7_parents":112,"H8_states":6216,
        "quiet_H8":6216-len(forced)-len(quiet_forks),"forced_H8":len(forced),
        "quiet_forks_H8":len(quiet_forks),"quiet_fork_indices":sorted(quiet_forks),
        "forced_replies":{str(i):q for i,q in sorted(forced.items())},
        **family.summary(),"ordered_finite_bindings_by_round":s.count_map(ordered),
        "H7_dispatch_parents":dispatch_parents,"H7_flat_book_parents":112-dispatch_parents,
        "retained_originals":first_checks,"ordered_H7_H8_bindings":12432,
        "actual_H7_H8_callbacks":12432,"each_unordered_H8_occurs_exactly_twice":True,
        "raw_zero_keys_equal_late_registry":True,"all_final_terminals_flat_pure":True,
        "actual_source_calls":calls+start_calls+sum(ordered.values())+continuation_calls,
        "source_start_calls":start_calls,"all_future_pure_moves_executed":False,
        "H8_positions_with_virtual_O_win":virtual_O_win_positions,
        "virtual_O_wins_ignored":True,"pure_continuation_calls":continuation_calls,
        "full_board_plays":full_board_plays,
        "runtime_restored_after_normal_and_nested_exception":True,
        "candidate_bitmap_is_not_a_proof_premise":True,"discovery_code_imported":False,
        "prior_source_theorems_used":False,"source_binding_sha256":source_digest.hexdigest(),
        "finite_terminal_binding_sha256":terminal_digest.hexdigest(),
        "ordered_binding_sha256":ordered_digest.hexdigest(),"proof_inputs":pins}
    performance = {"seconds":time.monotonic()-started,
                   "peak_rss_kib":resource.getrusage(resource.RUSAGE_SELF).ru_maxrss,
                   **runtime.collect_and_check()}
    return report,performance


if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument("--frame",choices=sorted(d.FRAMES),required=True)
    parser.add_argument("--root",type=Path)
    parser.add_argument("--report",type=Path)
    args = parser.parse_args()
    root = args.root or s.folder(args.frame)
    report,performance = run(args.frame,root)
    output = (args.report or Path(root)/"verified.json").resolve()
    assert output not in {(d.ROOT/name).resolve() for name in report["proof_inputs"]}
    raw = d.encoded(report)
    if output.exists():
        assert output.read_bytes() == raw
    else:
        d.atomic(output,report,immutable=True)
    print(json.dumps({"complete_source":True,"complete_third":False,"frame":args.frame,
                      "receipt":str(output),"sha256":hashlib.sha256(raw).hexdigest(),
                      **performance},sort_keys=True),flush=True)
