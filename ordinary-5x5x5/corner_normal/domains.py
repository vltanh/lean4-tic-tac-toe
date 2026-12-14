"""Independent geometry of the normal corner-position continuation.

Earlier five-round normalization is a domain identity, not a defense claim.
"""
if not __debug__:
    raise RuntimeError('Assertions are required.')

from collections import Counter
from functools import lru_cache
from itertools import combinations, product
import json
from math import comb
from pathlib import Path

BOARD = frozenset(range(125))


def winning_lines():
    result = set()
    for direction in product((-1, 0, 1), repeat=3):
        if next((n for n in direction if n), 0) != 1:
            continue
        for start in product(range(5), repeat=3):
            if all(0 <= p+4*q < 5 for p, q in zip(start, direction)):
                result.add(frozenset(sum((start[j]+t*direction[j])*(25, 5, 1)[j]
                                            for j in range(3)) for t in range(5)))
    assert len(result) == 109
    assert all(len(e & f) <= 1 for e, f in combinations(result, 2))
    return tuple(sorted(result, key=lambda e: tuple(sorted(e))))


LINES = winning_lines()


def won(x):
    return any(e <= x for e in LINES)


def holes(x, o):
    return {next(iter(e-x)) for e in LINES if not e & o and len(e & x) == 4}


def four_domain(base, before, size):
    variables = BOARD-base-before
    degree = size-len(base)
    result = {}
    for line in LINES:
        if line & before:
            continue
        for hole in line-base:
            required = line-base-{hole}
            if not required <= variables or len(required) > degree:
                continue
            choices = sorted(variables-required-{hole})
            for extra in combinations(choices, degree-len(required)):
                x = base | required | frozenset(extra)
                if won(x):
                    continue
                assert holes(x, before) == {hole}
                result[x] = (line, hole)
    return result



O4 = frozenset((4, 33, 62, 91))
O5 = O4 | {0}
C = O5 | {124}
Q = C | {31}
H = frozenset((19, 24, 100, 120))
PHYSICAL_H = frozenset((0, 1, 120, 124))
D1 = frozenset((0, 31, 93, 124))
D2 = frozenset((24, 43, 81, 100))
D3 = frozenset((20, 41, 83, 104))
PAIR_LINES = (frozenset((24, 48, 72, 96, 120)),
              frozenset((100, 105, 110, 115, 120)))
F3 = tuple(25*(0, 3, 2, 1, 4)[p//25]+5*(0, 3, 2, 1, 4)[p//5 % 5]
           +(0, 3, 2, 1, 4)[p % 5] for p in range(125))
G = tuple(25*(p//25)+5*(4-p % 5)+(4-p//5 % 5) for p in range(125))
XYH = tuple(25*(p//5 % 5)+5*(4-p % 5)+(4-p//25) for p in range(125))


def image(points, mapping):
    return frozenset(mapping[p] for p in points)


def max_live(x, o):
    return max((len(e & x) for e in LINES if not e & o), default=0)


def normalized_root(x5):
    x = frozenset(x5)
    assert len(x) == 5 and PHYSICAL_H <= x and not x & O4
    f = G if not x & D2 else XYH
    assert not x & (D2 if f == G else D3)
    xx = image(x, f)
    assert H <= xx and not xx & (O4 | D1)
    back = tuple(f.index(p) for p in range(125))
    return xx, back[0], f


def normal_position(x7):
    x = frozenset(x7)
    assert len(x) == 7 and x <= BOARD and H <= x and not x & C and not won(x)
    return x


@lru_cache(maxsize=1)
def current_fours():
    result = four_domain(H, C, 7)
    assert len(result) == 704
    return result


def geometry():
    for f in (G, XYH, F3):
        assert set(f) == BOARD
        assert {image(e, f) for e in LINES} == set(LINES)
    assert all(F3[F3[p]] == p for p in BOARD)
    assert image(C, F3) == C and image(H, F3) == {9, 24, 100, 120}
    assert F3[31] == 93 and F3[93] == 31
    physical = {PHYSICAL_H | {t} for t in BOARD-PHYSICAL_H-O4}
    normalized = Counter()
    for x in physical:
        xx, q, f = normalized_root(x)
        assert q in BOARD-x-O4 and image(O4 | {q}, f) == O5
        assert max_live(x, O4) <= 3 and not holes(x, O4)
        normalized[tuple(sorted(xx))] += 1
    eligible = BOARD-H-O4-D1
    assert len(physical) == 117 and len(eligible) == len(normalized) == 113
    assert set(normalized) == {tuple(sorted(H | {t})) for t in eligible}
    assert Counter(normalized.values()) == {1: 109, 2: 4}

    actual_pairs = {e for e in LINES if not e & C and len(e & H) == 2}
    assert actual_pairs == set(PAIR_LINES)
    assert max_live(H, C) == 2
    for pair in PAIR_LINES:
        for e in LINES:
            if e != pair and not e & C and e & H:
                assert not ((pair & e)-H)
    # A fork requires two live triples meeting at an empty point. With only
    # three extra X marks their fixed-H incidences would have to sum to >=3.
    for e, f in combinations([e for e in LINES if not e & C], 2):
        if e & f and not (e & f) & H:
            assert len(e & H)+len(f & H) <= 2

    early_fours = four_domain(H, O5, 6)
    expected_early = {H | frozenset(pair) for line in PAIR_LINES
                      for pair in combinations(sorted(line-H), 2)}
    assert set(early_fours) == expected_early and len(early_fours) == 6
    assert all(all(p not in D1 for p in x-H) for x in early_fours)
    reachable_six = set()
    histories = Counter()
    for t in eligible:
        x5 = H | {t}
        for u in BOARD-x5-O5:
            x6 = x5 | {u}
            assert not won(x6)
            reachable_six.add(x6)
            route = 'forced_four' if x6 in early_fours else 'preemption124' if 124 in x6 else 'normal124'
            histories[route] += 1
    assert len(reachable_six) == 6667
    assert histories == {'forced_four': 12, 'preemption124': 113, 'normal124': 12870}

    wins, route_counts = set(), Counter()
    for extra in combinations(sorted(BOARD-H-C), 3):
        x = H | frozenset(extra)
        is_win = any(e <= x for e in PAIR_LINES)
        reachable = any(H | frozenset(pair) not in early_fours and
                        not frozenset(pair) <= {31, 93}
                        for pair in combinations(extra, 2))
        assert reachable == (not is_win)
        if is_win:
            wins.add(tuple(sorted(extra)))
            continue
        both = {31, 93} <= x
        hs = holes(x, C) if x in current_fours() else set()
        assert len(hs) <= 1 and not hs & {31, 93}
        name = ('both_inner' if both else
                'four31' if hs and 31 in x else
                'four93' if hs and 93 in x else
                'four_neither' if hs else
                'quiet31' if 31 in x else
                'quiet93' if 93 in x else 'quiet_neither')
        route_counts[name] += 1
    assert len(wins) == 2
    assert route_counts == {'both_inner': 113, 'four31': 6, 'four93': 6,
                            'four_neither': 692, 'quiet31': 6322,
                            'quiet93': 6322, 'quiet_neither': 233442}
    assert sum(route_counts.values()) == 246903

    bound = Counter()
    outside_transitions = []
    single_bindings = 0
    for x7, (line, h) in current_fours().items():
        actual_o = C | {h}
        assert max_live(x7, actual_o) <= 3
        if not x7 & {31, 93}:
            bound[max_live(x7, actual_o)] += 1
            for p in (31, 93):
                assert not won(x7 | {p}) and holes(x7 | {p}, C | ({93} if p == 31 else {31})) == {h}
            for p in BOARD-x7-actual_o:
                x8 = x7 | {p}
                assert not won(x8)
                hs = holes(x8, actual_o)
                assert len(hs) <= 1 and not hs & {31, 93}
                if hs:
                    q, = hs
                    assert p not in {31, 93}
                    assert max_live(x8, actual_o | {q}) <= 2
                    outside_transitions.append({'x7': sorted(x7), 'o7': sorted(actual_o),
                                                'x8': p, 'o8': q})
        else:
            owned, free = (31, 93) if 31 in x7 else (93, 31)
            assert max_live(x7, actual_o) <= 2
            for p in BOARD-x7-actual_o-{free}:
                x8 = x7 | {p}
                assert not won(x8) and holes(x8, C | {free}) == {h}
                single_bindings += 1
    assert bound == {2: 674, 3: 18}
    assert len(outside_transitions) == 36 and single_bindings == 1320

    # The pre-O6 block can be commuted with124 unless X takes124 itself.
    early_retimings = 0
    for x6, (line, h) in early_fours.items():
        for p in BOARD-x6-(O5 | {h})-{124}:
            x7 = x6 | {p}
            assert not won(x7) and holes(x7, C) == {h}
            normal_position(x7)
            early_retimings += 1
    assert early_retimings == 672
    report = {'physical_initial_roots': 117, 'canonical_initial_roots': 113,
              'canonical_x6_histories': dict(histories), 'canonical_x6_sets': 6667,
              'normal_x7_positions': 246903, 'normal_x7_winning_exclusions': sorted(map(list, wins)),
              'normal_routes': dict(route_counts), 'postblock_bounds': dict(bound),
              'delayed_common_block_transitions': outside_transitions,
              'single_inner_retimings': single_bindings,
              'early_four_retimings': early_retimings,
              'early_fours': [{'x6': sorted(x), 'hole': h} for x, (_, h) in early_fours.items()],
              'preempt124_t': sorted(eligible), 'source_complete_prefix_claim': False}
    return report


if __name__ == '__main__':
    geometry()
