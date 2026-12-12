#!/usr/bin/env python3
"""Mandatory independent geometry, ordinary-terminal and persistence preflight."""
if not __debug__:
    raise RuntimeError("Assertions required")
import argparse
import json
from pathlib import Path
import tempfile
import time
from authority import HERE, authority


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--manifest-sha256", required=True)
    parser.add_argument("--report", type=Path, required=True)
    args = parser.parse_args()
    _, pins = authority(args.manifest_sha256)
    import verify
    from search import Attack, Budget
    geometry = json.loads((HERE / "geometry.json").read_bytes())
    census = verify.geometry_check(geometry)
    nodes = {}
    def add(x, o, kind, play, **extra):
        node = {"x": verify.mask(x), "o": verify.mask(o),
                "kind": kind, "play": play, **extra}
        ident = verify.node_id(node)
        nodes[ident] = node
        return ident
    x8 = {25, 50, 75, 5, 10, 15, 26, 27}
    o8 = {39, 44, 54, 64, 74, 89, 94, 99}
    x9, o9 = x8 | {28}, o8 | {29}
    fork = add(x9, o9, "fork", 0, tips=[20, 100])
    force = add(x8, o8, "force", 28, hole=29, child=fork)
    free = set(range(125)) - x9 - o8
    children = {}
    for q in sorted(free):
        children[str(q)] = fork if q == 29 else add(x9, o8 | {q}, "win", 29)
    branch = add(x8, o8, "branch", 28, children=children)
    checked = verify.Checker(nodes)
    assert checked.check(fork) == 2 and checked.check(force) == 3
    assert checked.check(branch) == 3 and len(children) == 108
    immediate = add({0, 1, 2, 3}, {5, 6, 7, 8}, "win", 4)
    assert verify.Checker(nodes).check(immediate) == 1  # X wins before O's tip9.
    mutation_checks = 0
    def must_reject(bad):
        nonlocal mutation_checks
        tree = dict(nodes)
        ident = verify.node_id(bad)
        tree[ident] = bad
        try:
            verify.Checker(tree).check(ident)
        except (AssertionError, KeyError, ValueError):
            mutation_checks += 1
        else:
            raise AssertionError("Malformed proof accepted")
    bad = {**nodes[branch], "children": dict(children)}
    bad["children"].pop(next(iter(bad["children"])))
    must_reject(bad)
    bad = {**nodes[force], "child": immediate}
    must_reject(bad)
    bad_o = {29, 30, 31, 32, 33, 39, 44, 54, 64}
    must_reject({**nodes[fork], "o": verify.mask(bad_o)})  # O can finish34.
    must_reject({**nodes[fork], "tips": [20, 20]})
    must_reject({**nodes[immediate], "x": verify.mask({0, 1, 2, 3, 10}),
                 "o": verify.mask({5, 6, 7, 8, 9})})
    trace = geometry["regressions"]["greedy_counterplay"]["trace"]
    x, o = set(), set()
    for i, p in enumerate(trace):
        assert p not in x | o and not verify.won(x) and not verify.won(o)
        if i % 2 == 0:
            x.add(p)
            assert not verify.won(x) and not verify.finishers(o, x)
        else:
            tips = verify.finishers(x, o)
            if tips:
                expected = min(tips)
            else:
                scores = {q: sum(2 ** len(line & x) for line in verify.LINES
                                 if q in line and not line & o)
                          for q in set(range(125)) - x - o}
                expected = min(scores, key=lambda q: (-scores[q], q))
            assert expected == p
            o.add(p)
    assert verify.finishers(x, o) == {109, 123} and not verify.finishers(o, x)
    core = geometry["regressions"]["core_counterexample"]
    x, o = set(), set()
    for i, (p, q) in enumerate(zip(core["x"], core["o"])):
        assert p not in x | o and not verify.won(x) and not verify.won(o)
        x.add(p)
        assert not verify.won(x) and q not in x | o
        o.add(q)
        assert verify.won(o) == (i == 6)
    with tempfile.TemporaryDirectory(prefix="center-attack-preflight-") as folder:
        journal = Path(folder) / "positive.jsonl"
        engine = Attack(geometry, journal)
        before = trace[:50]
        xa = sum(1 << p for p in before[::2])
        oa = sum(1 << p for p in before[1::2])
        engine.preferred[(xa, oa)] = [124]
        result = engine.attempt(xa, oa, 2, 8, 1, 5, 10000)
        assert result["status"] == "PROVED_X_WIN"
        assert engine.checker.check(result["root"]) == 2
        full_before = journal.read_bytes()
        with journal.open("ab") as stream:
            stream.write(b'{"incomplete":')
        restored = Attack(geometry, journal)
        resumed = restored.replay()
        assert resumed["trailing_bytes"] and journal.read_bytes() == full_before
        assert restored.nodes == engine.nodes
        interrupted = Attack(geometry, journal, stopped=lambda: True)
        try:
            interrupted.replay()
        except Budget:
            pass
        else:
            raise AssertionError("Replay interruption was not honored")
        assert interrupted.recovered_bytes == 0 and journal.read_bytes() == full_before
        # Stop/depth limits never become losses or full-game refutations.
        halted = Attack(geometry, Path(folder) / "halted.jsonl", stopped=lambda: True)
        unknown = halted.attempt(1 << 62, 1 << 0, 31, 8, 1, 1, 100)
        assert unknown["status"] == "UNKNOWN" and unknown["root"] is None
    assert authority(args.manifest_sha256)[1] == pins
    report = {"format": "CENTER-X-PILOT-PREFLIGHT-V1", "preflight_passed": True,
              "input_pins": pins, "geometry": census,
              "ordinary_fixture_nodes": len(nodes), "general_reply_fixture": 108,
              "mutation_rejections": mutation_checks, "journal_prefix_replay": True,
              "greedy_policy_trace_only": True, "core_ordinary_owin_observed": True,
              "no_opening_search_or_result": True}
    assert not args.report.exists()
    args.report.parent.mkdir(parents=True, exist_ok=True)
    args.report.write_text(json.dumps(report, sort_keys=True, indent=2) + "\n")
    print(json.dumps({k:v for k,v in report.items() if k != "input_pins"}, sort_keys=True), flush=True)


if __name__ == "__main__":
    main()
