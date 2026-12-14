"""Exact finite domains for the next24/45 corner continuation."""
if not __debug__:
    raise RuntimeError("Assertions are required.")

from collections import Counter
from itertools import combinations, product

BOARD = frozenset(range(125))
BASE = frozenset({1, 24, 45, 120, 124})
O4 = frozenset({0, 33, 62, 91})
O5 = O4 | {20}
MAIN = O5 | {104}
PAIR = frozenset({41, 83})
EARLY_X = BASE | {104}
EARLY_O = O5 | {112}
INNER_X = BASE | PAIR


def generate_lines():
    lines = set()
    for direction in product((-1, 0, 1), repeat=3):
        if not any(direction) or next(d for d in direction if d) < 0:
            continue
        for start in product(range(5), repeat=3):
            row = [tuple(a + k*d for a, d in zip(start, direction)) for k in range(5)]
            if all(0 <= a < 5 for p in row for a in p):
                lines.add(frozenset(25*x + 5*y + z for x, y, z in row))
    result = tuple(sorted(lines, key=lambda row: tuple(sorted(row))))
    assert len(result) == 109
    assert all(len(a & b) <= 1 for a, b in combinations(result, 2))
    return result


LINES = generate_lines()


def won(x):
    return any(line <= x for line in LINES)


def holes(x, o):
    return {next(iter(line - x)) for line in LINES if not line & o and len(line & x) == 4}


def forks(x, o):
    triples = [line - x for line in LINES if not line & o and len(line & x) == 3]
    return set().union(*(a & b for a, b in combinations(triples, 2))) if len(triples) > 1 else set()


def max_live(x, o):
    return max((len(line & x) for line in LINES if not line & o), default=0)


def virtual_domain(ghost):
    assert ghost in PAIR
    mate, = PAIR - {ghost}
    x, o = BASE | {ghost}, MAIN | {mate}
    return x, o, tuple(sorted(BOARD - x - o))


def verify_geometry():
    assert len(BASE) == 5 and len(O4) == 4 and not BASE & O4
    assert not won(BASE) and not won(O4)
    assert 20 in BOARD - BASE - O4
    assert max_live(BASE, O5) == 2
    assert frozenset({20, 41, 62, 83, 104}) in LINES
    counts = Counter()
    for xp in sorted(BOARD - BASE - O5):
        x6 = BASE | {xp}
        assert not won(x6) and not holes(x6, O5)
        counts['early104' if xp == 104 else 'endpoint' if xp in PAIR else 'free_pair'] += 1
    assert counts == {'early104': 1, 'endpoint': 2, 'free_pair': 112}
    for ghost in PAIR:
        x, o, variables = virtual_domain(ghost)
        assert len(variables) == 112 and len(x) == 6 and len(o) == 7
        assert max_live(x, o) == 2
        assert max(len(line & o) for line in LINES if not line & x) <= 2
        for extra in variables:
            xx = x | {extra}
            assert not won(xx) and not holes(xx, o) and not forks(xx, o)
    # Enumerate all actual normal X7 sets; this proves the one-common-block bound.
    current = []
    for a, b in combinations(sorted(BOARD - BASE - MAIN), 2):
        x7 = BASE | {a, b}
        assert not won(x7)
        hs = holes(x7, MAIN)
        assert len(hs) <= 1
        if hs:
            h, = hs
            assert not x7 & PAIR and h not in PAIR
            assert max_live(x7, MAIN | {h}) <= 2
            current.append({'x': sorted(x7), 'hole': h})
    assert len(current) == 9
    assert len(BOARD - EARLY_X - EARLY_O) == 113
    assert not EARLY_X & EARLY_O and not won(EARLY_X) and not won(EARLY_O)
    assert len(INNER_X) == 7 and not INNER_X & MAIN and not won(INNER_X)
    return {'x6_cases': dict(counts), 'virtual_positions': 224,
            'normal_x7_sets': 6441, 'first_common_blocks': current,
            'postblock_max_live': 2, 'early104_replies': 113,
            'both_inner_positions': 1, 'maximum_round': 9}
