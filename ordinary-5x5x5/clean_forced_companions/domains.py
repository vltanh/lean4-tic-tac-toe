"""Exact post-O7 clean-four roots and the two defensive completions."""
from collections import Counter
from functools import lru_cache
from itertools import combinations, product
from math import comb

BOARD = frozenset(range(125))
A = frozenset((1, 120))
O4 = frozenset((4, 33, 62, 91))
C = frozenset((0, 4, 33, 62, 91, 124))
S, R = 31, 93
Q = C | {S}
COMPANION_O = C | {R}
U = A | {R}
INNER = A | {R, S}
RANK = (0, 3, 2, 1, 4)
F = tuple(25 * RANK[p // 25] + 5 * RANK[p // 5 % 5] + RANK[p % 5]
          for p in range(125))
XY = tuple(25 * (p // 5 % 5) + 5 * (p // 25) + p % 5 for p in range(125))
REPRESENTATIVE_LINES = ((104, 108, 112, 116, 120),
                        (1, 6, 11, 16, 21),
                        (100, 105, 110, 115, 120))
WIN, DOUBLE = 0xffffffff, 0xfffffffe


def image(points, transform):
    return frozenset(transform[p] for p in points)


def generate_lines():
    result = set()
    for direction in product((-1, 0, 1), repeat=3):
        if next((q for q in direction if q), 0) != 1:
            continue
        for start in product(range(5), repeat=3):
            if all(0 <= a + 4 * b < 5 for a, b in zip(start, direction)):
                result.add(frozenset(sum((start[j] + t * direction[j]) * (25, 5, 1)[j]
                                        for j in range(3)) for t in range(5)))
    assert len(result) == 109 and all(len(e) == 5 for e in result)
    assert all(len(a & b) <= 1 for a, b in combinations(result, 2))
    return tuple(sorted(result, key=lambda e: tuple(sorted(e))))


LINES = generate_lines()


def won(x):
    return any(e <= x for e in LINES)


def holes(x, o):
    return {next(iter(e - x)) for e in LINES if not e & o and len(e & x) == 4}


def live_bound(x, o):
    return max((len(e & x) for e in LINES if not e & o), default=0)


def cells(value, number=None):
    raw = list(value)
    assert all(type(p) is int and p in BOARD for p in raw)
    assert len(raw) == len(set(raw))
    if number is not None:
        assert len(raw) == number
    return frozenset(raw)


@lru_cache(maxsize=1)
def roots():
    initial = set()
    for e in LINES:
        if e & O4 or len(e & A) != 1:
            continue
        for h in e - A:
            x5 = A | (e - {h})
            assert len(x5) == 5 and not won(x5) and holes(x5, O4) == {h}
            initial.add((x5, h))
    assert len(initial) == 32
    clean = {(x5, h) for x5, h in initial if not (x5 | {h}) & {0, 124}}
    assert len(clean) == 24
    result, number = {}, 4
    for line in REPRESENTATIVE_LINES:
        e = frozenset(line)
        assert e in LINES and not e & O4 and len(e & A) == 1
        for h in sorted(e - A):
            x5 = A | (e - {h})
            for swapped in (False, True):
                actual_h = XY[h] if swapped else h
                actual_x5 = image(x5, XY) if swapped else x5
                transform = tuple(F[XY[p] if swapped else p] for p in range(125))
                assert actual_h not in result and (actual_x5, actual_h) in clean
                result[actual_h] = {'hole': actual_h, 'x5': actual_x5,
                                    'line': image(e, XY) if swapped else e,
                                    'frame': number, 'swapped': swapped, 'transform': transform}
            number += 1
    assert number == 16 and {(r['x5'], h) for h, r in result.items()} == clean
    for transform in (F, XY):
        assert image(BOARD, transform) == BOARD
        assert {image(e, transform) for e in LINES} == set(LINES)
        assert all(transform[transform[p]] == p for p in BOARD)
    assert image(COMPANION_O, F) == Q and image(COMPANION_O, XY) == COMPANION_O
    return result


@lru_cache(maxsize=1)
def frames():
    result = {}
    for h, root in roots().items():
        if root['swapped']:
            continue
        base = image(root['x5'] | {S}, F)
        reply = F[h]
        variables = tuple(sorted(BOARD - base - Q))
        assert len(base) == 6 and len(variables) == 112
        wins, doubles = set(), set()
        for b in range(1, 112):
            for a in range(b):
                index = a + comb(b, 2)
                x = base | {variables[a], variables[b]}
                if won(x):
                    assert reply in x
                    wins.add(index)
                else:
                    hs = holes(x, Q)
                    assert reply in hs and reply not in x and len(hs) <= 2
                    if len(hs) == 2:
                        doubles.add(index)
        number = root['frame']
        assert len(wins) == 111
        assert len(doubles) == (3 if number in (9, 10, 11) else 0)
        result[number] = {'root': number, 'base': base, 'reply': reply, 'variables': variables,
                          'rank': {p: i for i, p in enumerate(variables)},
                          'wins': frozenset(wins), 'doubles': frozenset(doubles),
                          'target': 6216 - len(wins) - len(doubles)}
    assert set(result) == set(range(4, 16))
    assert sum(f['target'] for f in result.values()) == 73251
    return result


def pair_index(frame, x):
    extra = sorted(x - frame['base'])
    assert frame['base'] <= x and len(extra) == 2
    assert set(extra) <= set(frame['variables'])
    a, b = (frame['rank'][p] for p in extra)
    assert a < b
    return a + comb(b, 2)


def decode_pair(frame, index):
    assert type(index) is int and 0 <= index < 6216
    b = 1
    while b + 1 < 112 and comb(b + 1, 2) <= index:
        b += 1
    a = index - comb(b, 2)
    assert 0 <= a < b < 112
    return frozenset((frame['variables'][a], frame['variables'][b]))


def position(x7, h):
    assert type(h) is int and h in roots()
    x = cells(x7, 7)
    o = C | {h}
    assert roots()[h]['x5'] <= x and not x & o and not won(x) and not won(o)
    assert holes(x, C) == {h} and not holes(x, o)
    return x, o


@lru_cache(maxsize=1)
def bad_virtuals():
    result = {}
    for h, root in roots().items():
        frame = frames()[root['frame']]
        inverse = {q: p for p, q in enumerate(root['transform'])}
        for index in frame['doubles']:
            canonical = frame['base'] | decode_pair(frame, index)
            x8 = frozenset(inverse[p] for p in canonical)
            assert root['x5'] | {S} <= x8 and not x8 & COMPANION_O and not won(x8)
            hs = holes(x8, COMPANION_O)
            assert len(hs) == 2 and h in hs
            k, = hs - {h}
            x7 = x8 - {S}
            position(x7, h)
            key = tuple(sorted(x8)), h
            assert key not in result
            result[key] = {'x7': x7, 'x8': x8, 'hole': h, 'other_hole': k}
    assert len(result) == 18
    return result


@lru_cache(maxsize=1)
def geometry_report():
    count = Counter()
    common, examples = [], {}
    bad = bad_virtuals()
    for h, root in roots().items():
        x5, old_line, o7 = root['x5'], root['line'], C | {h}
        assert live_bound(x5, o7) <= 1 and not won(o7)
        assert not x5 & {R, S} and not old_line & Q
        assert all(e & Q or e == old_line or len(e & (x5 | {R})) <= 1 for e in LINES)
        free = tuple(sorted(BOARD - x5 - o7))
        assert len(free) == 113 and {R, S} <= set(free)
        frame = frames()[root['frame']]
        local = Counter()
        for extra in combinations(free, 2):
            x = x5 | set(extra)
            assert len(x) == len(o7) == 7 and not won(x) and not holes(x, o7)
            assert holes(x, C) == {h}
            owned = x & {R, S}
            kind = 'both' if len(owned) == 2 else ('only93' if R in owned else 'only31' if S in owned else 'neither')
            local[kind] += 1
            count[kind] += 1
            examples.setdefault((h, kind), tuple(sorted(x)))
            if kind == 'both':
                assert x == x5 | {R, S} and INNER <= x
                continue
            if kind == 'only93':
                assert U <= x and S not in x
                continue
            if kind == 'only31':
                assert root['x5'] | {S} <= x and R not in x
                continue
            primary = x | {R}
            assert U <= primary and not primary & Q and not won(primary)
            assert holes(primary, Q) == {h}
            companion = x | {S}
            canonical = image(companion, root['transform'])
            index = pair_index(frame, canonical)
            assert index not in frame['wins']
            hs = holes(companion, COMPANION_O)
            triples = [e for e in LINES if not e & o7 and len(e & x) == 3]
            assert len(triples) <= 1
            if index in frame['doubles']:
                assert (tuple(sorted(companion)), h) in bad and len(hs) == 2
                k, = hs - {h}
                assert len(triples) == 1 and triples[0] - x == {S, k} and R not in triples[0]
                count['bad_companion'] += 1
                continue
            assert hs == {h}
            count['good_companion'] += 1
            for line in triples:
                assert set(extra) <= line and len(line & x5) == 1
                assert not (line - x) & {R, S}
                for xp in line - x:
                    xx = x | {xp}
                    k, = holes(xx, o7)
                    assert k not in {R, S} and k != h
                    assert live_bound(xx, o7 | {k}) <= 2
                    common.append((h, tuple(sorted(x)), xp, k))
        assert local == {'neither': 6105, 'only31': 111, 'only93': 111, 'both': 1}
    assert count == {'neither': 146520, 'only31': 2664, 'only93': 2664, 'both': 24,
                     'good_companion': 146502, 'bad_companion': 18}
    assert len(common) == 3096 and len(set(common)) == 3096
    return {'counts': dict(count), 'post_o7_roots': 151872,
            'canonical_companion_good': 73251, 'actual_companion_good': 146502,
            'common_forced_block_cases': len(common), 'maximum_round': 10,
            'examples': examples, 'common_blocks': tuple(common)}
