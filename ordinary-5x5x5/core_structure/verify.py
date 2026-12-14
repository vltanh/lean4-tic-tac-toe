"""Check the core/coupon and two-core decompositions without dependencies."""

if not __debug__:
    raise SystemExit('Run this checker with Python assertions enabled.')

from collections import Counter
from itertools import combinations, product


def cell(p):
    return 25 * p[0] + 5 * p[1] + p[2]


def core_cell(i):
    return (2 * (i // 9), 2 * ((i // 3) % 3), 2 * (i % 3))


directions = [
    d
    for d in product((-1, 0, 1), repeat=3)
    if any(d) and next(t for t in d if t) > 0
]
board = set(product(range(5), repeat=3))
lines = set()
for d in directions:
    for p in board:
        last = tuple(p[i] + 4 * d[i] for i in range(3))
        if last in board:
            lines.add(
                frozenset(tuple(p[i] + t * d[i] for i in range(3)) for t in range(5))
            )
assert len(lines) == 109

outer = set(product((0, 2, 4), repeat=3))
inner = set(product((1, 2, 3), repeat=3))
assert outer & inner == {(2, 2, 2)}
mixed = board - outer - inner
assert len(mixed) == 72

outer_lines = {l for l in lines if len(l & outer) == 3}
outside_lines = {l for l in lines if not l & outer}
assert len(outer_lines) == 49 and len(outside_lines) == 60
lookup = {p: frozenset(l & outer) for l in outer_lines for p in l - outer}
assert len(lookup) == 98
assert sum(len(l - outer) for l in outer_lines) == len(lookup)

planes = set()
for axis in range(3):
    for level in (0, 2, 4):
        planes.add(frozenset(p for p in outer if p[axis] == level))
for a, b in combinations(range(3), 2):
    for sign in (-1, 1):
        planes.add(frozenset(p for p in outer if p[a] - 2 == sign * (p[b] - 2)))
assert len(planes) == 15 and all(len(p) == 9 for p in planes)

unions = Counter(frozenset.union(*(lookup[p] for p in l)) for l in outside_lines)
assert set(unions) == planes
assert set(unions.values()) == {4}

core_pairs = [(2, 5), (4, 22), (12, 15), (16, 26), (19, 20), (24, 25)]
pairs = [frozenset((core_cell(a), core_cell(b))) for a, b in core_pairs]
assert all(len(pair) == 2 and pair <= outer for pair in pairs)
assert sum(map(len, pairs)) == len(set.union(*(set(p) for p in pairs)))
assert all((2, 2, 2) not in p for p in pairs)
assert all(any(pair <= plane for pair in pairs) for plane in planes)


def flip(p, a, b):
    return tuple(b if v == a else a if v == b else v for v in p)


cycles = {
    frozenset((p, flip(p, 0, 4), flip(p, 1, 3), flip(flip(p, 0, 4), 1, 3)))
    for p in mixed
}
assert len(cycles) == 18 and all(len(c) == 4 for c in cycles)
assert frozenset.union(*cycles) == mixed
assert sum(map(len, cycles)) == len(mixed)

inner_lines = {l for l in lines if len(l & inner) == 3}
central = outer_lines & inner_lines
outer_noncentral = outer_lines - central
inner_noncentral = inner_lines - central
mixed_lines = lines - outer_lines - inner_lines
assert (len(central), len(outer_noncentral), len(inner_noncentral), len(mixed_lines)) == (
    13, 36, 36, 24
)
assert all(l <= mixed for l in mixed_lines)
assert all(sum(len({p[i] for p in line}) > 1 for i in range(3)) == 1
           for line in mixed_lines)
for cycle in cycles:
    oe = [frozenset(l - outer) for l in outer_noncentral if l - outer <= cycle]
    ie = [frozenset(l - inner) for l in inner_noncentral if l - inner <= cycle]
    assert len(oe) == len(ie) == 2
    assert all(len(edge) == 2 for edge in oe + ie)
    assert set.union(*(set(edge) for edge in oe)) == cycle
    assert set.union(*(set(edge) for edge in ie)) == cycle
    assert oe[0].isdisjoint(oe[1]) and ie[0].isdisjoint(ie[1])
    assert all(len(a & b) == 1 for a in oe for b in ie)

print("Verified 109 lines; 49 core tails partition 98 cells.")
print("Verified all 60 outside lines require one of 15 nine-cell core planes.")
print("Verified six disjoint noncentral pairs protect all 15 core planes.")
print("Verified two-core decomposition: 13 central + 72 cycle-attached + 24 mixed axes.")
print("Full-board core pairs:", [(cell(core_cell(a)), cell(core_cell(b))) for a, b in core_pairs])
