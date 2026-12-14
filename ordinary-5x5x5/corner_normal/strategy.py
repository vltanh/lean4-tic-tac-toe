"""Actual normal-O6 continuation for X7 containing {19,24,100,120}.

The two X-winning sets are excluded. Earlier setup interceptions are a
separate prefix obligation; this module makes no assertion about them.
"""
if not __debug__:
    raise RuntimeError('Assertions are required.')

from functools import lru_cache
import gzip
import json
from math import comb
from pathlib import Path
import struct
import sys

HERE = Path(__file__).resolve().parent
CASE, ROOT = HERE.parent, HERE.parents[1]
sys.path.insert(0, str(CASE))
from three_round import verify as v
from delayed_counter import response as dual
from corner_normal import domains as d, tables


def cells(value):
    assert isinstance(value, (list, tuple, set, frozenset))
    return frozenset(v.cells(list(value)))


def image_certificate(certificate, mapping):
    axis, masks = certificate
    images = [{mapping[p] for p in d.BOARD if v.ORIENTED[axis][p] % 5 == layer}
              for layer in range(5)]
    axes = [a for a in range(3) if all(len({v.ORIENTED[a][p] % 5 for p in group}) == 1
                                      for group in images)]
    assert len(axes) == 1
    out_axis, = axes
    out = [0]*5
    for p in d.BOARD:
        z = v.ORIENTED[axis][p]
        if masks[z % 5] >> (z//5) & 1:
            q = v.ORIENTED[out_axis][mapping[p]]
            out[q % 5] |= 1 << (q//5)
    return [out_axis, out]


class Table:
    def __init__(self, path, base, before, degree):
        self.path, self.base, self.before, self.degree = Path(path), frozenset(base), frozenset(before), degree
        self.data = json.loads(gzip.decompress(self.path.with_suffix('.json.gz').read_bytes()).decode(), object_pairs_hook=v.unique_object)
        assert self.data['base_x'] == sorted(self.base)
        assert self.data['base_o'] == sorted(self.before) and self.data['degree'] == degree
        self.variables = tuple(sorted(d.BOARD-self.base-self.before))
        assert self.data['variables'] == list(self.variables)
        self.rank = {p: i for i, p in enumerate(self.variables)}
        total = comb(len(self.variables), degree)
        assert self.data['total'] == total
        raw = gzip.decompress(self.path.with_suffix('.coverage.gz').read_bytes())
        assert len(raw) == 4*total
        self.coverage = struct.unpack('<'+str(total)+'I', raw)

    def find(self, x):
        x = cells(x)
        assert self.base <= x and not x & self.before and len(x-self.base) == self.degree
        assert not v.won(x)
        index = sum(comb(self.rank[p], k) for k, p in enumerate(sorted(x-self.base), 1))
        token = self.coverage[index]
        assert 1 <= token <= len(self.data['supports'])
        final, axis, masks = self.data['supports'][token-1]
        final = cells(final)
        assert self.before < final and len(final) == len(self.before)+1 and not final & x
        q, = final-self.before
        cert = [axis, list(masks)]
        v.check_cert(set(x), set(final), cert)
        return q, cert


def terminal(x, o, cert):
    x, o = cells(x), cells(o)
    assert len(x) == len(o) and not x & o and not v.won(x)
    if v.won(o):
        return {'mode': 'OWIN', 'x': sorted(x), 'o': sorted(o)}
    v.check_cert(set(x), set(o), cert)
    return {'mode': 'handoff', 'x': sorted(x), 'o': sorted(o), 'certificate': cert}


class Family:
    def __init__(self):
        tables.checked_files()
        self.primary = Table(HERE/'primary',
                             d.H | {93}, d.Q, 3)
        self.companion = Table(HERE/'companion',
                               d.image(d.H, d.F3) | {93}, d.Q, 3)
        self.inner = Table(HERE/'inner', d.H | {31, 93}, d.C, 1)

    @lru_cache(maxsize=4096)
    def source(self, x, owned, required=None):
        x = frozenset(x)
        assert owned in (31, 93) and owned in x
        before = d.C | ({31} if owned == 93 else {93})
        assert len(x) == 8 and not x & before and not d.won(x)
        if owned == 93:
            q, certificate = self.primary.find(x)
        else:
            q, certificate = self.companion.find(d.image(x, d.F3))
            q, certificate = d.F3[q], image_certificate(certificate, d.F3)
        if required is not None:
            assert q == required and d.holes(x, before) == {required}
        assert q in d.BOARD-x-before
        v.check_cert(set(x), set(before | {q}), certificate)
        return q, certificate

    @lru_cache(maxsize=6)
    def collision(self, x, hole):
        """Answer the common six X31/X93 collision sets by retiming H7."""
        x = frozenset(x)
        base = d.H | {31, 93}
        extra = x-base
        assert len(x) == 8 and base <= x and len(extra) == 2
        assert d.holes(x, d.C) == {hole}
        actual_o = d.C | {hole}
        for keep in sorted(extra):
            virtual = base | {keep}
            added, = x-virtual
            q7, certificate = self.inner.find(virtual)
            if q7 in x:
                continue
            q8, final_certificate = dual.defensive_response(x, d.C | {q7}, added, certificate)
            if q7 == hole:
                reply = q8
            else:
                assert q8 == hole
                reply = q7
            assert reply in d.BOARD-x-actual_o
            assert d.C | {q7, q8} == actual_o | {reply}
            v.check_cert(set(x), set(actual_o | {reply}), final_certificate)
            return reply, final_certificate
        raise AssertionError('No legal H7 retiming for this collision.')


def blocked_start(x7, hole, family):
    x, o = d.normal_position(x7), d.C | {hole}
    assert d.holes(x, d.C) == {hole} and not {31, 93} <= x
    common = {'hole': hole, 'root_x': sorted(x), 'x': sorted(x), 'o': sorted(o)}
    if 31 in x:
        return {**common, 'mode': 'only31'}
    if 93 in x:
        return {**common, 'mode': 'only93'}
    _, primary = family.source(x | {93}, 93, hole)
    _, companion = family.source(x | {31}, 31, hole)
    node = {**common, 'mode': 'dual', 'r': 93, 's': 31, 'blocks': 0,
            'r_certificate': primary, 's_certificate': companion}
    dual.validate_dual(node)
    return node


def start(x7, family):
    """After actual X7 and O6=C, return actual O7 and its continuation."""
    x = d.normal_position(cells(x7))
    if {31, 93} <= x:
        q, certificate = family.inner.find(x)
        return q, terminal(x, d.C | {q}, certificate)
    hs = d.holes(x, d.C)
    assert len(hs) <= 1
    if hs:
        h, = hs
        return h, blocked_start(x, h, family)
    q = 93 if 31 in x else 31
    mode = 'source31' if q == 93 else 'source93' if 93 in x else 'normal_counter'
    return q, {'mode': mode, 'x': sorted(x), 'o': sorted(d.C | {q})}


def advance(node, xp, family):
    x, o = cells(node['x']), cells(node['o'])
    assert len(x) == len(o) and not x & o and not d.won(x) and not d.won(o)
    assert type(xp) is int and xp in d.BOARD-x-o
    xx, mode = x | {xp}, node['mode']
    assert not d.won(xx)
    if mode == 'normal_counter':
        assert len(x) == 7 and o == d.Q and not x & {31, 93}
        assert not d.holes(x, o)
        if xp != 93:
            assert 93 in d.BOARD-xx-o and d.won(o | {93})
            return 93, terminal(xx, o | {93}, None)
        q, certificate = family.source(xx, 93)
        return q, terminal(xx, o | {q}, certificate)
    if mode in ('source31', 'source93'):
        assert len(x) == 7
        q, certificate = family.source(xx, 31 if mode == 'source31' else 93)
        return q, terminal(xx, o | {q}, certificate)
    if mode in ('only31', 'only93'):
        h = node['hole']
        owned, free = (31, 93) if mode == 'only31' else (93, 31)
        assert x == frozenset(node['root_x']) and o == d.C | {h} and owned in x
        if xp == free:
            q, certificate = family.collision(xx, h)
        else:
            _, certificate = family.source(xx, owned, h)
            q = free
        return q, terminal(xx, o | {q}, certificate)
    if mode == 'counter':
        q, child = dual.settle_counter(node, xp)
        assert len(child['o']) <= 10
        return q, child
    assert mode == 'dual' and node['blocks'] in (0, 1)
    assert len(x) == 7+node['blocks']
    q, child = dual.advance(node, xp)
    child['hole'], child['root_x'] = node['hole'], node['root_x']
    if child['mode'] == 'dual':
        assert node['blocks'] == 0 and len(xx) == 8
        child['blocks'] = 1
        assert d.max_live(xx, frozenset(child['o'])) <= 2
    elif child['mode'] == 'counter':
        assert not d.holes(xx, frozenset(child['o'])) and len(xx) <= 9
    else:
        assert child['mode'] in ('handoff', 'OWIN', 'DRAW')
    assert len(child['o']) <= 9
    return q, child
