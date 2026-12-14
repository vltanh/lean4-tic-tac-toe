"""Exact domains for the conditional early-124 continuation."""
from itertools import product
from math import comb

BOARD = frozenset(range(125))


def _lines():
    result = set()
    for direction in product((-1, 0, 1), repeat=3):
        if direction == (0, 0, 0) or next(t for t in direction if t) < 0:
            continue
        starts = [range(5) if t == 0 else (0,) if t == 1 else (4,)
                  for t in direction]
        for start in product(*starts):
            result.add(frozenset(sum((start[j] + t * direction[j]) * (25, 5, 1)[j]
                                    for j in range(3)) for t in range(5)))
    assert len(result) == 109
    return tuple(sorted(result, key=lambda line: tuple(sorted(line))))


LINES = _lines()
B = frozenset((1, 121, 124))
O3 = frozenset((0, 31, 62))
O4 = O3 | {120}
O5 = O4 | {4}
N6 = O5 | {91}
A = B | {33}
Q = N6 | {93}
C = B | {91, 93}
D = B | {4}

FRAMES = {
    'late93': (A | {93}, N6),
    'early91_main': (B | {91}, O5 | {93}),
    'early4_main': (D, O4 | {64, 91}),
    'early4_91': (D | {91}, O4 | {64, 93}),
    'early4_64': (D | {64}, O4 | {34, 93}),
    'early91_axis_main': (C, O5 | {63, 92}),
    'early91_axis92': (C | {92}, O5 | {63, 90}),
    'early91_axis9290': (C | {92, 90}, O5 | {63, 94}),
    'early91_axis63': (C | {63}, O5 | {33, 92}),
    'early91_axis6392': (C | {63, 92}, O5 | {33, 90}),
    'early4_9193_axis': (D | {91, 93}, O4 | {64, 63, 92}),
    'early4_9193_axis92': (D | {91, 92, 93}, O4 | {64, 63, 90}),
    'early4_64_93_h8': (D | {64, 93}, O4 | {34, 91, 104}),
}


def won(x):
    return any(line <= x for line in LINES)


def holes(x, o):
    return {next(iter(line - x)) for line in LINES
            if not line & o and len(line & x) == 4}


def live_max(x, o):
    return max((len(line & x) for line in LINES if not line & o), default=0)


def normal_motion(p):
    """Involution taking the public pair-1,121 family to (A,Q)."""
    sigma = (0, 3, 2, 1, 4)
    return 25 * sigma[p // 25] + 5 * sigma[p // 5 % 5] + 4 - sigma[p % 5]


def corner_motion(p):
    """Swap the first two coordinates; this exchanges cells 24 and 104."""
    return 25 * (p // 5 % 5) + 5 * (p // 25) + p % 5


def image(x, motion=normal_motion):
    return frozenset(motion(p) for p in x)


def first_blocks():
    result = set()
    for line in LINES:
        if line & O5:
            continue
        for h in line - B:
            x = B | (line - {h})
            if len(x) == 6:
                assert not x & O5 and holes(x, O5) == {h}
                assert not line & {33, 91, 93}
                assert live_max(x, O5 | {h}) <= 2
                result.add((tuple(sorted(x)), h))
    assert len(result) == 32
    return tuple(sorted(result))


def late_blocks():
    result = set()
    for line in LINES:
        if line & Q:
            continue
        for h in line - A:
            x = A | (line - {h})
            if len(x) == 7:
                assert 93 not in x and h not in x | Q
                assert holes(x, N6) == {h}
                assert live_max(x, N6 | {h}) <= 2
                result.add((tuple(sorted(x)), h))
    assert len(result) == 48
    return tuple(sorted(result))


def verify_parameters():
    assert all(len(a & b) <= 1 for i, a in enumerate(LINES) for b in LINES[:i])
    for motion in (normal_motion, corner_motion):
        assert {motion(p) for p in BOARD} == BOARD
        assert all(motion(motion(p)) == p for p in BOARD)
        assert {image(line, motion) for line in LINES} == set(LINES)
    assert image({1, 93, 120, 121}) == A
    assert image({0, 4, 31, 33, 62, 91, 124}) == Q
    assert live_max(B, O4) == 1 and live_max(A, Q) == 1
    totals = {}
    for name, (base, before) in FRAMES.items():
        degree = len(before) + 1 - len(base)
        assert degree in (1, 2, 3) and not base & before
        assert not won(base) and not won(before)
        assert live_max(base, before) + degree < 5
        totals[name] = comb(125 - len(base) - len(before), degree)
    assert len(first_blocks()) == 32 and len(late_blocks()) == 48
    return totals
