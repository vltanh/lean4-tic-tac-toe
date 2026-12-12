"""Exact twenty forced fifth-move roots and all early-corner routes."""
if not __debug__:
    raise RuntimeError("Run the independently checked geometry with assertions enabled.")
from collections import Counter
from functools import lru_cache
from itertools import combinations, product
import json
from math import comb
from pathlib import Path
import sys

CASE = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(CASE))
from clean_forced_companions import domains as clean

BOARD = frozenset(range(125))
A = frozenset((1, 120))
O4 = frozenset((4, 33, 62, 91))
PRIORITY = (0, 124, 31, 24, 100, 20, 104, 43, 81, 41, 83)
CANONICAL = (5, 6, 7, 8, 9, 10, 11, 13, 14, 15)
ACTUAL = CANONICAL + tuple(i+12 for i in CANONICAL)
HOLES = {5: 108, 6: 112, 7: 116, 8: 6, 9: 11, 10: 16, 11: 21,
         13: 105, 14: 110, 15: 115}
XY = tuple(25*(p//5 % 5)+5*(p//25)+p % 5 for p in BOARD)


def image(points):
    return frozenset(XY[p] for p in points)


def configuration(index):
    assert type(index) is int and index in ACTUAL
    representative = index if index in CANONICAL else index-12
    h = HOLES[representative]
    line = (frozenset((104, 108, 112, 116, 120)) if representative < 8 else
            frozenset((1, 6, 11, 16, 21)) if representative < 12 else
            frozenset((100, 105, 110, 115, 120)))
    x5 = A | (line-{h})
    if index != representative:
        x5, line, h = image(x5), image(line), XY[h]
    o5 = O4 | {h}
    # Mirror the fourth reply as well: this preserves the complete physical
    # interception policy under XY, including the singleton collision frames.
    priority = (0, 124, 31, 24 if index == representative else 104)
    a, b, c, d = priority
    assert (a, b, c) == (0, 124, 31) and d in (24, 104)
    assert not set(priority) & (x5 | o5)
    frames = {'main': (x5, o5 | {a, b}, 3),
              'a': (x5 | {a}, o5 | {b, c}, 2),
              'b': (x5 | {b}, o5 | {a, c}, 2),
              'ac': (x5 | {a, c}, o5 | {b, d}, 1),
              'bc': (x5 | {b, c}, o5 | {a, d}, 1)}
    return {'index': index, 'hole': h, 'line': line, 'x5': x5, 'o5': o5,
            'priority': priority, 'frames': frames, 'representative': representative}


def geometry():
    lines = set()
    for direction in product((-1, 0, 1), repeat=3):
        if next((n for n in direction if n), 0) != 1:
            continue
        for start in product(range(5), repeat=3):
            if all(0 <= a+4*b < 5 for a, b in zip(start, direction)):
                lines.add(frozenset(sum((start[j]+t*direction[j])*(25, 5, 1)[j]
                                         for j in range(3)) for t in range(5)))
    assert len(lines) == 109 and lines == set(clean.LINES)
    assert {image(e) for e in lines} == lines and all(XY[XY[p]] == p for p in BOARD)
    assert image(A) == A and image(O4) == O4 and all(XY[p] == p for p in (0, 124, 31))
    remaining = {h for h in clean.roots() if h not in (20, 24, 100, 104)}
    assert len(remaining) == 20 and {configuration(i)['hole'] for i in ACTUAL} == remaining
    reports = {}
    for index in ACTUAL:
        cfg = configuration(index)
        h, x5, o5, priority = (cfg[k] for k in ('hole', 'x5', 'o5', 'priority'))
        assert x5 == clean.roots()[h]['x5']
        assert not x5 & o5 and len(x5) == len(o5) == 5
        assert clean.holes(x5, O4) == {h}
        assert all(e & o5 or len(e & x5) <= 1 for e in lines)
        for label, (base, before, degree) in cfg['frames'].items():
            assert not base & before and len(base)+degree == len(before)+1 == 8
            assert all(e & before or len(e & base)+degree < 5 for e in lines)
            if label != 'main':
                assert comb(len(BOARD-base-before), degree) == (6216 if degree == 2 else 111)
        if index not in CANONICAL:
            source = configuration(index-12)
            for label in ('a', 'b', 'ac', 'bc'):
                bx, bo, bk = source['frames'][label]
                tx, to, tk = cfg['frames'][label]
                assert image(bx) == tx and image(bo) == to and bk == tk
        counts = Counter()
        for x6 in BOARD-x5-o5:
            xx = x5 | {x6}
            q6 = next(p for p in priority if p not in xx | o5)
            oo = o5 | {q6}
            assert not clean.won(xx) and not clean.won(oo)
            for x7 in BOARD-xx-oo:
                xxx = xx | {x7}
                q7 = next(p for p in priority if p not in xxx | oo)
                ooo = oo | {q7}
                assert not clean.won(xxx) and not clean.won(ooo)
                labels = [label for label, (base, before, degree) in cfg['frames'].items()
                          if before == ooo and base <= xxx and len(xxx-base) == degree-1]
                assert len(labels) == 1
                label, = labels
                if label == 'main':
                    checked_x, checked_o = clean.position(xxx, h)
                    assert checked_x == xxx and checked_o == ooo
                else:
                    assert all(e & ooo or len(e & xxx) <= 3 for e in lines)
                counts[label] += 1
        assert counts == {'main': 12656, 'a': 112, 'b': 224, 'ac': 1, 'bc': 2}
        reports[str(index)] = {'hole': h, 'x5': sorted(x5), 'o5': sorted(o5),
                               'priority': list(priority), 'prefix_counts': dict(counts),
                               'interception_auxiliary_positions': 12654}
    return {'roots': reports, 'canonical_pair_roots': list(CANONICAL),
            'actual_roots': list(ACTUAL), 'prefix_histories': 259900,
            'normal_post_o7_states': 126560, 'interception_auxiliary_positions': 253080,
            'interception_ordered_x8_histories': 752580}


@lru_cache(maxsize=20)
def root_for_hole(hole):
    assert type(hole) is int
    matches = [configuration(i) for i in ACTUAL if configuration(i)["hole"] == hole]
    assert len(matches) == 1
    return matches[0]


def all_holes():
    return tuple(configuration(i)["hole"] for i in ACTUAL)
