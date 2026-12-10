"""Conditional initial-X0 prefix: one outer source is still missing.

The geometry and turn-order adapter are proved here.  No default outer
strategy is supplied.  An OuterPolicy must prove the full source contract
documented below; a legal reply or a tactical screen does not meet it.
"""
if not __debug__:
    raise RuntimeError('This proof requires assertions.')

from collections import Counter
from itertools import combinations
from math import comb
from pathlib import Path
import json
import sys

CASE = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(CASE))
from alternate_corner_prefix import domains as geometry
from initial0_normal import strategy as normal
from corner_prefix import strategy as corner
from initial0_corner_roots import strategy as exact_corner
from initial0_startup_small import strategy as exact_startup

BOARD, LINES, K = geometry.BOARD, geometry.LINES, geometry.K
A = frozenset((0, 1, 120))
B = frozenset((19, 24, 120))
O5 = K | {0}
C = O5 | {124}
OUTER_B = B | {124}
OUTER_O = O5 | {100}
BRIDGE_B = B | {100, 124}
BRIDGE_O = O5 | {31}
STARTUP = frozenset((0, 1, 24, 104, 120))
EXCEPTIONS = frozenset(A | {a, b} for a in (24, 100) for b in (20, 104))
MAX_ROUND = 10
MAPS = {name: geometry.motion(name) for name in ('D2', 'D3')}
BACK = {name: tuple(f.index(p) for p in range(125)) for name, f in MAPS.items()}


def cells(value):
    return normal.cells(value)


def image(value, mapping):
    return frozenset(mapping[p] for p in value)


def quiet(x, o):
    return all(line & o or len(line & x) < 4 for line in LINES)


def node(mode, x, o, **extra):
    x, o = cells(x), cells(o)
    assert len(x) == len(o) and not x & o
    assert not geometry.won(x) and not geometry.won(o)
    return {'mode': mode, 'x': sorted(x), 'o': sorted(o), **extra}


class MissingOuterSource(NotImplementedError):
    pass


class Family:
    """Existing complete policies plus an explicitly assumed outer policy.

    ``outer.start(x7)`` must respond on EVERY nonwinning seven-X set
    containing OUTER_B and disjoint from OUTER_O.  It returns ``q, child``
    at exactly x7/OUTER_O+q.  ``outer.advance(child, xp)`` handles every
    later legal X move, with an actual O win or permanent certificate by
    round ten.  The child format is the ordinary mode/x/o format used by
    initial0_normal.  A handoff must contain an independently valid slice
    certificate.  This full nonloss premise is not proved by this module.

    The default object deliberately raises MissingOuterSource when that
    obligation is reached.  Existing large source families load lazily.
    """
    def __init__(self, outer=None):
        self.outer = outer
        self.loaded = {}

    def _family(self, label):
        if label not in self.loaded:
            cls = {'normal': normal.Family, 'bridge': corner.Family,
                   'corner': exact_corner.Family,
                   'startup': exact_startup.Family}[label]
            self.loaded[label] = cls()
        return self.loaded[label]

    def normal_start(self, x):
        return normal.start(x, self._family('normal'))

    def normal_blocked(self, x, h):
        return normal.blocked_start(x, h, self._family('normal'))

    def bridge_start(self, x):
        # This first response needs no archive; later continuation does.
        return corner.early124_start(x, None)

    def outer_start(self, x):
        assert len(x) == 7 and OUTER_B <= x and not x & OUTER_O
        assert not geometry.won(x)
        if self.outer is None:
            raise MissingOuterSource(
                'Required: complete ordinary defense of every nonwinning '
                'X7 containing {19,24,120,124}, O6={0,4,33,62,91,100}.')
        q, child = self.outer.start(x)
        _response(x, OUTER_O, q, child)
        return q, child

    def advance(self, label, child, xp):
        if label == 'outer':
            if self.outer is None:
                raise MissingOuterSource('No outer source policy was supplied.')
            return self.outer.advance(child, xp)
        if label == 'normal':
            return normal.advance(child, xp, self._family(label))
        if label == 'bridge':
            return corner.canonical_advance(child, xp, self._family(label))
        if label == 'corner':
            return exact_corner.advance(child, xp, self._family(label))
        assert label == 'startup'
        return exact_startup.advance(child, xp, self._family(label))


def _source_state(label, child):
    if label == 'corner':
        return tuple(cells(p) for p in exact_corner.actual_state(child))
    return cells(child['x']), cells(child['o'])


def _response(x, before, q, child, label=None):
    assert type(q) is int and q in BOARD-x-before
    cx, co = _source_state(label, child)
    assert cx == x and co == before | {q}
    assert len(child['o']) <= MAX_ROUND and not geometry.won(x)


def adopt(label, child):
    x, o = _source_state(label, child)
    assert len(x) == len(o) <= MAX_ROUND and not x & o and not geometry.won(x)
    mode = child.get('mode', child.get('kind'))
    if mode == 'handoff':
        certificate = child['actual_certificate'] if label == 'corner' else child['certificate']
        normal.v.check_cert(set(x), set(o), certificate)
        return {'mode': 'handoff', 'x': sorted(x), 'o': sorted(o),
                'certificate': certificate}
    if mode == 'OWIN':
        assert geometry.won(o)
        return {'mode': 'OWIN', 'x': sorted(x), 'o': sorted(o)}
    if mode == 'DRAW':
        assert x | o == BOARD and not geometry.won(o)
        return {'mode': 'DRAW', 'x': sorted(x), 'o': sorted(o)}
    return node('delegate', x, o, source=label, child=child)


def canonical_advance(state, xp, family):
    x, o = cells(state['x']), cells(state['o'])
    assert len(x) == len(o) and not x & o and not geometry.won(x) and not geometry.won(o)
    assert type(xp) is int and xp in BOARD-x-o
    xx = x | {xp}
    assert not geometry.won(xx)
    mode = state['mode']
    if mode == 'sixth':
        assert len(x) == 5 and B <= x and o == O5 and not x & {100, 124}
        hs = geometry.holes(xx, o)
        assert len(hs) <= 1
        if hs:
            h, = hs
            assert all(line & (o | {h}) or len(line & xx) <= 2 for line in LINES)
            return h, node('normal_seventh' if h == 124 else 'forced_sixth',
                           xx, o | {h}, hole=h)
        q = 100 if 124 in xx else 124
        assert q in BOARD-xx-o
        return q, node('outer_seventh' if q == 100 else 'normal_seventh', xx, o | {q})
    if mode == 'normal_seventh':
        assert len(x) == 6 and B <= x and o == C
        q, child = family.normal_start(xx)
        _response(xx, o, q, child)
        return q, adopt('normal', child)
    if mode == 'outer_seventh':
        assert len(x) == 6 and OUTER_B <= x and o == OUTER_O
        q, child = family.outer_start(xx)
        _response(xx, o, q, child)
        return q, adopt('outer', child)
    if mode == 'forced_sixth':
        h = state['hole']
        assert len(x) == 6 and B <= x and h != 124 and o == O5 | {h}
        assert geometry.holes(x, O5) == {h} and quiet(xx, o)
        if 124 not in xx:
            assert geometry.holes(xx, C) == {h}
            child = family.normal_blocked(xx, h)
            q, label = 124, 'normal'
        elif h == 100:
            q, child = family.outer_start(xx)
            _response(xx, o, q, child)
            return q, adopt('outer', child)
        elif 100 not in xx:
            assert geometry.holes(xx, OUTER_O) == {h}
            virtual_q, child = family.outer_start(xx)
            assert virtual_q == h
            _response(xx, OUTER_O, virtual_q, child)
            q, label = 100, 'outer'
        else:
            assert BRIDGE_B <= xx and geometry.holes(xx, BRIDGE_O) == {h}
            assert not xx & {31, 93} and h not in (31, 93)
            virtual_q, child = family.bridge_start(xx)
            assert virtual_q == h
            _response(xx, BRIDGE_O, virtual_q, child)
            q, label = 31, 'bridge'
        assert q in BOARD-xx-o and cells(child['o']) == o | {q}
        assert cells(child['x']) == xx
        return q, adopt(label, child)
    assert mode == 'delegate'
    child = state['child']
    assert _source_state(state['source'], child) == (x, o)
    q, continued = family.advance(state['source'], child, xp)
    _response(xx, o, q, continued, state['source'])
    return q, adopt(state['source'], continued)


def wrap(canonical, orientation):
    back = BACK[orientation]
    x, o = image(cells(canonical['x']), back), image(cells(canonical['o']), back)
    assert len(x) == len(o) <= MAX_ROUND and not x & o and not geometry.won(x)
    mode = canonical['mode']
    if mode == 'handoff':
        cert = normal.image_certificate(canonical['certificate'], back)
        normal.v.check_cert(set(x), set(o), cert)
        return {'mode': 'handoff', 'x': sorted(x), 'o': sorted(o), 'certificate': cert}
    if mode in ('OWIN', 'DRAW'):
        assert geometry.won(o) if mode == 'OWIN' else x | o == BOARD
        return {'mode': mode, 'x': sorted(x), 'o': sorted(o)}
    return node('initial0_prefix', x, o, orientation=orientation, canonical=canonical)


def start(x5, family=None):
    """Give actual O5.  This is conditional on Family.outer's full contract."""
    x = cells(x5)
    assert len(x) == 5 and A <= x and not x & (K | {124}) and quiet(x, K)
    if x in EXCEPTIONS:
        if x == STARTUP:
            q, child = exact_startup.start(x, K, None)
            label = 'startup'
        else:
            q, child = exact_corner.fifth(x)
            label = 'corner'
        _response(x, K, q, child, label)
        return q, adopt(label, child)
    name = 'D2' if not x & {24, 100} else 'D3'
    assert not x & ({24, 100} if name == 'D2' else {20, 104})
    xx = image(x, MAPS[name])
    assert len(xx) == 5 and B <= xx and not xx & (O5 | {100, 124}) and quiet(xx, K)
    q = BACK[name][0]
    result = wrap(node('sixth', xx, O5), name)
    assert q in BOARD-x-K and cells(result['o']) == K | {q}
    return q, result


def advance(state, xp, family):
    x, o = cells(state['x']), cells(state['o'])
    assert type(xp) is int and xp in BOARD-x-o
    if state['mode'] == 'delegate':
        # The four existing exceptional policies use physical coordinates.
        return canonical_advance(state, xp, family)
    assert state['mode'] == 'initial0_prefix'
    name = state['orientation']
    canonical = state['canonical']
    assert image(x, MAPS[name]) == cells(canonical['x'])
    assert image(o, MAPS[name]) == cells(canonical['o'])
    q, child = canonical_advance(canonical, MAPS[name][xp], family)
    reply, actual = BACK[name][q], wrap(child, name)
    assert reply in BOARD-x-o-{xp}
    assert cells(actual['x']) == x | {xp} and cells(actual['o']) == o | {reply}
    return reply, actual


def verify_geometry():
    """Small incidence proof; no missing source policy or archive is replayed."""
    assert normal.B == B and normal.C == C and corner.d.B == BRIDGE_B and corner.d.E6 == BRIDGE_O
    assert EXCEPTIONS == frozenset(exact_corner.d.ROOTS) | {exact_startup.d.BASE}
    assert len(EXCEPTIONS) == 4 and exact_startup.d.BASE == STARTUP
    live = [line for line in LINES if not line & O5]
    pair_line = frozenset((24, 48, 72, 96, 120))
    assert [line for line in live if len(line & B) >= 2] == [pair_line]
    # This disjointness, together with linearity of the line hypergraph,
    # proves both uniqueness of a six-X four and the post-block <=2 bound.
    lone_stars = [line for line in live if 19 in line]
    assert len(lone_stars) == 2 and all(not line & pair_line for line in lone_stars)
    assert all(len(e & f) <= 1 for e, f in combinations(LINES, 2))
    for before, fixed in ((C, B), (OUTER_O, OUTER_B), (BRIDGE_O, BRIDGE_B)):
        assert max(len(line & before) for line in LINES if not line & fixed) <= 3
    winning = geometry.winning_extras(OUTER_B, OUTER_O, 7)
    assert winning == {frozenset((48, 72, 96)), frozenset((49, 74, 99)),
                       frozenset((121, 122, 123))}
    assert geometry.double_four_minimum(OUTER_B, OUTER_O)[0] >= 8

    # Only 6,786 unordered fifth-root candidates, not their 780,045
    # sixth histories. The routing theorem itself is the unused-pair argument.
    routes = Counter()
    canonical_roots = set()
    for pair in combinations(sorted(BOARD-A-K-{124}), 2):
        x = A | frozenset(pair)
        if not quiet(x, K):
            continue
        q, state = start(x)
        assert q in BOARD-x-K
        if x in EXCEPTIONS:
            routes['existing_exception'] += 1
        else:
            routes[state['orientation']] += 1
            canonical_roots.add(cells(state['canonical']['x']))
    assert routes == {'D2': 6552, 'D3': 227, 'existing_exception': 4}
    assert len(canonical_roots) == 6552

    # Generate only possible four carriers and their needed X cells.
    # A membership test against the small predecessor set proves reachability.
    forced = {}
    for line in live:
        for h in line-B:
            needed = line-B-{h}
            if len(needed) > 3:
                continue
            for fill in combinations(sorted(BOARD-B-O5-needed-{h}), 3-len(needed)):
                x = B | needed | frozenset(fill)
                if not any(x-{p} in canonical_roots for p in x-B):
                    continue
                assert len(x) == 6 and not geometry.won(x)
                assert geometry.holes(x, O5) == {h}
                assert all(e & (O5 | {h}) or len(e & x) <= 2 for e in LINES)
                forced[x] = h
    collisions = set()
    retimings = Counter()
    # The <=2 invariant already proves quietness for EVERY next X move.
    # The checks below therefore inspect only the two reserved-cell arrivals.
    for x, h in forced.items():
        if h == 124:
            retimings['normal_block_at124'] += 1
            continue
        retimings['forced_other_hole'] += 1
        for p in (100, 124):
            if p not in BOARD-x-O5-{h}:
                continue
            xx = x | {p}
            if 124 not in xx:
                assert geometry.holes(xx, C) == {h}
            elif 100 not in xx:
                if h != 100:
                    assert geometry.holes(xx, OUTER_O) == {h}
            else:
                assert BRIDGE_B <= xx and not xx & {31, 93}
                assert geometry.holes(xx, BRIDGE_O) == {h}
                assert h not in (31, 93)
                virtual_q, child = corner.early124_start(xx, None)
                assert virtual_q == h and cells(child['o']) == O5 | {31, h}
                collisions.add((xx, h))
    expected = set()
    for line in (frozenset((24, 49, 74, 99, 124)),
                 frozenset((120, 121, 122, 123, 124)),
                 frozenset((100, 105, 110, 115, 120))):
        for h in line-BRIDGE_B:
            expected.add((BRIDGE_B | (line-{h}), h))
    assert collisions == expected and len(collisions) == 9

    # These deliberately unproved callbacks test move-order bookkeeping
    # only. They return no certificate and are never counted as defenses.
    class FixtureFamily(Family):
        def __init__(self):
            super().__init__()
            self.calls = Counter()

        def answer(self, label, x, before):
            hs = geometry.holes(x, before)
            assert len(hs) <= 1 and not geometry.won(x)
            q = next(iter(hs)) if hs else min(BOARD-x-before)
            self.calls[label] += 1
            return q, node('unproved_fixture_only', x, before | {q})

        def normal_start(self, x):
            assert B <= x and len(x) == 7 and not x & C
            return self.answer('normal_start', x, C)

        def normal_blocked(self, x, h):
            assert B <= x and len(x) == 7 and geometry.holes(x, C) == {h}
            self.calls['normal_blocked'] += 1
            return node('unproved_fixture_only', x, C | {h})

        def outer_start(self, x):
            assert OUTER_B <= x and len(x) == 7 and not x & OUTER_O
            return self.answer('outer_start', x, OUTER_O)

        def bridge_start(self, x):
            self.calls['existing_bridge_start'] += 1
            return super().bridge_start(x)

    fixture = FixtureFamily()
    checked = 0
    for x, h in forced.items():
        p = next(p for p in x-B if x-{p} in canonical_roots)
        initial = image(x-{p}, BACK['D2'])
        q5, physical = start(initial)
        assert physical['orientation'] == 'D2'
        q6, sixth = advance(physical, BACK['D2'][p], fixture)
        assert q6 == BACK['D2'][h]
        o6 = O5 | {h}
        probes = ({100, 124} & (BOARD-x-o6)) | {min(BOARD-x-o6-{100, 124})}
        for xp in probes:
            q7, seventh = advance(sixth, BACK['D2'][xp], fixture)
            assert cells(seventh['x']) == image(x | {xp}, BACK['D2'])
            assert cells(seventh['o']) == cells(sixth['o']) | {q7}
            assert len(seventh['o']) == 7
            checked += 1
    for name in ('D2', 'D3'):
        parent = B | {2, 5}
        physical = wrap(node('sixth', parent, O5), name)
        for xp, yp in ((6, 7), (124, 6)):
            q6, sixth = advance(physical, BACK[name][xp], fixture)
            q7, seventh = advance(sixth, BACK[name][yp], fixture)
            assert cells(seventh['x']) == image(parent | {xp, yp}, BACK[name])
            assert cells(seventh['o']) == cells(sixth['o']) | {q7}
            checked += 1
    assert set(fixture.calls) == {'normal_start', 'normal_blocked',
                                  'outer_start', 'existing_bridge_start'}

    # Exercise all four already-complete exceptional dispatches through
    # their real source reader, including the internal reflected root.
    # This checks interface composition, not the full published source gates.
    exceptional_family = Family()
    exceptional_handoffs = 0
    for x in EXCEPTIONS:
        q, state = start(x)
        for _ in range(5):
            if state['mode'] in ('handoff', 'OWIN', 'DRAW'):
                break
            xp = min(BOARD-cells(state['x'])-cells(state['o']))
            q, state = advance(state, xp, exceptional_family)
        assert state['mode'] in ('handoff', 'OWIN', 'DRAW')
        exceptional_handoffs += 1

    # The missing policy is never silently replaced by a legal-move oracle.
    absent = False
    try:
        Family().outer_start(OUTER_B | {2, 5, 6})
    except MissingOuterSource:
        absent = True
    assert absent
    return {'conditional_reduction': True, 'new_outer_policy_supplied': False,
            'initial_quiet_fifth_roots': sum(routes.values()), 'routes': dict(routes),
            'canonical_fifth_roots': len(canonical_roots), 'forced_sixth_sets': len(forced),
            'forced_routes': dict(retimings), 'existing_bridge_collisions': len(collisions),
            'unproved_callback_adapter_fixtures': checked,
            'fixture_calls': dict(fixture.calls),
            'existing_exception_actual_handoffs': exceptional_handoffs,
            'missing_outer_raw_positions': comb(115, 3),
            'missing_outer_winning_exclusions': len(winning),
            'missing_outer_required_positions': comb(115, 3)-len(winning),
            'maximum_round_if_source_supplied': MAX_ROUND,
            'full_source_archives_replayed': False, 'empty_board_solution_claimed': False}


if __name__ == '__main__':
    print(json.dumps(verify_geometry(), indent=2))
