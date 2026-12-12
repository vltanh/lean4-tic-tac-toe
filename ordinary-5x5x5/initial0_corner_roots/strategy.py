"""Constructive ordinary defense of three exact initially-owned-zero roots."""
if not __debug__:
    raise RuntimeError('This proof requires Python assertions.')
from functools import lru_cache
from math import comb
from pathlib import Path
import sys

CASE = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(CASE))
from three_round import verify as v
from initial0_corner_roots import data, domains as d


@lru_cache(maxsize=4096)
def _image_certificate(axis, masks, motion):
    mapping = d.MAPS[motion]
    possible = [other for other in range(3)
                if all(len({v.ORIENTED[other][mapping[p]] % 5 for p in d.BOARD
                            if v.ORIENTED[axis][p] % 5 == layer}) == 1
                       for layer in range(5))]
    assert len(possible) == 1
    other = possible[0]; out = [0]*5
    for p in d.BOARD:
        old = v.ORIENTED[axis][p]
        if masks[old % 5] >> (old//5) & 1:
            new = v.ORIENTED[other][mapping[p]]
            out[new % 5] |= 1 << (new//5)
    return other, tuple(out)


def image_certificate(cert, motion):
    if cert == 'OWIN':
        return cert
    axis, masks = _image_certificate(cert[0], tuple(cert[1]), motion)
    return [axis, list(masks)]


def actual_state(node):
    mapping = d.MAPS[node['motion']]
    return d.image(node['x'], mapping), d.image(node['o'], mapping)


class Family:
    def __init__(self):
        self.proof, self.manifest = data.load()
        self.frames = self.proof['families']
        self.ranks = {}
        for label, frame in self.frames.items():
            assert set(frame) == {'table', 'coverage', 'late', 'early124'}
            table = frame['table']
            assert table['base_x'] == sorted(d.BASES[label])
            assert table['base_o'] == sorted(d.BEFORE) and table['degree'] == 2
            assert table['variables'] == d.variables(label) and table['total'] == 6441
            tokens = frame['coverage']
            assert isinstance(tokens, list) and len(tokens) == 6441
            assert all(type(t) is int and 0 <= t <= len(table['supports']) for t in tokens)
            assert table['covered'] == sum(bool(t) for t in tokens)
            late = v.indexed_book(frame['late'])
            assert set(late) == {i for i,t in enumerate(tokens) if not t}
            for index, entry in late.items():
                assert set(entry) == {'reply', 'book'}
                x7 = d.BASES[label] | set(d.pairs(label)[index])
                q = entry['reply']; book = entry['book']
                assert type(q) is int and q in d.BOARD-x7-d.BEFORE
                assert v.cells(book['x']) == x7 and v.cells(book['o']) == d.BEFORE|{q}
                assert book.get('unknown', []) == []
                assert set(v.indexed_book(book['book'])) == d.BOARD-x7-d.BEFORE-{q}
            early = frame['early124']
            assert v.cells(early['x']) == d.BASES[label]|{124}
            assert v.cells(early['o']) == d.K|{60,d.EARLY_REPLY[label]}
            assert early.get('unknown', []) == []
            assert set(v.indexed_book(early['book'])) == d.BOARD-set(early['x'])-set(early['o'])
            self.ranks[label] = {p:i for i,p in enumerate(table['variables'])}

    def source_answer(self, label, x7):
        frame = self.frames[label]; table = frame['table']
        assert len(x7) == 7 and d.BASES[label] <= x7 and not x7 & d.BEFORE
        extra = sorted(x7-d.BASES[label]); assert len(extra) == 2
        rank = self.ranks[label]
        assert all(p in rank for p in extra)
        index = rank[extra[0]] + comb(rank[extra[1]], 2)
        token = frame['coverage'][index]
        if token:
            final, axis, masks = table['supports'][token-1]
            final = v.cells(final); q, = final-d.BEFORE
            assert final == d.BEFORE|{q} and q not in x7
            return q, [axis, masks]
        entry = frame['late'][str(index)]
        return entry['reply'], entry['book']


def fifth(x5):
    x = frozenset(v.cells(list(x5)))
    assert x in d.ROOTS and not x & d.K and not v.won(set(x))
    label, motion = d.root_choice(x)
    return 60, {'mode':'sixth', 'label':label, 'motion':motion,
                'x':sorted(d.BASES[label]), 'o':sorted(d.K|{60})}


def terminal_or_book(x, o, cert, label, motion):
    assert len(x) == len(o) <= d.MAX_ROUND and not x & o and not v.won(set(x))
    common = {'label':label, 'motion':motion, 'x':sorted(x), 'o':sorted(o)}
    if isinstance(cert, dict):
        assert v.cells(cert['x']) == x and v.cells(cert['o']) == o
        assert cert.get('unknown', []) == [] and len(o) < d.MAX_ROUND
        return dict(common, mode='book', book=cert)
    v.check_cert(set(x), set(o), cert)
    actual_cert = image_certificate(cert, motion)
    mapping = d.MAPS[motion]
    v.check_cert(set(d.image(x,mapping)), set(d.image(o,mapping)), actual_cert)
    return dict(common, mode='OWIN' if cert == 'OWIN' else 'handoff',
                certificate=cert, actual_certificate=actual_cert)


def advance(node, physical_x, family):
    assert type(physical_x) is int and physical_x in d.BOARD
    label, motion = node['label'], node['motion']; mapping = d.MAPS[motion]
    p = mapping[physical_x]
    x, o = frozenset(v.cells(node['x'])), frozenset(v.cells(node['o']))
    assert len(x) == len(o) and not x & o and p in d.BOARD-x-o
    assert not v.won(set(x)) and not v.won(set(o))
    xx = x|{p}; assert not v.won(set(xx))
    if node['mode'] == 'sixth':
        assert x == d.BASES[label] and o == d.K|{60}
        q = d.EARLY_REPLY[label] if p == 124 else 124
        child = {'mode':'book' if p == 124 else 'source', 'label':label,
                 'motion':motion, 'x':sorted(xx), 'o':sorted(o|{q})}
        if p == 124:
            child['book'] = family.frames[label]['early124']
            assert v.cells(child['book']['x']) == xx and v.cells(child['book']['o']) == o|{q}
    elif node['mode'] == 'source':
        assert o == d.BEFORE
        q, cert = family.source_answer(label, xx)
        child = terminal_or_book(xx, o|{q}, cert, label, motion)
    else:
        assert node['mode'] == 'book'
        book = node['book']
        assert v.cells(book['x']) == x and v.cells(book['o']) == o
        q, cert = book['book'][str(p)]
        child = terminal_or_book(xx, o|{q}, cert, label, motion)
    assert type(q) is int and q in d.BOARD-xx-o
    assert set(child['x']) == xx and set(child['o']) == o|{q}
    return mapping[q], child
