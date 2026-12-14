"""Fresh exact public gate for the five named last4 literal sources."""
if not __debug__:
    raise RuntimeError("Assertions are required.")
import argparse
from copy import deepcopy
import hashlib
from itertools import product
import json
from pathlib import Path
import resource
import time
if __package__:
    from . import domains as d
    from . import runtime
    from . import source as s
else:
    import domains as d
    import runtime
    import source as s

def independent_lines():
    lines = set()
    for base in product(range(5), repeat=3):
        for delta in product((-1, 0, 1), repeat=3):
            if delta == (0, 0, 0):
                continue
            cells = []
            for k in range(5):
                point = tuple(base[j]+k*delta[j] for j in range(3))
                if not all(0 <= c < 5 for c in point):
                    break
                cells.append(25*point[0]+5*point[1]+point[2])
            if len(cells) == 5:
                lines.add(frozenset(cells))
    assert len(lines) == 109
    return lines

def run():
    started = time.monotonic()
    pins = s.proof_inputs()
    before_runtime = runtime.state()
    counts = {"entry_bindings": 0, "book_steps": 0, "direct_checks": 0,
              "full_play_calls": 0, "full_board_draws": 0}
    source_rows = []
    with runtime.bounded_runtime():
        v = s.proof.v
        lines = independent_lines()
        assert lines == {frozenset(line) for line in v.LINES}
        family = s._RawFamily()
        assert family.inputs == pins
        for name in d.NAMES:
            item = d.ENTRIES[name]
            x, before = d.cells(item["x"]), d.cells(item["before"])
            q = item["reply"]; o = before | {q}
            assert not any(line <= x or line <= before for line in lines)
            assert q in d.BOARD-x-before and len(x) == len(o)
            policy = family.start(name)
            assert policy["literal"] == name and policy["reply"] == q
            assert policy["x"] == sorted(x) and policy["o"] == sorted(o)
            assert policy["remaining"] == (1 if item["kind"] == "book" else 0)
            frozen = deepcopy(policy)
            if item["kind"] == "book":
                assert policy["mode"] == "book"
                node = policy["node"]
                assert node == family.books[name]
                v.verify_node(node, (set(x), set(o)))
                choices = sorted(d.BOARD-x-o)
                assert len(choices) == 113
                for xp in choices:
                    assert not any(line <= x | {xp} for line in lines)
                    reply, child = family.step(policy, xp)
                    assert type(reply) is int and reply in d.BOARD-x-o-{xp}
                    assert child["mode"] == "pure" and child["remaining"] == 0
                    assert child["literal"] == name and child["reply"] == reply
                    assert child["x"] == sorted(x | {xp})
                    assert child["o"] == sorted(o | {reply})
                    assert s.flat(child["certificate"])
                    assert policy == frozen
                    counts["book_steps"] += 1
            else:
                assert policy["mode"] == "pure" and s.flat(policy["certificate"])
                v.check_cert(set(x), set(o), policy["certificate"])
                counts["direct_checks"] += 1
            counts["entry_bindings"] += 1
            source_rows.append({"name": name, "x": sorted(x), "before_o": sorted(before),
                                "reply": q, "mode": policy["mode"],
                                "remaining": policy["remaining"]})
            runtime.collect_and_check()
        assert (v.nodes, v.terminals, v.max_round) == (3, 339, 7)
        assert counts["entry_bindings"] == 5 and counts["book_steps"] == 339
        assert counts["direct_checks"] == 2

        # Pure policies remain playable after a virtual O line.  Both fixtures
        # deliberately continue to the full board, exercising the final None.
        for name in d.NAMES:
            for reverse in (False, True):
                policy = family.start(name)
                calls = 0
                while True:
                    x, o = d.cells(policy["x"]), d.cells(policy["o"])
                    available = d.BOARD-x-o
                    assert available and not any(line <= x for line in lines)
                    xp = max(available) if reverse else min(available)
                    previous = deepcopy(policy)
                    q, child = family.step(policy, xp)
                    assert policy == previous and child["x"] == sorted(x | {xp})
                    calls += 1
                    counts["full_play_calls"] += 1
                    assert calls <= 57
                    if q is None:
                        assert child["mode"] == "DRAW" and child["remaining"] == 0
                        assert child["reply"] is None and child["o"] == sorted(o)
                        assert set(child["x"]) | set(child["o"]) == set(d.BOARD)
                        assert len(child["x"]) == 63 and len(child["o"]) == 62
                        assert not any(line <= set(child["x"]) for line in lines)
                        counts["full_board_draws"] += 1
                        break
                    assert type(q) is int and q in d.BOARD-x-o-{xp}
                    assert child["o"] == sorted(o | {q})
                    assert child["mode"] == "pure" and child["remaining"] == 0
                    assert s.flat(child["certificate"])
                    policy = child
                runtime.collect_and_check()
        assert counts["full_board_draws"] == 10
        family.pin_check()
    assert runtime.state() == before_runtime
    assert pins == s.proof_inputs()
    report = {
        "format": s.FORMAT,
        "complete_source": True,
        "complete_last4_prefix": False,
        "empty_board_claimed": False,
        "literal_names": list(d.NAMES),
        "literal_entries": 5,
        "H6_books": 3,
        "H7_direct": 2,
        "flat_terminal_positions": 341,
        "actual_book_step_bindings": 339,
        "maximum_source_handoff_round": 7,
        "all_terminal_certificates_flat_pure": True,
        "fresh_public_source_replay": True,
        "virtual_OWIN_accepted": False,
        "full_board_draw_fixtures": 10,
        "full_board_fixture_calls": counts["full_play_calls"],
        "runtime_restored": True,
        "entries": source_rows,
        "unknown": [],
        "proof_inputs": pins,
    }
    performance = {"seconds": time.monotonic()-started,
                   "peak_rss_kib": resource.getrusage(resource.RUSAGE_SELF).ru_maxrss}
    return report, performance

def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--report", type=Path,
                        help="Write the deterministic receipt to a new file; default is read-only.")
    args = parser.parse_args()
    report, performance = run()
    raw = json.dumps(report, sort_keys=True, indent=2)+"\n"
    if args.report is not None:
        args.report.parent.mkdir(parents=True, exist_ok=True)
        with args.report.open("x") as stream:
            stream.write(raw)
    print("LAST4_FIVE_LITERAL_RECEIPT "+json.dumps(report, sort_keys=True), flush=True)
    print(json.dumps({**performance, "receipt_sha256": hashlib.sha256(raw.encode()).hexdigest()},
                     sort_keys=True), flush=True)

if __name__ == "__main__":
    main()
