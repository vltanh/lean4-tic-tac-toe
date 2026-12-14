"""Complete ordinary continuation from the stated actual post-O7 roots.

All virtual responses are pure Maker--Breaker responses. Only a winning line
in an actual returned O set can end the ordinary game as an O win.
"""
from functools import lru_cache
from pathlib import Path
import sys

if not __debug__:
    raise RuntimeError('Run the independently checked strategy with assertions enabled.')

HERE = Path(__file__).resolve().parent
CASE = HERE.parent
sys.path.insert(0, str(CASE))
from clean_forced_companions import domains as d
from clean_forced_companions.tables import CompanionFamily, Exceptions
from three_round import verify as v
from delayed_counter import response as dual
from normal_seventh import strategy as seventh


def terminal(x, o, certificate):
    x, o = frozenset(x), frozenset(o)
    assert len(x) == len(o) and not x & o and not d.won(x)
    v.check_cert(set(x), set(o), certificate)
    return {'mode': 'OWIN' if d.won(o) else 'handoff',
            'x': sorted(x), 'o': sorted(o), 'certificate': certificate}


class InnerCollisions:
    """Lift one of 24 both-inner sources to all 2,664 endpoint collisions."""
    def __init__(self, family):
        self.family = family

    def find(self, x8, o7):
        x, o = d.cells(x8, 8), d.cells(o7, 7)
        h, = o - d.C
        assert o == d.C | {h} and h in d.roots()
        base = d.roots()[h]['x5'] | {d.R, d.S}
        assert base <= x and not x & o
        added, = x - base
        certificate = self.family.both_certificate(h)
        q, updated = dual.defensive_response(x, o, added, certificate)
        assert type(q) is int and q in d.BOARD - x - o and isinstance(updated, list)
        v.check_cert(set(x), set(o) | {q}, updated)
        return q, updated


class Family:
    def __init__(self, directory=HERE):
        self.companions = CompanionFamily(directory)
        self.exceptions = Exceptions(directory)
        self.collisions = InnerCollisions(self)
        self._normal = None
        self._inner = None

    @property
    def normal(self):
        if self._normal is None:
            from normal_universal.strategy import NormalFamily
            self._normal = NormalFamily()
        return self._normal

    @lru_cache(maxsize=24)
    def both_certificate(self, h):
        assert type(h) is int and h in d.roots()
        if self._inner is None:
            from both_inner.strategy import Family as InnerFamily
            self._inner = InnerFamily()
        x7 = d.roots()[h]['x5'] | {d.R, d.S}
        assert len(x7) == 7 and d.INNER <= x7 and d.holes(x7, d.C) == {h}
        q, certificate = self._inner.find(x7)
        assert q == h
        v.check_cert(set(x7), set(d.C) | {h}, certificate)
        return certificate

    @lru_cache(maxsize=4096)
    def primary(self, x8, h):
        x = d.cells(x8, 8)
        assert d.U <= x and not x & d.Q and not d.won(x)
        assert d.holes(x, d.Q) == {h}
        q, certificate = self.normal.find(x, required=h)
        assert q == h
        v.check_cert(set(x), set(d.Q) | {h}, certificate)
        return certificate


def start(x7, h, family):
    """Adopt an actual post-O7 root; this function plays no additional move."""
    x, o = d.position(x7, h)
    common = {'hole': h, 'x': sorted(x), 'o': sorted(o)}
    if {d.R, d.S} <= x:
        return terminal(x, o, family.both_certificate(h))
    if d.R in x:
        q, source = seventh.start(x)
        assert q == h and source['mode'] == 'commuted'
        assert source['x'] == sorted(x) and source['o'] == sorted(o)
        return {**common, 'mode': 'only93', 'source': source}
    if d.S in x:
        return {**common, 'mode': 'only31'}
    normal = family.primary(x | {d.R}, h)
    if (tuple(sorted(x | {d.S})), h) in d.bad_virtuals():
        return {**common, 'mode': 'one_shadow', 'certificate': normal}
    q, companion = family.companions.find(x | {d.S}, h)
    assert q == h
    node = {**common, 'mode': 'dual', 'r': d.R, 's': d.S, 'blocks': 0,
            'r_certificate': normal, 's_certificate': companion}
    dual.validate_dual(node)
    return node


def advance(node, xp, family):
    """Play one actual legal X move and return O's reply and next state.

The short controller stops at a permanent handoff, an actual O win, or
(generically) a full-board draw. Every root reaches a handoff or O win by O10.
"""
    x, o = d.cells(node['x']), d.cells(node['o'])
    assert len(x) == len(o) and not x & o and not d.won(x) and not d.won(o)
    assert type(xp) is int and xp in d.BOARD - x - o
    xx = x | {xp}
    assert not d.won(xx)
    mode = node['mode']
    assert mode not in ('handoff', 'OWIN', 'DRAW')
    h = node['hole']
    assert h in d.roots() and d.roots()[h]['x5'] <= x and d.C | {h} <= o
    if mode == 'only93':
        assert len(x) == 7 and o == d.C | {h}
        q, certificate = seventh.advance(node['source'], xp, family.normal, family.collisions)
        assert q in d.BOARD - xx - o
        return q, terminal(xx, o | {q}, certificate)
    if mode == 'only31':
        assert len(x) == 7 and o == d.C | {h} and d.S in x and d.R not in x
        if xp == d.R:
            q, certificate = family.collisions.find(xx, o)
        elif (tuple(sorted(xx)), h) in d.bad_virtuals():
            q, certificate = family.exceptions.find(xx, h)
        else:
            source_q, certificate = family.companions.find(xx, h)
            assert source_q == h and o | {d.R} == d.COMPANION_O | {h}
            q = d.R
        assert q in d.BOARD - xx - o
        return q, terminal(xx, o | {q}, certificate)
    if mode == 'one_shadow':
        assert len(x) == 7 and o == d.C | {h} and not x & {d.R, d.S}
        assert (tuple(sorted(x | {d.S})), h) in d.bad_virtuals()
        if xp == d.S:
            q, certificate = family.exceptions.find(xx, h)
            return q, terminal(xx, o | {q}, certificate)
        if xp == d.R:
            return d.S, terminal(xx, o | {d.S}, node['certificate'])
        q, certificate = dual.defensive_response(xx | {d.R}, o | {d.S}, xp, node['certificate'])
        assert type(q) is int and isinstance(certificate, list)
        oo = o | {d.S}
        assert not d.holes(xx, oo) and d.R in d.holes(oo, xx)
        return d.S, {'mode': 'counter', 'hole': h, 'x': sorted(xx), 'o': sorted(oo),
                     'forced_x': d.R, 'pending_reply': q, 'certificate': certificate}
    if mode == 'counter':
        q, child = dual.settle_counter(node, xp)
        assert len(child['o']) <= 10 and child['mode'] in ('handoff', 'OWIN', 'DRAW')
        return q, child
    assert mode == 'dual' and node['blocks'] in (0, 1)
    assert len(x) == 7 + node['blocks']
    q, child = dual.advance(node, xp)
    child['hole'] = h
    if child['mode'] == 'dual':
        assert node['blocks'] == 0 and len(xx) == 8
        child['blocks'] = 1
        assert d.live_bound(xx, frozenset(child['o'])) <= 2
    elif child['mode'] == 'counter':
        assert not d.holes(xx, frozenset(child['o'])) and len(xx) <= 9
    else:
        assert child['mode'] in ('handoff', 'OWIN', 'DRAW')
    assert len(child['o']) <= 9
    return q, child
