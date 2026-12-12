"""Complete O7 defenses for the X6=124 interception at early holes6 and26.

The input is 37 slice allocations and seven literal disjoint-component
defenses. No supplied matching, coverage table, optimizer, or search catalog
is read. The full 113-cell source domain is reconstructed independently.
"""
if not __debug__:
    raise RuntimeError('Run the independent checker with assertions enabled.')

from collections import Counter
from functools import cache
from pathlib import Path
import json

from threat_closure_geometry import BOARD, LINES, O4, point, xyz
from threat_closure_replay import (
    ROOTS, live_bound, won, policy_from_certificate, policy_reply,
    check_policy, actual_policy_result,
)
from three_round.verify import local_setup, check_cert, unique_object
from four_round.verify import covers_twice, defender, LINES as INDEPENDENT_LINES


SOURCE_X = frozenset((1, 11, 16, 21, 120, 124))
SOURCE_O = frozenset((4, 6, 31, 33, 62, 91))
VARIABLES = tuple(sorted(BOARD - SOURCE_X - SOURCE_O))
COMPONENT_CASES = frozenset((46, 48, 71, 72, 96, 98, 100))


def checked_cells(value, minimum=0):
    assert isinstance(value, list) and len(value) >= minimum
    assert all(type(p) is int and p in BOARD for p in value)
    assert value == sorted(set(value))
    return frozenset(value)


def checked_components(reply, groups):
    """Check only actual target cells; no discovery labels are interpreted."""
    assert type(reply) is int and reply in BOARD - SOURCE_X - SOURCE_O
    assert isinstance(groups, list) and groups
    final_o = SOURCE_O | {reply}
    used, protected, normalized = set(), set(), []
    for group in groups:
        assert isinstance(group, list) and group
        targets = [checked_cells(row, 2) for row in group]
        assert len(set(targets)) == len(targets)
        support = set().union(*targets)
        assert not support & (SOURCE_X | final_o | used)
        used |= support
        masks = tuple(sorted(sum(1 << p for p in target) for target in targets))
        assert defender(masks)
        for target in targets:
            carriers = [line for line in LINES if not line & final_o and target <= line]
            assert carriers, 'A component target has no live winning-line carrier'
            protected.update(carriers)
        normalized.append(tuple(tuple(sorted(target)) for target in targets))
    assert all(line & final_o or line in protected for line in LINES)
    return reply, tuple(normalized), frozenset(used)


@cache
def certified_contents(contents):
    data = json.loads(contents, object_pairs_hook=unique_object)
    assert isinstance(data, dict)
    assert set(data) == {'format', 'base_x', 'base_o', 'supports', 'component_supports'}
    assert data['format'] == 'early-x124-h6-seventh-v1'
    assert checked_cells(data['base_x']) == SOURCE_X
    assert checked_cells(data['base_o']) == SOURCE_O
    assert isinstance(data['supports'], list) and len(data['supports']) == 37
    assert isinstance(data['component_supports'], list) and len(data['component_supports']) == 7
    rows = []
    for raw in data['supports']:
        assert isinstance(raw, list) and len(raw) == 3
        reply, axis, masks = raw
        assert type(reply) is int and reply in BOARD - SOURCE_X - SOURCE_O
        assert type(axis) is int and axis in range(3)
        assert isinstance(masks, list) and len(masks) == 5
        assert all(type(m) is int and 0 <= m < 1 << 25 for m in masks)
        final_o = SOURCE_O | {reply}
        local, crossing = local_setup(final_o, axis, tuple(masks))
        assert not local & (SOURCE_X | final_o)
        rows.append((reply, axis, tuple(masks), local, crossing))
    assert len({row[:3] for row in rows}) == len(rows)
    components = []
    for raw in data['component_supports']:
        assert isinstance(raw, list) and len(raw) == 2
        components.append(checked_components(*raw))
    assert len({row[:2] for row in components}) == len(components)

    selected = {}
    for xp in VARIABLES:
        x = SOURCE_X | {xp}
        assert not won(x)
        for index, (reply, axis, masks, local, crossing) in enumerate(rows):
            if reply == xp or local & x:
                continue
            free = BOARD - x - SOURCE_O - {reply} - local
            if covers_twice(crossing, free):
                check_cert(set(x), set(SOURCE_O | {reply}), [axis, list(masks)])
                selected[xp] = ('slice', index)
                break
        if xp in selected:
            continue
        for index, (reply, groups, used) in enumerate(components):
            if xp == reply or xp in used:
                continue
            policy = {'kind': 'permanent', 'x': sorted(x),
                      'o': sorted(SOURCE_O | {reply}), 'components': groups}
            check_policy(policy)
            selected[xp] = ('components', index)
            break
        assert xp in selected, f'Uncovered X7 cell {xp}'
    assert len(selected) == len(VARIABLES) == 113
    assert {xp for xp, (kind, _) in selected.items() if kind == 'components'} == COMPONENT_CASES
    replies = {xp: (rows[index][0] if kind == 'slice' else components[index][0])
               for xp, (kind, index) in selected.items()}
    assert replies == {xp: (104 if xp == 100 else 100) for xp in VARIABLES}
    return tuple(rows), tuple(components), selected


def certificate():
    return certified_contents(Path(__file__).with_suffix('.json').read_text())


def source_handoff(x7):
    """Return the canonical h6 O7 reply and a permanent policy at actual cells."""
    x7 = frozenset(x7)
    assert all(type(p) is int and p in BOARD for p in x7)
    assert len(x7) == 7 and SOURCE_X <= x7 and not x7 & SOURCE_O and not won(x7)
    xp, = x7 - SOURCE_X
    rows, components, selected = certificate()
    kind, index = selected[xp]
    if kind == 'slice':
        reply, axis, masks, _, _ = rows[index]
        policy = policy_from_certificate(x7, SOURCE_O | {reply}, [axis, list(masks)])
    else:
        reply, groups, _ = components[index]
        policy = {'kind': 'permanent', 'x': sorted(x7),
                  'o': sorted(SOURCE_O | {reply}), 'components': groups}
        check_policy(policy)
    return actual_policy_result(reply, policy)


def exchange(p):
    x, y, z = xyz(p)
    return point(y, x, z)


def verify():
    assert __debug__, 'Run Python with assertions enabled'
    assert {frozenset(line) for line in INDEPENDENT_LINES} == set(LINES)
    assert len(LINES) == 109 and len(SOURCE_X) == len(SOURCE_O) == 6
    assert not SOURCE_X & SOURCE_O and live_bound(SOURCE_X, SOURCE_O) == 2
    assert {exchange(p) for p in BOARD} == BOARD
    assert all(exchange(exchange(p)) == p for p in BOARD)
    assert {frozenset(exchange(p) for p in line) for line in LINES} == set(LINES)
    assert {exchange(p) for p in O4} == O4
    rows, components, selected = certificate()
    replies, fixtures, actual_handoffs = Counter(), 0, 0
    for hole in (6, 26):
        transform = (lambda p: p) if hole == 6 else exchange
        x5, o5, _ = ROOTS[hole]
        assert 124 in BOARD - x5 - o5
        x6, o6 = x5 | {124}, o5 | {31}
        assert 31 in BOARD - x6 - o5
        assert not won(x6) and not won(o6) and live_bound(x6, o6) <= 2
        assert {transform(p) for p in x6} == SOURCE_X
        assert {transform(p) for p in o6} == SOURCE_O
        for xp in sorted(BOARD - x6 - o6):
            reply, virtual = source_handoff({transform(p) for p in x6 | {xp}})
            actual_reply = transform(reply)
            actual = {'kind': virtual['kind'], 'x': sorted(x6 | {xp}),
                      'o': sorted(transform(p) for p in virtual['o']),
                      'components': [[[transform(p) for p in target] for target in group]
                                     for group in virtual['components']]}
            assert actual_reply in BOARD - x6 - o6 - {xp}
            assert set(actual['o']) == o6 | {actual_reply}
            assert len(actual['x']) == len(actual['o']) == 7
            check_policy(actual)
            actual_handoffs += 1
            replies[actual_reply] += 1
            if transform(xp) in (2, 71, 100):
                for next_x in BOARD - set(actual['x']) - set(actual['o']):
                    next_o, child = actual_policy_result(*policy_reply(actual, next_x))
                    assert next_o in BOARD - set(actual['x']) - set(actual['o']) - {next_x}
                    check_policy(child)
                    if child['kind'] == 'OWIN':
                        assert won(set(child['o']))
                    fixtures += 1
    assert actual_handoffs == 226 and fixtures == 666
    return {'complete_X6_interception_roots': 2, 'forced_O5_holes': [6, 26],
            'actual_X6': 124, 'actual_O6': 31, 'handoff_by_O7': True,
            'slice_allocations': len(rows), 'component_allocations': len(components),
            'source_X7_positions': len(selected), 'actual_O7_handoffs_checked': actual_handoffs,
            'later_reply_fixtures': fixtures, 'O7_reply_counts': dict(replies),
            'certificate_bytes': Path(__file__).with_suffix('.json').stat().st_size,
            'saved_coverage_or_matching_used': False, 'large_source_archives_used': False,
            'full_reset_roots_claimed': False, 'empty_board_solution_claimed': False}


if __name__ == '__main__':
    print(json.dumps(verify(), indent=2))
