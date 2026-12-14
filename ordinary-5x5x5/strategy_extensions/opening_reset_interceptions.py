"""Logical source transports for a portion of early-reset X31 interceptions.

The result closes 6,600 stated X8 positions, merging the three possible
timings of X31. Other X31 positions and X9=31 after a second block remain
explicit obligations. No full-game or complete-reset claim is made.
"""
from collections import Counter
from functools import cache
from itertools import combinations
from pathlib import Path
import json

from threat_closure_geometry import BOARD, LINES, O4, Q, point, xyz
from threat_closure_replay import (ROOTS, B3, SetupInterception, advance as base_advance,
    start, fours, won, live_bound, source_policy, check_policy, policy_reply,
    policy_from_certificate,
    actual_policy_result)


C = O4 | {0, 124}
COLLISION_BASE = frozenset({1, 31, 93, 120})
R3 = (0, 3, 2, 1, 4)
R94 = (1, 4, 2, 0, 3)
MAPS = {
    3: tuple(point(*(R3[v] for v in xyz(p))) for p in range(125)),
    94: tuple(point(R94[xyz(p)[0]], R94[xyz(p)[1]], 4-R94[xyz(p)[2]])
              for p in range(125)),
}
INVERSE = {marker: tuple(mapping.index(p) for p in range(125))
           for marker, mapping in MAPS.items()}


def map_policy(policy, mapping):
    result = {'kind': 'permanent',
              'x': sorted(mapping[p] for p in policy['x']),
              'o': sorted(mapping[p] for p in policy['o']),
              'components': [[[mapping[p] for p in target] for target in component]
                             for component in policy['components']]}
    check_policy(result)
    return result


def check_x8(h, x):
    x = frozenset(x)
    x5, _, line = ROOTS[h]
    o = C | {h}
    assert len(x) == 8 and x5 | {31} <= x and x | o <= BOARD and not x & o
    assert not won(x)
    return x, o, line


def marked_source(h, x):
    x, o, line = check_x8(h, x)
    assert 93 not in x and x & {3, 94}
    marker = min(x & {3, 94})
    mapping = MAPS[marker]
    source = frozenset(mapping[p] for p in x)
    assert len(source) == 8 and B3 <= source and not source & Q and not won(source)
    assert fours(source, Q) == [(mapping[h], frozenset(mapping[p] for p in line))]
    assert {mapping[p] for p in o | {93}} == Q | {mapping[h]}
    return marker, source


def marked_handoff(h, x, lookup=None):
    """X31 and either marker 3/94, with93 free: play O8=93."""
    marker, source = marked_source(h, x)
    mapping = MAPS[marker]
    virtual = source_policy(source, mapping[h], lookup)
    policy = map_policy(virtual, INVERSE[marker])
    assert set(policy['x']) == set(x) and set(policy['o']) == C | {h, 93}
    return actual_policy_result(93, policy)


def exchange(p):
    x, y, z = xyz(p)
    return point(y, x, z)


@cache
def collision_records(contents):
    data = json.loads(contents)
    assert set(data) == {'format', 'base_x', 'base_o', 'supports'}
    assert data['format'] == 'reset-both-inner-prefixes-v1'
    assert data['base_x'] == sorted(COLLISION_BASE) and data['base_o'] == sorted(C)
    assert isinstance(data['supports'], list) and len(data['supports']) == 10
    checked = set()
    for h, axis, masks in data['supports']:
        assert type(h) is int and h in ROOTS and h not in checked
        assert type(axis) is int and axis in range(3)
        assert isinstance(masks, list) and len(masks) == 5
        assert all(type(m) is int and 0 <= m < 1 << 25 for m in masks)
        x5, _, line = ROOTS[h]
        x = x5 | {31, 93}
        assert COLLISION_BASE <= x and len(x) == 7
        assert fours(x, C) == [(h, line)]
        policy = policy_from_certificate(x, C | {h}, [axis, masks])
        swapped = map_policy(policy, tuple(exchange(p) for p in range(125)))
        other_h = exchange(h)
        assert other_h in ROOTS and other_h != h and other_h not in checked
        assert set(swapped['x']) == ROOTS[other_h][0] | {31, 93}
        assert set(swapped['o']) == C | {other_h}
        checked.update((h, other_h))
    assert checked == set(ROOTS)
    return tuple((h, axis, tuple(masks)) for h, axis, masks in data['supports'])


@cache
def collision_policy(h, contents):
    records = collision_records(contents)
    selected = [(source_h, axis, masks) for source_h, axis, masks in records
                if h in {source_h, exchange(source_h)}]
    assert len(selected) == 1
    source_h, axis, masks = selected[0]
    source_x = ROOTS[source_h][0] | {31, 93}
    state = policy_from_certificate(source_x, C | {source_h}, [axis, list(masks)])
    if h != source_h:
        state = map_policy(state, tuple(exchange(p) for p in range(125)))
    return state


def collision_prefix(h):
    """A permanent virtual X7 policy, before the one remaining arbitrary X."""
    path = Path(__file__).with_name('opening_reset_interceptions_collision.json')
    state = collision_policy(h, path.read_text())
    return {'kind': 'permanent', 'x': list(state['x']), 'o': list(state['o']),
            'components': [[list(target) for target in group] for group in state['components']]}


def collision_handoff(h, x):
    """Both31 and93 are X-owned; replay the sole arbitrary eighth mark."""
    x, o, line = check_x8(h, x)
    assert {31, 93} <= x
    before = collision_prefix(h)
    assert set(before['x']) <= x and set(before['o']) == o
    xp, = x - set(before['x'])
    reply, after = policy_reply(before, xp)
    assert set(after['x']) == x and set(after['o']) == o | {reply}
    return actual_policy_result(reply, after)


def handoff(h, x, lookup=None):
    x, _, line = check_x8(h, x)
    if 93 not in x and x & {3, 94}:
        return marked_handoff(h, x, lookup)
    if 93 in x:
        return collision_handoff(h, x)
    raise SetupInterception('This X31 position still needs a separate defense')


def advance(state, xp, lookup=None):
    """Extend the conditional route only on the proved interception classes."""
    x, o = set(state['x']), set(state['o'])
    assert xp in BOARD - x - o
    xx = x | {xp}
    kind = state['kind']
    if kind in {'setup0', 'setup124'} and xp == 31:
        reply = 0 if kind == 'setup0' else 124
        assert reply in BOARD - xx - o and not won(xx)
        assert live_bound(xx, o) <= (2 if kind == 'setup0' else 3)
        return reply, {'kind': 'setup124' if kind == 'setup0' else 'inspect8',
                       'hole': state['hole'], 'x': sorted(xx), 'o': sorted(o | {reply})}
    if kind == 'inspect8' and 31 in xx:
        return handoff(state['hole'], xx, lookup)
    return base_advance(state, xp, lookup)


FIXTURES = {
    3: ({1, 2, 3, 8, 13, 23, 93, 120}, 18,
        [0, [6314208, 22696981, 28083033, 25179901, 409075]]),
    94: ({1, 25, 30, 32, 35, 40, 93, 120}, 45,
         [0, [6764992, 677910, 12157785, 5273437, 112111]]),
}


def verify():
    for marker, mapping in MAPS.items():
        assert set(mapping) == BOARD
        assert {frozenset(mapping[p] for p in line) for line in LINES} == set(LINES)
        assert {mapping[p] for p in C | {93}} == Q
        assert {mapping[p] for p in {31, 120, marker}} == B3
        assert all(INVERSE[marker][mapping[p]] == p for p in BOARD)
    counts = Counter()
    for h, (x5, o5, line) in ROOTS.items():
        base = x5 | {31}
        o = C | {h}
        variables = BOARD - base - o
        assert len(variables) == 112 and {3, 34, 93, 94} <= variables
        # A live four can only use a line meeting the fixed six twice.
        two = [l for l in LINES if not l & o and len(l & base) == 2]
        assert all(len(l & base) <= 2 for l in LINES if not l & o)
        for l in two:
            for pair in combinations(l - base, 2):
                x = base | set(pair)
                assert len(fours(x, o)) == 1
                counts['X8_fours'] += 1
        # For each marker, the fixed seven marks already have the old four;
        # every other source-live carrier has at most two marks. Hence any
        # one further legal X mark preserves that unique four and cannot
        # win. Forty tiny incidence checks prove all4,380 source hypotheses.
        for marker, mapping in MAPS.items():
            fixed = frozenset(mapping[p] for p in base | {marker})
            old_line = frozenset(mapping[p] for p in line)
            assert len(fixed) == 7 and B3 <= fixed and not fixed & Q
            assert old_line - fixed == {mapping[h]} and not old_line & Q
            assert max(len(l & fixed) for l in LINES if not l & Q and l != old_line) <= 2
        # Of111 cells other than93, an unordered pair meets the two markers
        # in2*110-1=219 ways; the pair containing both is counted once.
        counts['normal_transports'] += 2*110-1
        fixed = x5 | {31, 93}
        assert live_bound(fixed, o) <= 2
        policy = collision_prefix(h)
        check_policy(policy)
        for a in BOARD - fixed - o:
            x = base | {93, a}
            reply, policy = collision_handoff(h, x)
            assert reply in BOARD - x - o
            check_policy(policy)
            counts['collision_continuations'] += 1
    assert counts == {'X8_fours': 18, 'normal_transports': 4380,
                      'collision_continuations': 2220}

    def lookup(x, required):
        for fixed, h, cert in FIXTURES.values():
            if set(x) == fixed and required == h:
                return h, cert
        raise AssertionError('Unexpected fixture source')

    timing_cases = replies = 0
    for marker in (3, 94):
        for moves in ((31, marker, 2), (marker, 31, 2), (marker, 2, 31)):
            state = start(6)
            actual = []
            for xp in moves:
                reply, state = advance(state, xp, lookup)
                actual.append(reply)
            assert actual == [0, 124, 93] and state['kind'] == 'permanent'
            assert set(state['x']) == ROOTS[6][0] | {31, marker, 2}
            timing_cases += 1
        for xp in BOARD - set(state['x']) - set(state['o']):
            reply, child = policy_reply(state, xp)
            assert reply in BOARD - set(state['x']) - set(state['o']) - {xp}
            check_policy(child)
            replies += 1
    assert timing_cases == 6 and replies == 218
    # A quiet unmarked position must remain an explicit open obligation.
    try:
        handoff(6, ROOTS[6][0] | {31, 2, 20}, lookup)
    except SetupInterception:
        pass
    else:
        raise AssertionError('An unproved X31 branch was accepted')
    return dict(counts, source_fixed_seven_geometries=40,
                completed_X8_positions=6600, collision_prefixes=20,
                collision_original_support_rows=10,
                timing_fixtures=timing_cases,
                genuine_later_replies=replies,
                source_dependency='complete normal_universal; collision covers replay independently',
                full_X31_family_claimed=False, X9_31_after_second_block_claimed=False,
                empty_board_solution_claimed=False)


if __name__ == '__main__':
    assert __debug__, 'Run Python with assertions enabled'
    print(json.dumps(verify(), indent=2))
