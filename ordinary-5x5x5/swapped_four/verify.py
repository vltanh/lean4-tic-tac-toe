"""Independent compact proof of the swapped early double-body-block branch.

The main continuation uses a finite table of ordinary handoffs. Early
interruptions and tactical fours use complete nested response books. Forced
O wins are justified directly, without expanding redundant terminal rows.
"""
from itertools import combinations
from math import comb
from pathlib import Path
import gzip
import json
import sys
import time
ROOT = Path(__file__).resolve().parents[1]
HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(ROOT))
from three_round import verify as v
LINESETS = tuple(frozenset(line) for line in v.LINES)

X5 = frozenset({1, 4, 57, 91, 124})
O5 = frozenset({0, 24, 31, 33, 62})
BOARD = v.BOARD
FOURS = {(34, 64): 94, (34, 94): 64, (64, 94): 34}
MAIN_X = X5 | {81}
MAIN_O = O5 | {100, 43}


def load(path):
    def unique(pairs):
        result = dict(pairs)
        assert len(result) == len(pairs), "Duplicate JSON key"
        return result
    opener = gzip.open if str(path).endswith(".gz") else open
    with opener(path, "rt") as source:
        return json.load(source, object_pairs_hook=unique)


def finishes(x, o):
    return {p for line in LINESETS if not line & o and len(line & x) == 4
            for p in line - x}


def check_main(table):
    assert set(table) == {"base_x", "base_o", "variables", "degree", "supports", "coverage"}
    x, o = v.cells(table["base_x"]), v.cells(table["base_o"])
    assert x == MAIN_X and o == MAIN_O and not x & o
    assert not v.won(x) and not v.won(o)
    assert type(table["degree"]) is int and table["degree"] == 2
    variables = table["variables"]
    assert v.cells(variables) == BOARD-x-o and variables == sorted(variables)
    ids = table["coverage"]
    assert isinstance(ids, list) and len(ids) == comb(len(variables), 2) == 6216
    rows = table["supports"]
    assert isinstance(rows, list)
    parsed = []
    for row in rows:
        assert isinstance(row, list) and len(row) == 3
        final_o = v.cells(row[0])
        assert o < final_o and len(final_o) == len(o)+1 and not x & final_o
        axis, masks = row[1:]
        assert type(axis) is int and axis in range(3)
        assert isinstance(masks, list) and len(masks) == 5
        assert all(type(m) is int and 0 <= m < 1 << 25 for m in masks)
        local, _ = v.local_setup(frozenset(final_o), axis, tuple(masks))
        assert not local & (x | final_o)
        parsed.append((final_o, [axis, masks]))
    assert all(type(i) is int and 0 <= i <= len(rows) for i in ids)
    checked = 0
    for j, b in enumerate(variables):
        for i in range(j):
            a = variables[i]
            # These three pairs make an ordinary X four before the proposed
            # forcing move. The frontend routes them to explicit tail books.
            if (a, b) in FOURS:
                continue
            token = ids[i+comb(j, 2)]
            assert token > 0, ("Missing main handoff", a, b)
            xx = x | {a, b}
            assert not v.won(xx)
            oo, cert = parsed[token-1]
            assert not xx & oo
            v.check_cert(xx, oo, cert)
            checked += 1
    assert checked == 6213
    print("Verified", checked, "required main handoffs; three tactical pairs use separate books.", flush=True)


def transform(p):
    permutation = (1, 0, 2, 4, 3)
    return 25*permutation[p//25] + 5*permutation[p//5%5] + 4-permutation[p%5]


def verify(data):
    assert __debug__, "Assertions required"
    assert set(data) == {"format", "main", "early", "fours"}
    assert data["format"] == "fivecube-swapped-four-v1"
    critical = load(ROOT / "critical_five/strategy.json.gz")
    v.verify_node(critical, ({31, 34, 52, 120, 124}, {0, 4, 33, 62, 91}))
    check_main(data["main"])
    early, fours = data["early"], data["fours"]
    assert set(early) == {"43", "81", "100"}
    for a in (43, 81, 100):
        q = 20 if a == 100 else 100
        v.verify_node(early[str(a)], (set(X5 | {a}), set(O5 | {q})))
    assert set(fours) == {f"{a},{b}" for a, b in FOURS}
    for (a, b), q in FOURS.items():
        v.verify_node(fours[f"{a},{b}"], (set(X5 | {a, b}), set(O5 | {100, q})))

    counts = {"main": 0, "early": 0, "four": 0}
    main_variables = set(data["main"]["variables"])
    for a in BOARD-X5-O5:
        q = 20 if a == 100 else 100
        xx6, oo6 = X5 | {a}, O5 | {q}
        assert q in BOARD-X5-O5-{a} and not v.won(xx6) and not v.won(oo6)
        for b in BOARD-xx6-oo6:
            xx7 = xx6 | {b}
            assert not v.won(xx7)
            if a == 100 or a in {43, 81} or b in {43, 81}:
                e = a if a in {43, 81, 100} else b
                other = b if e == a else a
                node = early[str(e)]
                assert v.cells(node["x"]) | {other} == xx7
                assert v.cells(node["o"]) == oo6
                assert str(other) in node["book"]
                counts["early"] += 1
                continue
            pair = tuple(sorted((a, b)))
            if finishes(xx7, oo6):
                assert pair in FOURS
                node = fours[f"{pair[0]},{pair[1]}"]
                assert v.cells(node["x"]) == xx7
                assert v.cells(node["o"]) == oo6 | {FOURS[pair]}
                counts["four"] += 1
                continue
            assert {a, b} <= main_variables and 43 in BOARD-xx7-oo6
            oo7 = oo6 | {43}
            assert 81 in BOARD-xx7-oo7
            # Consequently X cannot win on its next move. Every choice
            # except 81 permits the immediate ordinary O win at 81.
            assert max(len(line & xx7) for line in LINESETS if not line & oo7) <= 3
            assert v.won(oo7 | {81})
            assert xx7 | {81} == MAIN_X | {a, b} and oo7 == MAIN_O
            assert pair not in FOURS
            counts["main"] += 1
    assert counts == {"main": 12426, "early": 563, "four": 6}

    # The O4/O5 order change preserves every nonexceptional continuation.
    x4, o3 = frozenset({1, 4, 57, 91}), frozenset({0, 33, 62})
    o4 = o3 | {31}
    assert 31 in BOARD-x4-o3
    assert {transform(p) for p in BOARD} == BOARD
    assert {frozenset(map(transform, line)) for line in LINESETS} == set(LINESETS)
    assert {transform(p) for p in x4 | {93}} == v.cells(critical["x"])
    assert {transform(p) for p in o4 | {124}} == v.cells(critical["o"])
    forced = 0
    for a in BOARD-x4-o4:
        xx5 = x4 | {a}
        assert not v.won(xx5)
        if a == 124:
            assert xx5 == X5 and o4 | {24} == O5
            continue
        oo5 = o4 | {124}
        assert 124 not in xx5 | o4
        if a == 93:
            continue
        assert 93 in BOARD-xx5-oo5 and v.won(oo5 | {93})
        for b in BOARD-xx5-oo5:
            xx6 = xx5 | {b}
            assert not v.won(xx6)
            if b != 93:
                assert 93 in BOARD-xx6-oo5 and v.won(oo5 | {93})
            else:
                mapped = {transform(p) for p in xx6}
                assert mapped == v.cells(critical["x"]) | {transform(a)}
                assert str(transform(a)) in critical["book"]
            forced += 1
    assert forced == 115*115
    print("Verified swapped exception frontend:", counts,
          "; all 115 X6 and 113 X7 choices covered.", flush=True)
    print("Verified O4=31 reduction from X4={1,4,57,91}, O3={0,33,62}:",
          "all 117 X5 choices and", forced, "forced-or-critical X6 branches.", flush=True)
    assert v.max_round <= 9, "The published nine-round bound was exceeded"
    print("Nested books:", v.nodes, "nodes,", v.terminals, "leaves; maximum round", max(v.max_round, 8), flush=True)


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Assertions required")
    start = time.monotonic()
    path = Path(sys.argv[1]) if len(sys.argv) > 1 else HERE / "strategy.json.gz"
    verify(load(path))
    print("Verification seconds", round(time.monotonic()-start, 2), flush=True)
