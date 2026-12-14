"""Actual ordinary replies for the fixed fifth-move fours at 30, 60 and 90.

Run the complete public verify.py gate before relying on the family theorem.
Every returned permanent certificate is rechecked at its actual occupied sets.
"""
from array import array
import gzip
import json
from math import comb
from pathlib import Path
import sys

if not __debug__:
    raise RuntimeError('Run the independently checked strategy with assertions enabled.')

HERE = Path(__file__).resolve().parent
CASE = HERE.parent
sys.path.insert(0, str(CASE))
from three_round import verify as v

O4 = frozenset((4, 33, 62, 91))
PRIORITY = (124, 31, 24, 100)
HOLES = (30, 60, 90)
FORMAT = 'five-cube-forced-fifth-face-v1'


class Root:
    """One of the three exact fifth-move roots; no variable opening marks."""
    def __init__(self, hole):
        assert type(hole) is int and hole in HOLES
        self.hole = hole
        self.x5 = frozenset((0, 1, 30, 60, 90, 120)) - {hole}
        self.o5 = O4 | {hole}
        a, b, c, d = PRIORITY
        self.frames = {
            'main': (self.x5, self.o5 | {a, b}, 3),
            'a': (self.x5 | {a}, self.o5 | {b, c}, 2),
            'b': (self.x5 | {b}, self.o5 | {a, c}, 2),
            'ac': (self.x5 | {a, c}, self.o5 | {b, d}, 1),
            'bc': (self.x5 | {b, c}, self.o5 | {a, d}, 1),
        }

    def initial(self):
        assert not v.won(self.x5) and self.hole in v.BOARD-self.x5-O4
        return self.hole, {'mode': 'prefix', 'hole': self.hole,
                           'x': sorted(self.x5), 'o': sorted(self.o5)}


def initial(hole):
    """Return the forced O5 block and its actual equal-turn position."""
    return Root(hole).initial()


def reject_constant(value):
    raise ValueError(f'Non-finite JSON number: {value}')


def load_archive(directory=HERE):
    with gzip.open(Path(directory)/'strategy.json.gz', 'rb') as source:
        raw = source.read((16 << 20)+1)
    assert len(raw) <= 16 << 20
    data = json.loads(raw, object_pairs_hook=v.unique_object,
                      parse_constant=reject_constant)
    assert isinstance(data, dict) and set(data) == {'format', 'priority', 'roots'}
    assert data['format'] == FORMAT and data['priority'] == list(PRIORITY)
    assert isinstance(data['roots'], dict) and set(data['roots']) == {'30', '60', '90'}
    return data


def decode(index, variables, degree):
    assert type(index) is int and 0 <= index < comb(len(variables), degree)
    remaining, upper, extra = index, len(variables)-1, []
    for k in range(degree, 0, -1):
        while comb(upper, k) > remaining:
            upper -= 1
        extra.append(variables[upper])
        remaining -= comb(upper, k)
        upper -= 1
    assert remaining == 0
    return frozenset(extra)


def index_of(x, table):
    base, o = frozenset(table['base_x']), frozenset(table['base_o'])
    assert base <= x and not x & o
    extra = sorted(x-base)
    assert len(extra) == table['degree']
    rank = {p: i for i, p in enumerate(table['variables'])}
    return sum(comb(rank[p], k) for k, p in enumerate(extra, 1))


def coverage_name(hole, label):
    assert hole in HOLES and label in ('main', 'a', 'b', 'ac', 'bc')
    return f'h{hole}_{label}.coverage.gz'


def read_coverage(path, total):
    with gzip.open(path, 'rb') as source:
        raw = source.read(4*total+1)
    assert len(raw) == 4*total
    values = array('I')
    values.frombytes(raw)
    if sys.byteorder != 'little':
        values.byteswap()
    assert values.itemsize == 4 and len(values) == total
    return values


class Family:
    def __init__(self, hole, directory=HERE):
        self.root = Root(hole)
        self.directory = Path(directory)
        self.archive = load_archive(self.directory)
        self.data = self.archive['roots'][str(hole)]
        assert set(self.data) == {'root_x', 'root_o', 'frames'}
        assert self.data['root_x'] == sorted(self.root.x5)
        assert self.data['root_o'] == sorted(self.root.o5)
        assert set(self.data['frames']) == set(self.root.frames)
        self.coverage = {
            label: read_coverage(self.directory/coverage_name(hole, label),
                                 row['table']['total'])
            for label, row in self.data['frames'].items()
        }

    def direct(self, x, o, table, token):
        assert type(token) is int and 1 <= token <= len(table['supports'])
        final, axis, masks = table['supports'][token-1]
        final = frozenset(final)
        assert o < final and len(final) == len(o)+1 and not final & x
        reply, = final-o
        certificate = [axis, masks]
        v.check_cert(set(x), set(final), certificate)
        return reply, {'mode': 'OWIN' if v.won(final) else 'handoff',
                       'hole': self.root.hole, 'x': sorted(x), 'o': sorted(final),
                       'certificate': certificate}

    def eighth(self, x, o):
        assert len(x) == 8 and len(o) == 7 and not x & o and not v.won(x)
        labels = [label for label, (base, other, _) in self.root.frames.items()
                  if other == o and base <= x]
        assert len(labels) == 1
        label, = labels
        row = self.data['frames'][label]
        index = index_of(x, row['table'])
        token = self.coverage[label][index]
        if token:
            return self.direct(x, o, row['table'], token)
        late = row['late'][str(index)]
        reply = late['reply8']
        assert type(reply) is int and reply in v.BOARD-x-o
        assert late['table']['base_x'] == sorted(x)
        assert late['table']['base_o'] == sorted(o | {reply})
        assert not v.won(o | {reply})
        return reply, {'mode': 'ninth', 'hole': self.root.hole,
                       'frame': label, 'index': index,
                       'x': sorted(x), 'o': sorted(o | {reply})}

    def ninth(self, node, x, o):
        late = self.data['frames'][node['frame']]['late'][str(node['index'])]
        table = late['table']
        assert node['x'] == table['base_x'] and o == frozenset(table['base_o'])
        index = index_of(x, table)
        return self.direct(x, o, table, late['coverage'][index])


def advance(node, xp, family=None):
    """Accept one legal actual X move and return O's reply and next state.

    Supply Family(hole) for moves X8 and X9. A permanent handoff state already
    includes its independently checked certificate and ends this short prefix.
    """
    root = Root(node['hole'])
    x, o = frozenset(v.cells(node['x'])), frozenset(v.cells(node['o']))
    assert len(x) == len(o) and not x & o and not v.won(x) and not v.won(o)
    assert type(xp) is int and xp in v.BOARD-x-o
    xx = x | {xp}
    assert not v.won(xx)
    if node['mode'] == 'prefix':
        assert root.x5 <= x and root.o5 <= o and len(xx) in (6, 7)
        reply = next(p for p in PRIORITY if p not in xx | o)
        return reply, {'mode': 'eighth' if len(xx) == 7 else 'prefix',
                       'hole': root.hole, 'x': sorted(xx), 'o': sorted(o | {reply})}
    assert family is not None and family.root.hole == root.hole
    if node['mode'] == 'eighth':
        return family.eighth(xx, o)
    assert node['mode'] == 'ninth' and len(xx) == 9
    return family.ninth(node, xx, o)
