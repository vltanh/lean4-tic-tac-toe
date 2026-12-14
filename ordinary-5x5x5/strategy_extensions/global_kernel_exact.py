"""A complete small geometric obstruction for the listed disjoint kernels.

At O={0,4,33,91,124}, with X owning 62, a cell budget forces four
eight-cell dense kernels. Check all 8**4 placements and the only possible
remaining exceptional component. This does not enumerate game histories.
See global_kernel.md for the precise certificate class and proof.
"""
from collections import Counter, defaultdict
from itertools import chain, combinations, product
import json
import time

from forcing_q3 import LINES, local_wins
from center_global_dense import dense_gadgets
from global_kernel_q3 import (geometric_q3, geometric_k33, geometric_prisms,
                              small_cubic_gadgets)


def mask(points):
    return sum(1 << p for p in points)


def abstract_targets(edges, vertices):
    return [{i for i, edge in enumerate(edges) if v in edge} for v in vertices]


def check_local_families():
    """Check local defense and all proper-subgame boundary budgets once."""
    graphs = {
        'k4': (list(combinations(range(4), 2)), range(4)),
        'k33': ([(a, b) for a in range(3) for b in range(3, 6)], range(6)),
        'q3': ([(a, b) for a in range(8) for b in range(a+1, 8)
                if (a ^ b).bit_count() == 1], range(8)),
        'prism': ([(a, b) for triangle in ((0, 1, 2), (3, 4, 5))
                   for a, b in combinations(triangle, 2)]
                  + [(i, i+3) for i in range(3)], range(6)),
    }
    for edges, vertices in graphs.values():
        targets = abstract_targets(edges, vertices)
        assert local_wins(targets)
        assert all(len(target) == 3 for target in targets)
        for selected in range(1, (1 << len(targets))-1):
            rows = [target for i, target in enumerate(targets) if selected & (1 << i)]
            # Three-edge-connectivity makes every proper cubic subgame cost
            # at least 3/2 cells more than its 3/2-per-target baseline.
            assert 2*len(set().union(*rows))-3*len(rows) >= 3
    return list(graphs)


def check():
    started = time.monotonic()
    families = check_local_families()
    o, fixed_x = {0, 4, 33, 91, 124}, {62}
    live = {i for i, line in enumerate(LINES) if not line & o}
    assert len(live) == 79
    live_mask = mask(live)
    groups, partial = defaultdict(list), {}
    dense = list(dense_gadgets())
    for gadget in dense:
        targets = list(map(set, gadget['targets']))
        assert len(targets) == 6 and len(set().union(*targets)) == 8
        for selected in range(1, 63):
            rows = [target for i, target in enumerate(targets) if selected & (1 << i)]
            excess = 2*len(set().union(*rows))-3*len(rows)
            assert excess >= 1
            if excess == 1:
                assert len(rows) == 5 and len(set().union(*rows)) == 8
        rows = [(i, target) for i, target in zip(gadget['lines'], gadget['targets'])
                if i in live]
        support = {p for _, target in rows for p in target}
        if support & (o | fixed_x):
            continue
        if len(rows) == 6:
            groups[gadget['plane']].append((mask(i for i, _ in rows), mask(support)))
        elif len(rows) == 5:
            partial[mask(i for i, _ in rows), mask(support)] = gadget
    assert dict((name, len(options)) for name, options in groups.items()) == {
        'coordinate-0-2': 8, 'coordinate-1-2': 8,
        'coordinate-2-2': 8, 'diagonal-0-1-1': 8,
    }
    assert len(partial) == 126
    # Every pair of full dense kernels in one plane intersects: each uses
    # three of its five main-diagonal cells. Check this on the actual records.
    for options in groups.values():
        assert all(a[1] & b[1] for a, b in combinations(options, 2))

    q3 = list(geometric_q3(o, fixed_x))
    k33 = list(geometric_k33(o, fixed_x))
    prisms = list(geometric_prisms(o, fixed_x))
    assert (len(q3), len(k33), len(prisms)) == (3204, 559, 64)
    pieces = {}
    for gadget in chain(small_cubic_gadgets(), q3, k33, prisms):
        ids = set(gadget['lines'])
        support = {p for target in gadget['targets'] for p in target}
        if ids <= live and not support & (o | fixed_x):
            assert 2*len(support) == 3*len(ids)
            assert all(set(target) <= LINES[i]
                       for i, target in zip(gadget['lines'], gadget['targets']))
            pieces[mask(ids), mask(support)] = gadget
    assert len(pieces) == 3795

    uncovered_counts = Counter()
    placements = 0
    for placement in product(*groups.values()):
        dense_lines = dense_points = 0
        for ids, support in placement:
            assert not dense_lines & ids and not dense_points & support
            dense_lines |= ids
            dense_points |= support
        remaining = live_mask & ~dense_lines
        available_lines = 0
        for ids, support in pieces:
            if not ids & dense_lines and not support & dense_points:
                available_lines |= ids
        uncovered = remaining & ~available_lines
        uncovered_counts[uncovered.bit_count()] += 1
        # One pair can cover only one line. The only other budget-compatible
        # exception is one five-target dense subgame. Neither can suffice.
        assert uncovered.bit_count() >= 5
        assert not any(ids & uncovered == uncovered
                       and not ids & dense_lines and not support & dense_points
                       for ids, support in partial)
        placements += 1
    assert placements == 4096
    return {'o': sorted(o), 'required_x': sorted(fixed_x),
            'live_lines': len(live), 'free_cell_budget': 115,
            'local_families': families, 'full_dense_placements': placements,
            'full_cubic_candidates': len(pieces),
            'five_target_dense_candidates': len(partial),
            'minimum_lines_without_compatible_full_cubic': min(uncovered_counts),
            'result': 'No disjoint cover by the listed kernel families.',
            'elapsed_s': round(time.monotonic()-started, 4)}


if __name__ == '__main__':
    if not __debug__:
        raise SystemExit('Run with assertions enabled.')
    print(json.dumps(check(), indent=2))
