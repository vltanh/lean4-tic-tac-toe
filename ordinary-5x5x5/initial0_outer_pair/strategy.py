"""Actual ordinary replies for all 228 stated fifth roots and the full H7 source."""
if not __debug__:
    raise RuntimeError('Assertions are required.')
from functools import lru_cache
from pathlib import Path
import sys

HERE = Path(__file__).resolve().parent
CASE = HERE.parent
sys.path.insert(0, str(CASE))
from three_round import verify as v
from normal_six import strategy as normal


from initial0_outer_pair import domains as d, data
XY = d.XY
MAPS = d.MAPS


def image(points, mapping):
    return frozenset(mapping[p] for p in points)


def cells(value):
    return frozenset(v.cells(list(value)))


def actual_state(node):
    mapping = MAPS[node['motion']]
    return image(cells(node['x']), mapping), image(cells(node['o']), mapping)


@lru_cache(maxsize=4096)
def mapped_certificate(axis, masks, motion):
    mapping = MAPS[motion]
    choices = [other for other in range(3)
               if all(len({v.ORIENTED[other][mapping[p]] % 5 for p in d.BOARD
                           if v.ORIENTED[axis][p] % 5 == layer}) == 1
                      for layer in range(5))]
    other, = choices
    result = [0]*5
    for p in d.BOARD:
        old = v.ORIENTED[axis][p]
        if masks[old % 5] >> (old//5) & 1:
            new = v.ORIENTED[other][mapping[p]]
            result[new % 5] |= 1 << (new//5)
    return other, tuple(result)



class SourceFamily:
    """Exact colex lookup; zero tokens have completely bound H8 books."""
    def __init__(self):
        self.table,self.tokens,self.books,self.manifest = data.load()
        self.ranks = {p:i for i,p in enumerate(d.VARIABLES)}

    def start(self,x7):
        x = cells(x7)
        assert len(x) == 7 and d.BASE <= x and x <= d.BOARD-d.BEFORE
        assert not d.won(x)
        i,j = sorted(self.ranks[p] for p in x-d.BASE)
        index = j*(j-1)//2+i
        assert d.BASE|set(d.PAIRS[index]) == x
        token = self.tokens[index]
        if token:
            final,axis,masks = self.table['supports'][token-1]
            o = cells(final); q, = o-d.BEFORE
            assert o == d.BEFORE|{q} and q in d.BOARD-x-d.BEFORE
            cert = [axis,list(masks)]
            v.check_cert(set(x),set(o),cert)
            return q,{'x':x,'o':o,'certificate':cert}
        assert index in d.DEFERRED
        book = self.books[index]
        o = cells(book['o']); q, = o-d.BEFORE
        assert book['x'] == sorted(x) and o == d.BEFORE|{q}
        assert q in d.BOARD-x-d.BEFORE
        return q,{'x':x,'o':o,'reserve_index':index}

    def advance(self,node,xp):
        index = node['reserve_index']; assert index in d.DEFERRED
        x,o = cells(node['x']),cells(node['o'])
        assert type(xp) is int and xp in d.BOARD-x-o
        book = self.books[index]
        assert book['x'] == sorted(x) and book['o'] == sorted(o)
        q,cert = book['book'][str(xp)]
        assert type(q) is int and q in d.BOARD-x-o-{xp}
        v.check_cert(set(x)|{xp},set(o)|{q},cert)
        return q,{'x':x|{xp},'o':o|{q},'certificate':[cert[0],list(cert[1])]}


class Family:
    def __init__(self):
        self.outer = SourceFamily()
        self.normal = normal.Family()


def source_start(x7,family):
    """Canonical O7 reply and source state, finishing by O8."""
    return family.outer.start(x7)


def source_advance(node,x8,family):
    """One actual X8 move in a selected complete source book."""
    return family.outer.advance(node,x8)


def terminal(x, o, cert, motion):
    x, o = cells(x), cells(o)
    assert len(x) == len(o) <= 10 and not x & o and not d.won(x)
    v.check_cert(set(x), set(o), cert)
    mapping = MAPS[motion]
    if cert == 'OWIN':
        actual_cert = cert
    else:
        axis, masks = mapped_certificate(cert[0], tuple(cert[1]), motion)
        actual_cert = [axis, list(masks)]
    v.check_cert(set(image(x,mapping)), set(image(o,mapping)), actual_cert)
    return {'mode':'OWIN' if cert == 'OWIN' else 'handoff',
            'x':sorted(x), 'o':sorted(o), 'motion':motion,
            'certificate':cert, 'actual_certificate':actual_cert}


def adopt_outer(child, motion):
    if 'certificate' in child:
        return terminal(child['x'], child['o'], child['certificate'], motion)
    assert 'reserve_index' in child
    return {'mode':'outer', 'x':sorted(child['x']), 'o':sorted(child['o']),
            'motion':motion, 'delegate':child}


def adopt_normal(child, motion):
    if child['mode'] == 'handoff':
        return terminal(child['x'], child['o'], child['certificate'], motion)
    if child['mode'] == 'OWIN':
        return terminal(child['x'], child['o'], 'OWIN', motion)
    # A DRAW cannot occur before this source's published O10 handoff bound.
    assert child['mode'] == 'delegated'
    return {'mode':'normal', 'x':child['x'], 'o':child['o'],
            'motion':motion, 'delegate':child}


def fifth(physical_x5):
    physical = cells(physical_x5)
    assert len(physical) == 5 and not physical & d.K
    choices = []
    for motion, mapping in enumerate(MAPS):
        canonical = image(physical, mapping)
        if d.canonical_fifth(canonical):
            choices.append((motion, canonical))
    assert len(choices) == 1
    motion, x = choices[0]
    assert not d.holes(x,d.K) and not d.won(x)
    node = {'mode':'sixth', 'x':sorted(x), 'o':sorted(d.K|{0}), 'motion':motion}
    assert actual_state(node) == (physical, d.K|{0})
    return 0, node


def advance(node, physical_x, family):
    motion = node['motion']; mapping = MAPS[motion]
    x, o = cells(node['x']), cells(node['o'])
    assert len(x) == len(o) and not x & o and not d.won(x) and not d.won(o)
    assert type(physical_x) is int and physical_x in d.BOARD
    p = mapping[physical_x]
    assert p in d.BOARD-x-o
    xx = x|{p}; assert not d.won(xx)
    mode = node['mode']
    if mode == 'sixth':
        assert len(x) == 5 and d.INITIAL <= x and o == d.K|{0}
        hs = d.holes(xx,o); assert len(hs) <= 1
        if hs:
            q, = hs; route = 'blocked_seventh'
        elif p == 124:
            q, route = 24, 'outer_seventh'
        else:
            q, route = 124, 'normal_seventh'
        child = {'mode':route, 'x':sorted(xx), 'o':sorted(o|{q}),
                 'motion':motion, 'hole':q}
    elif mode == 'outer_seventh':
        assert o == d.BEFORE and d.BASE <= xx
        q, inner = family.outer.start(xx)
        child = adopt_outer(inner,motion)
    elif mode == 'normal_seventh':
        assert o == d.C
        q, inner = normal.start(xx,family.normal)
        child = adopt_normal(inner,motion)
    elif mode == 'blocked_seventh':
        h = node['hole']
        assert o == d.K|{0,h} and d.holes(x,d.K|{0}) == {h}
        if p == 124:
            assert d.BASE <= xx and d.holes(xx,d.BEFORE) == {h}
            virtual_q, inner = family.outer.start(xx)
            assert virtual_q == h
            q = 24
            child = adopt_outer(inner,motion)
        else:
            assert not xx & d.C and d.holes(xx,d.C) == {h}
            virtual_q, inner = normal.start(xx,family.normal)
            assert virtual_q == h
            q = 124
            child = adopt_normal(inner,motion)
        assert cells(child['x']) == xx and cells(child['o']) == o|{q}
    elif mode == 'outer':
        inner = node['delegate']
        assert cells(inner['x']) == x and cells(inner['o']) == o
        q, leaf = family.outer.advance(inner,p)
        child = adopt_outer(leaf,motion)
    else:
        assert mode == 'normal'
        inner = node['delegate']
        assert cells(inner['x']) == x and cells(inner['o']) == o
        q, leaf = normal.advance(inner,p,family.normal)
        child = adopt_normal(leaf,motion)
    assert type(q) is int and q in d.BOARD-xx-o
    assert cells(child['x']) == xx and cells(child['o']) == o|{q}
    assert len(child['o']) <= 10
    return mapping[q], child


def start(x5,family=None):
    """Play actual O5 for any stated physical fifth root."""
    return fifth(x5)
