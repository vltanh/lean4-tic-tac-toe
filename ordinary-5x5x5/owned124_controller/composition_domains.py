"""Literal domain and symmetry for the owned124 fifth composition."""
if not __debug__:
    raise RuntimeError('Assertions required')
from itertools import combinations
from owned124_sources import domains as d

BOARD, B, O5, R, LINES = d.BOARD, d.B, d.O5, d.R, d.LINES
A = O5 - {20}
O6 = O5 | {104}
U = B | {4}
XY = tuple(25 * (p // 5 % 5) + 5 * (p // 25) + p % 5 for p in range(125))
IDENTITY = tuple(range(125))


def image(raw, swapped):
    assert type(swapped) is bool
    return frozenset(XY[p] if swapped else p for p in raw)


def holes(x, o):
    return {next(iter(line - x)) for line in LINES if not line & o and len(line & x) == 4}


def maximum(x, o):
    return max((len(line & x) for line in LINES if not line & o), default=0)


def targets():
    return frozenset(B | frozenset(pair) for pair in combinations(sorted(BOARD - B - A), 2))


def normalized(raw, known):
    x = frozenset(raw)
    assert len(x) == 5 and B <= x and not x & A and x not in known
    if not x & {20, 104}:
        swapped, y = False, x
    else:
        assert not x & {24, 100}
        swapped, y = True, image(x, True)
    assert 4 not in y and not y & {20, 104}
    assert not d.won(y) and not holes(y, O5)
    return y, swapped


assert image(B, True) == B and image(A, True) == A
assert {image(line, True) for line in LINES} == set(LINES)
assert all(XY[XY[p]] == p for p in BOARD)
