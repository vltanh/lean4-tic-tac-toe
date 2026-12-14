"""Complete ordinary continuation for all 6,786 normal fifth roots.

X5 contains {1,4,120}; O5={0,33,62,91,124}. Both opposite permanent
sources are freshly replayed in full. The two-endpoint collision has its
own complete 115-position source. Actual play hands off by O8 at latest.
"""
if not __debug__:
    raise RuntimeError('Run this checker with assertions enabled.')

from collections import Counter
from itertools import combinations
from math import comb
from pathlib import Path
import argparse
import hashlib
import json
import sys
import time

HERE = Path(__file__).resolve().parent
sys.path[:0] = [str(HERE), str(HERE.parent)]
from endpoint20_opposite_source import BOARD, LINES, cells, won, check_state
from global_quiet_double_counter_pair import start_pair, advance as pair_advance, actual_result
import global_quiet_double_complete as left_source
import opposite_general_source as right_source
import opposite_general_collision as collision_source

BASE = frozenset({1, 4, 120})
O4 = frozenset({0, 33, 62, 91})
D = O4 | {124}
PAIR = frozenset({31, 93})
VARIABLES = tuple(sorted(BOARD-BASE-D-PAIR))
FIFTH_VARIABLES = tuple(sorted(BOARD-BASE-D))


def physical(state):
    return cells(state['x']), cells(state['o'])


def holes(x, o):
    return {next(iter(line-x)) for line in LINES if not line & o and len(line & x) == 4}


def checked_permanent(state, x, before):
    assert isinstance(state, dict) and state['kind'] == 'permanent'
    q = state['reply']
    assert type(q) is int and q in BOARD-x-before
    assert physical(state) == (x, before | {q})
    check_state(state)
    return state


def route(x6):
    """Classify an actual sixth position; no strategy outcome is read."""
    x = cells(x6, 6)
    assert BASE <= x and not x & D and not won(x)
    endpoints = x & PAIR
    forced = holes(x, D)
    if len(endpoints) == 2:
        assert not forced
        return 'collision', None
    if len(endpoints) == 1:
        assert not forced
        return 'source', next(iter(endpoints))
    assert len(forced) <= 1 and not forced & PAIR
    return ('forced', next(iter(forced))) if forced else ('pending', None)


class Family:
    """Bind the actual controller only after both full source replays."""
    def __init__(self, *, compiler='c++'):
        before = proof_inputs()
        self.geometry_report = geometry()
        self.right = right_source.Family(compiler=compiler)
        self.left_report = left_source.verify(compiler)
        assert self.left_report['actual_positions'] == comb(115, 3)
        self.left = left_source.Family()
        self.collision = collision_source.Family()
        assert proof_inputs() == before
        self.input_hashes = dict(before)

    def source(self, u, raw):
        x = cells(raw, 7)
        assert u in PAIR and BASE | {u} <= x
        before = D | (PAIR-{u})
        assert not x & before and not won(x)
        reader = self.right if u == 31 else self.left
        return checked_permanent(reader.respond(x), x, before)

    def start(self, x5):
        return initial(x5)

    def advance(self, state, xp):
        return advance(state, xp, self)


def initial(raw):
    """Make the legal actual O5=124 at any of the 6,786 fifth roots."""
    x = cells(raw, 5)
    assert BASE <= x and not x & D and not won(x)
    assert not holes(x, O4) and not won(D)
    return {'kind': 'opposite_normal_five', 'reply': 124,
            'x': sorted(x), 'o': sorted(D)}


def advance(state, xp, family):
    """One real X/O round; virtual wins never terminate actual play."""
    assert isinstance(family, Family)
    x, o = physical(state)
    assert len(x) == len(o) and not x & o and not won(x) and not won(o)
    assert type(xp) is int and xp in BOARD-x-o
    xx = x | {xp}
    assert not won(xx)
    kind = state['kind']
    if kind in ('counter_pair', 'pair_pending', 'permanent'):
        return pair_advance(state, xp)
    if kind == 'opposite_normal_source':
        u = state['ghost_x']
        assert u in PAIR and BASE | {u} <= x and len(x) == 6
        assert o == D | (PAIR-{u})
        return actual_result(family.source(u, xx))
    assert kind == 'opposite_normal_five' and state == initial(x)
    selected, value = route(xx)
    if selected == 'collision':
        return actual_result(checked_permanent(family.collision.respond(xx), xx, D))
    if selected == 'source':
        u = value
        q, = PAIR-{u}
        return {'kind': 'opposite_normal_source', 'reply': q, 'ghost_x': u,
                'x': sorted(xx), 'o': sorted(D | {q})}
    if selected == 'forced':
        previews = {u: family.source(u, xx | {u}) for u in PAIR}
        assert all(plan['reply'] == value for plan in previews.values())
        return start_pair(xx, D | {value}, PAIR, previews, reply=value)
    assert selected == 'pending'
    plan = family.source(31, xx | {31})
    assert not holes(xx, D | {93}) and won(D | PAIR)
    return {'kind': 'pair_pending', 'reply': 93, 'x': sorted(xx), 'o': sorted(D | {93}),
            'counter': 31, 'virtual_reply': plan['reply'], 'virtual_after': plan}


def forced_positions():
    live = tuple(line for line in LINES if not line & D)
    stars = tuple(line for line in live if line & BASE)
    assert len(stars) == 10
    forced = {}
    for line in stars:
        assert len(line & BASE) == 1 and not line & PAIR
        for extra in combinations(sorted(line-BASE), 3):
            x = BASE | set(extra)
            h, = line-x
            assert x not in forced and holes(x, D) == {h}
            assert all(other & (D | {h}) or len(other & x) <= 2 for other in LINES)
            forced[x] = h
    assert len(forced) == 40
    return forced


def geometry():
    assert len(LINES) == 109 and all(len(line) == 5 for line in LINES)
    assert all(len(a & b) <= 1 for a, b in combinations(LINES, 2))
    plane = frozenset(p for p in BOARD if p//25 == p//5 % 5)
    assert BASE | D | PAIR <= plane
    assert all(line & D or len(line & plane) <= 1 for line in LINES)
    assert all(line & O4 or len(line & BASE) <= 1 for line in LINES)
    assert any(PAIR <= line and line-PAIR <= D for line in LINES)
    assert len(VARIABLES) == 115 and len(FIFTH_VARIABLES) == 117
    assert left_source.BASE_X == BASE | {93} and left_source.BASE_O == D | {31}
    assert right_source.BASE_X == BASE | {31} and right_source.BASE_O == D | {93}
    assert collision_source.BASE_X == BASE | PAIR and collision_source.BASE_O == D
    assert left_source.VARIABLES == right_source.VARIABLES == VARIABLES
    assert collision_source.VARIABLES == VARIABLES
    forced_positions()
    return {'normal_fifth_roots': comb(117, 2), 'actual_X6_states': comb(117, 3),
            'ordered_first_reply_histories': 3*comb(117, 3),
            'endpoint_free_X6_states': comb(115, 3),
            'one_endpoint_X6_states': 2*comb(115, 2), 'both_endpoints_X6_states': 115,
            'forced_X6_states': 40, 'maximum_exterior_blocks': 1,
            'latest_handoff_or_actual_win': 8}


def proof_inputs():
    relative = ('opposite_normal_prefix.py', 'opposite_general_source.py',
        'opposite_general_source.cpp', 'opposite_general_source.manifest.json',
        'opposite_general_source.json.gz', 'opposite_general_source.coverage.gz',
        'opposite_general_collision.py', 'opposite_general_collision.json',
        'endpoint20_opposite_source.py', 'global_quiet_double_complete.py',
        'global_quiet_double_complete.cpp', 'global_quiet_double_complete.manifest.json',
        'global_quiet_double_complete.json.gz', 'global_quiet_double_complete.coverage.gz',
        'global_quiet_double_counter_pair.py', 'opening_transport_double.py',
        'threat_closure_geometry.py', 'threat_closure_replay.py',
        '../three_round/verify.py', '../four_round/verify.py')
    return {p: hashlib.sha256((HERE/p).read_bytes()).hexdigest() for p in relative}


def verify(compiler='c++'):
    started = time.monotonic()
    family = Family(compiler=compiler)
    before = family.input_hashes
    forced = forced_positions()
    roots = {BASE | set(pair) for pair in combinations(FIFTH_VARIABLES, 2)}
    assert len(roots) == 6786
    root_probes = 0
    for x in sorted(roots, key=lambda marks: tuple(sorted(marks))):
        state = initial(x)
        choices = PAIR-x
        xp = min(choices if choices else BOARD-x-D)
        child = advance(state, xp, family)
        assert physical(child)[0] == x | {xp}
        assert child['reply'] in BOARD-x-D-{xp}
        assert physical(child)[1] == D | {child['reply']}
        root_probes += 1
    counts = Counter()
    history_bindings = direct_next_bindings = 0
    for triple in combinations(FIFTH_VARIABLES, 3):
        x = BASE | set(triple)
        selected, value = route(x)
        counts[selected] += 1
        for last in triple:
            assert x-{last} in roots
            history_bindings += 1
        if selected in ('pending', 'forced'):
            for u in PAIR:
                virtual_x = x | {u}
                virtual_o = D | (PAIR-{u})
                assert len(virtual_x) == 7 and len(virtual_o) == 6 and not virtual_x & virtual_o
                reader = right_source if u == 31 else left_source
                assert reader.BASE_X <= virtual_x and virtual_o == reader.BASE_O
                assert 0 <= reader.index(virtual_x) < comb(115, 3)
                for last in triple:
                    previous = virtual_x-{last}
                    assert len(previous) == 6 and previous & PAIR == {u}
                    assert last in BOARD-previous-virtual_o and previous | {last} == virtual_x
                    direct_next_bindings += 1
            assert (selected == 'forced') == (x in forced)
            if selected == 'forced':
                assert value == forced[x]
    assert counts == {'pending': 246865, 'forced': 40, 'source': 13110, 'collision': 115}
    assert history_bindings == 780390 and direct_next_bindings == 1481430
    actual_direct = 0
    for u in PAIR:
        for a in VARIABLES:
            b = next(p for p in VARIABLES if p != a)
            first = advance(initial(BASE | {u, a}), b, family)
            assert first['kind'] == 'opposite_normal_source'
            for last in sorted(BOARD-cells(first['x'])-cells(first['o']))[:2]:
                final = advance(first, last, family)
                assert final['kind'] == 'permanent' and len(final['o']) == 7
                assert physical(final)[0] == BASE | {u, a, b, last}
                actual_direct += 1
    assert actual_direct == 460
    forced_next = immediate = delayed = counter_wins = 0
    for x, h in sorted(forced.items(), key=lambda item: tuple(sorted(item[0]))):
        last = max(x-BASE)
        state = advance(initial(x-{last}), last, family)
        assert state['kind'] == 'counter_pair' and state['reply'] == h
        assert physical(state) == (x, D | {h})
        for xp in sorted(BOARD-x-D-{h}):
            child = advance(state, xp, family)
            forced_next += 1
            if xp in PAIR:
                assert child['kind'] == 'permanent' and len(child['o']) == 7
                immediate += 1
            else:
                assert child['kind'] == 'pair_pending' and not holes(*physical(child))
                final = advance(child, child['counter'], family)
                assert final['kind'] == 'permanent' and len(final['o']) == 8
                assert physical(final)[0] == x | {xp, child['counter']}
                delayed += 1
                if counter_wins < 4:
                    off = min(BOARD-cells(child['x'])-cells(child['o'])-{child['counter']})
                    win = advance(child, off, family)
                    assert win['kind'] == 'OWIN' and won(cells(win['o']))
                    counter_wins += 1
        # The older policy helpers use an unbounded exact-game cache.
        # Clearing between independent first-four cases changes no proof.
        from four_round.verify import defender as older_defender
        older_defender.cache_clear()
        left_source.defender.cache_clear()
    assert (forced_next, immediate, delayed) == (4520, 80, 4440)
    retimed_virtual_fours = 0
    for virtual_x in right_source.geometry():
        x = virtual_x-{31}
        if x in forced:
            continue
        last = max(x-BASE)
        pending = advance(initial(x-{last}), last, family)
        assert pending['kind'] == 'pair_pending' and pending['reply'] == 93
        result = advance(pending, 31, family)
        assert result['kind'] == 'permanent' and len(result['o']) == 7
        assert physical(result)[0] == virtual_x
        retimed_virtual_fours += 1
    assert retimed_virtual_fours == 16
    collision_replies = 0
    for a in VARIABLES:
        x = BASE | PAIR | {a}
        state = advance(initial(BASE | PAIR), a, family)
        assert state['kind'] == 'permanent' and physical(state)[0] == x
        xp = min(BOARD-x-cells(state['o']))
        child = advance(state, xp, family)
        assert physical(child)[0] == x | {xp}
        assert child['kind'] in ('permanent', 'OWIN')
        collision_replies += 1
    assert collision_replies == 115
    fixture = initial(BASE | {2, 3})
    result = advance(fixture, 5, family)
    expected = json.dumps(result, sort_keys=True)
    assert result['kind'] == 'pair_pending'
    result['virtual_after']['components'][0][0].clear()
    assert json.dumps(advance(fixture, 5, family), sort_keys=True) == expected
    assert proof_inputs() == before
    return {'complete_normal_fifth_family': True, **family.geometry_report,
            'fresh_left_source': family.left_report,
            'fresh_right_source': {**family.right.domain_report,
                'fresh_local_games': family.right.fresh_local_games,
                'maximum_local_support': family.right.maximum_local_support},
            'fresh_collision_positions': 115,
            'actual_first_reply_probes': root_probes, 'actual_X6_routes': dict(counts),
            'exact_ordered_first_reply_bindings': history_bindings,
            'exact_direct_next_bindings': direct_next_bindings,
            'actual_direct_source_handoffs': actual_direct,
            'actual_forced_next_replies': forced_next,
            'forced_O7_handoffs': immediate, 'forced_O8_handoffs': delayed,
            'actual_ignored_counter_O_wins': counter_wins,
            'quiet_virtual_four_retimings': retimed_virtual_fours,
            'actual_collision_later_replies': collision_replies,
            'isolated_returned_policy_checks': 1,
            'unreplayed_large_source_theorem_assumed': False,
            'proof_inputs': before, 'complete_fourth_roots_claimed_here': 0,
            'empty_board_solution_claimed': False,
            'seconds': round(time.monotonic()-started, 3)}


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--compiler', default='c++')
    parser.add_argument('--report', type=Path)
    args = parser.parse_args()
    text = json.dumps(verify(args.compiler), indent=2, sort_keys=True)+'\n'
    if args.report:
        args.report.write_text(text)
    print(text, end='')
