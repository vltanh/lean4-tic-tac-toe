"""Compose the completed normal-O6 continuation families in actual move order."""
from pathlib import Path
import sys

if not __debug__:
    raise RuntimeError('Run with assertions enabled.')

CASE = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(CASE))
from normal_six import domains as d
from three_round import verify as v

TERMINAL = frozenset(('handoff', 'OWIN', 'DRAW'))


def terminal(x, o, certificate):
    x, o = frozenset(x), frozenset(o)
    assert len(x) == len(o) and not x & o and not d.won(x)
    v.check_cert(set(x), set(o), certificate)
    return {'mode': 'OWIN' if d.won(o) else 'handoff',
            'x': sorted(x), 'o': sorted(o), 'certificate': certificate}


def wrap(route, child):
    if child['mode'] in TERMINAL:
        return child
    return {'mode': 'delegated', 'route': route, 'x': child['x'],
            'o': child['o'], 'state': child}


class Family:
    def __init__(self):
        self.cache = {}

    @property
    def normal(self):
        if 'normal' not in self.cache:
            from normal_universal.strategy import NormalFamily
            self.cache['normal'] = NormalFamily()
        return self.cache['normal']

    @property
    def normal_collisions(self):
        if 'normal_collisions' not in self.cache:
            from normal_seventh.strategy import CollisionFamily
            self.cache['normal_collisions'] = CollisionFamily()
        return self.cache['normal_collisions']

    @property
    def inner(self):
        if 'inner' not in self.cache:
            from inner_seventh.strategy import Family as InnerFamily
            self.cache['inner'] = InnerFamily()
        return self.cache['inner']

    @property
    def both(self):
        if 'both' not in self.cache:
            from both_inner.strategy import Family as BothFamily
            self.cache['both'] = BothFamily()
        return self.cache['both']

    @property
    def endpoint(self):
        if 'endpoint' not in self.cache:
            from endpoint93.strategy import EndpointFamily
            self.cache['endpoint'] = EndpointFamily()
        return self.cache['endpoint']

    @property
    def clean(self):
        if 'clean' not in self.cache:
            from clean_forced_companions.strategy import Family as CleanFamily
            self.cache['clean'] = CleanFamily()
            self.cache['clean']._normal = self.normal
        return self.cache['clean']

    @property
    def nonstar(self):
        if 'nonstar' not in self.cache:
            from nonstar_companions.strategy import Family as NonstarFamily
            self.cache['nonstar'] = NonstarFamily()
            self.cache['nonstar']._normal = self.normal
        return self.cache['nonstar']


def start(x7, family):
    """Return legal O7 and a controller at every stated nonwinning X7 root."""
    x = d.position(x7)
    route, h = d.classify(x)
    if route == 'both_inner':
        q, certificate = family.both.find(x)
        child = terminal(x, d.C | {q}, certificate)
    elif route == 'normal_seventh':
        from normal_seventh.strategy import start as begin
        q, child = begin(x)
    elif route == 'inner_seventh':
        from inner_seventh.strategy import start as begin
        q, child = begin(x, family.inner)
    elif route == 'normal_counter':
        q = 31
        assert h == q and not d.holes(x, d.Q) and 93 not in x
        child = {'mode': 'normal_counter', 'x': sorted(x), 'o': sorted(d.Q)}
    elif route == 'endpoint93':
        from endpoint93.strategy import start as begin
        q, child = begin(x)
        assert q == h == 93
    elif route == 'clean_forced_companions':
        from clean_forced_companions.strategy import start as begin
        q, child = h, begin(x, h, family.clean)
    else:
        assert route == 'nonstar_companions'
        from nonstar_companions.strategy import start as begin
        q, child = h, begin(x, h, family.nonstar)
    assert type(q) is int and q in d.BOARD-x-d.C
    assert child['x'] == sorted(x) and child['o'] == sorted(d.C | {q})
    return q, wrap(route, child)


def advance(node, xp, family):
    """Play one actual X move and return O's reply; all routes finish by O10."""
    assert node['mode'] == 'delegated'
    x, o = frozenset(v.cells(node['x'])), frozenset(v.cells(node['o']))
    source, route = node['state'], node['route']
    assert source['x'] == sorted(x) and source['o'] == sorted(o)
    assert len(x) == len(o) and not x & o and not d.won(x) and not d.won(o)
    assert type(xp) is int and xp in d.BOARD-x-o
    xx = x | {xp}
    assert not d.won(xx)
    if route == 'normal_counter':
        assert len(x) == 7 and source['mode'] == 'normal_counter' and o == d.Q
        assert not d.holes(x, o) and not x & d.ENDPOINTS
        if xp != 93:
            q = 93
            assert q in d.BOARD-xx-o and d.won(o | {q})
            child = {'mode': 'OWIN', 'x': sorted(xx), 'o': sorted(o | {q})}
        else:
            q, certificate = family.normal.find(xx)
            child = terminal(xx, o | {q}, certificate)
    elif route == 'normal_seventh':
        from normal_seventh.strategy import advance as respond
        q, certificate = respond(source, xp, family.normal, family.normal_collisions)
        child = terminal(xx, o | {q}, certificate)
    elif route == 'inner_seventh':
        from inner_seventh.strategy import advance as respond
        q, child = respond(source, xp, family.inner)
    elif route == 'endpoint93':
        from endpoint93.strategy import advance as respond
        q, child = respond(source, xp, family.endpoint)
    elif route == 'clean_forced_companions':
        from clean_forced_companions.strategy import advance as respond
        q, child = respond(source, xp, family.clean)
    else:
        assert route == 'nonstar_companions'
        from nonstar_companions.strategy import advance as respond
        q, child = respond(source, xp, family.nonstar)
    assert q is None or type(q) is int and q in d.BOARD-xx-o
    expected = o if q is None else o | {q}
    assert child['x'] == sorted(xx) and child['o'] == sorted(expected)
    assert len(expected) <= 10
    if child['mode'] == 'OWIN':
        assert d.won(expected)
    elif child['mode'] == 'DRAW':
        assert xx | expected == d.BOARD and not d.won(xx)
    elif child['mode'] == 'handoff':
        v.check_cert(set(xx), set(expected), child['certificate'])
    return q, wrap(route, child)
