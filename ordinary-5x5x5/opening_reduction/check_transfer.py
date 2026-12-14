"""Exhaust the scope of residual-isomorphism transfer of the two-round root.

This proves an obstruction to reusing that certificate by exact isomorphism;
it does not prove any new opening strategy or compare nonisomorphic values.
"""

from collections import Counter
from itertools import combinations, permutations, product
from pathlib import Path
import sys

CASE = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(CASE))
from four_round.verify import BOARD, LINES


def mask(points):
    return sum(1 << p for p in points)


def run():
    assert __debug__, "Python assertions must be enabled"
    assert BOARD == set(range(125)) and len(LINES) == 109
    line_masks = tuple(mask(line) for line in LINES)
    line_sets = {frozenset(line) for line in LINES}
    assert len(line_sets) == 109
    assert all(len(a & b) <= 1 for a, b in combinations(line_sets, 2))
    incidences = tuple(sum(1 << i for i, line in enumerate(line_masks)
                           if line >> p & 1) for p in range(125))
    degrees = tuple(m.bit_count() for m in incidences)
    assert degrees[62] == 13
    assert {degrees[p] for p in BOARD - {62}} == {3, 4, 5, 7}
    assert max(degrees[p] for p in BOARD - {62}) == 7
    assert min(degrees) == 3
    degree_seven = {p for p in BOARD if degrees[p] == 7}
    assert len(degree_seven) == 16
    center_lines = {line for line in line_sets if 62 in line}
    assert all(any(p in line for line in center_lines) for p in degree_seven)

    # An isomorphic two-round residual game must have ninety X targets.
    # The following direct check also independently confirms the degree
    # argument in the accompanying proof for every pair of O marks.
    possible_o = {frozenset((a, b)) for a, b in combinations(BOARD, 2)
                  if 109 - (incidences[a] | incidences[b]).bit_count() == 90}
    assert possible_o == {frozenset((62, p)) for p in degree_seven}

    coordinates = tuple(product(range(5), repeat=3))
    rank_maps = [p for p in permutations(range(5))
                 if all(p[4 - i] == 4 - p[i] for i in range(5))]
    maps = set()
    for axes in permutations(range(3)):
        for signs in product((False, True), repeat=3):
            for ranks in rank_maps:
                image = []
                for point in coordinates:
                    q = tuple(4 - ranks[point[axes[i]]] if signs[i]
                              else ranks[point[axes[i]]] for i in range(3))
                    image.append(25 * q[0] + 5 * q[1] + q[2])
                maps.add(tuple(image))
    assert len(maps) == 192
    for image in maps:
        assert set(image) == BOARD and image[62] == 62
        assert {frozenset(image[p] for p in line) for line in line_sets} == line_sets
    assert {image[33] for image in maps} == degree_seven

    o = frozenset((33, 62))
    om = mask(o)
    all_lines = (1 << len(LINES)) - 1
    live_x = all_lines & ~(incidences[33] | incidences[62])

    def profiles(x):
        xm = mask(x)
        a, b = x
        live_o = all_lines & ~(incidences[a] | incidences[b])
        px = tuple(sorted(Counter((line & ~xm).bit_count()
                                  for i, line in enumerate(line_masks)
                                  if live_x >> i & 1).items()))
        po = tuple(sorted(Counter((line & ~om).bit_count()
                                  for i, line in enumerate(line_masks)
                                  if live_o >> i & 1).items()))
        return px, po, live_o

    def joint_degrees(x, live_o):
        return tuple(sorted(Counter(((incidences[p] & live_x).bit_count(),
                                     (incidences[p] & live_o).bit_count())
                                    for p in BOARD - o - set(x)).items()))

    base_x = (1, 57)
    px, po, live_o = profiles(base_x)
    base_joint = joint_degrees(base_x, live_o)
    assert px == ((4, 7), (5, 83))
    assert po == ((3, 1), (4, 16), (5, 83))
    survivors = set()
    checked = 0
    for x in combinations(sorted(BOARD - o), 2):
        checked += 1
        qx, qo, live_o = profiles(x)
        if (qx, qo) == (px, po) and joint_degrees(x, live_o) == base_joint:
            survivors.add(frozenset(x))
    assert checked == 7503
    stabilizer = {image for image in maps if frozenset(image[p] for p in o) == o}
    assert len(stabilizer) == 12
    orbit = {frozenset(image[p] for p in base_x) for image in stabilizer}
    assert survivors == orbit and len(survivors) == 12
    expected = {(1, 37), (1, 57), (19, 37), (19, 63), (37, 115), (37, 121),
                (57, 79), (57, 95), (57, 121), (63, 79), (63, 95), (63, 115)}
    assert {tuple(sorted(x)) for x in survivors} == expected
    full_orbit = {(frozenset(image[p] for p in base_x),
                   frozenset(image[p] for p in o)) for image in maps}
    assert len(full_orbit) == 192
    print("Verified109 lines; the90-live-target condition forces O=center+degree7.")
    print("Verified192 line-preserving maps, transitive on all16 possible O pairs.")
    print("Checked7503 X pairs after normalizing O={33,62}.")
    print("The12 invariant survivors are exactly the12 stabilizer images.")
    print("Exact residual-isomorphism transfer covers exactly192 two-round positions.")
    print("Normalized X pairs:", sorted(expected))


if __name__ == "__main__":
    run()
