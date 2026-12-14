"""Complete ordinary continuations at the early forced blocks h=6 and h=26.

Two complete one-variable corner-interception families join the published
clean_forced_companions theorem. This gate checks the new allocations and
every prefix binding; the complete clean source remains a prior dependency.
"""
from collections import Counter
from functools import cache
from itertools import combinations
from pathlib import Path
import json

from threat_closure_geometry import BOARD, LINES, O4, point, xyz
from threat_closure_replay import (
    ROOTS, live_bound, won, policy_from_certificate, policy_reply,
    check_policy, actual_policy_result, FIXTURES,
)
import threat_closure_x0 as early0
from clean_forced_companions import domains as clean
from three_round.verify import local_setup, check_cert, unique_object
from four_round.verify import covers_twice


HOLES = (6, 26)
LATE_X = frozenset((1, 11, 16, 21, 120, 124))
LATE_O = frozenset((0, 4, 6, 33, 62, 91))
VARIABLES = tuple(sorted(BOARD - LATE_X - LATE_O))


def cells(value):
    assert isinstance(value, list)
    assert all(type(p) is int and p in BOARD for p in value)
    assert value == sorted(set(value))
    return frozenset(value)


def slice_shape(value):
    assert isinstance(value, list) and len(value) == 2
    axis, masks = value
    assert type(axis) is int and axis in range(3)
    assert isinstance(masks, list) and len(masks) == 5
    assert all(type(mask) is int and 0 <= mask < 1 << 25 for mask in masks)
    return axis, tuple(masks)


@cache
def certified_contents(contents):
    data = json.loads(contents, object_pairs_hook=unique_object)
    assert isinstance(data, dict) and set(data) == {
        'format', 'late_x', 'late_o', 'late_supports', 'both_inner_fixtures',
        'companion_fixtures'}
    assert data['format'] == 'complete-h6-h26-corner-routing-v1'
    assert cells(data['late_x']) == LATE_X and cells(data['late_o']) == LATE_O
    assert isinstance(data['late_supports'], list) and len(data['late_supports']) == 43
    rows = []
    for raw in data['late_supports']:
        assert isinstance(raw, list) and len(raw) == 3
        reply, axis, masks = raw
        assert type(reply) is int and reply in BOARD - LATE_X - LATE_O
        axis, masks = slice_shape([axis, masks])
        local, crossing = local_setup(LATE_O | {reply}, axis, masks)
        assert not local & (LATE_X | LATE_O | {reply})
        rows.append((reply, axis, masks, local, crossing))
    assert len({row[:3] for row in rows}) == len(rows)
    selected = {}
    for xp in VARIABLES:
        x = LATE_X | {xp}
        assert not won(x)
        for index, (reply, axis, masks, local, crossing) in enumerate(rows):
            if reply == xp or local & x:
                continue
            free = BOARD - x - LATE_O - {reply} - local
            if covers_twice(crossing, free):
                check_cert(set(x), set(LATE_O | {reply}), [axis, list(masks)])
                selected[xp] = index
                break
        assert xp in selected, f'Uncovered late X7=124 arrival with X6={xp}'
    assert len(selected) == len(VARIABLES) == 113

    assert isinstance(data['both_inner_fixtures'], list)
    assert len(data['both_inner_fixtures']) == 2
    fixtures = {}
    for raw in data['both_inner_fixtures']:
        assert isinstance(raw, list) and len(raw) == 2
        h, certificate = raw
        assert type(h) is int and h in HOLES and h not in fixtures
        axis, masks = slice_shape(certificate)
        x = ROOTS[h][0] | {31, 93}
        o = clean.C | {h}
        assert len(x) == len(o) == 7 and not x & o
        check_cert(set(x), set(o), [axis, list(masks)])
        fixtures[h] = (axis, masks)
    assert set(fixtures) == set(HOLES)
    companions = {}
    assert isinstance(data['companion_fixtures'], list) and len(data['companion_fixtures']) == 2
    for raw in data['companion_fixtures']:
        assert isinstance(raw, list) and len(raw) == 2
        x, raw_certificate = raw
        x = cells(x)
        assert len(x) == 8 and ROOTS[6][0] | {31} <= x
        assert not x & (clean.COMPANION_O | {6}) and x not in companions
        axis, masks = slice_shape(raw_certificate)
        check_cert(set(x), set(clean.COMPANION_O | {6}), [axis, list(masks)])
        companions[x] = axis, masks
    assert set(companions) == {frozenset(x) - {93} | {31} for x, _ in FIXTURES}
    return tuple(rows), selected, fixtures, companions


def certificate():
    return certified_contents(Path(__file__).with_suffix('.json').read_text())


def mapping(h):
    assert type(h) is int and h in HOLES
    return (lambda p: p) if h == 6 else exchange


def exchange(p):
    x, y, z = xyz(p)
    return point(y, x, z)


def lift_policy(h, reply, source):
    transform = mapping(h)
    actual = {'kind': source['kind'],
              'x': sorted(transform(p) for p in source['x']),
              'o': sorted(transform(p) for p in source['o']),
              'components': [[[transform(p) for p in target] for target in group]
                             for group in source['components']]}
    check_policy(actual)
    return actual_policy_result(transform(reply), actual)


def late_handoff(h, x7):
    transform = mapping(h)
    source_x = frozenset(transform(p) for p in x7)
    assert len(source_x) == 7 and LATE_X <= source_x
    assert not source_x & LATE_O and not won(source_x)
    xp, = source_x - LATE_X
    rows, selected, _, _ = certificate()
    reply, axis, masks, _, _ = rows[selected[xp]]
    source = policy_from_certificate(source_x, LATE_O | {reply}, [axis, list(masks)])
    return lift_policy(h, reply, source)


@cache
def clean_family():
    from clean_forced_companions.strategy import Family
    return Family()


def adopt_clean(node):
    """Convert an actual source result without making any additional move."""
    mode = node['mode']
    if mode == 'handoff':
        return policy_from_certificate(node['x'], node['o'], node['certificate'])
    if mode in ('OWIN', 'DRAW'):
        if mode == 'OWIN':
            assert won(set(node['o']))
        return {'kind': mode, 'x': list(node['x']), 'o': list(node['o'])}
    return {'kind': 'clean_running', 'hole': node['hole'],
            'x': list(node['x']), 'o': list(node['o']), 'source': node}


def start(h):
    """Start immediately after the already-played forced O5=h block."""
    mapping(h)
    x, o, _ = ROOTS[h]
    return {'kind': 'root', 'hole': h, 'x': sorted(x), 'o': sorted(o)}


def advance(state, xp, family=None):
    """Consume one actual X move and return one actual O move and next state.

The source is initialized lazily at the exact post-O7 position. Initialization
does not play a move. An immediate source handoff is converted to a permanent
policy before consuming the pending actual X move.
"""
    x, o = set(state['x']), set(state['o'])
    assert not x & o and x | o <= BOARD and len(x) == len(o)
    assert type(xp) is int and xp in BOARD - x - o
    assert not won(x) and not won(o)
    kind = state['kind']
    assert kind not in ('OWIN', 'DRAW')
    if kind == 'permanent':
        return actual_policy_result(*policy_reply(state, xp))
    h = state['hole']
    transform = mapping(h)
    x5, o5, _ = ROOTS[h]
    xx = x | {xp}
    assert not won(xx)
    if kind == 'root':
        assert state == start(h)
        reply = 31 if xp == 0 else 0
        assert reply in BOARD - xx - o
        child = {'kind': 'early0_seventh' if xp == 0 else 'setup124',
                 'hole': h, 'x': sorted(xx), 'o': sorted(o | {reply})}
        assert live_bound(xx, o | {reply}) <= 2
        return reply, child
    if kind == 'early0_seventh':
        assert x == x5 | {0} and o == o5 | {31}
        return early0.handoff(h, xx)
    if kind == 'setup124':
        assert len(x) == 6 and x5 <= x and 0 not in x and o == o5 | {0}
        assert live_bound(xx, o) <= 3
        if 124 in xx:
            return late_handoff(h, xx)
        reply = 124
        assert reply in BOARD - xx - o
        expected_x, expected_o = clean.position(xx, h)
        assert expected_x == xx and expected_o == o | {reply}
        return reply, {'kind': 'clean_pending', 'hole': h,
                       'x': sorted(xx), 'o': sorted(expected_o)}

    from clean_forced_companions.strategy import start as source_start, advance as source_advance
    if family is None:
        family = clean_family()
    if kind == 'clean_pending':
        expected_x, expected_o = clean.position(x, h)
        assert x == expected_x and o == expected_o
        source = source_start(x, h, family)
        assert set(source['x']) == x and set(source['o']) == o
        if source['mode'] == 'handoff':
            return advance(adopt_clean(source), xp, family)
        assert source['mode'] not in ('OWIN', 'DRAW')
    else:
        assert kind == 'clean_running'
        source = state['source']
        assert source['hole'] == h and set(source['x']) == x and set(source['o']) == o
    reply, child = source_advance(source, xp, family)
    assert reply in BOARD - xx - o
    assert set(child['x']) == xx and set(child['o']) == o | {reply}
    return reply, adopt_clean(child)


def verify():
    assert __debug__, 'Run Python with assertions enabled'
    assert set(clean.LINES) == set(LINES) and len(LINES) == 109
    assert clean.O4 == O4 and clean.C == O4 | {0, 124}
    assert not LATE_X & LATE_O and len(LATE_X) == len(LATE_O) == 6
    assert live_bound(LATE_X, LATE_O) == 2
    rows, selected, both, companions = certificate()
    early0.certificate()
    assert {exchange(p) for p in BOARD} == BOARD
    assert all(exchange(exchange(p)) == p for p in BOARD)
    assert {frozenset(exchange(p) for p in line) for line in LINES} == set(LINES)
    assert {exchange(p) for p in O4} == O4

    counts, reply_counts, pair_counts, direct_fixtures = Counter(), Counter(), {}, {}
    direct_positions = Counter()
    for h in HOLES:
        x5, o5, _ = ROOTS[h]
        assert clean.roots()[h]['x5'] == x5 and o5 == O4 | {h}
        assert live_bound(x5, o5) == 1 and not won(x5) and not won(o5)
        transform = mapping(h)
        assert {transform(p) for p in x5 | {0}} == early0.SOURCE_X
        assert {transform(p) for p in x5 | {124}} == LATE_X
        assert {transform(p) for p in o5 | {31}} == early0.SOURCE_O
        assert {transform(p) for p in o5 | {0}} == LATE_O
        local_pairs = Counter()
        for x6 in sorted(BOARD - x5 - o5):
            o6, six = advance(start(h), x6)
            assert o6 in BOARD - x5 - o5 - {x6}
            assert set(six['x']) == x5 | {x6} and set(six['o']) == o5 | {o6}
            counts['X6'] += 1
            for x7 in sorted(BOARD - set(six['x']) - set(six['o'])):
                o7, seven = advance(six, x7)
                assert o7 in BOARD - set(six['x']) - set(six['o']) - {x7}
                assert set(seven['x']) == x5 | {x6, x7}
                assert set(seven['o']) == set(six['o']) | {o7}
                assert len(seven['x']) == len(seven['o']) == 7
                counts['ordered_X6_X7'] += 1
                if seven['kind'] == 'clean_pending':
                    assert o7 == 124 and o6 == 0
                    clean.position(seven['x'], h)
                    local_pairs[frozenset((x6, x7))] += 1
                    counts['clean_bindings'] += 1
                else:
                    assert seven['kind'] == 'permanent'
                    check_policy(seven)
                    key = 'early0' if x6 == 0 else 'early124' if x6 == 124 else 'late124'
                    assert key != 'late124' or x7 == 124
                    counts[key] += 1
                    reply_counts[o7] += 1
                    position = tuple(seven['x']), tuple(seven['o'])
                    direct_positions[position] += 1
                    if (x6, x7) in ((0, 2), (124, 2), (2, 124)):
                        direct_fixtures[position] = seven
        variables = BOARD - x5 - (clean.C | {h})
        assert len(variables) == 113
        assert set(local_pairs) == {frozenset(pair) for pair in combinations(variables, 2)}
        assert len(local_pairs) == 6328 and set(local_pairs.values()) == {2}
        pair_counts[h] = len(local_pairs)
    assert counts == {'X6': 230, 'ordered_X6_X7': 25990,
                      'clean_bindings': 25312, 'early0': 226,
                      'early124': 226, 'late124': 226}
    assert len(direct_positions) == 452
    assert Counter(direct_positions.values()) == {1: 226, 2: 226}
    assert len(direct_fixtures) == 4
    later = 0
    for node in direct_fixtures.values():
        for xp in BOARD - set(node['x']) - set(node['o']):
            reply, child = advance(node, xp)
            assert reply in BOARD - set(node['x']) - set(node['o']) - {xp}
            check_policy(child)
            if child['kind'] == 'OWIN':
                assert won(set(child['o']))
            later += 1
    assert later == 444

    # Actual source API fixtures use checked literal certificates, never a
    # claimed archive lookup. Full universal source coverage is a dependency.
    class FixtureFamily:
        def __init__(self):
            from clean_forced_companions.strategy import InnerCollisions
            self.normal = self
            self.collisions = InnerCollisions(self)
            self.companions = self

        def both_certificate(self, h):
            axis, masks = both[h]
            return [axis, list(masks)]

        def primary(self, x, h):
            return self.find(x, required=h)[1]

        def find(self, x, required):
            assert required == 6
            x = frozenset(x)
            if x in companions:
                axis, masks = companions[x]
                certificate = [axis, list(masks)]
                o = clean.COMPANION_O | {6}
            else:
                certificate, = [cert for xx, cert in FIXTURES if x == xx]
                o = clean.Q | {6}
            check_cert(set(x), set(o), certificate)
            return 6, certificate

    family = FixtureFamily()
    source_replies = 0
    for h in HOLES:
        _, six = advance(start(h), 31)
        _, seven = advance(six, 93)
        assert seven['kind'] == 'clean_pending'
        for xp in BOARD - set(seven['x']) - set(seven['o']):
            reply, child = advance(seven, xp, family)
            assert reply in BOARD - set(seven['x']) - set(seven['o']) - {xp}
            assert set(child['x']) == set(seven['x']) | {xp}
            assert set(child['o']) == set(seven['o']) | {reply}
            check_policy(child)
            source_replies += 1
    _, six = advance(start(6), 57)
    _, seven = advance(six, 93)
    reply, child = advance(seven, 121, family)
    assert reply == 31 and child['kind'] == 'permanent'
    assert len(child['x']) == len(child['o']) == 8
    check_policy(child)
    source_replies += 1
    assert source_replies == 223
    routes = (
        ((57, 121, 31), (0, 124, 93), 8, 'permanent'),
        ((57, 121, 93), (0, 124, 31), 8, 'permanent'),
        ((57, 121, 2, 93), (0, 124, 31), 9, 'permanent'),
        ((96, 121, 71, 2, 93), (0, 124, 46, 31), 10, 'permanent'),
        ((57, 121, 2, 3), (0, 124, 31, 93), 9, 'OWIN'),
        ((96, 121, 71, 2, 3), (0, 124, 46, 31, 93), 10, 'OWIN'),
        ((31, 57, 121), (0, 124, 93), 8, 'permanent'),
    )
    for moves, prefix, round_number, kind in routes:
        node, replies = start(6), []
        for xp in moves:
            reply, node = advance(node, xp, family)
            replies.append(reply)
        assert tuple(replies[:len(prefix)]) == prefix and node['kind'] == kind
        assert set(node['x']) == ROOTS[6][0] | set(moves)
        assert len(node['x']) == len(node['o']) == round_number
        if kind == 'permanent':
            check_policy(node)
        else:
            assert won(set(node['o']))
        source_replies += len(moves) - 2
    assert source_replies == 236
    return {'complete_reset_roots': list(HOLES), 'handoff_or_actual_win_by': 'O10',
            'counts': dict(counts), 'distinct_clean_source_positions': pair_counts,
            'distinct_direct_source_positions': len(direct_positions),
            'direct_source_history_multiplicity': dict(Counter(direct_positions.values())),
            'canonical_one_variable_source_families': 2,
            'canonical_one_variable_source_positions': 226,
            'total_slice_allocations': 38 + len(rows),
            'late_slice_allocations': len(rows), 'late_source_positions': len(selected),
            'actual_direct_O7_replies': dict(reply_counts),
            'later_direct_policy_fixtures': later,
            'actual_clean_source_adapter_fixtures': source_replies,
            'complete_source_route_fixtures': len(routes),
            'actual_O_win_routes': 2,
            'new_certificate_bytes': Path(__file__).with_suffix('.json').stat().st_size,
            'saved_coverage_or_matching_used': False, 'large_archives_loaded': False,
            'prior_complete_source': 'clean_forced_companions',
            'complete_source_gate_replayed': False,
            'all_32_reset_roots_claimed': False, 'empty_board_solution_claimed': False}


if __name__ == '__main__':
    if not __debug__:
        raise SystemExit('Run with Python assertions enabled.')
    print(json.dumps(verify(), indent=2))
