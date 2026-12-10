"""Exact X31-only geometry and all source-exclusion predecessor domains."""
from collections import Counter
from functools import lru_cache
from itertools import combinations
from pathlib import Path
import sys

if not __debug__:
    raise RuntimeError('Run with assertions enabled.')

HERE = Path(__file__).resolve().parent
CASE = HERE.parent
sys.path.insert(0, str(CASE))
from three_round.verify import LINES as RAW_LINES

BOARD = frozenset(range(125))
A = frozenset((1, 120))
C = frozenset((0, 4, 33, 62, 91, 124))
RANK = (0, 3, 2, 1, 4)
F3 = tuple(25*RANK[p//25]+5*RANK[p//5 % 5]+RANK[p % 5] for p in range(125))
LINES = tuple(sorted(map(frozenset, RAW_LINES), key=lambda e: tuple(sorted(e))))


def image(x, mapping=F3):
    return frozenset(mapping[p] for p in x)


def holes(x, o):
    return {next(iter(e-x)) for e in LINES if not e & o and len(e & x) == 4}


def won(x):
    return any(e <= x for e in LINES)


assert len(LINES) == 109 and len(set(LINES)) == 109
assert {image(e) for e in LINES} == set(LINES)
assert all(F3[F3[p]] == p for p in BOARD) and image(C) == C

B = A | {31}
O = C | {93}
Q = C | {31}
CANONICAL = frozenset((3, 93, 120))
VARIABLES = tuple(sorted(BOARD-B-O))
assert len(VARIABLES) == 115 and image(B, F3) == CANONICAL and image(O, F3) == Q
assert all(e & C or len(e & B) <= 1 for e in LINES)


@lru_cache(maxsize=1)
def winning_seventh():
    result = set()
    for e in LINES:
        if e & O:
            continue
        needed = e-B
        if len(needed) > 4:
            continue
        for filler in combinations(sorted(set(VARIABLES)-needed), 4-len(needed)):
            result.add(B | needed | frozenset(filler))
    assert len(result) == 10
    return frozenset(result)


@lru_cache(maxsize=1)
def current_fours():
    rows = {}
    for e in LINES:
        if e & C:
            continue
        for h in sorted(e-B):
            core = B | (e-{h})
            if 93 in core or len(core) > 7:
                continue
            for filler in combinations(sorted(BOARD-core-C-{93, h}), 7-len(core)):
                x = core | frozenset(filler)
                assert len(x) == 7 and not won(x) and holes(x, C) == {h}
                key = tuple(sorted(x))
                assert key not in rows
                rows[key] = {'x7': list(key), 'hole': h, 'line': sorted(e),
                             'kind': 'endpoint' if h == 93 else ('star' if e & B else 'nonstar')}
    assert len(rows) == 4714
    assert Counter(r['kind'] for r in rows.values()) == {'endpoint': 4, 'star': 4440, 'nonstar': 270}
    return tuple(rows[key] for key in sorted(rows))


@lru_cache(maxsize=1)
def double_fours():
    live = [e for e in LINES if not e & O]
    rows = {}
    for e, f in combinations(live, 2):
        for h in sorted(e-B):
            for k in sorted(f-B):
                if h == k:
                    continue
                core = B | (e-{h}) | (f-{k})
                if core & (O | {h, k}) or len(core) > 8:
                    continue
                for filler in combinations(sorted(BOARD-core-O-{h, k}), 8-len(core)):
                    x = core | frozenset(filler)
                    assert len(x) == 8 and not won(x)
                    hs = holes(x, O)
                    assert hs == {h, k}
                    key = tuple(sorted(x))
                    rows[key] = {'x8': list(key), 'holes': sorted(hs)}
    assert len(rows) == 18
    return tuple(rows[key] for key in sorted(rows))


@lru_cache(maxsize=1)
def quiet_guards():
    rows = {}
    forced = []
    for row in double_fours():
        x8 = frozenset(row['x8'])
        for p in sorted(x8-B):
            x7 = x8-{p}
            hs = holes(x7, C)
            if not hs:
                key = tuple(sorted(x7))
                assert key not in rows
                rows[key] = {'x7': list(key), 'fork': p, 'holes': row['holes']}
            else:
                assert len(hs) == 1 and hs < set(row['holes'])
                forced.append((tuple(sorted(x7)), next(iter(hs)), p))
    assert len(rows) == 18 and len(forced) == len(set(forced)) == 72
    assert Counter(row['fork'] for row in rows.values()) == {6: 9, 26: 9}
    return tuple(rows[key] for key in sorted(rows))



def position(x7):
    values = tuple(x7)
    assert all(type(p) is int and p in BOARD for p in values)
    x = frozenset(values)
    assert len(values) == len(x) == 7 and B <= x and not x & O and not won(x)
    return x
