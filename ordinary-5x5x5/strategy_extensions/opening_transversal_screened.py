"""Screen both virtual counter completions against current and next-move forks.

The geometric selector is complete on the quiet main X5 domain. Passing its
screen is necessary, but is not asserted to imply a permanent MB defense.
"""
from collections import Counter
from itertools import combinations
import json

if not __debug__:
    raise RuntimeError('Run the independent geometric checker with assertions enabled.')

import opening_transversal_forks as base

BOARD, LINES, O4, B = base.BOARD, base.LINES, base.O4, base.B
PAIR_CARRIER = {frozenset(pair): line for line in LINES for pair in combinations(line, 2)}
assert len(PAIR_CARRIER) == 1090


def obstruction(x, o):
    """An exact immediate win or next-Maker double-four obstruction."""
    live = tuple(line for line in LINES if not line & o)
    for line in live:
        if len(line & x) >= 4:
            return {'kind': 'current_four', 'line': sorted(line)}
    triples = tuple(line for line in live if len(line & x) == 3)
    for first, second in combinations(triples, 2):
        crossing = (first & second) - x - o
        if crossing:
            move, = crossing
            assert len(base.holes(x | {move}, o)) >= 2
            return {'kind': 'next_double_four', 'move': move,
                    'lines': [sorted(first), sorted(second)]}
    return None


def endpoint_sources(x, o, pivot):
    """Virtual completion for endpoint u is independent of the third-O order."""
    result = []
    for arm in base.FORKS[pivot]:
        if arm & x:
            continue
        available = arm - o
        assert len(available) == 3 and not available & x
        values = {}
        for u in sorted(available):
            xx, oo = x | {u}, o | (available - {u})
            assert not xx & oo and len(xx) == len(oo)
            values[u] = (xx, oo, obstruction(xx, oo))
        result.append((arm, available, values))
    return result


def select_counter(x, o, pivot):
    options = endpoint_sources(x, o, pivot)
    successful = [(arm, available, values) for arm, available, values in options
                  if sum(value[2] is not None for value in values.values()) <= 1]
    assert successful, 'The separated-star endpoint theorem supplies a choice.'
    arm, available, values = successful[0]
    bad = [u for u, value in values.items() if value[2] is not None]
    reply = bad[0] if bad else sorted(available)[1]
    pair = available - {reply}
    final_o = o | {reply}
    virtuals = []
    for u in sorted(pair):
        xx, oo, reason = values[u]
        assert reason is None
        v, = pair - {u}
        assert xx == x | {u} and oo == final_o | {v}
        virtuals.append({'x': sorted(xx), 'o': sorted(oo)})
    return reply, {
        'kind': 'counter_sources_pending', 'x': sorted(x), 'o': sorted(final_o),
        'pivot': pivot, 'counter_line': sorted(arm), 'pair': sorted(pair),
        'virtual_completions': virtuals,
        'virtual_current_four_or_next_double_four': False,
        'permanent_defense_claimed': False,
    }


def start(x5):
    return base.start(x5)


def advance(state, xp):
    """One actual X move and O reply; stop at screened source obligations."""
    assert state['kind'] in ('await_X6', 'after_exterior_block'), \
        'Permanent Maker--Breaker defenses for the returned sources are still required.'
    x, o = base.cells(state['x']), base.cells(state['o'])
    assert len(x) == len(o) and not x & o
    assert type(xp) is int and xp in BOARD - x - o
    xx = x | {xp}
    # The original geometric controller verifies the exact ordinary prefix.
    old_reply, old_node = base.advance(state, xp)
    if old_node['kind'] == 'after_exterior_block':
        return old_reply, old_node
    assert old_node['kind'] == 'counter_sources_pending'
    reply, node = select_counter(xx, o, state['pivot'])
    assert reply in BOARD - xx - o
    assert set(node['x']) == xx and set(node['o']) == o | {reply}
    return reply, node


def verify_two_triple_patterns():
    """Check only two-carrier witnesses, not all four arbitrary extra X marks.

    Two triples and B already require at least six marks. Thus every quiet
    six-X state with two triples is reconstructed from these two carriers.
    The proof for zero or one triple is the unique outside-pair argument.
    """
    context_counts = {}
    for pivot in (None, *base.USABLE):
        o = O4 if pivot is None else O4 | {pivot}
        live = tuple(line for line in LINES if not line & o)
        states = set()
        for first, second in combinations(live, 2):
            for a in combinations(first, 3):
                for b in combinations(second, 3):
                    x = B | frozenset(a) | frozenset(b)
                    assert len(x) >= 6
                    if len(x) == 6 and base.max_live(x, o) <= 3:
                        states.add(x)
        for x in states:
            triples = base.triples(x, o)
            assert len(triples) == 2
            # No two-X carrier can cross a current triple at a free point.
            # Consequently a ghost can add no new free-crossing-triple fork.
            for first in triples:
                for pair in combinations(x - first, 2):
                    second = PAIR_CARRIER.get(frozenset(pair))
                    if second is None or second & o or len(second & x) != 2:
                        continue
                    assert not (first & second) - x - o
        context_counts['O4' if pivot is None else f'O4+{pivot}'] = len(states)
    return context_counts


def verify_delayed_geometry():
    """Every four-free delayed virtual completion is automatically fork-free."""
    counts = Counter()
    for old_line in base.LIVE:
        for h in old_line - B:
            fixed, o = B | (old_line - {h}), O4 | {h}
            live = tuple(line for line in LINES if not line & o)
            if old_line & B:
                assert len(fixed) == 5
                assert max(len(line & fixed) for line in live) == 1
                # Three extra marks cannot supply two disjoint sets of >=2.
                assert 2 * (3 - 1) > 3
                counts['star_frames'] += 1
            else:
                assert len(fixed) == 6
                assert max(len(line & fixed) for line in live) <= 2
                dense = [line for line in live if len(line & fixed) == 2]
                assert all(len(line & B) == 1 and len(line & old_line) == 1 for line in dense)
                # With two extras, each hypothetical free-crossing triple
                # must use one extra and one of these fixed two-X carriers.
                assert all(not (a & b) - fixed for a, b in combinations(dense, 2))
                counts['nonstar_frames'] += 1
    assert counts == {'star_frames': 32, 'nonstar_frames': 350}
    return dict(counts)


def verify_fixtures():
    starts = {frozenset((1, 35, 60, 90, 120))}
    for line in base.LIVE:
        if line & B:
            first = sorted(line - B)[:2]
            extra = next(iter(BOARD - O4 - B - line))
            starts.add(B | frozenset(first) | {extra})
        else:
            starts.add(B | frozenset(sorted(line)[:3]))
    counts = Counter()
    for x5 in starts:
        pivot, five = start(x5)
        support = base.SUPPORTS[pivot] - {pivot}
        old = base.triples(x5, O4)
        moves = support | ((old[0] - x5) if old else frozenset())
        moves |= {next(iter(BOARD - x5 - set(five['o']) - support))}
        for xp in moves:
            reply, node = advance(five, xp)
            assert reply in BOARD - x5 - set(five['o']) - {xp}
            if node['kind'] == 'after_exterior_block':
                for later in support:
                    _, counter = advance(node, later)
                    assert counter['kind'] == 'counter_sources_pending'
                    counts['delayed_counters'] += 1
            else:
                assert node['kind'] == 'counter_sources_pending'
                counts['direct_counters'] += 1
        counts['roots'] += 1
    pivot, five = start((1, 35, 60, 90, 120))
    reply, counter = advance(five, 25)
    assert pivot == 41 and reply == 45 and counter['pair'] == [29, 37]
    assert all(obstruction(base.cells(row['x']), base.cells(row['o'])) is None
               for row in counter['virtual_completions'])
    counts['old_selector_obstruction_repaired'] = 1
    return dict(counts)


def verify():
    result = base.verify_geometry()
    result['two_triple_carrier_witnesses'] = verify_two_triple_patterns()
    result['automatic_delayed_screen'] = verify_delayed_geometry()
    result['screened_actual_turn_fixtures'] = verify_fixtures()
    result['screened_virtual_sources_have_next_double_four'] = False
    result['screen_implies_permanent_MB_defense'] = False
    return result


if __name__ == '__main__':
    print(json.dumps(verify(), indent=2))
