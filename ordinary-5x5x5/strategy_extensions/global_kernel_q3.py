"""Q3 incidence enumeration with arbitrary blocked lines and unavailable cells.

Unlike the O-center catalogue, live carrier lines may pass through the center
provided none of the selected twelve intersection cells is occupied.
"""
from itertools import combinations, permutations

from forcing_q3 import LINES, LINE_INDEX, canonical, is_planar, planes


def small_cubic_gadgets():
    """Planar K3,3 grids and K4 complete quadrilaterals.

    The K3,3 grids are a convenient subfamily; geometric_k33 below supplies
    all carrier-intersection realizations, including diagonal carriers.
    """
    seen = set()
    for name, embed in planes():
        rows = [frozenset(embed(r, s) for s in range(5)) for r in range(5)]
        cols = [frozenset(embed(r, s) for r in range(5)) for s in range(5)]
        for chosen_rows in combinations(range(5), 3):
            for chosen_cols in combinations(range(5), 3):
                support = {embed(r, s) for r in chosen_rows for s in chosen_cols}
                full = [rows[r] for r in chosen_rows]+[cols[s] for s in chosen_cols]
                gadget = {'kind': 'k33', 'plane': name,
                          'lines': [LINE_INDEX[row] for row in full],
                          'targets': [sorted(row & support) for row in full]}
                key = canonical(gadget)
                if key not in seen:
                    seen.add(key)
                    yield gadget
        grid = {embed(r, s) for r in range(5) for s in range(5)}
        contained = [line for line in LINES if line <= grid]
        for full in combinations(contained, 4):
            intersections = [a & b for a, b in combinations(full, 2)]
            if not all(intersections):
                continue
            support = set().union(*intersections)
            if len(support) != 6:
                continue
            gadget = {'kind': 'k4', 'plane': name,
                      'lines': [LINE_INDEX[row] for row in full],
                      'targets': [sorted(row & support) for row in full]}
            key = canonical(gadget)
            if key not in seen:
                seen.add(key)
                yield gadget


def geometric_q3(o=(), x=(), nonplanar_only=False):
    o, x = set(o), set(x)
    ids = [i for i, line in enumerate(LINES) if not line & o]
    lines = [LINES[i] for i in ids]
    size = len(lines)
    intersections = [[None]*size for _ in lines]
    adjacent = [set() for _ in lines]
    for i, j in combinations(range(size), 2):
        shared = lines[i] & lines[j]
        if shared and not shared & (x | o):
            intersections[i][j] = intersections[j][i] = next(iter(shared))
            adjacent[i].add(j)
            adjacent[j].add(i)
    common = [[adjacent[i] & adjacent[j] for j in range(size)] for i in range(size)]
    seen = set()
    for a, b, c in combinations(range(size), 3):
        for w in common[a][b] & adjacent[c]:
            initial = {intersections[a][w], intersections[b][w], intersections[c][w]}
            if len(initial) != 3:
                continue
            for u in common[b][c] - {a, w}:
                first = initial | {intersections[b][u], intersections[c][u]}
                if len(first) != 5:
                    continue
                for v in common[a][c] - {b, w, u}:
                    second = first | {intersections[a][v], intersections[c][v]}
                    if len(second) != 7:
                        continue
                    for z in common[a][b] - {c, w, u, v}:
                        third = second | {intersections[a][z], intersections[b][z]}
                        if len(third) != 9:
                            continue
                        for d in common[u][v] & adjacent[z] - {a, b, c, w}:
                            support = third | {intersections[d][u], intersections[d][v], intersections[d][z]}
                            if len(support) != 12:
                                continue
                            left, right = [a, b, c, d], [u, v, z, w]
                            rows = []
                            for i, line in enumerate(left):
                                rows.append((ids[line], tuple(sorted(intersections[line][other]
                                             for j, other in enumerate(right) if i != j))))
                            for i, line in enumerate(right):
                                rows.append((ids[line], tuple(sorted(intersections[line][other]
                                             for j, other in enumerate(left) if i != j))))
                            key = tuple(sorted(rows))
                            if key in seen:
                                continue
                            seen.add(key)
                            planar = is_planar(support)
                            if nonplanar_only and planar:
                                continue
                            yield {'kind': 'geometric_q3', 'planar': planar,
                                   'lines': [i for i, _ in key],
                                   'targets': [list(target) for _, target in key]}


def geometric_k33(o=(), x=()):
    o, x = set(o), set(x)
    ids = [i for i, line in enumerate(LINES) if not line & o]
    lines = [LINES[i] for i in ids]
    size = len(lines)
    intersections = [[None]*size for _ in lines]
    adjacent = [set() for _ in lines]
    for i, j in combinations(range(size), 2):
        shared = lines[i] & lines[j]
        if shared and not shared & (x | o):
            intersections[i][j] = intersections[j][i] = next(iter(shared))
            adjacent[i].add(j)
            adjacent[j].add(i)
    seen = set()
    for left in combinations(range(size), 3):
        neighbors = set.intersection(*(adjacent[i] for i in left))
        for right in combinations(sorted(neighbors), 3):
            support = {intersections[i][j] for i in left for j in right}
            if len(support) != 9:
                continue
            rows = [(ids[i], tuple(sorted(intersections[i][j] for j in right))) for i in left]
            rows += [(ids[j], tuple(sorted(intersections[i][j] for i in left))) for j in right]
            key = tuple(sorted(rows))
            if key not in seen:
                seen.add(key)
                yield {'kind': 'geometric_k33', 'planar': is_planar(support),
                       'lines': [i for i, _ in key],
                       'targets': [list(target) for _, target in key]}


def geometric_prisms(o=(), x=()):
    o, x = set(o), set(x)
    ids = [i for i, line in enumerate(LINES) if not line & o]
    intersections = {}
    for i, j in combinations(ids, 2):
        shared = LINES[i] & LINES[j]
        if shared and not shared & (x | o):
            intersections[i, j] = intersections[j, i] = next(iter(shared))
    triangles = []
    for lines in combinations(ids, 3):
        edges = list(combinations(lines, 2))
        if all(edge in intersections for edge in edges):
            support = {intersections[edge] for edge in edges}
            if len(support) == 3:
                triangles.append((lines, support))
    seen = set()
    for (left, first), (right, second) in combinations(triangles, 2):
        if set(left) & set(right) or first & second:
            continue
        for matching in permutations(right):
            edges = list(zip(left, matching))
            if not all(edge in intersections for edge in edges):
                continue
            cross = {intersections[edge] for edge in edges}
            if len(cross) != 3 or cross & (first | second):
                continue
            targets = {}
            for family in (left, right):
                for i in family:
                    targets[i] = {intersections[i, j] for j in family if i != j}
            for i, j in edges:
                targets[i].add(intersections[i, j])
                targets[j].add(intersections[i, j])
            key = tuple(sorted((i, tuple(sorted(target))) for i, target in targets.items()))
            if key not in seen:
                seen.add(key)
                yield {'kind': 'geometric_prism', 'planar': is_planar(first | second | cross),
                       'lines': [i for i, _ in key],
                       'targets': [list(target) for _, target in key]}
