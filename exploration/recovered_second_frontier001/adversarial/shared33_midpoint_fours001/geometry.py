"""Independent exact midpoint single-four and post-block domains."""
if not __debug__:
    raise RuntimeError("Assertions required")
from itertools import combinations, product
from math import comb

BOARD = frozenset(range(125))
BASE = frozenset((1, 33, 63, 93))
BEFORE = frozenset((0, 3, 24, 31, 62, 124))
VARIABLES = tuple(sorted(BOARD - BASE - BEFORE))
RANK = {p: i for i, p in enumerate(VARIABLES)}
assert len(VARIABLES) == 115 and comb(115, 3) == 246905

def lines():
    out = set()
    for d in product((-1, 0, 1), repeat=3):
        if next((v for v in d if v), 0) != 1:
            continue
        for a in product(range(5), repeat=3):
            if all(0 <= a[j] + 4*d[j] < 5 for j in range(3)):
                out.add(frozenset(25*(a[0]+k*d[0])+5*(a[1]+k*d[1])+a[2]+k*d[2]
                                  for k in range(5)))
    assert len(out) == 109 and all(len(e) == 5 for e in out)
    assert all(len(a & b) <= 1 for a, b in combinations(out, 2))
    return tuple(sorted(out, key=lambda e: tuple(sorted(e))))

LINES = lines()

def cells(raw):
    assert isinstance(raw, (list, tuple, set, frozenset))
    assert all(type(p) is int and p in BOARD for p in raw)
    out = frozenset(raw)
    assert len(out) == len(raw)
    return out

def won(x):
    return any(e <= x for e in LINES)

def holes(x, o):
    return frozenset(next(iter(e-x)) for e in LINES if not e & o and len(e & x) == 4)

def quiet(x, o):
    if won(x) or holes(x, o):
        return False
    tails = [e-x for e in LINES if not e & o and len(e & x) == 3]
    return not any(a & b for a, b in combinations(tails, 2))

def index_of(raw):
    x = cells(raw)
    assert len(x) == 7 and BASE <= x and not x & BEFORE
    ranks = sorted(RANK[p] for p in x-BASE)
    assert len(ranks) == 3
    return sum(comb(p, k) for k, p in enumerate(ranks, 1))

def four_roots():
    live = [e for e in LINES if not e & BEFORE]
    # With only three variable X marks, this also rules out X wins and quiet forks.
    assert max(len(e & BASE) for e in live) == 1
    out = {}
    for line in live:
        for h in sorted(line-BASE):
            x = BASE | (line-{h})
            if len(x) > 7:
                continue
            assert len(x) == 7 and not x & BEFORE and h not in x
            assert not won(x) and holes(x, BEFORE) == {h}
            index = index_of(x)
            row = {"index": index, "x7": sorted(x), "reply": h}
            assert index not in out or out[index] == row
            out[index] = row
    assert len(out) == 56
    return dict(sorted(out.items()))

ROOTS = four_roots()

def geometry():
    actual = set()
    for row in ROOTS.values():
        x, o = cells(row["x7"]), BEFORE | {row["reply"]}
        legal = BOARD-x-o
        assert len(legal) == 111
        for xp in legal:
            xx = x | {xp}
            assert quiet(xx, o)
            actual.add((tuple(sorted(xx)), tuple(sorted(o))))
    assert len(actual) == 6216
    return {"base_x": sorted(BASE), "before_o6": sorted(BEFORE),
            "raw_H7_positions": 246905, "single_four_roots": 56,
            "ordered_H8_children": 6216, "distinct_actual_H8_boards": 6216,
            "every_post_block_H8_quiet": True, "roots": list(ROOTS.values())}

def check_manifest(value):
    assert value["format"] == "QUIET33-MIDPOINT-SINGLE-FOUR-DOMAIN-V1"
    assert value["base_x"] == sorted(BASE) and value["before_o6"] == sorted(BEFORE)
    assert value["variables"] == list(VARIABLES) and value["degree"] == 3
    assert value["raw_positions"] == 246905 and value["single_four_positions"] == 56
    assert value["quiet_positions"] == 246849 and value["fork_positions"] == value["x_wins"] == 0
    expected = [{"rank": r["index"], "x": r["x7"], "forced_o7": r["reply"]}
                for r in ROOTS.values()]
    assert value["roots"] == expected
    observed = value["observed_unknown_four_ranks"]
    assert len(observed) == len(set(observed)) == 44 and set(observed) <= set(ROOTS)
    return geometry()
