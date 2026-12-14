"""Exact seventh-X cuts proposed for reuse of published ordinary sources.

The geometry-only functions establish domains and legal routing, not the
certificate premises. Run row_public_reuse_verify.py for the complete gate.
"""
from itertools import combinations
from pathlib import Path
import sys

if not __debug__:
    raise RuntimeError('Run the independent checker with assertions enabled.')

CASE = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(CASE))
from three_round.verify import BOARD, LINES, won

K = frozenset({4, 33, 62, 91})
O5 = K | {0}
F = frozenset({1, 57, 120, 124})
ROW = frozenset({1, 120, 121, 122, 123, 124})
AXES = (121, 122, 123)
EXPECTED = {121: 18985, 122: 19204, 123: 6441}
FIXED = {121: frozenset({1, 120, 124}),
         122: frozenset({1, 120, 121, 124}),
         123: frozenset({1, 120, 121, 122, 124})}
SOURCE_BASE = {122: F, 121: F | {122}, 123: F | {121, 122}}
TABLE_NAMES = (
    'body124-122-default31', 'body124-121-default31', 'body124-123-default31',
    'body124-collision-122-83', 'body124-collision-122-109',
    'body124-collision-121-83', 'body124-collision-121-5',
    'body124-collision-123-83',
    'collision9-122-5-24', 'collision9-122-5-100', 'collision9-122-5-104')


def motion(kind, p):
    assert type(kind) is int and 0 <= kind < 4
    assert type(p) is int and p in BOARD
    x, y, z = p // 25, p // 5 % 5, p % 5
    if kind & 2:
        rank = (0, 3, 2, 1, 4)
        x, y, z = rank[x], rank[y], rank[z]
    if kind & 1:
        x, y = y, x
    return 25*x + 5*y + z


def image(kind, cells):
    return frozenset(motion(kind, p) for p in cells)


def fours(x, o):
    x, o = frozenset(x), frozenset(o)
    assert not won(x)
    return [(frozenset(line), next(iter(set(line) - x))) for line in LINES
            if not o.intersection(line) and len(x.intersection(line)) == 4]


def first_free(x, o, choices):
    return next(p for p in choices if p not in x | o)


def canonical_plan(axis, x):
    """Return the actual O7 reply and its published continuation family."""
    x = frozenset(x)
    assert axis in AXES and len(x) == 7 and SOURCE_BASE[axis] <= x
    o = O5 | {axis}
    assert not x & o and not won(x) and not won(o)
    threats = fours(x, o)
    assert len(threats) <= 1
    if 31 in x:
        q = first_free(x, o, (83, 5, 109))
        assert not threats or threats[0][1] == q
        if axis == 122 and q == 5:
            return q, 'corner', None
        name = f'body124-collision-{axis}-{q}'
        assert name in TABLE_NAMES
        return q, 'table', name
    if threats and threats[0][1] != 31:
        line, q = threats[0]
        assert axis == 122 and len(line & F) == 1 and 31 not in line
        assert x == F | (line - F - {q})
        assert all(len(x.intersection(other)) <= 2 for other in LINES
                   if not (o | {q}).intersection(other))
        return q, 'guard', tuple(sorted(line))
    return 31, 'table', f'body124-{axis}-default31'


def target_axis(x, o):
    x, o = frozenset(x), frozenset(o)
    assert len(x) == 7 and len(o) == 6 and not x & o
    matches = [q for q in AXES if o == O5 | {q} and FIXED[q] <= x]
    assert len(matches) == 1
    return matches[0]


def predicate(axis, x):
    x = frozenset(x)
    if axis == 121:
        return 122 in x and bool(x & {123, 37, 57})
    if axis == 122:
        return bool(x & {123, 37, 57}) or (3 in x and bool(x & {67, 87}))
    assert axis == 123
    return True


def select(x, o):
    """Select a canonical source; all four motions are involutions."""
    x, o = frozenset(x), frozenset(o)
    q = target_axis(x, o)
    assert predicate(q, x) and not won(x) and not won(o)
    if ROW - {q} <= x:
        return 'row', q, 0
    for kind in range(4):
        xx, oo = image(kind, x), image(kind, o)
        for axis in AXES:
            if oo == O5 | {axis} and SOURCE_BASE[axis] <= xx:
                return 'diagonal', axis, kind
    raise AssertionError('Predicate has no published-source witness')


def target_roots(axis):
    """Generate the small union by independent fixed-base witnesses."""
    o = O5 | {axis}
    witnesses = {FIXED[axis] | (ROW - {axis})}
    for kind in range(4):
        for other in AXES:
            if image(kind, O5 | {other}) == o:
                witnesses.add(FIXED[axis] | image(kind, SOURCE_BASE[other]))
    seen = set()
    for base in sorted(witnesses, key=lambda a: (len(a), tuple(sorted(a)))):
        if base & o or len(base) > 7:
            continue
        for extra in combinations(sorted(BOARD - base - o), 7-len(base)):
            x = base | frozenset(extra)
            key = tuple(sorted(x))
            if key not in seen:
                seen.add(key)
                yield x


def geometry():
    lines = {frozenset(line) for line in LINES}
    assert len(lines) == 109
    for kind in range(4):
        assert image(kind, BOARD) == BOARD
        assert all(motion(kind, motion(kind, p)) == p for p in BOARD)
        assert {image(kind, line) for line in lines} == lines
        assert image(kind, O5) == O5
    for axis in AXES:
        base, o = SOURCE_BASE[axis], O5 | {axis}
        assert max(len(base & line) for line in lines if not line & o) == 1
    corner = F | {31, 83}
    co = O5 | {122, 5}
    assert all(len(corner & line) <= 1 for line in lines if not line & co)
    counts = {}
    for axis in AXES:
        count = 0
        for x in target_roots(axis):
            assert FIXED[axis] <= x and predicate(axis, x)
            assert not fours(x, O5 | {axis})
            select(x, O5 | {axis})
            count += 1
        assert count == EXPECTED[axis]
        counts[str(axis)] = count
    return {'target_roots': counts, 'total': sum(counts.values()),
            'geometry_only': True, 'complete': False}
