"""Exact domain of the complete both-inner seventh-round family."""
from itertools import combinations, product
from math import comb

BOARD = frozenset(range(125))
B = frozenset((1, 31, 93, 120))
O = frozenset((0, 4, 33, 62, 91, 124))
VARIABLES = tuple(sorted(BOARD - B - O))
RANK = {p: i for i, p in enumerate(VARIABLES)}
TOTAL = comb(len(VARIABLES), 3)


def geometry():
    lines = set()
    for direction in product((-1, 0, 1), repeat=3):
        if next((a for a in direction if a), 0) != 1:
            continue
        for start in product(range(5), repeat=3):
            if all(0 <= a + 4 * b < 5 for a, b in zip(start, direction)):
                lines.add(frozenset(sum((start[j] + t * direction[j]) * (25, 5, 1)[j]
                                        for j in range(3)) for t in range(5)))
    assert len(lines) == 109
    assert all(len(e) == 5 for e in lines)
    assert all(len(a & b) <= 1 for a, b in combinations(lines, 2))
    return tuple(sorted(lines, key=lambda e: tuple(sorted(e))))


LINES = geometry()


def won(x):
    return any(line <= x for line in LINES)


def holes(x, o):
    return {next(iter(line - x)) for line in LINES
            if not line & o and len(line & x) == 4}


def position(x7):
    points = list(x7)
    assert len(points) == len(set(points)) == 7
    assert all(type(p) is int and p in BOARD for p in points)
    x = frozenset(points)
    assert B <= x and not x & O and not won(x)
    return x


def index(x7):
    x = position(x7)
    extra = sorted(x - B)
    assert len(extra) == 3
    result = sum(comb(RANK[p], j + 1) for j, p in enumerate(extra))
    assert 0 <= result < TOTAL
    return result


def four_roots():
    result = {}
    for line in LINES:
        if line & O or len(line & B) != 1:
            continue
        for hole in line - B:
            x = B | (line - {hole})
            key = tuple(sorted(x))
            assert len(x) == 7 and key not in result
            assert not won(x) and holes(x, O) == {hole}
            result[key] = hole
    assert len(result) == 56
    return result


def prefix_exclusions():
    """Unreachable under one earlier policy; all remain covered by this theorem."""
    a, o5 = frozenset((1, 120)), O - {124}
    result = set()
    for line in LINES:
        if line & o5 or len(line & a) != 1:
            continue
        for hole in line - a:
            extra = tuple(sorted(line - a - {hole}))
            if not set(extra) & {31, 93, 124}:
                result.add(extra)
    assert len(result) == 25
    return result


def verify_geometry():
    assert len(VARIABLES) == 115 and TOTAL == 246905
    assert not B & O and not won(B) and not won(O)
    # One fixed X mark plus three arbitrary extra marks never fills a line.
    assert all(line & O or len(line & B) <= 1 for line in LINES)
    forced = four_roots()
    excluded = prefix_exclusions()
    assert all(set(t) <= set(VARIABLES) for t in excluded)
    assert sum(tuple(sorted(set(x) - B)) not in excluded for x in forced) == 32
    return {'total': TOTAL, 'x_win_exclusions': 0, 'four_roots': 56,
            'reachable_prefix_roots': TOTAL - 25, 'reachable_four_roots': 32,
            'maximum_round': 7}
