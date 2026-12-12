"""Lift complete ordinary sources through the main clean-fork counter.

This is a conditional strategy composition.  The complete source policies
remain external obligations; the geometric screen alone is not a defense.
"""
from collections import Counter
from itertools import combinations
import json

if not __debug__:
    raise RuntimeError('Run the geometric checker with assertions enabled.')

import opening_transversal_screened as setup
from global_quiet_double_predecessor import (
    physical, ordinary_step_checked, ordinary_result, won,
)

BOARD, LINES, B, O4 = setup.BOARD, setup.LINES, setup.B, setup.O4
M = O4 | {120}


def holes(x, o):
    return {next(iter(line-x)) for line in LINES
            if not line & o and len(line & x) == 4}


def historical_lines(x, o):
    """O4-live carriers whose four X marks were blocked by a later O mark."""
    return tuple(line for line in LINES
                 if not line & O4 and len(line & x) == 4 and line & o)


def materialize(counter, source_start):
    """Bind the two external ordinary nonloss policies, at their exact boards.

    source_start(x, o) returns a complete ordinary policy whose state exposes
    exact x/o lists.  It may stop at an O win.  No source is supplied here.
    """
    assert counter['kind'] == 'counter_sources_pending'
    x, o = physical(counter)
    assert B <= x and O4 <= o and len(x) == len(o) in (6, 7)
    pair = frozenset(counter['pair'])
    arm = frozenset(counter['counter_line'])
    assert arm in LINES and M in LINES and len(pair) == 2
    assert pair <= arm and arm-pair <= o and not arm & x
    assert len(arm & O4) == 1 and len(arm & o) == 3
    assert not pair & (x | o) and not holes(x, o)
    extras = o - O4 - arm
    assert len(extras) == len(x)-6
    blocked = []
    if extras:
        h, = extras
        old, = (line for line in historical_lines(x, o) if h in line)
        blocked.append(old)
    virtual = {}
    for u in pair:
        v, = pair-{u}
        xx, oo = x | {u}, o | {v}
        assert setup.obstruction(xx, oo) is None
        # The two four-O carriers are both X-blocked.  Only an already
        # played exterior block may contribute a third O to another carrier.
        assert oo == O4 | (arm-{u}) | extras
        assert M & xx and arm & xx
        assert max(len(line & oo) for line in LINES if not line & xx) <= 2+len(blocked)
        policy = source_start(sorted(xx), sorted(oo))
        assert physical(policy) == (xx, oo)
        virtual[str(u)] = policy
    return {'kind': 'ordinary_counter', 'reply': counter.get('reply'),
            'x': sorted(x), 'o': sorted(o), 'pair': sorted(pair),
            'counter_line': sorted(arm), 'virtual': virtual,
            'blocked': [sorted(line) for line in blocked]}


def advance(state, xp, source_step):
    """One real X/O turn; make every source mark real before an O10 reply.

    source_step(policy, xp) returns (O reply, policy), as checked by
    ordinary_step_checked.  Completeness of that policy is a hypothesis.
    """
    x, o = physical(state)
    assert len(x) == len(o) and B <= x and O4 <= o
    assert not won(x) and not won(o)
    assert type(xp) is int and xp in BOARD-x-o
    xx = x | {xp}
    assert not won(xx)
    if state['kind'] == 'ordinary_source':
        assert physical(state['source']) == (x, o)
        reply, child = ordinary_step_checked(state['source'], xp, source_step)
        return ordinary_result(reply, child)
    if state['kind'] == 'ordinary_pending':
        assert not holes(x, o)
        u = state['counter']
        assert u in BOARD-x-o and won(o | {u})
        if xp != u:
            return {'kind': 'OWIN', 'reply': u,
                    'x': sorted(xx), 'o': sorted(o | {u})}
        reply, child = state['virtual_reply'], state['virtual_after']
        assert type(reply) is int and reply in BOARD-xx-o
        assert physical(child) == (xx, o | {reply})
        return ordinary_result(reply, child)

    assert state['kind'] == 'ordinary_counter'
    pair = frozenset(state['pair'])
    blocked = [frozenset(line) for line in state['blocked']]
    assert len(set(blocked)) == len(blocked) <= 2
    assert len(x) == len(o) == 6+len(blocked)
    assert all(line in historical_lines(x, o) for line in blocked)
    assert not pair & (x | o) and len(pair) == 2
    arm = frozenset(state['counter_line'])
    assert arm in LINES and arm-pair <= o and not arm & x
    assert set(state['virtual']) == {str(u) for u in pair}
    for u in pair:
        assert physical(state['virtual'][str(u)]) == (x | {u}, o | (pair-{u}))
    if xp in pair:
        v, = pair-{xp}
        return ordinary_result(v, state['virtual'][str(xp)])

    hs = holes(xx, o)
    # A complete source cannot allow two distinct finishing holes while O
    # still has no possible immediate win.  The three-rich-carrier lemma
    # also rules out even one new hole after two historical blocks.
    assert len(hs) <= 1 and not hs & pair
    if hs:
        assert len(blocked) < 2
        h, = hs
        line, = (line for line in LINES if not line & o and line-xx == {h})
        assert line not in blocked and not line & O4
        virtual = {}
        for u in pair:
            reply, child = ordinary_step_checked(state['virtual'][str(u)], xp, source_step)
            assert len(physical(child)[1]) <= 9 and not won(physical(child)[1])
            assert reply == h
            virtual[str(u)] = child
        return {'kind': 'ordinary_counter', 'reply': h,
                'x': sorted(xx), 'o': sorted(o | {h}), 'pair': sorted(pair),
                'counter_line': sorted(arm), 'virtual': virtual,
                'blocked': [sorted(old) for old in blocked+[line]]}

    # The ordinary source may now return its first O win.  Delay that reply:
    # first play the real fourth counter mark, then require the other endpoint.
    u = min(pair)
    v, = pair-{u}
    reply, child = ordinary_step_checked(state['virtual'][str(u)], xp, source_step)
    assert reply is not None and len(physical(child)[1]) <= 10
    assert won(o | pair)
    return {'kind': 'ordinary_pending', 'reply': v,
            'x': sorted(xx), 'o': sorted(o | {v}), 'counter': u,
            'virtual_reply': reply, 'virtual_after': child}


def cross(a, b):
    return (a[1]*b[2]-a[2]*b[1], a[2]*b[0]-a[0]*b[2],
            a[0]*b[1]-a[1]*b[0])


def verify_three_carrier_bound():
    """Finite geometric inputs to the nine-X three-carrier impossibility.

    Three four-subsets have union at least nine.  Equality requires three
    distinct pairwise intersections, hence a coplanar triangle.  If B is in
    a nine-X board, both B points are in that plane.  The direction argument
    below forces x=y, where only two O4-live carriers exist.
    """
    assert all(len(a & b) <= 1 for a, b in combinations(LINES, 2))
    directions = set()
    for line in LINES:
        a, b = map(setup.base.xyz, (min(line), max(line)))
        direction = tuple((v-u)//4 for u, v in zip(a, b))
        assert all(v in (-1, 0, 1) for v in direction)
        assert any(direction)
        directions.add(direction)
    assert len(directions) == 13
    b0, b1 = map(setup.base.xyz, sorted(B))
    delta = tuple(v-u for u, v in zip(b0, b1))
    assert delta == (4, 4, -1)
    checked = 0
    for a, b in combinations(directions, 2):
        normal = cross(a, b)
        assert any(normal) and max(map(abs, normal)) <= 2
        if sum(u*v for u, v in zip(normal, delta)) == 0:
            assert normal[2] == 0 and normal[0] == -normal[1] != 0
        checked += 1
    plane = frozenset(p for p in BOARD if p//25 == p//5 % 5)
    assert B <= plane
    live_plane = tuple(line for line in LINES if line <= plane and not line & O4)
    assert set(live_plane) == {frozenset((0, 30, 60, 90, 120)),
                              frozenset((120, 121, 122, 123, 124))}
    assert not any(1 in line for line in live_plane)
    return {'direction_pairs_checked': checked,
            'O4_live_carriers_in_forced_plane': len(live_plane),
            'three_historical_fours_require_at_least_X': 10}


def verify_fixtures():
    """Check move-order plumbing; these finite callbacks are not defenses."""
    def source_start(x, o):
        return {'x': x, 'o': o, 'prefix_fixture_only': True}

    def source_step(policy, xp):
        x, o = physical(policy)
        xx = x | {xp}
        hs = holes(xx, o)
        assert len(hs) <= 1
        wins = [p for p in BOARD-xx-o if won(o | {p})]
        reply = min(wins) if wins else next(iter(hs)) if hs else min(BOARD-xx-o)
        return reply, {'x': sorted(xx), 'o': sorted(o | {reply}),
                       'prefix_fixture_only': True}

    x5 = B | {6, 11, 26}
    _, initial = setup.start(x5)
    _, direct = setup.advance(initial, 51)
    assert direct['kind'] == 'counter_sources_pending'
    direct_state = materialize(direct, source_start)
    state = direct_state
    for xp, reply in ((16, 21), (76, 101)):
        state = advance(state, xp, source_step)
        assert state['kind'] == 'ordinary_counter' and state['reply'] == reply
    assert len(state['blocked']) == 2 and len(state['x']) == 8

    _, old = setup.advance(initial, 16)
    assert old['kind'] == 'after_exterior_block' and 21 in old['o']
    _, delayed = setup.advance(old, 51)
    delayed_state = materialize(delayed, source_start)
    assert len(delayed_state['blocked']) == 1
    delayed_state = advance(delayed_state, 76, source_step)
    assert delayed_state['reply'] == 101 and len(delayed_state['blocked']) == 2

    counts = Counter()
    for current in (state, delayed_state):
        x, o = physical(current)
        for xp in sorted(BOARD-x-o):
            child = advance(current, xp, source_step)
            counts['last_round_X_moves'] += 1
            assert child['kind'] in ('ordinary_source', 'ordinary_pending')
            if child['kind'] == 'ordinary_source':
                counts['direct_endpoint_handoffs'] += 1
                continue
            accepted = advance(child, child['counter'], source_step)
            assert accepted['kind'] == 'ordinary_source' and len(accepted['o']) == 10
            counts['O10_handoffs'] += 1
            cx, co = physical(child)
            refused = min(BOARD-cx-co-{child['counter']})
            win = advance(child, refused, source_step)
            assert win['kind'] == 'OWIN' and won(set(win['o']))
            counts['ignored_counter_wins'] += 1

    # A further directly checked counter instance exercises the crucial
    # boundary: the saved virtual O10 reply really is a win.  This is a
    # fixture of the general counter adapter, not a claimed source defense.
    x6 = B | {24, 26, 48, 51}
    reply, counter = setup.select_counter(x6, O4 | {81}, 81)
    assert reply == 57 and counter['pair'] == [9, 105]
    current = materialize(counter, source_start)
    for xp, expected in ((101, 76), (72, 96)):
        current = advance(current, xp, source_step)
        assert current['kind'] == 'ordinary_counter' and current['reply'] == expected
    pending = advance(current, 2, source_step)
    assert pending['kind'] == 'ordinary_pending'
    assert pending['virtual_reply'] == 86 and won(physical(pending['virtual_after'])[1])
    assert not won(physical(pending)[1])
    accepted = advance(pending, pending['counter'], source_step)
    assert accepted['kind'] == 'OWIN' and accepted['reply'] == 86
    refused = advance(pending, 86, source_step)
    assert refused['kind'] == 'OWIN' and refused['reply'] == pending['counter']
    counts['saved_virtual_O10_win_made_real'] += 1
    return dict(counts)


def verify():
    result = verify_three_carrier_bound()
    result['ordinary_counter_fixtures'] = verify_fixtures()
    result.update(maximum_total_exterior_forced_blocks=2,
                  virtual_O_win_impossible_through='O9',
                  ordinary_source_handoff_by='O10',
                  complete_ordinary_sources_supplied=False,
                  empty_board_solution_claimed=False)
    return result


if __name__ == '__main__':
    print(json.dumps(verify(), indent=2))
