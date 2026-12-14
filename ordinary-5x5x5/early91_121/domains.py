"""Exact domains for the ordinary early interception at cell 91."""
from itertools import combinations, product
from math import comb

BOARD = frozenset(range(125))
B = frozenset((1, 91, 93, 121))
O5 = frozenset((0, 31, 33, 62, 124))
H = frozenset((90, 92, 94))
L = frozenset((90, 91, 92, 93, 94))
CORNERS = (24, 20, 104, 100)
FRAMES = {'main24': (B, O5 | {24}, 3)}
FRAMES.update({f'force{h}': (B | (H - {h}), O5 | {24, h}, 2)
               for h in sorted(H)})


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
    return tuple(sorted(result, key=lambda e: tuple(sorted(e))))


LINES = _lines()


def won(x):
    return any(e <= x for e in LINES)


def holes(x, o):
    return {next(iter(e - x)) for e in LINES if not e & o and len(e & x) == 4}


def motion(flags, p):
    assert type(flags) is int and 0 <= flags < 4
    assert type(p) is int and p in BOARD
    a, b, c = p // 25, p // 5 % 5, p % 5
    if flags & 1:
        a, b = b, a
    if flags & 2:
        flip = (4, 1, 2, 3, 0)
        a, b, c = flip[a], flip[b], flip[c]
    return 25 * a + 5 * b + c


def image(flags, cells):
    return frozenset(motion(flags, p) for p in cells)


def orientation(corner):
    choices = [f for f in range(4) if motion(f, corner) == 24]
    assert len(choices) == 1
    return choices[0]


def first_corner(x, o):
    return next(p for p in CORNERS if p not in x | o)


def six_choice(x):
    assert len(x) == 6 and B <= x and not x & O5 and not won(x)
    hs = holes(x, O5)
    assert len(hs) <= 1
    if hs:
        h, = hs
        assert x == B | (H - {h}) and h in H
        return h, 'await_corner', None
    q = first_corner(x, O5)
    return q, 'await_main', orientation(q)


def index_of(points, variables):
    rank = {p: i for i, p in enumerate(variables)}
    return sum(comb(rank[p], j) for j, p in enumerate(sorted(points), 1))


def main_exclusions():
    base, before, degree = FRAMES['main24']
    variables = sorted(BOARD - base - before)
    win = index_of(H, variables)
    later = {}
    for pair in combinations(sorted(H), 2):
        h, = H - set(pair)
        for p in set(variables) - H:
            extra = set(pair) | {p}
            index = index_of(extra, variables)
            x = base | extra
            assert holes(x, before) == {h} and not won(x)
            forced_x, forced_o, _ = FRAMES[f'force{h}']
            assert forced_x <= x and len(x - forced_x) == 1
            assert before | {h} == forced_o
            later[index] = h
    assert len(later) == 336 and win not in later
    return win, later


def verify_parameters():
    assert {e for e in LINES if not e & O5 and len(e & B) >= 2} == {L}
    assert len(L & B) == 2 and L - B == H
    assert all(len(e & f) <= 1 for i, e in enumerate(LINES) for f in LINES[:i])
    for flags in range(4):
        assert {motion(flags, p) for p in BOARD} == BOARD
        assert all(motion(flags, motion(flags, p)) == p for p in BOARD)
        assert {image(flags, e) for e in LINES} == set(LINES)
        assert image(flags, B) == B and image(flags, O5) == O5
        assert image(flags, H) == H
    assert {orientation(c) for c in CORNERS} == set(range(4))
    totals = {}
    for name, (base, before, degree) in FRAMES.items():
        assert not base & before and len(base) + degree == len(before) + 1
        assert not won(base) and not won(before)
        if name != 'main24':
            assert all(len(e & base) <= 1 for e in LINES if not e & before)
        totals[name] = comb(125 - len(base) - len(before), degree)
    assert totals == {'main24': 246905, 'force90': 6216,
                      'force92': 6216, 'force94': 6216}
    win, later = main_exclusions()
    assert len(later) == 336
    return totals
