"""Actual ordinary responses from the stated nonstar post-O7 roots."""
from functools import lru_cache
from pathlib import Path
import sys

if not __debug__:
    raise RuntimeError('Run with assertions enabled.')

HERE = Path(__file__).resolve().parent
CASE = HERE.parent
sys.path.insert(0, str(CASE))
from nonstar_companions import domains as d
from nonstar_companions.tables import CompanionFamily
from three_round import verify as v
from delayed_counter import response as dual


def terminal(x, o, certificate):
    x, o = d.cells(x), d.cells(o)
    assert len(x) == len(o) and not x & o and not d.won(x)
    v.check_cert(set(x), set(o), certificate)
    return {'mode': 'OWIN' if d.won(o) else 'handoff', 'x': sorted(x),
            'o': sorted(o), 'certificate': certificate}


class Family:
    def __init__(self, path=HERE/'proof.json.gz'):
        self.companions = CompanionFamily(path)
        self._normal = None

    @property
    def normal(self):
        if self._normal is None:
            from normal_universal.strategy import NormalFamily
            self._normal = NormalFamily()
        return self._normal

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
    """Adopt actual X7/O7=C+{h}; this function makes no additional move."""
    x, o, _ = d.position(x7, h)
    common = {'hole': h, 'root_x': sorted(x), 'x': sorted(x), 'o': sorted(o)}
    if d.S in x:
        return {**common, 'mode': 'only31'}
    if d.R in x:
        return {**common, 'mode': 'only93'}
    normal = family.primary(x | {d.R}, h)
    q, companion = family.companions.find(x | {d.S}, h)
    assert q == h
    node = {**common, 'mode': 'dual', 'r': d.R, 's': d.S, 'blocks': 0,
            'r_certificate': normal, 's_certificate': companion}
    dual.validate_dual(node)
    return node


def block(x7, family):
    """At the stated pre-O7 four root, return forced O7=h and its controller."""
    x = d.cells(x7, 7)
    hs = d.holes(x, d.C)
    assert len(hs) == 1
    h, = hs
    return h, start(x, h, family)


def advance(node, xp, family):
    """Return O's actual response and checked continuation; bound O10."""
    x, o = d.cells(node['x']), d.cells(node['o'])
    assert len(x) == len(o) and not x & o and not d.won(x) and not d.won(o)
    root, initial_o, _ = d.position(node['root_x'], node['hole'])
    assert root <= x and initial_o <= o
    assert type(xp) is int and xp in d.BOARD-x-o
    xx = x | {xp}
    assert not d.won(xx)
    mode, h = node['mode'], node['hole']
    assert mode not in ('handoff', 'OWIN', 'DRAW')
    if mode in ('only31', 'only93'):
        assert x == root and o == initial_o and len(x) == 7
        owned, free = (d.S, d.R) if mode == 'only31' else (d.R, d.S)
        assert owned in x and free not in x | o
        if xp == free:
            q, certificate = family.companions.collision(xx, o)
        elif mode == 'only31':
            source_q, certificate = family.companions.find(xx, h)
            assert source_q == h and o | {d.R} == d.C | {d.R, h}
            q = d.R
        else:
            certificate = family.primary(xx, h)
            assert o | {d.S} == d.Q | {h}
            q = d.S
        assert q in d.BOARD-xx-o
        return q, terminal(xx, o | {q}, certificate)
    if mode == 'counter':
        q, child = dual.settle_counter(node, xp)
        assert len(child['o']) <= 10 and child['mode'] in ('handoff', 'OWIN', 'DRAW')
        return q, child
    assert mode == 'dual' and node['blocks'] in (0, 1)
    assert len(x) == 7+node['blocks']
    q, child = dual.advance(node, xp)
    child['hole'], child['root_x'] = h, sorted(root)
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
