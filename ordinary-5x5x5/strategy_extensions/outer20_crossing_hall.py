"""An exact K4-core criterion for the outer source's O7=20 crossing pairs.

This solves only the crossing allocation for an arbitrary available-cell
set.  It supplies actual disjoint pairs, not a local-defense or whole-game
theorem.  No source catalog, optimizer, or saved matching is read.
"""
if not __debug__:
    raise RuntimeError('Run the outer20 crossing proof with assertions enabled.')

from itertools import combinations, product
from pathlib import Path
import json
import sys

HERE = Path(__file__).resolve().parent
sys.path[:0] = [str(HERE), str(HERE.parent)]
from threat_closure_geometry import BOARD, LINES

BASE = frozenset((19, 24, 120, 124))
O = frozenset((0, 4, 20, 33, 62, 91, 100))
CROSS = tuple(line for line in LINES if not line & O
              and len({p//25 for p in line}) > 1)
INCIDENCE = {p: tuple(i for i, line in enumerate(CROSS) if p in line)
             for p in set().union(*CROSS)-BASE-O}
assert len(CROSS) == 25 and set(map(len, INCIDENCE.values())) == {1, 2}
SHARED = {p: vertices for p, vertices in INCIDENCE.items() if len(vertices) == 2}
PRIVATE = {i: tuple(sorted(p for p, vertices in INCIDENCE.items() if vertices == (i,)))
           for i in range(len(CROSS))}

# Labels are derived from actual carriers, independently of line numbering.
A = CROSS.index(frozenset((21, 41, 61, 81, 101)))
B = CROSS.index(frozenset((23, 43, 63, 83, 103)))
C = CROSS.index(frozenset((5, 31, 57, 83, 109)))
D = CROSS.index(frozenset((15, 41, 67, 93, 119)))
HUBS = frozenset((A, B, C, D))
PATH_POINTS = {(A, B): (21, 96, 48, 23),
               (A, C): (81, 31), (A, D): (41,),
               (B, C): (83,), (B, D): (43, 93),
               (C, D): (109, 84, 44, 119)}
PATHS = {}
for (first, last), points in PATH_POINTS.items():
    path = [first]
    for p in points:
        endpoints = set(SHARED[p])
        assert path[-1] in endpoints
        path.append(next(iter(endpoints-{path[-1]})))
    assert path[-1] == last
    PATHS[first, last] = tuple(path)
CORE = frozenset(v for path in PATHS.values() for v in path)
CORE_POINTS = frozenset(p for points in PATH_POINTS.values() for p in points)


def adjacency(points):
    result = {i: {} for i in range(len(CROSS))}
    for p in points:
        i, j = SHARED[p]
        result[i][j] = p
        result[j][i] = p
    return result


def terminal_assignment(adjacent, demand):
    """Construct the residual cycle/theta/K4 orientation, or return None.

    Preconditions are the actual geometric core and strict demand between
    zero and degree.  Each returned shared cell pays one vertex's demand.
    """
    assert set(adjacent) == set(demand) and set(adjacent) <= CORE
    assert all(0 < demand[i] < len(neighbors) for i, neighbors in adjacent.items())
    edge_count = sum(map(len, adjacent.values()))//2
    if sum(demand.values()) > edge_count:
        return None
    need, chosen = dict(demand), {}

    def give(i, p):
        if need[i]:
            assert p not in chosen and i in SHARED[p]
            chosen[p] = i
            need[i] -= 1

    def route(path, endpoint):
        assert endpoint in (path[0], path[-1])
        if endpoint == path[0]:
            path = tuple(reversed(path))
        for left, right in zip(path, path[1:]):
            give(right, adjacent[left][right])

    hubs = sorted(i for i, neighbors in adjacent.items() if len(neighbors) == 3)
    if not adjacent:
        return chosen
    if not hubs:
        assert all(len(neighbors) == 2 and demand[i] == 1
                   for i, neighbors in adjacent.items())
        first = current = min(adjacent)
        previous, visited = None, set()
        while True:
            visited.add(current)
            following = min(j for j in adjacent[current] if j != previous)
            give(following, adjacent[current][following])
            previous, current = current, following
            if current == first:
                break
        assert visited == set(adjacent)
    elif len(hubs) == 2:
        first, last = hubs
        paths = []
        for neighbor in sorted(adjacent[first]):
            path = [first, neighbor]
            while path[-1] not in hubs:
                assert len(adjacent[path[-1]]) == 2
                path.append(next(j for j in adjacent[path[-1]] if j != path[-2]))
            assert path[-1] == last
            paths.append(tuple(path))
        assert len(paths) == 3
        assert sum(len(path)-1 for path in paths) == edge_count
        assert demand[first]+demand[last] <= 3
        for k, path in enumerate(paths):
            route(path, first if k < demand[first] else last)
    else:
        assert len(hubs) == 4 and set(hubs) == HUBS
        assert set(adjacent) == CORE and edge_count == len(CORE_POINTS) == 14
        high = sorted(i for i in hubs if demand[i] == 2)
        assert len(high) <= 2
        order = high+sorted(set(hubs)-set(high))
        # A directed 4-cycle gives one incoming path to every hub.  The two
        # diagonals then give another incoming path to order[0] and order[1].
        # Every hub requiring two paths is among those first two vertices.
        oriented = [(order[i], order[(i+1)%4], order[(i+1)%4]) for i in range(4)]
        oriented += [(order[0], order[2], order[0]), (order[1], order[3], order[1])]
        assert len({frozenset((a, b)) for a, b, _ in oriented}) == 6
        for first, last, endpoint in oriented:
            path = PATHS.get((first, last), PATHS.get((last, first)))
            assert path is not None
            route(path, endpoint)
    assert not any(need.values())
    assert len(chosen) == sum(demand.values())
    assert all(sum(i == v for v in chosen.values()) == demand[i] for i in demand)
    return chosen


def k4_pairs(free):
    """Return 25 actual disjoint crossing pairs, exactly when they exist."""
    free = frozenset(free)
    assert all(type(p) is int for p in free) and free <= BOARD-BASE-O
    pairs = [list(p for p in PRIVATE[i] if p in free)[:2] for i in range(len(CROSS))]
    demand = {i: 2-len(pairs[i]) for i in range(len(CROSS))}
    adjacent = adjacency(set(SHARED) & free)

    def give(i, p):
        if demand[i]:
            assert p in CROSS[i] & free
            pairs[i].append(p)
            demand[i] -= 1

    while True:
        if any(demand[i] > len(neighbors) for i, neighbors in adjacent.items()):
            return None
        candidates = [i for i, neighbors in adjacent.items()
                      if demand[i] == 0 or demand[i] == len(neighbors)]
        if not candidates:
            break
        i = min(candidates)
        needed = demand[i]
        for j, p in tuple(adjacent[i].items()):
            give(i if needed else j, p)
            del adjacent[j][i]
        assert demand[i] == 0
        del adjacent[i]
    assigned = terminal_assignment(adjacent, {i: demand[i] for i in adjacent})
    if assigned is None:
        return None
    for p, i in assigned.items():
        give(i, p)
    assert not any(demand.values())
    used = [p for pair in pairs for p in pair]
    assert len(used) == len(set(used)) == 50
    assert all(len(pair) == 2 and set(pair) <= CROSS[i] & free
               for i, pair in enumerate(pairs))
    return pairs


def general_pairs(free):
    """Independent augmenting-path matching on the original board carriers."""
    owner = {}
    def augment(slot, seen):
        for p in sorted(CROSS[slot//2] & free):
            if p in seen:
                continue
            seen.add(p)
            if p not in owner or augment(owner[p], seen):
                owner[p] = slot
                return True
        return False
    if not all(augment(slot, set()) for slot in range(2*len(CROSS))):
        return None
    result = [[] for _ in CROSS]
    for p, slot in owner.items():
        result[slot//2].append(p)
    return result


def hall_accepts(adjacent, demand):
    """Independently check every Hall subset of a small terminal graph."""
    vertices = sorted(adjacent)
    points = sorted({p for neighbors in adjacent.values() for p in neighbors.values()})
    point_index = {p: i for i, p in enumerate(points)}
    incident = [sum(1 << point_index[p] for p in adjacent[i].values()) for i in vertices]
    neighborhoods, requirements = [0]*(1 << len(vertices)), [0]*(1 << len(vertices))
    for subset in range(1, 1 << len(vertices)):
        low = subset & -subset
        k = low.bit_length()-1
        neighborhoods[subset] = neighborhoods[subset ^ low] | incident[k]
        requirements[subset] = requirements[subset ^ low] + demand[vertices[k]]
        if requirements[subset] > neighborhoods[subset].bit_count():
            return False
    return True


def verify():
    graph = adjacency(SHARED)
    isolated = {i for i, neighbors in graph.items() if not neighbors}
    leaves = {i for i, neighbors in graph.items() if len(neighbors) == 1}
    assert {CROSS[i] for i in isolated} == {
        frozenset((2, 27, 52, 77, 102)), frozenset((10, 35, 60, 85, 110)),
        frozenset((24, 49, 74, 99, 124))}
    assert len(leaves) == 10 and set(graph)-isolated-leaves == CORE
    assert len(CORE) == 12 and len(CORE_POINTS) == 14
    assert len(SHARED) == 24 and sum(map(len, PRIVATE.values())) == 71
    assert {p for p, endpoints in SHARED.items() if set(endpoints) <= CORE} == CORE_POINTS
    assert {frozenset(key) for key in PATHS} == set(map(frozenset, combinations(HUBS, 2)))
    assert sorted(map(len, PATH_POINTS.values())) == [1, 1, 2, 2, 4, 4]
    assert all(len(set(graph[i]) & CORE) == (3 if i in HUBS else 2) for i in CORE)

    # Only residual topology is enumerated: 2^14 edge subsets, of which just
    # 15 have minimum degree two.  They have 48 strict demand profiles.
    points = sorted(CORE_POINTS)
    topologies = profiles = impossible = 0
    shapes = {'empty': 0, 'cycle': 0, 'theta': 0, 'K4': 0}
    for bits in range(1 << len(points)):
        selected = [p for k, p in enumerate(points) if bits >> k & 1]
        residual = adjacency(selected)
        residual = {i: neighbors for i, neighbors in residual.items() if neighbors}
        if any(len(neighbors) < 2 for neighbors in residual.values()):
            continue
        topologies += 1
        hubs = sum(len(neighbors) == 3 for neighbors in residual.values())
        shape = 'empty' if not residual else {0: 'cycle', 2: 'theta', 4: 'K4'}[hubs]
        shapes[shape] += 1
        vertices = sorted(residual)
        for values in product(*(range(1, len(residual[i])) for i in vertices)):
            demand = dict(zip(vertices, values))
            profiles += 1
            expected = sum(values) <= len(selected)
            assignment = terminal_assignment(residual, demand)
            assert (assignment is not None) == expected == hall_accepts(residual, demand)
            impossible += not expected
    assert shapes == {'empty': 1, 'cycle': 7, 'theta': 6, 'K4': 1}
    assert (topologies, profiles, impossible) == (15, 48, 11)

    # Check reduction implementation against original-cell matching on
    # deterministic availability perturbations; the proof above applies
    # to all availability sets, not just these regression examples.
    full = BOARD-BASE-O
    examples = [full, frozenset(), frozenset(SHARED), full-set(SHARED)]
    examples += [full-{p} for p in sorted(full)]
    examples += [full-set(pair) for pair in combinations(sorted(SHARED), 2)]
    for free in examples:
        assert (k4_pairs(free) is not None) == (general_pairs(free) is not None)
    return {'crossing_lines': 25, 'private_cells': 71, 'shared_cells': 24,
            'isolated_lines': 3, 'leaf_lines': 10, 'core_vertices': 12,
            'core_edges': 14, 'subdivision_path_lengths': [1, 1, 2, 2, 4, 4],
            'terminal_topologies': topologies, 'terminal_demand_profiles': profiles,
            'impossible_terminal_profiles': impossible, 'topology_counts': shapes,
            'independent_full_cell_matching_comparisons': len(examples),
            'arbitrary_available_set_criterion': True,
            'new_local_defense_claim': False, 'new_full_family_claim': False}


if __name__ == '__main__':
    print(json.dumps(verify(), sort_keys=True))
