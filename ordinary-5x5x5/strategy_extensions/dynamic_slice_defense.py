"""Playable full-board defenses from planar games and a dynamic crossing core.

This explicitly extends the certificate vocabulary.  The static slice
checker is unchanged: its failed pair matching is never accepted as proof.
Planar games use the existing small exact checker; crossing cores use only
the literal first-reply tables in dynamic_crossing_core.
"""
from collections import Counter
from pathlib import Path
import json
import sys

if not __debug__:
    raise RuntimeError('Run the dynamic slice checker with assertions enabled.')

HERE = Path(__file__).resolve().parent
sys.path[:0] = [str(HERE), str(HERE.parent)]
from four_round.verify import defender, covers_twice
from three_round.verify import local_setup
from threat_closure_geometry import BOARD, LINES
import dynamic_crossing_core as crossing

FIXTURE_X = frozenset((3, 6, 7, 19, 24, 120, 124))
FIXTURE = {'reply': 72, 'certificate': [0, [15153440, 15900183, 885683, 30430397, 6551900]],
           'crossing': 'dynamic-core-v1'}


def won(marks):
    return any(line <= marks for line in LINES)


def cells(raw):
    assert isinstance(raw, (tuple, list, set, frozenset))
    values = tuple(raw)
    assert all(type(p) is int and p in BOARD for p in values)
    result = frozenset(values)
    assert len(result) == len(values)
    return result


def masks(targets):
    return tuple(sorted({sum(1 << p for p in target) for target in targets}))


def support(groups):
    return frozenset(p for group in groups for target in group for p in target)


def check_policy(state):
    """Check each component premise, disjointness, and every actual carrier."""
    assert state['kind'] == 'dynamic_permanent'
    x, o = cells(state['x']), cells(state['o'])
    assert not x & o and not won(x)
    assert len(x) == len(o)
    used, targets = set(), []
    assert isinstance(state['local_components'], list)
    for group in state['local_components']:
        assert isinstance(group, list)
        edges = tuple(cells(target) for target in group)
        assert len(set(edges)) == len(edges)
        active = set().union(*edges) if edges else set()
        assert not active & (x | o | used)
        assert defender(masks(edges))
        used.update(active)
        targets.extend(edges)
    free = BOARD-x-o-used
    crossing.check_components(state['crossing_plan'], free)
    targets.extend(crossing.targets(state['crossing_plan']))
    assert all(line & o or any(target <= line for target in targets) for line in LINES)
    return True


def from_allocation(x7, row):
    """Make the row's actual O7 move and return a complete continuing policy."""
    x = cells(x7)
    assert len(x) == 7 and not won(x)
    assert isinstance(row, dict) and set(row) == {'reply', 'certificate', 'crossing'}
    assert row['crossing'] == 'dynamic-core-v1'
    q = row['reply']
    assert type(q) is int and q in crossing.MODELS
    model, cert = crossing.MODELS[q], row['certificate']
    assert model.BASE <= x and not x & model.O
    assert isinstance(cert, list) and len(cert) == 2
    axis, reserved = cert
    assert type(axis) is int and axis == 0
    assert isinstance(reserved, list) and len(reserved) == 5
    assert all(type(mask) is int and 0 <= mask < 1 << 25 for mask in reserved)
    local, carriers = local_setup(model.O, axis, tuple(reserved))
    assert set(map(frozenset, carriers)) == set(model.CROSS)
    assert not local & (x | model.O)
    plan = crossing.crossing_components(BOARD-x-model.O-local, reply=q)
    assert plan is not None, 'No crossing defense is certified for this allocation'
    groups = [[] for _ in range(5)]
    for line in LINES:
        if line & model.O:
            continue
        layers = {p//25 for p in line}
        if len(layers) == 1:
            groups[next(iter(layers))].append(sorted(line & local))
    state = {'kind': 'dynamic_permanent', 'reply': q, 'x': sorted(x), 'o': sorted(model.O),
             'local_components': [list(map(list, sorted(set(map(tuple, group)))))
                                  for group in groups if group],
             'crossing_plan': plan}
    check_policy(state)
    return state


def advance(state, xp):
    """Make one actual O response, then retain a complete defensive invariant."""
    check_policy(state)
    x, o = cells(state['x']), cells(state['o'])
    assert not won(o) and type(xp) is int and xp in BOARD-x-o
    xx = x | {xp}
    assert not won(xx)
    groups = [[set(target) for target in group] for group in state['local_components']]
    local_active = support(groups)
    plan = state['crossing_plan']
    cross_active = crossing.check_components(plan, BOARD-x-o-local_active)
    touched = [i for i, group in enumerate(groups) if any(xp in target for target in group)]
    assert len(touched) <= 1 and not (touched and xp in cross_active)
    available = BOARD-xx-o
    if not available:
        assert not touched and xp not in cross_active and not local_active and not cross_active
        return {'kind': 'DRAW', 'reply': None, 'x': sorted(xx), 'o': sorted(o)}
    if touched:
        reduced = [target-{xp} for target in groups[touched[0]]]
        candidates = sorted(set().union(*reduced) & available)
        yp = next(p for p in candidates if defender(masks(target for target in reduced if p not in target)))
    elif xp in cross_active:
        yp, plan = crossing.advance(plan, xp, BOARD-x-o)
    else:
        outside = available-local_active-cross_active
        if outside:
            yp = min(outside)
        elif cross_active:
            yp, plan = crossing.advance(plan, xp, BOARD-x-o)
        else:
            # O may delete any local targets before X touches their component.
            yp = min(available)
    assert yp in available
    oo = o | {yp}
    if won(oo):
        return {'kind': 'OWIN', 'reply': yp, 'x': sorted(xx), 'o': sorted(oo)}
    groups = [[sorted(target-{xp}) for target in group if yp not in target] for group in groups]
    result = {'kind': 'dynamic_permanent', 'reply': yp, 'x': sorted(xx), 'o': sorted(oo),
              'local_components': [group for group in groups if group], 'crossing_plan': plan}
    check_policy(result)
    return result


def verify():
    proof = crossing.verify()
    assert proof['actual_static_failures_repaired'] == 12
    state = from_allocation(FIXTURE_X, FIXTURE)
    model = crossing.MODELS[72]
    local, carriers = local_setup(model.O, 0, tuple(FIXTURE['certificate'][1]))
    free = BOARD-FIXTURE_X-model.O-local
    assert not covers_twice(carriers, free)
    assert state['crossing_plan']['dynamic']['kernel'] == 'theta_3_3_4'
    assert len(local) == 63 and len(crossing.check_components(state['crossing_plan'], free)) == 47
    counts = Counter()
    local_active = support(state['local_components'])
    cross_active = crossing.check_components(state['crossing_plan'], free)
    for xp in sorted(BOARD-FIXTURE_X-model.O):
        result = advance(state, xp)
        assert cells(result['x']) == FIXTURE_X | {xp}
        assert cells(result['o']) == model.O | {result['reply']}
        if result['kind'] == 'OWIN':
            assert won(cells(result['o']))
        else:
            assert result['kind'] == 'dynamic_permanent'
            check_policy(result)
        counts['local' if xp in local_active else 'crossing' if xp in cross_active else 'outside'] += 1
    assert sum(counts.values()) == 111
    traces = []
    for ordering in ('low', 'high', 'middle'):
        current, rounds = state, 0
        while current['kind'] == 'dynamic_permanent':
            remaining = sorted(BOARD-cells(current['x'])-cells(current['o']))
            xp = remaining[0] if ordering == 'low' else remaining[-1] if ordering == 'high' else remaining[len(remaining)//2]
            current = advance(current, xp)
            rounds += 1
        assert current['kind'] in ('OWIN', 'DRAW')
        assert (won(cells(current['o'])) if current['kind'] == 'OWIN'
                else cells(current['x']) | cells(current['o']) == BOARD)
        traces.append({'ordering': ordering, 'actual_rounds': rounds, 'result': current['kind']})
    return {'complete_literal_source_positions': 1, 'source_x': sorted(FIXTURE_X),
            'reply': 72, 'local_support_cells': len(local), 'crossing_support_cells': 47,
            'maximum_planar_component_cells': max(m.bit_count() for m in FIXTURE['certificate'][1]),
            'dynamic_component_cells': 17, 'static_pair_matching_fails': True,
            'all_next_X_replies': dict(counts), 'complete_actual_policy_traces': traces,
            'crossing_minimax_used': False, 'complete_outer_source_claimed': False,
            'empty_board_solution_claimed': False}


if __name__ == '__main__':
    print(json.dumps(verify(), indent=2))
