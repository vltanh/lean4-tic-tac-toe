"""Small geometric checks for forced-block chains on the five-cube.

This file contains no game search and reads no certificates.  The proofs in
threat_closure_geometry.md reduce the relevant lower bounds to 13 directions,
25 plane normals, and the incidence of the fixed marks with those planes.
"""

from collections import Counter, defaultdict
from itertools import combinations, product
from math import gcd
import json


BOARD = frozenset(range(125))


def point(x, y, z):
    return 25 * x + 5 * y + z


def xyz(p):
    return p // 25, p // 5 % 5, p % 5


def sub(a, b):
    return tuple(x - y for x, y in zip(a, b))


def dot(a, b):
    return sum(x * y for x, y in zip(a, b))


def cross(a, b):
    return (a[1] * b[2] - a[2] * b[1],
            a[2] * b[0] - a[0] * b[2],
            a[0] * b[1] - a[1] * b[0])


def primitive(v):
    assert any(v)
    g = gcd(*v)
    v = tuple(x // g for x in v)
    return v if next(x for x in v if x) > 0 else tuple(-x for x in v)


def make_lines():
    result = set()
    for d in product((-1, 0, 1), repeat=3):
        if not any(d) or next(x for x in d if x) != 1:
            continue
        for a in product(range(5), repeat=3):
            row = [tuple(a[i] + t * d[i] for i in range(3))
                   for t in range(5)]
            if all(0 <= q < 5 for p in row for q in p):
                result.add(frozenset(point(*p) for p in row))
    result = tuple(sorted(result, key=lambda l: tuple(sorted(l))))
    assert len(result) == 109
    assert all(len(l) == 5 for l in result)
    assert all(len(l & m) <= 1 for l, m in combinations(result, 2))
    return result


LINES = make_lines()


def direction(line):
    a, b = sorted(line)[:2]
    return primitive(sub(xyz(b), xyz(a)))


DIR = {line: direction(line) for line in LINES}
DIRECTIONS = frozenset(DIR.values())
assert len(DIRECTIONS) == 13
NORMALS = frozenset(primitive(cross(a, b))
                    for a, b in combinations(DIRECTIONS, 2))
assert len(NORMALS) == 25


def plane_families():
    """All affine planes that contain two nonparallel full winning lines.

    The lines need not intersect inside the board.  Their directions
    determine a normal among NORMALS; their exact offsets then agree.
    """
    result = {}
    for n in NORMALS:
        by_offset = defaultdict(list)
        for line in LINES:
            if dot(n, DIR[line]) == 0:
                by_offset[dot(n, xyz(next(iter(line))))].append(line)
        for c, rows in by_offset.items():
            if len({DIR[line] for line in rows}) >= 2:
                result[n, c] = tuple(rows)
    return result


PLANES = plane_families()
FOUR_PLANES = {p: rows for p, rows in PLANES.items()
               if len({DIR[line] for line in rows}) == 4}


def expected_grid_planes():
    result = set()
    for axis in range(3):
        n = tuple(int(i == axis) for i in range(3))
        result.update((n, c) for c in range(5))
    for i, j in combinations(range(3), 2):
        for sign, c in ((-1, 0), (1, 4)):
            n = tuple(1 if k == i else sign if k == j else 0
                      for k in range(3))
            result.add((n, c))
    return result


assert set(FOUR_PLANES) == expected_grid_planes()
assert len(FOUR_PLANES) == 21


def contains(p, marks):
    n, c = p
    return all(dot(n, xyz(q)) == c for q in marks)


def live_directions(rows, o):
    return {DIR[line] for line in rows if not line & o}


def four_direction_planes(o):
    return {p for p, rows in FOUR_PLANES.items()
            if len(live_directions(rows, o)) == 4}


def possible_triangle_planes(o, fixed):
    """An overapproximation, sufficient for the triangle argument.

    A triangle needs three distinct directions in one plane.  We do not
    enumerate triangles; we inspect their necessary plane conditions.
    """
    return {p for p, rows in PLANES.items()
            if contains(p, fixed) and len(live_directions(rows, o)) >= 3}


Q = frozenset((0, 4, 31, 33, 62, 91, 124))
O5 = frozenset((0, 33, 62, 91, 124))
O4 = frozenset((4, 33, 62, 91))
A = frozenset((1, 93, 121))
B = frozenset((1, 120))


def check_plane_lemmas():
    direction_counts = Counter(sum(dot(n, d) == 0 for d in DIRECTIONS)
                               for n in NORMALS)
    assert direction_counts == {2: 12, 3: 4, 4: 9}
    assert all(len({DIR[l] for l in rows}) <= 4 for rows in PLANES.values())
    assert not four_direction_planes(Q)
    assert not four_direction_planes(O5)
    uncovered = four_direction_planes(O4)
    assert uncovered == {((1, 0, 0), 4), ((0, 1, 0), 4), ((0, 0, 1), 0)}
    assert all(not contains(p, {1}) for p in uncovered)

    # These checks use only the center as an O mark.  More O marks can
    # only remove live directions, so the statements persist afterward.
    assert not possible_triangle_planes({62}, A)
    assert not possible_triangle_planes({62}, B)
    normal = primitive(cross(sub(xyz(93), xyz(1)),
                             sub(xyz(121), xyz(1))))
    assert normal == (1, -1, 0)
    assert dot(normal, xyz(1)) == 0
    assert live_directions(PLANES[normal, 0], {62}) == {
        (0, 0, 1), (1, 1, 0)}

    # The two-point anchor statement can also be seen directly from the
    # normals: among all orientations supporting >=3 directions, only
    # x=y can contain both 1 and120.
    anchored = {n for n in NORMALS
                if sum(dot(n, d) == 0 for d in DIRECTIONS) >= 3
                and dot(n, sub(xyz(120), xyz(1))) == 0}
    assert anchored == {(1, -1, 0)}
    return {
        "winning_lines": len(LINES),
        "winning_directions": len(DIRECTIONS),
        "plane_normals": len(NORMALS),
        "normal_direction_counts": dict(sorted(direction_counts.items())),
        "four_direction_grid_planes": len(FOUR_PLANES),
        "O4_uncovered_grid_planes": [list(n) + [c] for n, c in sorted(uncovered)],
        "O5_uncovered_grid_planes": 0,
        "Q_uncovered_grid_planes": 0,
        "center_A_triangle_planes": 0,
        "center_B_triangle_planes": 0,
    }


def fixed_stars(fixed, o):
    live = [line for line in LINES if not line & o]
    assert all(len(line & fixed) <= 1 for line in live)
    stars = [line for line in live if line & fixed]
    crossings = [(l, m, next(iter(l & m)))
                 for l, m in combinations(stars, 2)
                 if (l & fixed) != (m & fixed) and l & m]
    return live, stars, crossings


def check_reset():
    live, stars, crossings = fixed_stars(B, O4)
    assert len(stars) == 8 and not crossings
    roots = {}
    for line in stars:
        for hole in line - B:
            x = B | (line - {hole})
            assert len(x) == 5 and not x & O4 and hole not in x | O4
            assert {l for l in live if len(l & x) == 4} == {line}
            # This is a consequence of the separated-star argument in
            # the accompanying proof, not a search through X positions.
            assert max(len(l & x) for l in LINES if not l & (O4 | {hole})) == 1
            roots[tuple(sorted(x))] = hole
    assert len(roots) == 32
    return {"main_prefix_star_lines": 8,
            "main_prefix_forced_roots": len(roots),
            "maximum_live_X_after_each_block": 1,
            "following_X_moves_unable_to_make_four": 2}


def check_delayed_second_blocks():
    """Classify the only possible second historical block at X8.

    Two four-X lines use at least7 X marks.  Since A has3 marks, each
    live line meets A in at mostone mark, and X8 has8 marks, they must
    intersect and pass through two different anchors.  Their two star
    crossings below therefore give the complete list without traversing
    the3780roots or their legal nextmoves.
    """
    live, _, crossings = fixed_stars(A, Q | {120})
    assert len(crossings) == 2
    assert {q for _, _, q in crossings} == {21, 101}
    assert all({next(iter(l & A)), next(iter(m & A))} == {1, 121}
               for l, m, _ in crossings)
    positions = set()
    incidents = set()
    roots = set()
    for l, m, intersection in crossings:
        for hl in l - A - {intersection}:
            for hm in m - A - {intersection}:
                sl, sm = l - {hl}, m - {hm}
                x8 = A | sl | sm
                assert len(x8) == 8 and not x8 & (Q | {120})
                assert hl not in x8 | Q | {120} and hm not in x8 | Q | {120}
                positions.add(tuple(sorted(x8)))
                for first, hfirst, second, hsecond in ((l, hl, m, hm),
                                                      (m, hm, l, hl)):
                    for xp in x8 - A - first:
                        x7 = x8 - {xp}
                        before = Q - {4}
                        actual = before | {hfirst}
                        assert len(x7) == 7 and not x7 & actual
                        # Both blocked lines are outside Q, as required
                        # by the main delayed-counter domain.
                        assert {t for t in live if len(t & x7) == 4} == {first}
                        assert {t for t in LINES if not t & actual and len(t & x8) == 4} == {second}
                        assert first - x7 == {hfirst}
                        assert second - x8 == {hsecond}
                        assert not any(t <= x7 or t <= x8 for t in LINES)
                        root = (tuple(sorted(x7)), hfirst)
                        roots.add(root)
                        incidents.add((root, xp, hsecond))
    assert len(positions) == 18
    assert len(roots) == 36
    assert len(incidents) == 72
    return {"delayed_counter_star_crossings": 2,
            "second_block_X8_sets": len(positions),
            "second_block_X7_roots": len(roots),
            "second_block_root_move_incidents": len(incidents),
            "latest_quiet_X_move": 9,
            "latest_permanent_handoff_O_move": 10}


def main():
    report = {}
    report.update(check_plane_lemmas())
    report.update(check_reset())
    report.update(check_delayed_second_blocks())
    print(json.dumps(report, indent=2, sort_keys=True))
    print("PASS: geometric forced-block bounds and complete small exceptional classification")
    print("This check supplies geometric lemmas; it does not replay the existing defensive certificates.")


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Run this checker with assertions enabled.")
    main()
