"""Small independent gate for degree_two_crossing; no source-family claim."""

from functools import cache
from itertools import combinations
from pathlib import Path
import json
import sys

HERE = Path(__file__).resolve().parent
sys.path[:0] = [str(HERE), str(HERE.parent)]

import degree_two_crossing as crossing
import degree_two_rank_three as rank_three
from four_round.verify import defender


def graph_targets(vertices, edges):
    return tuple(sorted(sum(1 << i for i, edge in enumerate(edges) if v in edge)
                        for v in range(vertices)))


def cycle_with_tail(length, tail):
    """One two-target at a cycle vertex or at the end of an attached path."""
    graph = [tuple(sorted((i, (i+1) % length))) for i in range(length)]
    previous = 0
    for vertex in range(length, length+tail):
        graph.append((previous, vertex))
        previous = vertex
    marked = previous
    targets = [sum(1 << i for i, edge in enumerate(graph) if v in edge)
               for v in range(length+tail)]
    fresh = len(graph)
    for v in range(len(targets)):
        rank = 2 if v == marked else 3
        while targets[v].bit_count() < rank:
            targets[v] |= 1 << fresh
            fresh += 1
    return tuple(sorted(targets))


def check_all_continuations(original, certificate, free):
    """Explore the actual exported policy on one small game, including passes.

    This is an independent finite verification gate, not the constructor's
    decision algorithm.  Original targets and the smaller certificate are
    tracked separately to check the containment bridge at every move.
    """
    states = 0

    @cache
    def visit(edges, defense, available):
        nonlocal states
        states += 1
        assert all(any(t & e == t for t in defense) for e in edges)
        for x in rank_three.bits(available):
            short = rank_three.contract(edges, x)
            assert 0 not in short
            y, next_defense = crossing.advance(defense, x, available)
            rest = available & ~x
            if y is None:
                assert not rest and not short and not next_defense
                continue
            assert y.bit_count() == 1 and y & rest
            residual = rank_three.delete(short, y)
            assert defender(next_defense)
            assert all(any(t & e == t for t in next_defense) for e in residual)
            visit(residual, next_defense, rest & ~y)

    visit(original, certificate, free)
    return states


def main():
    assert crossing.construct(()) == ()
    assert crossing.construct((0,)) is None
    assert crossing.construct((1,)) is None
    assert crossing.advance((), 1, 1) == (None, ())
    for bad in ((3, 7), (3, 5, 9), (3, 3), [3]):
        try:
            crossing.construct(bad)
        except ValueError:
            pass
        else:
            raise AssertionError('An invalid family was accepted.')

    edges = tuple(combinations(range(5), 2))
    comparisons = positives = exact_negatives = sufficient_misses = 0
    for selection in range(1 << len(edges)):
        chosen = tuple(edge for i, edge in enumerate(edges) if selection >> i & 1)
        if min(sum(v in edge for edge in chosen) for v in range(5)) < 2:
            continue
        targets = graph_targets(5, chosen)
        expected = defender(targets)
        pairs, remaining = crossing.private_pairs(targets)
        assert defender(remaining) == expected
        certificate = crossing.construct(targets, max_truncations=256)
        if certificate is not None:
            assert expected and defender(certificate)
            crossing.check(targets, certificate)
            positives += 1
        elif all(edge.bit_count() <= 3 for edge in remaining):
            assert not expected
            exact_negatives += 1
        elif expected:
            sufficient_misses += 1
        comparisons += 1

    # Actual continuing policies, not just outcome comparisons.  Add outside
    # cells to exercise ignored X moves and the final no-O-move convention.
    k4_edges = tuple(combinations(range(4), 2))
    k5_minus_edge = tuple(edge for edge in edges if edge != (0, 1))
    fixtures = (
        ((), 7),
        ((7, 24), 63),
        (graph_targets(4, k4_edges), (1 << 8)-1),
        (graph_targets(5, k5_minus_edge), (1 << 10)-1),
        (rank_three.DIAMOND_TARGETS, (1 << 8)-1),
    )
    states = 0
    for original, free in fixtures:
        certificate = crossing.construct(original, max_truncations=4096)
        assert certificate is not None
        assert not rank_three.active(original) & ~free
        states += check_all_continuations(original, certificate, free)
    invariant_first_moves = 0
    for length in range(3, 13):
        for tail in range(6):
            targets = cycle_with_tail(length, tail)
            assert crossing.unicyclic_safe(targets)
            if length+tail <= 7:
                assert defender(targets)
            free = rank_three.active(targets)
            for x in rank_three.bits(free):
                y, residual = crossing.advance(targets, x, free)
                assert y is not None and y & free and y != x
                assert crossing.unicyclic_safe(residual)
                invariant_first_moves += 1
    print(json.dumps({
        'graph_comparisons': comparisons,
        'certified_graphs': positives,
        'exact_negative_graphs': exact_negatives,
        'sufficient_constructor_misses': sufficient_misses,
        'complete_policy_fixtures': len(fixtures),
        'complete_policy_states': states,
        'unicyclic_families': 60,
        'unicyclic_first_moves': invariant_first_moves,
        'scope': 'Small independent gate; no ordinary opening completeness claim.',
    }, sort_keys=True))


if __name__ == '__main__':
    main()
