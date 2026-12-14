"""Independently regenerated finite domains for the fourth 24/45 defense."""
if not __debug__:
    raise RuntimeError("Assertions are required.")

from collections import Counter
from functools import lru_cache
from itertools import combinations, permutations, product
import json
from pathlib import Path

HERE = Path(__file__).resolve().parent
BOARD = frozenset(range(125))
X4 = frozenset({1, 24, 45, 120})
O3 = frozenset({33, 62, 91})
O4 = O3 | {0}
D = O4 | {124}
PAIR = frozenset({31, 93})
CORNER_X = X4 | {124}
CORNER_O5 = O4 | {20}
CORNER_MAIN = CORNER_O5 | {104}
CORNER_PAIR = frozenset({41, 83})


def lines():
    found = set()
    for direction in product((-1, 0, 1), repeat=3):
        if next((n for n in direction if n), 0) != 1:
            continue
        for start in product(range(5), repeat=3):
            if all(0 <= a + 4*d < 5 for a, d in zip(start, direction)):
                found.add(frozenset(25*(start[0]+t*direction[0]) +
                                    5*(start[1]+t*direction[1]) + start[2]+t*direction[2]
                                    for t in range(5)))
    result = tuple(sorted(found, key=lambda L: tuple(sorted(L))))
    assert len(result) == 109 and all(len(a & b) <= 1 for a, b in combinations(result, 2))
    return result


LINES = lines()


def won(x):
    return any(L <= x for L in LINES)


def holes(x, o):
    return {next(iter(L - x)) for L in LINES if not L & o and len(L & x) == 4}


def forks(x, o):
    triples = [L - x for L in LINES if not L & o and len(L & x) == 3]
    return set().union(*(a & b for a, b in combinations(triples, 2))) if len(triples) > 1 else set()


def live(x, o):
    return max((len(L & x) for L in LINES if not L & o), default=0)


@lru_cache(maxsize=1)
def verify_geometry():
    assert live(X4, O4) == 2
    assert frozenset({0, 31, 62, 93, 124}) in LINES
    assert frozenset({20, 41, 62, 83, 104}) in LINES
    main_counts, forced = Counter(), {}
    for a in BOARD - X4 - O4:
        x5 = X4 | {a}
        assert not won(x5) and not holes(x5, O4)
        if a == 124:
            continue
        for b in BOARD - x5 - D:
            x6 = x5 | {b}
            assert not won(x6)
            hs = holes(x6, D)
            assert len(hs) <= 1
            if hs:
                h, = hs
                assert not x6 & PAIR and h not in PAIR
                assert live(x6, D | {h}) <= 2
                forced[tuple(sorted(x6))] = h
                main_counts["unique_four"] += 1
            elif PAIR <= x6:
                assert x6 == X4 | PAIR
                main_counts["both_inner"] += 1
            elif x6 & PAIR:
                main_counts["one_inner"] += 1
            else:
                assert not forks(x6, D)
                main_counts["free_pair"] += 1
    assert sum(main_counts.values()) == 13340
    sources = {}
    for ghost in sorted(PAIR):
        mate, = PAIR - {ghost}
        base, before = X4 | {ghost}, D | {mate}
        variables = sorted(BOARD - base - before)
        assert len(variables) == 114
        assert max(len(L & before) for L in LINES if not L & base) <= 2
        count, fours = Counter(), []
        for a, b in combinations(variables, 2):
            x = base | {a, b}
            assert not won(x)
            hs = holes(x, before)
            assert len(hs) <= 1 and not forks(x, before)
            count["four" if hs else "quiet"] += 1
            if hs:
                fours.append({"x": sorted(x), "hole": next(iter(hs))})
        assert sum(count.values()) == 6441
        sources[str(ghost)] = {"base_x": sorted(base), "before": sorted(before),
                               "degree": 2, "total": 6441, "counts": dict(count), "fours": fours}
    # The single X5=124 interception can start the other body counter.
    corner_counts = Counter()
    assert live(CORNER_X, CORNER_O5) == 2
    for a in BOARD - CORNER_X - CORNER_O5:
        x6 = CORNER_X | {a}
        assert not won(x6) and not holes(x6, CORNER_O5)
        corner_counts["early104" if a == 104 else "endpoint" if a in CORNER_PAIR else "free_pair"] += 1
    assert corner_counts == {"early104": 1, "endpoint": 2, "free_pair": 112}
    corner_sources = {}
    for ghost in sorted(CORNER_PAIR):
        mate, = CORNER_PAIR - {ghost}
        base, o7 = CORNER_X | {ghost}, CORNER_MAIN | {mate}
        variables = sorted(BOARD - base - o7)
        assert len(variables) == 112
        for a in variables:
            x7 = base | {a}
            assert not won(x7) and not holes(x7, o7) and not forks(x7, o7)
        corner_sources[str(ghost)] = {"base_x": sorted(base), "o7": sorted(o7), "variables": variables}
    corner_blocks = []
    for a, b in combinations(sorted(BOARD - CORNER_X - CORNER_MAIN), 2):
        x7 = CORNER_X | {a, b}
        assert not won(x7)
        hs = holes(x7, CORNER_MAIN)
        assert len(hs) <= 1
        if hs:
            h, = hs
            assert not x7 & CORNER_PAIR and h not in CORNER_PAIR
            assert live(x7, CORNER_MAIN | {h}) <= 2
            corner_blocks.append({"x": sorted(x7), "hole": h})
    motions = {}
    for rank in permutations(range(5)):
        if any(rank[4-i] != 4-rank[i] for i in range(5)):
            continue
        for axes in permutations(range(3)):
            for bits in range(8):
                mapping = []
                for p in range(125):
                    c = (p//25, p//5 % 5, p % 5)
                    q = [4-rank[c[a]] if bits >> j & 1 else rank[c[a]] for j, a in enumerate(axes)]
                    mapping.append(25*q[0]+5*q[1]+q[2])
                motions[tuple(mapping)] = None
    assert len(motions) == 192
    images = {}
    for mapping in motions:
        assert {frozenset(mapping[p] for p in L) for L in LINES} == set(LINES)
        if {mapping[p] for p in O3} != O3:
            continue
        xx = tuple(sorted(mapping[p] for p in X4))
        if 1 in xx:
            images.setdefault(xx, list(mapping))
    assert set(images) == {(1, 24, 45, 120), (1, 104, 105, 120),
                           (1, 4, 20, 105), (1, 4, 45, 100)}
    report = {"new_defense_proved": False, "scope": "Exact finite source obligations only",
              "x4": sorted(X4), "o3": sorted(O3), "reply4": 0, "normal_reply5": 124,
              "normal_x6_histories": dict(main_counts), "normal_forced": [
                  {"x": list(x), "hole": h} for x, h in sorted(forced.items())],
              "normal_postblock_max_live": 2, "main_sources": sources,
              "both_inner": {"x6": sorted(X4 | PAIR), "before": sorted(D)},
              "corner": {"x5": sorted(CORNER_X), "before": sorted(O4), "reply5": 20,
                         "reply6": 104, "pair": sorted(CORNER_PAIR), "x6_counts": dict(corner_counts),
                         "sources": corner_sources, "common_blocks": corner_blocks,
                         "postblock_max_live": 2, "early104": {"x6": sorted(CORNER_X | {104}),
                                                                  "before": sorted(CORNER_O5)},
                         "both_inner": {"x7": sorted(CORNER_X | CORNER_PAIR), "before": sorted(CORNER_MAIN)}},
              "O3_orbit": [{"x4": list(x), "mapping": m} for x, m in sorted(images.items())]}
    return report


ROOTS = ((1, 24, 45, 120), (1, 104, 105, 120), (1, 4, 20, 105), (1, 4, 45, 100))
THIRDS = ((1, 24, 45), (1, 45, 100), (1, 20, 105), (1, 104, 105))


def root_motions():
    rows = verify_geometry()["O3_orbit"]
    answer = {tuple(row["x4"]): tuple(row["mapping"]) for row in rows}
    assert set(answer) == set(ROOTS)
    return answer
