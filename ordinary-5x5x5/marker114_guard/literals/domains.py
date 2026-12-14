"""Exact finite marker114 guard obligations; no source truth is assumed."""
if not __debug__:
    raise RuntimeError("Assertions required")

from collections import Counter
from itertools import combinations
from pathlib import Path
import sys

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
CASE = ROOT / "ordinary-5x5x5"
sys.path[:0] = [str(CASE), str(CASE / "strategy_extensions")]
from early81_guard import proof

BOARD = frozenset(range(125))
F = frozenset((0, 1, 91, 114))
D = frozenset((4, 20, 33, 43, 62))
R = frozenset((41, 83, 104))
SELECTED_O = D | {41, 83}
SMALL_O = D | {104}
OWNS_X = F | {31, 104}
OWNS_O = D | {78}
LINES = proof.lines()


def unsafe(x, o):
    return proof.v.won(x) or bool(proof.holes(x, o, LINES)) or proof.fork(x, o, LINES)


def selected104():
    result = set()
    for pair in combinations(sorted(BOARD-F-D-R), 2):
        x = F | set(pair)
        if proof.holes(x, D, LINES):
            continue
        assert not proof.v.won(x) and not proof.fork(x, D, LINES)
        bad = [g for g in sorted(R) if unsafe(x | {g}, D | (R-{g}))]
        assert len(bad) <= 1
        if bad and bad[0] != 104:
            result.add(frozenset(x | {104}))
    assert len(result) == 6 and all(not unsafe(x, SELECTED_O) for x in result)
    return tuple(sorted(result, key=lambda x: tuple(sorted(x))))


def small():
    shared = F | {41, 83}
    result = {frozenset(shared | {p}): "shared" for p in BOARD-shared-SMALL_O}
    for u in (41, 83):
        mate, = {41, 83}-{u}
        for pair in combinations(sorted(BOARD-F-{u}-SMALL_O-{mate}), 2):
            x = frozenset(F | {u} | set(pair))
            if unsafe(x, SMALL_O | {mate}):
                assert x not in result
                result[x] = "literal" + str(u)
    assert Counter(result.values()) == {"shared": 113, "literal41": 6, "literal83": 6}
    assert all(not proof.v.won(x) and len(proof.holes(x, SMALL_O, LINES)) <= 1 for x in result)
    return result


def owns31():
    result = tuple(sorted(BOARD-OWNS_X-OWNS_O))
    assert len(result) == 113
    assert all(not proof.v.won(OWNS_X | {p}) for p in result)
    return result
