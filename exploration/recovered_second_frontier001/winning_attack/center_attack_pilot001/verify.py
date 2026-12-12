#!/usr/bin/env python3
"""Independent ordinary X-win DAG checker. No discovery module is imported."""
if not __debug__:
    raise RuntimeError("Assertions required")
import argparse
from collections import Counter
import hashlib
from itertools import product
import json
from pathlib import Path

SIZE = 125
CENTER = 62
O_REPS = (0, 1, 2, 7, 12)


def build_lines():
    board = set(product(range(5), repeat=3))
    found = set()
    for direction in product((-1, 0, 1), repeat=3):
        if not any(direction) or next(t for t in direction if t) < 0:
            continue
        for start in board:
            end = tuple(start[i] + 4 * direction[i] for i in range(3))
            if end in board:
                found.add(frozenset(25 * (start[0] + t * direction[0])
                                    + 5 * (start[1] + t * direction[1])
                                    + start[2] + t * direction[2] for t in range(5)))
    assert len(found) == 109 and all(len(line) == 5 for line in found)
    return tuple(sorted(found, key=lambda line: tuple(sorted(line))))


LINES = build_lines()


def won(marks):
    return any(line <= marks for line in LINES)


def finishers(own, other):
    return {next(iter(line - own)) for line in LINES
            if not line & other and len(line - own) == 1}


def encoded(value):
    assert isinstance(value, str)
    n = int(value, 16)
    assert 0 <= n < 1 << SIZE and hex(n) == value
    return frozenset(i for i in range(SIZE) if n >> i & 1)


def mask(cells):
    return hex(sum(1 << i for i in cells))


def canonical(node):
    return json.dumps(node, sort_keys=True, separators=(",", ":")).encode()


def node_id(node):
    return hashlib.sha256(canonical(node)).hexdigest()


class Checker:
    def __init__(self, nodes):
        assert isinstance(nodes, dict) and len(nodes) <= 50000
        self.nodes = nodes
        self.depths = {}
        self.active = set()
        self.kinds = Counter()

    def child(self, ident, x, o):
        assert isinstance(ident, str) and ident in self.nodes
        child = self.nodes[ident]
        assert child["x"] == mask(x) and child["o"] == mask(o), "Wrong child board"
        return self.check(ident)

    def check(self, ident):
        if ident in self.depths:
            return self.depths[ident]
        assert ident in self.nodes and ident not in self.active, "Missing/cyclic child"
        node = self.nodes[ident]
        assert isinstance(node, dict) and node_id(node) == ident
        common = {"x", "o", "kind", "play"}
        extra = {"win": set(), "fork": {"tips"}, "force": {"hole", "child"},
                 "branch": {"children"}}
        kind = node["kind"]
        assert kind in extra and set(node) == common | extra[kind]
        x, o = encoded(node["x"]), encoded(node["o"])
        assert not x & o and len(x) == len(o)
        assert not won(x) and not won(o), "A completed game cannot continue"
        p = node["play"]
        assert type(p) is int and 0 <= p < SIZE and p not in x | o
        after = x | {p}
        self.active.add(ident)
        if kind == "win":
            assert won(after)
            depth = 1
        else:
            assert not won(after)
            free = set(range(SIZE)) - after - o
            assert free and not finishers(o, after), "O can win before the claimed continuation"
            if kind == "fork":
                tips = node["tips"]
                assert isinstance(tips, list) and len(tips) == 2
                assert all(type(q) is int for q in tips)
                assert tips == sorted(set(tips)) and set(tips) <= free
                assert all(won(after | {q}) for q in tips)
                for q in free:
                    assert any(r != q for r in tips)
                depth = 2
            elif kind == "force":
                q = node["hole"]
                assert type(q) is int and q in free and won(after | {q})
                # Every other legal O reply loses to the immediate X move q;
                # the no-O-finisher test above includes those replies.
                depth = 1 + self.child(node["child"], after, o | {q})
            else:
                children = node["children"]
                assert isinstance(children, dict)
                assert set(children) == {str(q) for q in free}, "Incomplete O reply coverage"
                depth = 1 + max(self.child(children[str(q)], after, o | {q})
                                for q in sorted(free))
        assert depth <= 63 - len(x)
        self.active.remove(ident)
        self.depths[ident] = depth
        self.kinds[kind] += 1
        return depth

    def all(self):
        for ident in self.nodes:
            self.check(ident)
        return {"nodes": len(self.nodes), "kinds": dict(sorted(self.kinds.items())),
                "maximum_remaining_x_moves": max(self.depths.values(), default=0)}


def geometry_check(raw):
    assert raw["line_count"] == 109 and raw["motion_count"] == 192
    lines = {tuple(sorted(line)) for line in LINES}
    assert {tuple(sorted(line)) for line in raw["lines"]} == lines
    motions = raw["motions"]
    assert len(motions) == 192 and len({tuple(p) for p in motions}) == 192
    for perm in motions:
        assert sorted(perm) == list(range(SIZE)) and perm[CENTER] == CENTER
        assert {tuple(sorted(perm[i] for i in line)) for line in LINES} == lines
    roots = raw["roots"]
    assert [r["o"][0] for r in roots] == list(O_REPS)
    all_o, total_x2 = set(), 0
    for root in roots:
        b = root["o"][0]
        assert root["x"] == [CENTER] and root["o"] == [b] and root["turn"] == "X"
        orbit = set(root["orbit"])
        assert not all_o & orbit
        all_o |= orbit
        assert orbit == {p[b] for p in motions}
        assert {w["cell"] for w in root["orbit_witnesses"]} == orbit
        for witness in root["orbit_witnesses"]:
            assert motions[witness["motion"]][b] == witness["cell"]
        stabilizer = [p for p in motions if p[b] == b]
        assert len(stabilizer) == root["stabilizer_size"]
        x2 = set()
        for entry in root["x2_orbits"]:
            rep = entry["representative"]
            orbit2 = set(entry["orbit"])
            assert rep == min(orbit2) and not orbit2 & x2
            assert orbit2 == {p[rep] for p in stabilizer}
            assert {w["cell"] for w in entry["witnesses"]} == orbit2
            for witness in entry["witnesses"]:
                perm = motions[witness["motion"]]
                assert perm[b] == b and perm[rep] == witness["cell"]
            x2 |= orbit2
        assert x2 == set(range(SIZE)) - {CENTER, b}
        total_x2 += len(root["x2_orbits"])
    assert all_o == set(range(SIZE)) - {CENTER} and total_x2 == 147
    return {"lines": 109, "motions": 192, "first_o_replies": 124,
            "first_o_orbits": 5, "x2_orbit_representatives": total_x2}


def proof_check(raw):
    assert raw["format"] == "CENTER-X-ORDINARY-WIN-DAG-V1"
    b = raw["o_representative"]
    assert type(b) is int and b in O_REPS
    checker = Checker(raw["nodes"])
    report = checker.all()
    root = raw["root"]
    if root is None:
        status = "UNKNOWN"
        depth = None
    else:
        assert checker.nodes[root]["x"] == hex(1 << CENTER)
        assert checker.nodes[root]["o"] == hex(1 << b)
        depth = checker.check(root)
        status = "PROVED_X_WIN"
    assert raw["status"] == status
    return {**report, "o_representative": b, "status": status,
            "root_remaining_x_moves": depth, "root_certificate": root,
            "complete_center_opening_claimed": False,
            "scope": "A proved root concerns this single first-O orbit only."}


def aggregate(paths, geometry):
    assert len(paths) == 5
    geometry_check(geometry)
    reports, seen = [], set()
    for path in paths:
        raw = json.loads(Path(path).read_bytes())
        report = proof_check(raw)
        assert report["status"] == "PROVED_X_WIN"
        assert report["o_representative"] not in seen
        seen.add(report["o_representative"])
        reports.append(report)
    assert seen == set(O_REPS)
    return {"format": "CENTER-X-ORDINARY-ALL-ORBITS-EXTERNAL-CHECK-V1",
            "all_124_first_o_replies_proved": True,
            "center_x_forced_win": True, "ordinary_game": True,
            "proofs": reports, "proof_boundary": "Independent Python DAG and exact motion checks; not a Lean replay."}


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--proof", type=Path)
    parser.add_argument("--aggregate", nargs=5, type=Path)
    parser.add_argument("--geometry", type=Path)
    parser.add_argument("--report", type=Path, required=True)
    args = parser.parse_args()
    assert bool(args.proof) != bool(args.aggregate)
    if args.aggregate:
        assert args.geometry
        result = aggregate(args.aggregate, json.loads(args.geometry.read_bytes()))
    else:
        result = proof_check(json.loads(args.proof.read_bytes()))
    assert not args.report.exists()
    args.report.write_text(json.dumps(result, sort_keys=True, indent=2) + "\n")
    print(json.dumps(result, sort_keys=True), flush=True)
