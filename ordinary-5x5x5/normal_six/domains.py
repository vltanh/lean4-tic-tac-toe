"""The complete nonwinning seven-X domain against the fixed normal O6."""
from itertools import combinations
from pathlib import Path
import sys

if not __debug__:
    raise RuntimeError('Run with assertions enabled.')

CASE = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(CASE))
from three_round.verify import LINES as RAW_LINES

BOARD = frozenset(range(125))
A = frozenset((1, 120))
C = frozenset((0, 4, 33, 62, 91, 124))
Q = C | {31}
ENDPOINTS = frozenset((31, 93))
LINES = tuple(sorted(map(frozenset, RAW_LINES), key=lambda e: tuple(sorted(e))))


def won(x):
    return any(e <= x for e in LINES)


def holes(x, o):
    return {next(iter(e-x)) for e in LINES if not e & o and len(e & x) == 4}


def position(x7):
    values = tuple(x7)
    assert all(type(p) is int and p in BOARD for p in values)
    x = frozenset(values)
    assert len(x) == len(values) == 7 and A <= x and not x & C and not won(x)
    return x


def classify(x7):
    x = position(x7)
    owned = x & ENDPOINTS
    if owned == ENDPOINTS:
        return 'both_inner', None
    if owned == {93}:
        return 'normal_seventh', None
    if owned == {31}:
        return 'inner_seventh', None
    hs = holes(x, C)
    assert len(hs) <= 1
    if not hs or hs == {31}:
        return 'normal_counter', 31
    h, = hs
    if h == 93:
        return 'endpoint93', h
    fours = [e for e in LINES if not e & C and e-x == {h}]
    assert len(fours) == 1
    line, = fours
    assert not line & ENDPOINTS
    return ('clean_forced_companions' if line & A else 'nonstar_companions'), h


def four_roots():
    for e in LINES:
        if e & C:
            continue
        for h in sorted(e-A):
            core = A | (e-{h})
            if len(core) > 7:
                continue
            for filler in combinations(sorted(BOARD-core-C-{h}), 7-len(core)):
                yield core | frozenset(filler), e, h


def winning_roots():
    result = set()
    for e in LINES:
        if e & C:
            continue
        core = A | e
        if len(core) > 7:
            continue
        for filler in combinations(sorted(BOARD-core-C), 7-len(core)):
            result.add(core | frozenset(filler))
    assert len(result) == 740
    return result
