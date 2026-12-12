"""Exact structural decision for linear rank-three, cell-degree-two games.

This is a Maker-first Maker--Breaker component theorem, not a solution of the
ordinary cube.  The mathematical premises and their specialization are in
degree_two_rank_three.md.  Outcome decisions inspect at most two complete
move pairs; arbitrarily long forcing chains are recognized by connectivity.

No local minimax is used by breaker() or reply().  The optional independent
comparison gate imports the repository's older exact minimax implementation.
"""

from functools import cache
from itertools import combinations, product
import json
from pathlib import Path
import sys
import time


def bits(mask):
    while mask:
        point = mask & -mask
        yield point
        mask ^= point


def active(edges):
    mask = 0
    for edge in edges:
        mask |= edge
    return mask


def validate(edges):
    """Reject inputs outside the theorem, including noncanonical inputs."""
    if (not isinstance(edges, tuple)
            or not all(type(edge) is int and edge >= 0 for edge in edges)
            or edges != tuple(sorted(set(edges)))):
        raise ValueError('Targets must be a sorted tuple of distinct nonnegative masks.')
    if any(edge.bit_count() > 3 for edge in edges):
        raise ValueError('Every target must have at most three cells.')
    if any((left & right).bit_count() > 1
           for left, right in combinations(edges, 2)):
        raise ValueError('Distinct targets must intersect in at most one cell.')
    degree = {}
    for edge in edges:
        for point in bits(edge):
            degree[point] = degree.get(point, 0) + 1
            if degree[point] > 2:
                raise ValueError('A cell belongs to more than two targets.')


def components(edges):
    """Connected target components, ignoring cells outside every target."""
    incident = {}
    for i, edge in enumerate(edges):
        for point in bits(edge):
            incident.setdefault(point, []).append(i)
    remaining = set(range(len(edges)))
    result = []
    while remaining:
        first = remaining.pop()
        stack, selected = [first], [edges[first]]
        while stack:
            i = stack.pop()
            for point in bits(edges[i]):
                for j in incident[point]:
                    if j in remaining:
                        remaining.remove(j)
                        stack.append(j)
                        selected.append(edges[j])
        result.append(tuple(sorted(selected)))
    return tuple(sorted(result))


def contract(edges, point):
    """Maker claims point: remove it from every target."""
    return tuple(sorted({edge & ~point for edge in edges}))


def delete(edges, point):
    """Breaker claims point: delete every target containing it."""
    return tuple(edge for edge in edges if not edge & point)


def obstruction(edges):
    """An immediate win, or two two-cell targets in one component."""
    return (any(edge.bit_count() < 2 for edge in edges)
            or any(sum(edge.bit_count() == 2 for edge in part) >= 2
                   for part in components(edges)))


def _answers(short):
    # A singleton after Maker's move forces Breaker's answer.  Distinct
    # singletons cannot both be blocked.  Empty targets are already won.
    if 0 in short:
        return ()
    singles = tuple(edge for edge in short if edge.bit_count() == 1)
    if len(singles) > 1:
        return ()
    return singles if singles else tuple(bits(active(short)))


@cache
def _with_two_target(edges):
    """Exact decision on a connected component containing a two-target.

    The only nontrivial case has exactly one such target.  Galliot--Gravier--
    Sivignon Theorem 3.22 becomes this one-round obstruction test because
    degree two rules out positive-length tadpole tails.  Cycles remain.
    """
    assert len(components(edges)) == 1
    assert any(edge.bit_count() == 2 for edge in edges)
    if obstruction(edges):
        return False
    for x in bits(active(edges)):
        short = contract(edges, x)
        if not any(not obstruction(delete(short, y)) for y in _answers(short)):
            return False
    return True


@cache
def _all_triples(edges):
    """Kutz Lemma 24: inspect only components with a new two-target.

    This is a decision reduction.  Actual response extraction below applies
    the full outcome predicate, rather than treating an arbitrary partial
    witness from this reduction as an already justified response policy.
    """
    assert edges and all(edge.bit_count() == 3 for edge in edges)
    assert len(components(edges)) == 1
    for x in bits(active(edges)):
        short = contract(edges, x)
        found = False
        for y in _answers(short):
            residual = delete(short, y)
            if any(edge.bit_count() < 2 for edge in residual):
                continue
            affected = (part for part in components(residual)
                        if any(edge.bit_count() == 2 for edge in part))
            if all(_with_two_target(part) for part in affected):
                found = True
                break
        if not found:
            return False
    return True


@cache
def _outcome(edges):
    if any(edge.bit_count() < 2 for edge in edges):
        return False
    for part in components(edges):
        if any(edge.bit_count() == 2 for edge in part):
            if not _with_two_target(part):
                return False
        elif not _all_triples(part):
            return False
    return True


def breaker(edges):
    """Whether Breaker wins with Maker next, for the validated class.

    Each target is a bitmask of its remaining free cells.  A zero mask means
    Maker has already completed a target; a singleton means Maker can win
    on the next move.  An empty tuple has no remaining target and is safe.
    """
    validate(edges)
    return _outcome(edges)


def reply(edges, x, free=None):
    """Return a real safe Breaker reply and the updated target tuple.

    x and the returned reply are one-bit masks.  free is the mask of all
    currently free cells, including x; if omitted it is active(edges).
    Supplying free permits moves outside every target.  The result has the
    form (y, residual); y is None only when Maker's move exhausts the board.

    The caller retains free and updates it by deleting x and, if present, y.
    All residual components are checked, including unchanged triple-only
    components.  This procedure uses the polynomial decision predicate; it
    does not recursively search the full future game tree.
    """
    validate(edges)
    if type(x) is not int or x <= 0 or x.bit_count() != 1:
        raise ValueError('The Maker move must be a one-bit mask.')
    if free is None:
        free = active(edges)
    if (type(free) is not int or free < 0 or not free & x
            or active(edges) & ~free):
        raise ValueError('The free-cell mask must contain the move and every target.')
    if not _outcome(edges):
        raise ValueError('No Breaker strategy is certified for this component.')
    short = contract(edges, x)
    available = free & ~x
    if not short:
        return (available & -available if available else None), ()
    for y in _answers(short):
        residual = delete(short, y)
        if _outcome(residual):
            assert y & available
            return y, residual
    raise AssertionError('The exact decision certified a game with no safe reply.')


def stars(graph_edges):
    """Convert a simple cubic graph to its three-edge vertex-star targets."""
    graph_edges = tuple(sorted(tuple(sorted(edge)) for edge in graph_edges))
    if (len(set(graph_edges)) != len(graph_edges)
            or any(len(edge) != 2 or edge[0] == edge[1] for edge in graph_edges)):
        raise ValueError('The graph must be simple.')
    vertices = sorted(set().union(*map(set, graph_edges)))
    targets = tuple(sorted(sum(1 << i for i, edge in enumerate(graph_edges) if v in edge)
                           for v in vertices))
    validate(targets)
    if any(edge.bit_count() != 3 for edge in targets):
        raise ValueError('The graph must be cubic.')
    return targets


# Six cells from K4 minus one edge, together with one assigned external port.
# A response in this table leaves the two listed disjoint defensive pairs.
DIAMOND_TARGETS = (12, 21, 26, 35)
DIAMOND_REPLIES = (
    (2, ((3, 4), (1, 5))),
    (2, ((3, 4), (0, 5))),
    (3, ((0, 4), (1, 5))),
    (2, ((1, 4), (0, 5))),
    (2, ((1, 3), (0, 5))),
    (0, ((2, 3), (1, 4))),
)


def check_diamond_kernel():
    """Six literal containment/disjointness checks; no game search."""
    validate(DIAMOND_TARGETS)
    for x, (y, pairs) in enumerate(DIAMOND_REPLIES):
        used = (1 << x) | (1 << y)
        assert x != y and used.bit_count() == 2
        pair_masks = tuple(sum(1 << p for p in pair) for pair in pairs)
        for pair in pair_masks:
            assert pair.bit_count() == 2 and not pair & used
            used |= pair
        assert used == (1 << 6) - 1
        for edge in delete(contract(DIAMOND_TARGETS, 1 << x), 1 << y):
            assert any(pair & edge == pair for pair in pair_masks)
    return 6


def diamond_ring(k):
    """A cubic graph formed from k diamonds, k >= 2."""
    if type(k) is not int or k < 2:
        raise ValueError('A diamond ring needs at least two diamonds.')
    edges = {(4*j+u, 4*j+v) for j in range(k)
             for u, v in combinations(range(4), 2) if (u, v) != (0, 1)}
    edges |= {tuple(sorted((4*j+1, 4*((j+1) % k)))) for j in range(k)}
    return tuple(sorted(edges))


def check_diamond_ring(k):
    """Check the explicit disjoint six-cell decomposition for one ring."""
    graph_edges = diamond_ring(k)
    number = {edge: i for i, edge in enumerate(graph_edges)}
    supports, covered = [], set()
    for j in range(k):
        offset = 4*j
        previous = 4*((j-1) % k) + 1
        local_edges = ((offset, offset+2), (offset, offset+3),
                       (offset+1, offset+2), (offset+1, offset+3),
                       (offset+2, offset+3), tuple(sorted((previous, offset))))
        cells = tuple(number[edge] for edge in local_edges)
        support = sum(1 << p for p in cells)
        assert support.bit_count() == 6 and not any(support & old for old in supports)
        supports.append(support)
        for vertex in range(offset, offset+4):
            target = sum(1 << i for i, edge in enumerate(local_edges) if vertex in edge)
            assert target in DIAMOND_TARGETS
            covered.add(vertex)
    assert len(covered) == 4*k
    assert active(tuple(supports)).bit_count() == 6*k == len(graph_edges)
    return {'diamonds': k, 'targets': 4*k, 'cells': 6*k}


def graph_cases():
    result = {'K4': (tuple(combinations(range(4), 2)), True),
              'K33': (tuple((a, b) for a in range(3) for b in range(3, 6)), True)}
    for k in (3, 4, 5, 6):
        edges = tuple({tuple(sorted(edge)) for i in range(k)
                       for edge in ((i, (i+1) % k), (i+k, (i+1) % k+k), (i, i+k))})
        result[f'prism{k}'] = edges, k <= 4
    for k in (4, 5, 6):
        edges = tuple({tuple(sorted(edge)) for i in range(2*k)
                       for edge in ((i, (i+1) % (2*k)), (i, (i+k) % (2*k)))})
        result[f'mobius{2*k}'] = edges, k == 4
    petersen = tuple({tuple(sorted(edge)) for i in range(5)
                     for edge in ((i, (i+1) % 5), (i+5, (i+2) % 5+5), (i, i+5))})
    result['petersen'] = petersen, False
    for k in (2, 3, 4, 8):
        result[f'diamond-ring-{k}'] = diamond_ring(k), True
    bridge = set()
    for shift in (0, 5):
        bridge |= {(shift+u, shift+v) for u, v in combinations(range(4), 2)
                   if (u, v) != (0, 1)}
        bridge |= {(shift, shift+4), (shift+1, shift+4)}
    bridge.add((4, 9))
    result['bridge10'] = tuple(bridge), False
    return result


def _basic_checks():
    assert breaker(())
    assert not breaker((0,)) and not breaker((1,))
    assert breaker((3,)) and breaker((3, 12))
    assert not breaker((3, 6))
    # A linear triangle is a length-zero-tail tadpole (a cycle), not omitted.
    cycle = (7, 28, 49)
    assert not obstruction(cycle)
    assert obstruction(contract(cycle, 1))
    for invalid in ((15,), (7, 11), (3, 5, 9), (3, 3)):
        try:
            breaker(invalid)
        except ValueError:
            pass
        else:
            raise AssertionError(('Accepted out-of-scope input', invalid))
    assert reply((), 1, free=1) == (None, ())
    assert reply((), 1, free=3) == (2, ())
    assert reply((3,), 4, free=7) == (1, ())
    assert reply((3,), 1) == (2, ())


def verify(compare_exact=False, extended=False):
    _basic_checks()
    report = {'class': 'linear rank at most three; every cell in at most two targets',
              'literature_theorems_are_explicit_premises': True,
              'ordinary_empty_board_solved': False,
              'diamond_table_rows': check_diamond_kernel(),
              'diamond_ring_decompositions': [check_diamond_ring(k) for k in (2, 3, 4, 8)],
              'graphs': []}
    exact = None
    if compare_exact or extended:
        sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
        from four_round.verify import defender as exact
    total_hot = 0
    compared = 0
    for name, (graph_edges, expected) in graph_cases().items():
        targets = stars(graph_edges)
        start = time.monotonic()
        result = breaker(targets)
        elapsed = time.monotonic() - start
        assert result == expected, name
        did_compare = exact is not None and len(graph_edges) <= 18
        if did_compare:
            assert result == exact(targets), name
            compared += 1
        hot_count = 0
        if exact is not None and len(graph_edges) <= 15:
            for x in bits(active(targets)):
                short = contract(targets, x)
                for y in _answers(short):
                    for part in components(delete(short, y)):
                        if any(edge.bit_count() < 2 for edge in part):
                            continue
                        if any(edge.bit_count() == 2 for edge in part):
                            assert _with_two_target(part) == exact(part), (name, x, y)
                            hot_count += 1
            total_hot += hot_count
        if exact is not None:
            exact.cache_clear()
        report['graphs'].append({'name': name, 'cells': len(graph_edges),
                                 'targets': len(targets), 'breaker': result,
                                 'exact_compared': did_compare,
                                 'two_target_residual_comparisons': hot_count,
                                 'structural_seconds': round(elapsed, 4)})
    report['exact_graph_comparisons'] = compared
    report['two_target_residual_comparisons'] = total_hot
    if extended:
        # Arbitrary already-owned/deleted cells, not only equal-turn prefixes.
        residuals = set()
        for name in ('K4', 'K33', 'prism3'):
            targets = stars(graph_cases()[name][0])
            points = tuple(bits(active(targets)))
            for colors in product(range(3), repeat=len(points)):
                made = sum(point for point, color in zip(points, colors) if color == 1)
                blocked = sum(point for point, color in zip(points, colors) if color == 2)
                residuals.add(tuple(sorted({edge & ~made for edge in targets
                                           if not edge & blocked})))
        for targets in residuals:
            assert breaker(targets) == exact(targets), targets
        report['arbitrary_residual_comparisons'] = len(residuals)
        exact.cache_clear()
        # Break a graph edge into two private cells.  This tests port handling
        # rather than merely deleting both endpoint targets with a Breaker move.
        split_count = 0
        split_results = {}
        for name in ('K4', 'K33', 'prism3', 'prism4', 'prism5', 'mobius10', 'petersen'):
            targets = stars(graph_cases()[name][0])
            fresh = 1 << active(targets).bit_length()
            outcomes = []
            for point in bits(active(targets)):
                replaced = False
                split = []
                for edge in targets:
                    if edge & point and not replaced:
                        edge = (edge & ~point) | fresh
                        replaced = True
                    split.append(edge)
                split = tuple(sorted(split))
                result = breaker(split)
                assert result == exact(split), (name, point, split)
                split_count += 1
                outcomes.append(result)
            split_results[name] = {'breaker': sum(outcomes), 'total': len(outcomes)}
            exact.cache_clear()
        report['split_edge_comparisons'] = split_count
        report['split_edge_outcomes'] = split_results
        # Check the exported response policy through complete future play on
        # a 48-cell component and on the explicitly tabulated six-cell one.
        traces = []
        for name, targets in (('diamond-ring-8', stars(diamond_ring(8))),
                              ('diamond-kernel', DIAMOND_TARGETS)):
            for ordering in ('low', 'high', 'middle'):
                free = active(targets)
                current = targets
                turns = 0
                while free:
                    points = tuple(bits(free))
                    x = points[0] if ordering == 'low' else points[-1] if ordering == 'high' else points[len(points)//2]
                    y, current = reply(current, x, free)
                    assert not any(edge.bit_count() < 2 for edge in current)
                    free &= ~x
                    if y is not None:
                        assert free & y
                        free &= ~y
                    else:
                        assert not free
                    turns += 1
                assert not current
                traces.append({'game': name, 'ordering': ordering, 'full_rounds': turns})
        report['complete_policy_traces'] = traces
    return report


if __name__ == '__main__':
    if not __debug__:
        raise SystemExit('Run the verification gate with Python assertions enabled.')
    print(json.dumps(verify('--compare-exact' in sys.argv, '--extended' in sys.argv), indent=2))
