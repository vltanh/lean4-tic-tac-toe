"""Exact crossing-pair criterion at the fixed-four-X outer source, O7=72.

No local-defense or whole-family claim is made.  This replaces only the
crossing-line bipartite matching by private-cell and forced-edge reductions.
"""
from itertools import product
import json
from pathlib import Path
import sys

if not __debug__:
    raise RuntimeError('Run the square crossing checker with assertions enabled.')

HERE = Path(__file__).resolve().parent
CASE = HERE.parent
sys.path[:0] = [str(HERE), str(CASE)]
from threat_closure_geometry import BOARD, LINES, xyz

BASE = frozenset((19, 24, 120, 124))
O = frozenset((0, 4, 33, 62, 72, 91, 100))
CROSS = tuple(line for line in LINES
              if not line & O and len({xyz(p)[0] for p in line}) > 1)
INCIDENCE = {p: tuple(i for i, line in enumerate(CROSS) if p in line)
             for p in set().union(*CROSS) - BASE - O}
assert len(CROSS) == 24
assert set(map(len, INCIDENCE.values())) == {1, 2}
SHARED = {p: vertices for p, vertices in INCIDENCE.items() if len(vertices) == 2}
PRIVATE = {i: tuple(p for p, vertices in INCIDENCE.items() if vertices == (i,))
           for i in range(len(CROSS))}

# Geometric labels do not depend on the numbering of the generated carriers.
HUB_A = CROSS.index(frozenset(26*t+5 for t in range(5)))
HUB_B = CROSS.index(frozenset(26*t+15 for t in range(5)))
PATH_POINTS = ((31, 81, 41), (83, 43, 93), (109, 84, 44, 119))
PATHS = []
for points in PATH_POINTS:
    path = [HUB_A]
    for p in points:
        endpoints = set(SHARED[p])
        assert path[-1] in endpoints
        path.append(next(iter(endpoints-{path[-1]})))
    assert path[-1] == HUB_B
    PATHS.append(tuple(path))
PATHS = tuple(PATHS)
CORE = frozenset(v for path in PATHS for v in path)
CORE_POINTS = frozenset(p for path in PATH_POINTS for p in path)


def general_pairs(free):
    """Independent ordinary augmenting-path matching, two slots per line."""
    chosen = {}

    def augment(slot, seen):
        i = slot // 2
        for p in sorted(CROSS[i] & free):
            if p in seen:
                continue
            seen.add(p)
            if p not in chosen or augment(chosen[p], seen):
                chosen[p] = slot
                return True
        return False

    if not all(augment(slot, set()) for slot in range(2*len(CROSS))):
        return None
    answer = [[] for _ in CROSS]
    for p, slot in chosen.items():
        answer[slot//2].append(p)
    return answer


def theta_pairs(free):
    """Return 24 disjoint pairs or None, exactly for any available-cell set.

    The caller may remove arbitrarily many X/reserved cells.  In particular,
    it need not trust a local-game solver or have a complete slice cover.
    """
    free = frozenset(free)
    assert all(type(p) is int for p in free) and free <= BOARD - BASE - O
    pairs = [list(sorted(set(PRIVATE[i]) & free))[:2] for i in range(len(CROSS))]
    demand = {i: 2-len(pairs[i]) for i in range(len(CROSS))}
    adjacent = {i: {} for i in range(len(CROSS))}
    for p, (i, j) in SHARED.items():
        if p in free:
            adjacent[i][j] = p
            adjacent[j][i] = p

    def give(i, p):
        if demand[i]:
            assert p in free and p in CROSS[i]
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
            if needed:
                # Every remaining incident cell is compulsory for this line.
                give(i, p)
            else:
                # This line is already protected; its edge is private to j.
                give(j, p)
            del adjacent[j][i]
        assert demand[i] == 0
        del adjacent[i]

    if adjacent:
        # A proper nonempty subgraph of this theta with minimum degree two
        # is one of its three cycles.  Otherwise it is the entire theta.
        hubs = [i for i, neighbors in adjacent.items() if len(neighbors) == 3]
        if not hubs:
            assert all(len(neighbors) == 2 and demand[i] == 1
                       for i, neighbors in adjacent.items())
            first = current = min(adjacent)
            previous = None
            visited = set()
            while True:
                visited.add(current)
                following = min(j for j in adjacent[current] if j != previous)
                give(following, adjacent[current][following])
                previous, current = current, following
                if current == first:
                    break
            assert visited == set(adjacent)
        else:
            assert set(adjacent) == CORE and set(hubs) == {HUB_A, HUB_B}
            assert all(len(adjacent[i]) == 2 and demand[i] == 1
                       for i in CORE - set(hubs))
            if demand[HUB_A] + demand[HUB_B] > 3:
                return None
            to_first = demand[HUB_A]
            for k, (path, points) in enumerate(zip(PATHS, PATH_POINTS)):
                # Each oriented path pays its internal unit demands and
                # exactly one endpoint demand.  Extra endpoint supply is safe.
                for left, right, p in zip(path, path[1:], points):
                    assert adjacent[left][right] == p
                    give(left if k < to_first else right, p)
    assert not any(demand.values())
    chosen = [p for pair in pairs for p in pair]
    assert len(chosen) == len(set(chosen)) == 48
    assert all(len(pair) == 2 and set(pair) <= CROSS[i] & free
               for i, pair in enumerate(pairs))
    return pairs


def geometry():
    adjacent = {i: set() for i in range(len(CROSS))}
    for p, (i, j) in SHARED.items():
        adjacent[i].add(j)
        adjacent[j].add(i)
    isolated = {i for i, neighbors in adjacent.items() if not neighbors}
    leaves = {i for i, neighbors in adjacent.items() if len(neighbors) == 1}
    assert {CROSS[i] for i in isolated} == {
        frozenset((2,27,52,77,102)), frozenset((10,35,60,85,110)),
        frozenset((20,45,70,95,120)), frozenset((24,49,74,99,124))}
    assert len(leaves) == 11 and set(adjacent)-isolated-leaves == CORE
    for path, points in zip(PATHS, PATH_POINTS):
        for i, j, p in zip(path, path[1:], points):
            assert set(SHARED[p]) == {i, j}
    assert {p for p, vertices in SHARED.items() if set(vertices) <= CORE} == CORE_POINTS
    assert len(CORE) == 9 and len(CORE_POINTS) == 10
    assert all(len(adjacent[v] & CORE) == (3 if v in (HUB_A, HUB_B) else 2) for v in CORE)

    # Exhaust the small residual topology only: all 2^10 core edge subsets.
    # After the safe reductions, demand is strictly between zero and degree.
    # This leaves eight possible terminal states: empty, three cycles,
    # and four demand profiles on the full theta.
    terminal_topologies, terminal_profiles, impossible_profiles = 0, 0, 0
    points = sorted(CORE_POINTS)
    for bits in range(1 << len(points)):
        degrees = {v: 0 for v in CORE}
        selected = [p for k, p in enumerate(points) if bits >> k & 1]
        for p in selected:
            for v in SHARED[p]:
                degrees[v] += 1
        active = {v: degree for v, degree in degrees.items() if degree}
        if any(degree < 2 for degree in active.values()):
            continue
        terminal_topologies += 1
        if active and len(selected) != 10:
            assert all(degree == 2 for degree in active.values())
        elif active:
            assert set(active) == CORE
        vertices = sorted(active)
        for values in product(*(range(1, active[v]) for v in vertices)):
            terminal_profiles += 1
            demands = dict(zip(vertices, values))
            # Realize this terminal profile with actual available board cells.
            # Every off-core line has two private cells.  Each core line gets
            # exactly 2-demand private cells, counting its released leaf edges.
            free = set(selected)
            for i in set(range(len(CROSS)))-CORE:
                assert len(PRIVATE[i]) >= 2
                free.update(sorted(PRIVATE[i])[:2])
            for i in CORE:
                options = set(PRIVATE[i]) | {
                    p for p, endpoints in SHARED.items()
                    if i in endpoints and not set(endpoints) <= CORE}
                needed = 2-demands.get(i, 0)
                assert len(options) >= needed
                free.update(sorted(options)[:needed])
            expected = not (len(selected) == 10
                            and demands[HUB_A] == demands[HUB_B] == 2)
            assert (general_pairs(free) is not None) == expected
            assert (theta_pairs(free) is not None) == expected
            impossible_profiles += not expected
    assert terminal_topologies == 5 and terminal_profiles == 8
    assert impossible_profiles == 1
    return {'crossing_lines': len(CROSS), 'shared_cells': len(SHARED),
            'isolated_lines': len(isolated), 'leaf_lines': len(leaves),
            'theta_vertices': len(CORE), 'theta_edges': len(CORE_POINTS),
            'theta_path_lengths': list(map(len, PATH_POINTS)),
            'terminal_topologies': terminal_topologies,
            'terminal_demand_profiles': terminal_profiles,
            'impossible_terminal_profiles': impossible_profiles}


def check_published_supports():
    """Compare the new criterion with matching on the actual three-anchor book.

    Every compatible q72/axis0 support is checked at every covered anchor
    binding.  This tests only crossing matching, not source-family coverage.
    """
    data = json.loads((CASE/'strategy_extensions/initial0_residual_roots.json').read_text())
    family_base = frozenset(data['base_x'])
    assert BASE <= family_base and not family_base & O
    rows = [row for row in data['supports']
            if row['reply'] == 72 and row['certificate'][0] == 0]
    checked = succeeds = 0
    for row in rows:
        support = frozenset(25*a+p for a, mask in enumerate(row['certificate'][1])
                            for p in range(25) if mask >> p & 1)
        assert not support & (BASE|O)
        for anchor in data['anchors']:
            for b in BOARD-family_base-O-{anchor}:
                x = family_base | {anchor, b}
                if x & support:
                    continue
                free = BOARD-x-O-support
                got, expected = theta_pairs(free), general_pairs(free)
                assert (got is None) == (expected is None)
                checked += 1
                succeeds += got is not None
    assert checked > 0 and succeeds > 0
    return {'published_compatible_support_bindings': checked,
            'successful_pairings': succeeds,
            'local_games_replayed': False, 'new_full_family_claim': False}


if __name__ == '__main__':
    result = geometry()
    if '--published-bindings' in sys.argv[1:]:
        result.update(check_published_supports())
    result.update({'new_local_defense_claim': False, 'new_full_family_claim': False})
    print(json.dumps(result, indent=2, sort_keys=True))
