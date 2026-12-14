"""All five connected eight-vertex cubic star games and their cube embeddings.

Each of these twelve-cell/eight-triple Maker--Breaker games is defensible.
This enlarges the local certificate vocabulary; it does not solve the game.
The generator avoids any occupied selected cell and any O-blocked carrier.
"""
from itertools import combinations
import json

from forcing_q3 import LINES, is_planar, local_wins


# Representatives of all five connected simple cubic graphs on eight vertices.
# The disconnected sixth graph is two K4s and adds no new disjoint component.
CUBIC8 = (
    ((0,1),(0,2),(0,3),(1,2),(1,3),(2,4),(3,5),(4,7),(4,6),
     (5,6),(5,7),(6,7)),
    ((0,1),(0,2),(0,3),(1,2),(1,4),(2,5),(3,6),(3,4),(4,7),
     (5,7),(5,6),(6,7)),
    ((0,1),(0,2),(0,3),(1,2),(1,4),(2,5),(3,7),(3,6),(4,7),
     (4,6),(5,7),(5,6)),
    ((0,1),(0,2),(0,3),(1,5),(1,4),(2,6),(2,4),(3,6),(3,5),
     (4,7),(5,7),(6,7)),  # Q3
    ((0,1),(0,2),(0,3),(1,5),(1,4),(2,6),(2,4),(3,7),(3,5),
     (4,7),(5,6),(6,7)),
)


def adjacency(edges):
    graph = [set() for _ in range(8)]
    for u, v in edges:
        graph[u].add(v)
        graph[v].add(u)
    return graph


def isomorphic(graph, other):
    """Tiny complete graph-isomorphism check, independent of external packages."""
    def visit(mapping, used):
        if len(mapping) == 8:
            return True
        u = max((u for u in range(8) if u not in mapping),
                key=lambda u: sum(v in mapping for v in graph[u]))
        options = set(range(8)) - used
        for v in graph[u]:
            if v in mapping:
                options &= other[mapping[v]]
        for a, b in mapping.items():
            if a not in graph[u]:
                options -= other[b]
        for v in options:
            if len(graph[u]) != len(other[v]):
                continue
            mapping[u] = v
            if visit(mapping, used | {v}):
                return True
            del mapping[u]
        return False
    return visit({}, set())


def verify_abstract(classify=False):
    graphs = [adjacency(edges) for edges in CUBIC8]
    for i, (edges, graph) in enumerate(zip(CUBIC8, graphs)):
        assert len(set(edges)) == 12
        assert all(len(neighbors) == 3 for neighbors in graph)
        reached, pending = {0}, [0]
        while pending:
            for v in graph[pending.pop()] - reached:
                reached.add(v)
                pending.append(v)
        assert len(reached) == 8
        assert not any(isomorphic(graph, other) for other in graphs[:i])
        targets = [{j for j, edge in enumerate(edges) if v in edge}
                   for v in range(8)]
        assert local_wins(targets)
        if i == 0:
            protected = [(1,3),(2,4),(7,8),(9,10)]
            assert all(local_wins(targets + [set(pair)]) for pair in protected)
            assert local_wins(targets + [{1,3}, {9,10}])
            assert local_wins(targets + [{2,4}, {7,8}])
        # No bridge: every proper target subgame has >= 1 cell excess over
        # 3/2 per target. In particular it cannot use the half-cell exception
        # in the tight round-five budget.
        for selected in range(1, 255):
            rows = [target for j, target in enumerate(targets)
                    if selected >> j & 1]
            assert 2*len(set().union(*rows)) - 3*len(rows) >= 2
    if not classify:
        return {'connected_graphs': 5, 'local_games_defensible': 5}

    disconnected = adjacency(tuple(combinations(range(4), 2))
                             + tuple(combinations(range(4, 8), 2)))
    representatives = graphs + [disconnected]
    graph = [set() for _ in range(8)]
    for v in (1, 2, 3):
        graph[0].add(v)
        graph[v].add(0)
    total = 0
    counts = [0]*6

    def enumerate_completions(i):
        nonlocal total
        while i < 8 and len(graph[i]) == 3:
            i += 1
        if i == 8:
            total += 1
            matches = [j for j, other in enumerate(representatives)
                       if isomorphic(graph, other)]
            assert len(matches) == 1
            counts[matches[0]] += 1
            return
        options = [j for j in range(i+1, 8) if len(graph[j]) < 3]
        for chosen in combinations(options, 3-len(graph[i])):
            for j in chosen:
                graph[i].add(j)
                graph[j].add(i)
            enumerate_completions(i+1)
            for j in chosen:
                graph[i].remove(j)
                graph[j].remove(i)
    enumerate_completions(1)
    assert total == 553 and all(counts)
    return {'connected_graphs': 5, 'local_games_defensible': 5,
            'labeled_completions_with_fixed_first_neighbors': total,
            'isomorphism_counts_including_disconnected': counts}


def geometric_cubic8(o=(), x=(), include_q3=True, graph_types=None):
    """Yield every selected-intersection embedding of the five local games.

    Every graph vertex is mapped injectively to a distinct live carrier line.
    Its three incident graph edges select three distinct intersection cells.
    All twelve selected cells are distinct and unoccupied. Unselected carrier
    intersections impose no restriction: a target is only a subset of a line.
    """
    occupied = set(o) | set(x)
    ids = [i for i, line in enumerate(LINES) if not line & set(o)]
    neighboring = {i: set() for i in ids}
    cell = {}
    for i, j in combinations(ids, 2):
        shared = LINES[i] & LINES[j]
        if shared and not shared & occupied:
            neighboring[i].add(j)
            neighboring[j].add(i)
            cell[i, j] = cell[j, i] = next(iter(shared))
    seen = set()
    for kind, edges in enumerate(CUBIC8):
        if (kind == 3 and not include_q3) or (graph_types is not None and kind not in graph_types):
            continue
        graph = adjacency(edges)

        def visit(mapping, used, support):
            if len(mapping) == 8:
                rows = tuple(sorted((mapping[u], tuple(sorted(
                    cell[mapping[u], mapping[v]] for v in graph[u])))
                    for u in range(8)))
                if rows not in seen:
                    seen.add(rows)
                    yield {'kind': f'cubic8-{kind+1}',
                           'planar': is_planar(support),
                           'lines': [i for i, _ in rows],
                           'targets': [list(t) for _, t in rows],
                           'ports': [[cell[mapping[edges[a][0]], mapping[edges[a][1]]],
                                      cell[mapping[edges[b][0]], mapping[edges[b][1]]]]
                                     for a, b in ((1,3),(2,4),(7,8),(9,10))]
                                    if kind == 0 else []}
                return
            choices = []
            for u in range(8):
                if u in mapping:
                    continue
                near = graph[u] & mapping.keys()
                if not near:
                    continue
                candidates = (set.intersection(*(neighboring[mapping[v]]
                                                 for v in near)) - used)
                options = []
                for i in candidates:
                    new = [cell[i, mapping[v]] for v in near]
                    if len(set(new)) == len(new) and not set(new) & support:
                        options.append((i, set(new)))
                if not options:
                    return
                choices.append((len(options), -len(near), u, options))
            _, _, u, options = min(choices)
            for i, new in options:
                mapping[u] = i
                yield from visit(mapping, used | {i}, support | new)
                del mapping[u]
        for i in ids:
            yield from visit({0: i}, {i}, set())


if __name__ == '__main__':
    import argparse
    from collections import Counter
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--classify', action='store_true')
    parser.add_argument('--tight-position', action='store_true')
    args = parser.parse_args()
    if not __debug__:
        raise SystemExit('Run with assertions enabled.')
    report = verify_abstract(args.classify)
    if args.tight_position:
        games = list(geometric_cubic8({0,4,33,91,124}, {62}))
        counts = Counter(g['kind'] for g in games)
        assert [counts[f'cubic8-{i}'] for i in range(1,6)] == [888,512,0,3204,6]
        nonplanar = Counter(g['kind'] for g in games if not g['planar'])
        assert [nonplanar[f'cubic8-{i}'] for i in range(1,6)] == [824,0,0,0,6]
        report.update(geometric_counts=dict(counts), nonplanar_counts=dict(nonplanar))
    print(json.dumps(report, indent=2))
