"""Complete ordinary composition for the two-anchor normal sixth frame.

The published source theorems are explicit, hash-bound dependencies. The
finite gate checks the new geometric reduction and actual interfaces; it
does not repeat their already completed large source coverage proofs.
"""
if not __debug__:
    raise RuntimeError('Assertions must remain enabled.')

from collections import Counter
from copy import deepcopy
from itertools import combinations
from math import comb
from pathlib import Path
import argparse
import hashlib
import json
import sys
import time

ROOT = Path(__file__).resolve().parents[2]
CASE = ROOT/'ordinary-5x5x5'
sys.path[:0] = [str(CASE/'strategy_extensions'), str(CASE)]
import inner_counter_extension as inner
import opposite_general_collision as collision
from both_inner import strategy as both
from threat_closure_replay import policy_from_certificate

BOARD, LINES = inner.BOARD, inner.LINES
C = frozenset({1, 120})
A = frozenset({0, 33, 62, 91})
D = A | {124}
Q = frozenset({31, 93})
BODY = frozenset({0, 31, 62, 93, 124})
cells, won, holes, bound = inner.cells, inner.won, inner.holes, inner.bound


def node(kind, x, o, reply, **extra):
    assert len(x) == len(o) and not x & o and not won(x)
    assert reply in o
    return {'kind': 'OWIN' if won(o) else kind, 'reply': reply,
            'x': sorted(x), 'o': sorted(o), **extra}


def adopt(child, x, o, reply, engine='inner'):
    assert cells(child['x']) == x and cells(child['o']) == o
    assert child['kind'] != 'OWIN' or won(o)
    if child['kind'] in ('OWIN', 'DRAW'):
        result = deepcopy(child)
        result['reply'] = reply
        return result
    return node('delegate', x, o, reply, engine=engine, delegate=deepcopy(child))


class Family:
    def __init__(self):
        self.inner = inner.Family()
        self.collision = collision.Family()
        self.both = both.Family()

    def both_reply(self, x):
        q, cert = self.both.find(x)
        child = policy_from_certificate(x, D | {4, q}, cert)
        return q, child

    def start(self, raw):
        x = cells(raw, 5)
        assert C <= x and not x & D and not won(x)
        assert holes(x, A) <= {124}
        assert not holes(x, D)
        return node('sixth', x, D, 124)

    def sixth(self, raw):
        """Actual O6 for every nonwinning six-X position in this frame."""
        x = cells(raw, 6)
        assert C <= x and not x & D and not won(x)
        hs = holes(x, D)
        assert len(hs) <= 1
        h = next(iter(hs), None)
        owned = x & Q
        if h in Q:
            assert not owned
            u, = Q-{h}
            return node('counter', x, D | {h}, h, ghost=u)
        if len(owned) == 2:
            assert not hs
            if 4 in x:
                child = self.collision.respond(x)
                return adopt(child, x, cells(child['o']), child['reply'], 'permanent')
            assert bound(x, D | {4}) <= 3
            return node('both_next', x, D | {4}, 4)
        if owned:
            u, = owned
            v, = Q-owned
            if h is not None:
                assert 4 not in x
                return node('one_block', x, D | {h}, h, owned=u, hole=h)
            return node('one_next', x, D | {v}, v, owned=u)
        if h is not None:
            return node('zero_block', x, D | {h}, h, hole=h)
        # The u=93 source has the tighter O8 bound.
        return node('counter', x, D | {31}, 31, ghost=93)

    def advance(self, state, xp):
        x, o = cells(state['x']), cells(state['o'])
        assert len(x) == len(o) and not x & o and not won(x) and not won(o)
        assert type(xp) is int and xp in BOARD-x-o
        xx = x | {xp}
        assert not won(xx)
        kind = state['kind']
        if kind == 'delegate':
            if state['engine'] == 'inner':
                child = self.inner.advance(state['delegate'], xp)
            else:
                child = inner.left_source.advance(state['delegate'], xp)
            if child['kind'] == 'DRAW':
                assert child['reply'] is None and cells(child['x']) == xx
                assert cells(child['o']) == o and xx | o == BOARD and not won(xx)
                return deepcopy(child)
            return adopt(child, xx, o | {child['reply']}, child['reply'], state['engine'])
        if kind == 'sixth':
            assert o == D
            return self.sixth(xx)
        if kind == 'both_next':
            assert o == D | {4} and Q <= x
            q, child = self.both_reply(xx)
            return adopt(child, xx, o | {q}, q, 'permanent')
        if kind == 'one_next':
            u = state['owned']
            assert o == inner.before(u)
            child = self.inner.respond(u, xx)
            return adopt(child, xx, o | {child['reply']}, child['reply'])
        if kind == 'counter':
            u = state['ghost']
            v, = Q-{u}
            assert o == D | {v} and not x & Q
            if xp != u:
                assert BODY <= o | {u}
                return node('OWIN', xx, o | {u}, u)
            child = self.inner.respond(u, xx)
            return adopt(child, xx, o | {child['reply']}, child['reply'])
        if kind == 'one_block':
            u, h = state['owned'], state['hole']
            v, = Q-{u}
            assert o == D | {h} and holes(x, D) == {h}
            assert not holes(xx, o)
            if xp != v:
                child = self.inner.respond(u, xx)
                assert child['reply'] == h
                return adopt(child, xx, o | {v}, v)
            assert 4 not in xx
            q, child = self.both_reply(xx)
            if h == 4:
                return adopt(child, xx, o | {q}, q, 'permanent')
            assert q == h
            return adopt(child, xx, o | {4}, 4, 'permanent')
        if kind == 'zero_block':
            h = state['hole']
            assert o == D | {h} and not x & Q and h not in Q
            assert holes(x, D) == {h} and not holes(xx, o)
            if xp in Q:
                u, v = xp, next(iter(Q-{xp}))
                child = self.inner.respond(u, xx)
                assert child['reply'] == h
                return adopt(child, xx, o | {v}, v)
            return node('delayed_counter', xx, o | {31}, 31,
                        hole=h, delayed_x=xp, original_x=sorted(x), ghost=93)
        assert kind == 'delayed_counter'
        u, h, p = state['ghost'], state['hole'], state['delayed_x']
        v, = Q-{u}
        original = cells(state['original_x'], 6)
        assert x == original | {p} and o == D | {h, v}
        assert not x & Q and not holes(x, o)
        if xp != u:
            assert BODY <= o | {u}
            return node('OWIN', xx, o | {u}, u)
        first = self.inner.respond(u, original | {u})
        assert first['reply'] == h
        # Virtual source replies stay pending until both ghost marks are real.
        child = self.inner.advance(first, p)
        return adopt(child, xx, o | {child['reply']}, child['reply'])


def forced_six():
    live = [line for line in LINES if not line & D]
    result = {}
    for line in live:
        for h in line-C:
            fixed = C | (line-{h})
            if len(fixed) == 5:
                extras = ((a,) for a in sorted(BOARD-C-D-line))
            else:
                assert len(fixed) == 6
                extras = ((),)
            for extra in extras:
                x = fixed | set(extra)
                assert len(x) == 6 and not won(x) and holes(x, D) == {h}
                assert x not in result
                result[x] = (line, h)
    return result


def geometry():
    assert len(BOARD) == 125 and len(LINES) == 109
    assert set(LINES) == set(both.d.LINES) == set(collision.LINES)
    assert both.d.B == C | Q and both.d.O == D | {4}
    assert collision.BASE_X == C | Q | {4} and collision.BASE_O == D
    assert all(len(a & b) <= 1 for a, b in combinations(LINES, 2))
    live = tuple(line for line in LINES if not line & D)
    stars = tuple(line for line in live if line & C)
    plane = frozenset(p for p in BOARD if p//25 == p//5 % 5)
    assert C | D | Q | {4} <= plane
    assert all(line & D or len(line & plane) <= 1 for line in LINES)
    assert len(live) == 72 and len(stars) == 6
    assert all(len(line & C) <= 1 for line in live)
    assert all(not (a & b)-C for a, b in combinations(stars, 2))
    # Two fours require at least five nonfixed marks, but X6 has only four.
    assert 2*3-1 > 4
    wins = {C | line for line in stars}
    assert len(wins) == 6 and all(len(x) == 6 and won(x) for x in wins)
    forced = forced_six()
    counts = Counter()
    bindings = 0
    for x, (line, h) in forced.items():
        assert bound(x, D | {h}) <= 2
        owned = x & Q
        counts['owned_'+str(len(owned))] += 1
        assert len(owned) <= 1
        if h in Q:
            assert not owned
            counts['endpoint_hole'] += 1
        if owned:
            assert 4 not in x
        for u in (Q if not owned and h not in Q else ()):
            v, = Q-{u}
            virtual = x | {u}
            assert inner.base(u) <= virtual and len(virtual) == 7
            assert not virtual & inner.before(u) and not won(virtual)
            assert holes(virtual, inner.before(u)) == {h}
            # No virtual immediate O7 win can displace its mandatory block.
            assert all(edge & virtual or len(edge & inner.before(u)) <= 3 for edge in LINES)
        for p in BOARD-x-D-{h}:
            xx = x | {p}
            assert not won(xx) and not holes(xx, D | {h})
            if len(owned) == 1:
                u, = owned
                v, = Q-owned
                if p == v:
                    assert 4 not in xx
                    assert both.d.B <= xx and not xx & both.d.O
                    assert holes(xx, both.d.O) == ({h} if h != 4 else set())
                else:
                    assert inner.base(u) <= xx and not xx & inner.before(u)
                    assert holes(xx, inner.before(u)) == {h}
            bindings += 1
    assert len(forced) == 3066 and counts == {'owned_0': 2986, 'owned_1': 80, 'endpoint_hole': 8}
    assert bindings == 3066*113
    fifth_fours = {C | (line-{h}) for line in stars for h in line-C}
    assert len(fifth_fours) == 24
    return {'all_nonwinning_X6': comb(118, 4)-6,
            'raw_X6': comb(118, 4), 'X6_win_exclusions': 6,
            'X6_current_fours': len(forced), 'four_partition': dict(counts),
            'post_block_maximum_X_incidence': 2,
            'actual_next_move_bindings': bindings,
            'safe_O5_124_roots': comb(118, 3)-len(fifth_fours),
            'maximum_handoff_round': 9}


def proof_inputs():
    result = inner.proof_inputs()
    names = ['both_inner/domains.py', 'both_inner/strategy.py', 'both_inner/verify.py',
             'bulk_verify/verify.py',
             'both_inner/table.json.gz', 'both_inner/table.coverage.gz', 'both_inner/manifest.json',
             'strategy_extensions/opposite_general_collision.py',
             'strategy_extensions/opposite_general_collision.json']
    result.update({name: hashlib.sha256((CASE/name).read_bytes()).hexdigest() for name in names})
    result['new_controller'] = hashlib.sha256(Path(__file__).read_bytes()).hexdigest()
    return result


def verify():
    started = time.monotonic()
    inputs = proof_inputs()
    geo = geometry()
    print('geometry passed', geo, flush=True)
    family = Family()
    print('source interfaces constructed', round(time.monotonic()-started, 3), flush=True)
    counts = Counter()
    for extra in ({2,3,5,6}, {2,3,5,31}, {2,3,5,93},
                  {2,3,31,93}, {2,4,31,93}, {2,4,5,6}):
        x = C | extra
        assert not holes(x, D)
        last = max(extra-Q-{4})
        initial = family.start(x-{last})
        state = family.advance(initial, last)
        assert cells(state['x']) == x and len(state['o']) == 6
        counts['quiet_start_routes'] += 1
        for p in BOARD-x-cells(state['o']):
            child = family.advance(state, p)
            assert cells(child['x']) == x | {p} and len(child['o']) == 7
            counts['quiet_start_actual_O7'] += 1
    # A literal balanced coloring has no winning line for either side.
    # Every line is already O-blocked, so the empty component list is a
    # genuine permanent defense at the last-cell boundary.
    final_x = frozenset({0,2,5,9,12,13,15,16,18,19,20,22,23,25,26,28,30,32,33,
                        34,35,39,44,45,48,49,51,53,54,55,56,58,62,67,71,72,74,
                        75,76,77,79,80,81,82,85,88,90,91,93,94,98,100,101,102,
                        106,107,108,111,114,118,120,123,124})
    draw_o, draw_x = BOARD-final_x, final_x-{0}
    assert len(draw_x) == len(draw_o) == 62 and not won(final_x) and not won(draw_o)
    assert all(line & draw_o for line in LINES)
    permanent = {'kind': 'permanent', 'x': sorted(draw_x), 'o': sorted(draw_o),
                 'components': []}
    state = node('delegate', draw_x, draw_o, min(draw_o), engine='permanent', delegate=permanent)
    draw = family.advance(state, 0)
    assert draw['kind'] == 'DRAW' and draw['reply'] is None
    assert cells(draw['x']) == final_x and cells(draw['o']) == draw_o
    counts['actual_full_board_draw'] = 1
    route_fixtures = {}
    for x, (line, h) in forced_six().items():
        state = family.sixth(x)
        assert state['reply'] == h
        counts['actual_forced_O6'] += 1
        # Every endpoint interception is executed; these are the distinct
        # retiming interfaces. Other bindings are covered by geometry above.
        for p in sorted(Q-x-D-{h}):
            child = family.advance(state, p)
            assert cells(child['x']) == x | {p}
            assert cells(child['o']) == D | {h, child['reply']}
            counts['actual_endpoint_interceptions'] += 1
        free = BOARD-x-D-{h}
        if state['kind'] == 'one_block':
            p = min(free-Q)
            child = family.advance(state, p)
            assert cells(child['o']) == D | {h, child['reply']}
            counts['one_endpoint_delayed_adoptions'] += 1
        elif state['kind'] == 'zero_block':
            for p in ({min(free-Q)} | ({4} & free)):
                child = family.advance(state, p)
                assert child['kind'] == 'delayed_counter'
                signature = (h == 4, 4 in x, p == 4, bool(line & C))
                route_fixtures.setdefault(signature, child)
    # Continue each geometrically different delayed interface into real
    # source play, and check every possible counter decline immediately.
    for state in route_fixtures.values():
        x, o = cells(state['x']), cells(state['o'])
        for p in BOARD-x-o:
            child = family.advance(state, p)
            assert cells(child['x']) == x | {p}
            assert cells(child['o']) == o | {child['reply']}
            if p != state['ghost']:
                assert child['kind'] == 'OWIN' and won(cells(child['o']))
            else:
                for q in sorted(BOARD-cells(child['x'])-cells(child['o']))[:2]:
                    later = family.advance(child, q)
                    assert len(later['o']) == 9
                    counts['genuine_O9_calls'] += 1
            counts['delayed_counter_calls'] += 1
    # Both-owned domain: all 115 old fixed-4 inputs, and all 6,555 free-4
    # starts. The latter have the complete both_inner source as an explicit
    # premise; its exact domain binding follows from the fixed sets.
    for a, b in combinations(sorted(BOARD-C-D-Q), 2):
        x = C | Q | {a, b}
        state = family.sixth(x)
        counts['both_owned_O6'] += 1
        if 4 not in x:
            assert state['reply'] == 4 and state['kind'] == 'both_next'
            p = min(BOARD-x-cells(state['o']))
            assert both.d.B <= x | {p} and not (x | {p}) & both.d.O
            if counts['both_owned_O6'] % 127 == 0:
                child = family.advance(state, p)
                assert len(child['o']) == 7
                counts['actual_both_inner_O7'] += 1
    assert counts['both_owned_O6'] == 6670
    assert counts['actual_forced_O6'] == 3066
    assert counts['actual_endpoint_interceptions'] == 6044
    assert counts['one_endpoint_delayed_adoptions'] == 80
    assert proof_inputs() == inputs
    return {'format': 'five-cube-general-normal-prefix-v1', 'geometry': geo,
            'actual_interface_checks': dict(counts), 'delayed_route_fixtures': len(route_fixtures),
            'complete_source_theorem_dependencies': ['inner_counter_extension', 'both_inner',
                                                     'opposite_general_collision'],
            'large_source_coverage_replayed_here': False,
            'complete_ordinary_composition': True,
            'complete_fourth_or_third_root_claimed': False,
            'empty_board_solution_claimed': False,
            'proof_inputs': inputs, 'seconds': round(time.monotonic()-started, 3)}


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--geometry-only', action='store_true')
    parser.add_argument('--report', type=Path)
    args = parser.parse_args()
    result = ({'partial_geometry_only': True, 'complete_ordinary_composition': False,
               'geometry': geometry()} if args.geometry_only else verify())
    output = json.dumps(result, indent=2, sort_keys=True)+'\n'
    if args.report:
        args.report.write_text(output)
    print(output, end='')
