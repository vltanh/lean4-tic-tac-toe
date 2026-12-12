"""Exact earlier domains for the three-or-94 delayed-counter extension.

This module supplies finite geometry and membership in the public universal
H8 family. The ordinary strategy is in strategy.py.
"""
from functools import lru_cache
from itertools import combinations, product
from math import comb

BOARD = frozenset(range(125))
A = frozenset((1, 120))
C = frozenset((0, 4, 33, 62, 91, 124))
R, S = 93, 31
Q = C | {S}
U = frozenset((1, 93, 120))
MARKERS = (3, 94)
COUNTER = frozenset((0, 31, 62, 93, 124))


def geometry():
    lines = set()
    for direction in product((-1, 0, 1), repeat=3):
        if next((a for a in direction if a), 0) != 1:
            continue
        for start in product(range(5), repeat=3):
            if not all(0 <= a + 4 * b < 5 for a, b in zip(start, direction)):
                continue
            line = frozenset(sum((start[j] + t * direction[j]) * (25, 5, 1)[j]
                                 for j in range(3)) for t in range(5))
            assert len(line) == 5 and line not in lines
            lines.add(line)
    assert len(lines) == 109
    assert all(len(a & b) <= 1 for a, b in combinations(lines, 2))
    return tuple(sorted(lines, key=lambda e: tuple(sorted(e))))


LINES = geometry()


def won(x):
    return any(e <= x for e in LINES)


def finishers(x, o):
    return {next(iter(e - x)) for e in LINES if not e & o and len(e & x) == 4}


def coordinates_map(rank, flip_z=False):
    return tuple(25 * rank[p // 25] + 5 * rank[p // 5 % 5]
                 + (4 - rank[p % 5] if flip_z else rank[p % 5])
                 for p in range(125))


F3 = coordinates_map((0, 3, 2, 1, 4))
F94 = coordinates_map((1, 4, 2, 0, 3), True)
TRANSFER = coordinates_map((1, 0, 2, 4, 3), True)


def image(points, f):
    return frozenset(f[p] for p in points)


def inverse(f):
    result = [0] * 125
    for p, q in enumerate(f):
        result[q] = p
    return tuple(result)


def companion_map(x):
    assert set(MARKERS) & x
    return F3 if 3 in x else F94


def universal_member(x):
    assert len(x) == 8 and U <= x and not x & Q and not won(x)


@lru_cache(maxsize=1)
def outside_roots():
    """All post-O7 roots with both endpoints empty and an outside block h."""
    result = set()
    for marker in MARKERS:
        base = A | {marker}
        local = set()
        for line in LINES:
            if line & (C | {R, S}):
                continue
            for h in sorted(line - base):
                needed = base | (line - {h})
                assert len(needed) in (6, 7)
                free = sorted(BOARD - needed - C - {R, S, h})
                for filler in combinations(free, 7 - len(needed)):
                    key = tuple(sorted(needed | set(filler))), h
                    assert key not in local
                    local.add(key)
        result.update(local)
    return tuple(sorted(result))


@lru_cache(maxsize=1)
def endpoint_roots():
    """The original four's missing cell is R, so O7=R gives the counter."""
    result = set()
    for marker in MARKERS:
        base = A | {marker}
        for line in LINES:
            if line & C or R not in line:
                continue
            needed = base | (line - {R})
            assert len(needed) == 7
            assert not needed & (C | {R, S})
            result.add(tuple(sorted(needed)))
    return tuple(sorted(result))


@lru_cache(maxsize=1)
def quiet_frames():
    """Two disjoint labelled domains for X31-owned, R-free quiet X7.

    The second frame excludes marker3 because those positions belong to the
    first. Every forbidden tuple is exactly a current four before O7.
    """
    result = []
    for marker in MARKERS:
        base = A | {S, marker}
        omitted = {R} | ({3} if marker == 94 else set())
        variables = tuple(sorted(BOARD - base - C - omitted))
        forbidden = set()
        assert all(line & C or len(line & base) <= 1 for line in LINES)
        for line in LINES:
            if line & C or len(line & base) != 1:
                continue
            for hole in line - base:
                extra = tuple(sorted(line - base - {hole}))
                assert len(extra) == 3
                if not set(extra) <= set(variables):
                    continue
                x = base | set(extra)
                assert not won(x) and finishers(x, C) == {hole}
                assert extra not in forbidden
                forbidden.add(extra)
        result.append({'marker': marker, 'base': base, 'variables': variables,
                       'forbidden': frozenset(forbidden),
                       'quiet_count': comb(len(variables), 3) - len(forbidden)})
    return tuple(result)


def quiet_member(x):
    x = frozenset(x)
    assert len(x) == 7 and A | {S} <= x
    assert not x & (C | {R}) and set(MARKERS) & x
    assert not won(x) and not finishers(x, C)
    frame = quiet_frames()[0 if 3 in x else 1]
    extra = tuple(sorted(x - frame['base']))
    assert len(extra) == 3 and set(extra) <= set(frame['variables'])
    assert extra not in frame['forbidden']


@lru_cache(maxsize=1)
def four_roots():
    """All 96 X31-owned marker roots with a unique current four."""
    result = []
    for frame in quiet_frames():
        for extra in frame['forbidden']:
            x = frame['base'] | set(extra)
            h, = finishers(x, C)
            assert h not in (R, S) and not won(x)
            result.append((tuple(sorted(x)), h))
    assert len(result) == len(set(result)) == 96
    assert sum(3 in x for x, _ in result) == 48
    assert sum(94 in x for x, _ in result) == 48
    return tuple(sorted(result))


def inner_member(x):
    """The complete 474,600-root X31-owned, X93-free marker family."""
    x = frozenset(x)
    assert len(x) == 7 and A | {S} <= x <= BOARD
    assert not x & (C | {R}) and set(MARKERS) & x and not won(x)
    hs = finishers(x, C)
    if hs:
        h, = hs
        assert (tuple(sorted(x)), h) in four_roots()
    else:
        quiet_member(x)


def verify_domains():
    for f in (F3, F94, TRANSFER):
        assert image(BOARD, f) == BOARD
        assert {image(line, f) for line in LINES} == set(LINES)
        assert all(inverse(f)[f[p]] == p for p in BOARD)
        for axis in range(3):
            for layer in range(5):
                points = {p for p in BOARD if (p // (25, 5, 1)[axis]) % 5 == layer}
                target = image(points, f)
                assert len(target) == 25
                assert len({(p // (25, 5, 1)[axis]) % 5 for p in target}) == 1
    assert F3[S] == R and F3[R] == S and image(A | {3}, F3) == A | {3}
    assert image(C | {R}, F3) == image(C | {R}, F94) == Q
    assert image({3, S, 120}, F3) == image({S, 94, 120}, F94) == U
    assert any(F94[F94[p]] != p for p in BOARD), 'The second transport is not an involution.'
    assert image(Q, TRANSFER) == Q and TRANSFER[R] == 120
    eligible = {line for line in LINES if not line & (Q | {R})}
    published = {line for line in LINES if not line & (Q | {120})}
    assert len(eligible) == len(published) == 60
    assert {image(line, TRANSFER) for line in eligible} == published
    assert COUNTER in LINES and COUNTER - {R, S} <= C
    # Any line automorphism preserving A fixes 1, since its two points have
    # different line incidences. It therefore cannot exchange S and R:
    # the fixed point 1 is collinear with S but not R.
    assert sum(1 in line for line in LINES) == 4
    assert sum(120 in line for line in LINES) == 7
    assert any({1, S} <= line for line in LINES)
    assert not any({1, R} <= line for line in LINES)

    counts = {3: 0, 94: 0, 'both': 0}
    maximum_after_block = 0
    for cells, h in outside_roots():
        x, o = frozenset(cells), C | {h}
        assert len(x) == len(o) == 7 and A <= x and not x & o
        assert {R, S} <= BOARD - x - o and set(MARKERS) & x
        assert not won(x) and not won(o)
        assert finishers(x, C) == {h} and not finishers(x, o)
        incidence = max(len(line & x) for line in LINES if not line & o)
        assert incidence <= 2
        maximum_after_block = max(maximum_after_block, incidence)
        normal = x | {R}
        universal_member(normal)
        assert finishers(normal, Q) == {h}
        f = companion_map(x)
        companion = image(x | {S}, f)
        universal_member(companion)
        assert finishers(companion, Q) == {f[h]}
        assert image(o | {R}, f) == Q | {f[h]}
        assert o | {S} == Q | {h}
        counts[3 if 3 in x else 94] += 1
        if {3, 94} <= x:
            counts['both'] += 1

    endpoint_choices = 0
    for cells in endpoint_roots():
        x, o = frozenset(cells), C | {R}
        assert len(x) == len(o) == 7 and not x & o and not won(x) and not won(o)
        assert finishers(x, C) == {R} and not finishers(x, o)
        assert S in finishers(o, x)
        universal_member(image(x | {S}, companion_map(x)))
        for xp in BOARD - x - o:
            assert not won(x | {xp})
            if xp != S:
                assert S in BOARD - x - {xp} - o and won(o | {S})
            endpoint_choices += 1

    quiet_count = four_exclusions = 0
    for frame in quiet_frames():
        base, variables = frame['base'], set(frame['variables'])
        assert len(base) == 4 and not base & C
        assert not variables & (base | C | {R})
        assert image({frame['marker'], S, 120}, companion_map(base)) == U
        # At most four X7 marks can lie on one live line. A four needs its
        # single fixed mark and all three variable marks, hence the finite
        # forbidden list is exhaustive. Removing those fours guarantees that
        # every following X8 is nonwinning. Blocking R can only remove lines.
        assert all(line & C or len(line & base) + min(3, len(line & variables)) <= 4
                   for line in LINES)
        independently_forbidden = set()
        for line in LINES:
            if line & C:
                continue
            for t in combinations(sorted(line & variables), 3):
                if len((base | set(t)) & line) == 4:
                    independently_forbidden.add(t)
        assert independently_forbidden == set(frame['forbidden'])
        quiet_count += frame['quiet_count']; four_exclusions += len(frame['forbidden'])
    assert len(quiet_frames()[0]['variables']) == 114
    assert len(quiet_frames()[1]['variables']) == 113
    assert quiet_count + four_exclusions == comb(114, 3) + comb(113, 3) == 474600
    assert len(four_roots()) == four_exclusions == 96
    return {'outside_roots': len(outside_roots()), 'selected_marker3': counts[3],
            'selected_marker94': counts[94], 'outside_roots_with_both_markers': counts['both'],
            'endpoint_roots': len(endpoint_roots()), 'endpoint_x8_choices': endpoint_choices,
            'quiet31_roots': quiet_count, 'quiet31_four_exclusions': four_exclusions,
            'quiet31_x8_choices': 111 * quiet_count,
            'four31_roots': len(four_roots()), 'inner31_roots': 474600,
            'inner31_x8_choices': 111 * 474600,
            'source_outside_bindings': 2 * len(outside_roots()),
            'maximum_live_X_after_block': maximum_after_block,
            'finite_guard_bound': 9, 'quiet_and_endpoint_bound': 8,
            'five_block_transfer': True, 'no_A_preserving_endpoint_swap': True}


if __name__ == '__main__':
    assert __debug__
    print(verify_domains(), flush=True)
