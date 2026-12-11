"""Fresh all-position proof and actual one-response interface gate.

No discovery program, native coverage kernel, search catalogue, saved matching,
or candidate bitmap is imported as a proof. The normalized selectors identify
a literal original only; every actual final board is independently checked.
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
    from . import fiber_source as s
else:
    import fiber_source as s
d, runtime, proof = s.d, s.runtime, s.proof


def independent_lines():
    coordinates = [(p//25,p//5 % 5,p % 5) for p in range(125)]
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
    live = [line for line in lines if not line & o]
    assert not any(line <= x for line in live)
    holes = {next(iter(line-x)) for line in live if len(line & x) == 4}
    tails = [line-x for line in live if len(line & x) == 3]
    assert len(holes) <= 1
    assert not any(a != b and a & b for i,a in enumerate(tails) for b in tails[:i])
    return holes


def progress(phase, **values):
    print(json.dumps({"phase":phase,**values,**runtime.collect_and_check()},
                     sort_keys=True),flush=True)


def update(digest, value):
    digest.update(d.encoded(value))


def run(frame,root):
    root = Path(root).resolve()
    started = time.monotonic()
    pins = s.proof_inputs(frame,root)
    original_state = runtime.state()
    seen, distinct, usage = set(), set(), Counter()
    direct_digest, ordered_digest = hashlib.sha256(), hashlib.sha256()
    forced = {}
    calls = first_checks = continuation_calls = virtual_O_win_positions = start_calls = 0
    full_board_plays = []
    with runtime.bounded_runtime():
        lines = independent_lines()
        family = s._RawFamily(frame,root)
        base, before = family.base,family.before
        variables = tuple(sorted(d.BOARD-base-before))
        assert len(variables) == 112 and variables == family.variables
        roots = tuple(base | {variables[i],variables[j]}
                      for j in range(1,len(variables)) for i in range(j))
        assert len(roots) == 6216 and len(set(roots)) == 6216
        assert roots == family.roots
        for index,x in enumerate(roots):
            holes = tactical(x,before,lines)
            if holes:
                forced[index] = next(iter(holes))
            token = family.coverage[index]
            if token not in seen:
                # A cold setup forces every retained original's five local
                # games to be replayed using this run's exact recurrence.
                proof.v.local_setup.cache_clear()
                seen.add(token)
                first_checks += 1
            q,policy = family.reply(x)
            o = before | {q}
            assert q in d.BOARD-x-before and (not holes or holes == {q})
            assert policy["mode"] == "pure" and policy["remaining"] == 0
            assert policy["x"] == sorted(x) and policy["o"] == sorted(o)
            assert len(x) == len(o) == 8 and not x & o and s.flat(policy["certificate"])
            proof.v.check_cert(set(x),set(o),policy["certificate"])
            calls += 1
            virtual_O_win_positions += any(line <= o for line in lines)
            update(direct_digest,[index,sorted(x),q,policy["certificate"]])
            if (index+1) % 128 == 0:
                progress("fresh_H8",frame=frame,positions=index+1,originals=len(seen))
        assert first_checks == len(family.rows)
        assert len(forced) == d.FRAMES[frame][2]
        assert forced == family.domain["forced"]
        progress("fresh_H8_done",frame=frame,positions=6216,originals=first_checks)

        for n,p in enumerate(variables,1):
            x7 = base | {p}
            assert not tactical(x7,before,lines)
            parent = family.start(x7)
            start_calls += 1
            assert parent["mode"] == "book" and parent["remaining"] == 1
            assert parent["x"] == sorted(x7) and parent["o"] == sorted(before)
            assert parent["frame"] == frame
            assert len(parent["node"]["book"]) == 111 and parent["node"]["unknown"] == []
            for xp in sorted(d.BOARD-x7-before):
                q,child = family.step(parent,xp)
                xx,oo = s.cells(child["x"]),s.cells(child["o"])
                assert q in d.BOARD-x7-before-{xp}
                assert xx == x7 | {xp} and oo == before | {q}
                assert len(xx) == len(oo) == 8 and not xx & oo
                assert child["mode"] == "pure" and child["remaining"] == 0
                assert s.flat(child["certificate"]) and not any(line <= xx for line in lines)
                index = family.index(xx)
                usage[index] += 1
                distinct.add((tuple(sorted(xx)),tuple(sorted(oo)),d.encoded(child["certificate"])))
                update(ordered_digest,[p,xp,q,child["certificate"]])
                calls += 1
            if n % 16 == 0:
                progress("actual_H7_H8",frame=frame,parents=n,bindings=sum(usage.values()))
        assert len(usage) == len(distinct) == 6216
        assert set(usage) == set(range(6216)) and set(usage.values()) == {2}
        assert sum(usage.values()) == 12432

        # Execute pure continuation, including past virtual O wins, all the
        # way to the full-board boundary. The ordinary caller would stop at
        # a real O win; these source tests deliberately retain pure semantics.
        for style,p in (("smallest",variables[0]),("largest",variables[-1]),
                        ("alternating",variables[len(variables)//2])):
            policy = family.start(base | {p})
            start_calls += 1
            steps = o_wins = 0
            while policy["mode"] != "DRAW":
                x,o = s.cells(policy["x"]),s.cells(policy["o"])
                available = sorted(d.BOARD-x-o)
                assert available and len(x) == len(o) and not x & o
                xp = available[-1] if style == "largest" or (style == "alternating" and steps % 2) else available[0]
                q,child = family.step(policy,xp)
                xx,oo = s.cells(child["x"]),s.cells(child["o"])
                assert xx == x | {xp} and not any(line <= xx for line in lines)
                if q is None:
                    assert child["mode"] == "DRAW" and oo == o and xx | oo == d.BOARD
                    assert len(xx) == 63 and len(oo) == 62
                else:
                    assert q in d.BOARD-xx-o and oo == o | {q}
                    assert child["mode"] == "pure" and child["remaining"] == 0
                    assert s.flat(child["certificate"])
                    o_wins += any(line <= oo for line in lines)
                policy = child
                steps += 1
                continuation_calls += 1
                assert steps <= 56
            assert steps == 56
            full_board_plays.append({"style":style,"initial_extra":p,"source_calls":steps,
                                     "full_board_no_X_win":True,
                                     "positions_with_virtual_O_win":o_wins})
        progress("fiber_complete",frame=frame,source_calls=calls+start_calls,
                 continuation_calls=continuation_calls)
    assert runtime.state() == original_state
    # Explicitly test nested exceptional exit without modifying proof data.
    class DeliberateExit(Exception):
        pass
    try:
        with runtime.bounded_runtime():
            with runtime.bounded_runtime():
                raise DeliberateExit()
    except DeliberateExit:
        pass
    assert runtime.state() == original_state
    assert pins == s.proof_inputs(frame,root)
    report = {
        "format":s.FORMAT, "frame":frame, "complete_source":True, "complete_third":False,
        "base_x6":sorted(base), "before_o7":sorted(before),
        "H7_parents":112, "H8_states":6216, "quiet_H8":6216-len(forced),
        "forced_H8":len(forced), "forced_replies":{str(i):q for i,q in sorted(forced.items())},
        "retained_originals":first_checks, "fresh_actual_H8_certificates":6216,
        "ordered_H7_H8_bindings":12432, "actual_H7_H8_callbacks":12432,
        "each_unordered_H8_occurs_exactly_twice":True,
        "all_H8_terminals_flat_pure":True, "source_response_depth":1,
        "maximum_source_handoff_round":8, "actual_source_calls":calls+start_calls+continuation_calls,
        "source_start_calls":start_calls, "all_future_pure_moves_executed":False,
        "H8_positions_with_virtual_O_win":virtual_O_win_positions,
        "virtual_O_wins_ignored":True, "pure_continuation_calls":continuation_calls,
        "full_board_plays":full_board_plays,
        "runtime_restored_after_normal_and_nested_exception":True,
        "candidate_bitmap_is_not_a_proof_premise":True,
        "discovery_code_imported":False, "prior_source_theorems_used":False,
        "direct_binding_sha256":direct_digest.hexdigest(),
        "ordered_binding_sha256":ordered_digest.hexdigest(),
        "proof_inputs":pins}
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
