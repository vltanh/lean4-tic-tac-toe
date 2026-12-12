"""Regenerate the exact delayed-counter root domains and source bindings."""
from itertools import combinations, product

if not __debug__:
    raise RuntimeError('Run the independent checker with assertions enabled.')

BOARD = frozenset(range(125))
Q = frozenset((0, 4, 31, 33, 62, 91, 124))
BASE = frozenset((1, 93, 121))
R, S = 120, 4
FAMILY_BASE = BASE | {R}
COUNTER = frozenset((4, 33, 62, 91, 120))


def geometry():
    result = set()
    for d in product((-1, 0, 1), repeat=3):
        if next((a for a in d if a), 0) != 1:
            continue
        for start in product(range(5), repeat=3):
            if all(0 <= a+4*b < 5 for a, b in zip(start, d)):
                e = frozenset(25*(start[0]+t*d[0])+5*(start[1]+t*d[1])+start[2]+t*d[2]
                              for t in range(5))
                assert len(e) == 5 and e not in result
                result.add(e)
    assert len(result) == 109
    assert all(len(a & b) <= 1 for a, b in combinations(result, 2))
    return tuple(sorted(result, key=lambda e: tuple(sorted(e))))


LINES = geometry()


def won(x):
    return any(e <= x for e in LINES)


def finishers(x, o):
    return {next(iter(e-x)) for e in LINES if not e & o and len(e & x) == 4}


def g(p):
    """Swap the first two coordinates and exchange ranks 0 and 4 globally."""
    assert type(p) is int and p in BOARD
    rho = (4, 1, 2, 3, 0)
    x, y, z = p//25, p//5 % 5, p % 5
    return 25*rho[y]+5*rho[x]+rho[z]


def image(points):
    return frozenset(g(p) for p in points)


def roots():
    """All 3,780 (X7,h) roots with both counter endpoints still empty."""
    result = set()
    for e in LINES:
        if e & (Q | {R}):
            continue
        for h in sorted(e-BASE):
            required = BASE | (e-{h})
            assert len(required) in (6, 7)
            free = sorted(BOARD-required-Q-{R, h})
            for extra in combinations(free, 7-len(required)):
                key = tuple(sorted(required | set(extra))), h
                assert key not in result, 'The outside four must be unique.'
                result.add(key)
    assert len(result) == 3780
    return tuple(sorted(result))


def endpoint_roots():
    """The four states in which the first outside hole is R itself."""
    result = set()
    for e in LINES:
        if e & Q or R not in e:
            continue
        x = BASE | (e-{R})
        assert len(x) == 7 and not x & (Q | {R})
        result.add(tuple(sorted(x)))
    assert len(result) == 4
    return tuple(sorted(result))


def occupied_roots():
    """The 48 outside-four roots with R already owned by X."""
    result = set()
    for e in LINES:
        if e & Q:
            continue
        for h in sorted(e-FAMILY_BASE):
            x = FAMILY_BASE | (e-{h})
            if len(x) != 7:
                continue
            assert not x & (Q | {h})
            key = tuple(sorted(x)), h
            assert key not in result
            result.add(key)
    assert len(result) == 48
    return tuple(sorted(result))


def source_position(x):
    assert len(x) == 8 and FAMILY_BASE <= x and not x & Q and not won(x)


def verify_domains():
    assert COUNTER in LINES and COUNTER-{R, S} <= Q-{S}
    assert all(e & (Q-{S}) or len(e & FAMILY_BASE) <= 1 for e in LINES)
    assert image(BOARD) == BOARD and all(g(g(p)) == p for p in BOARD)
    assert {image(e) for e in LINES} == set(LINES)
    assert image(BASE) == BASE and g(R) == S and g(S) == R
    assert image(Q-{S} | {R}) == Q
    main = roots()
    for row, h in main:
        x, o = frozenset(row), Q-{S} | {h}
        assert len(x) == len(o) == 7 and BASE <= x and not x & o
        assert not x & Q and R not in x | o and S not in x | o
        assert not won(x) and not won(o)
        assert finishers(x, Q-{S}) == {h} and not finishers(x, o)
        source_position(x | {R})
        assert finishers(x | {R}, Q) == {h}
        source_position(image(x | {S}))
        assert finishers(image(x | {S}), Q) == {g(h)}
        assert image(o | {R}) == Q | {g(h)}
        assert o | {S} == Q | {h}
    endpoints = endpoint_roots()
    for row in endpoints:
        x, o = frozenset(row), Q-{S} | {R}
        assert len(x) == len(o) == 7 and not x & o and not won(x) and not won(o)
        assert finishers(x, Q-{S}) == {R}
        assert max(len(e & x) for e in LINES if not e & o) <= 2
        assert S in finishers(o, x)
        source_position(image(x | {S}))
        for xp in BOARD-x-o:
            assert not won(x | {xp})
            if xp != S:
                assert S not in x | {xp} | o and won(o | {S})
    occupied = occupied_roots()
    bindings = 0
    for row, h in occupied:
        x, o = frozenset(row), Q-{S} | {h}
        assert len(x) == len(o) == 7 and not x & o and not won(x) and not won(o)
        assert FAMILY_BASE <= x and finishers(x, Q-{S}) == {h}
        assert max(len(e & x) for e in LINES if not e & o) <= 2
        for xp in BOARD-x-o:
            xx = x | {xp}
            assert not won(xx)
            if xp != S:
                source_position(xx)
                assert finishers(xx, Q) == {h}
                assert o | {S} == Q | {h}
                bindings += 1
    assert bindings == 5280
    return {'main_roots': len(main), 'endpoint_roots': len(endpoints),
            'occupied_endpoint_roots': len(occupied), 'total_roots': 3832,
            'main_source_bindings': 7560, 'endpoint_source_bindings': 4,
            'occupied_source_bindings': bindings, 'occupied_certificate_leaves': 48}


if __name__ == '__main__':
    print('VERIFIED delayed-counter geometry:', verify_domains(), flush=True)
