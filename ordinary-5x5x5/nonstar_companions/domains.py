"""Exact nonstar four-line domains and two checked line automorphisms."""
from functools import lru_cache
from itertools import combinations, product

if not __debug__:
    raise RuntimeError('Run with assertions enabled.')

BOARD = frozenset(range(125))
A = frozenset((1, 120))
C = frozenset((0, 4, 33, 62, 91, 124))
R, S = 93, 31
Q = C | {S}
U = A | {R}
RANK = (0, 3, 2, 1, 4)
F3 = tuple(25*RANK[p//25]+5*RANK[p//5 % 5]+RANK[p % 5] for p in range(125))
XY = tuple(25*(p//5 % 5)+5*(p//25)+p % 5 for p in range(125))


def image(x, mapping):
    return frozenset(mapping[p] for p in x)


def cells(value, size=None):
    values = tuple(value)
    assert all(type(p) is int and p in BOARD for p in values)
    result = frozenset(values)
    assert len(values) == len(result) and (size is None or len(result) == size)
    return result


@lru_cache(maxsize=1)
def geometry():
    lines = set()
    for direction in product((-1, 0, 1), repeat=3):
        if next((d for d in direction if d), 0) != 1:
            continue
        for start in product(range(5), repeat=3):
            if all(0 <= p+4*d < 5 for p, d in zip(start, direction)):
                line = frozenset(sum((start[j]+t*direction[j])*(25, 5, 1)[j]
                                     for j in range(3)) for t in range(5))
                assert line not in lines
                lines.add(line)
    assert len(lines) == 109
    assert all(len(e & f) <= 1 for e, f in combinations(lines, 2))
    for mapping in (F3, XY):
        assert set(mapping) == set(BOARD)
        assert {image(e, mapping) for e in lines} == lines
        assert image(C, mapping) == C
        assert all(mapping[mapping[p]] == p for p in BOARD)
    assert all(F3[XY[p]] == XY[F3[p]] for p in BOARD)
    assert image(C | {R}, F3) == Q and image(Q, XY) == Q
    assert image(A | {S}, F3) == {3, 93, 120}
    return tuple(sorted(lines, key=lambda e: tuple(sorted(e))))


LINES = geometry()


def won(x):
    return any(e <= x for e in LINES)


def holes(x, o):
    return {next(iter(e-x)) for e in LINES if not e & o and len(e & x) == 4}


def live_bound(x, o):
    return max((len(e & x) for e in LINES if not e & o), default=0)


@lru_cache(maxsize=1)
def frames():
    result = tuple((line, h) for line in LINES if not line & (C | A | {R, S})
                   for h in sorted(line))
    assert len(result) == 270 and len({line for line, _ in result}) == 54
    return result


def xy_key(key):
    line, h = key
    return tuple(sorted(XY[p] for p in line)), XY[h]


def canonical_key(line, h):
    return tuple(sorted(F3[p] for p in line)), F3[h]


@lru_cache(maxsize=1)
def representatives():
    keys = {canonical_key(line, h) for line, h in frames()}
    assert len(keys) == 270 and {xy_key(key) for key in keys} == keys
    result = tuple(sorted({min(key, xy_key(key)) for key in keys}))
    assert len(result) == 137 and sum(key == xy_key(key) for key in result) == 4
    return result


def specification(key):
    line, h = key
    assert key in representatives()
    x = frozenset((3, 93, 120)) | (set(line)-{h})
    variables = tuple(sorted(BOARD-x-Q))
    assert len(x) == 7 and len(variables) == 111 and h in variables
    return x, variables


def position(x7, h):
    """Validate an actual equal-turn post-O7 root and return its four-line."""
    x = cells(x7, 7)
    assert type(h) is int and h in BOARD-x-C
    o = C | {h}
    assert A <= x and not x & o and not won(x) and not won(o)
    candidates = [line for line, hole in frames() if hole == h and line-{h} <= x]
    assert len(candidates) == 1 and holes(x, C) == {h}
    line, = candidates
    assert len(x-(A | (line-{h}))) == 1
    assert not {R, S} <= x and not holes(x, o) and live_bound(x, o) <= 3
    return x, o, line


def roots():
    for line, h in frames():
        base = A | (line-{h})
        for p in sorted(BOARD-base-C-{h}):
            yield base | {p}, h


def companion(x8, h):
    """Map a pure companion to its unique canonical representative."""
    x = cells(x8, 8)
    o = C | {R}
    assert A | {S} <= x and not x & o and not won(x)
    assert type(h) is int and holes(x, o) == {h}
    candidates = [line for line, hole in frames() if hole == h and line-{h} <= x]
    assert len(candidates) == 1
    line, = candidates
    key = canonical_key(line, h)
    rep = min(key, xy_key(key))
    swapped = rep != key
    mapping = tuple(XY[F3[p]] if swapped else F3[p] for p in BOARD)
    base, variables = specification(rep)
    canonical = image(x, mapping)
    assert base < canonical and len(canonical-base) == 1
    p, = canonical-base
    assert p in variables and p != rep[1]
    assert image(o | {h}, mapping) == Q | {rep[1]}
    return rep, variables.index(p), swapped
