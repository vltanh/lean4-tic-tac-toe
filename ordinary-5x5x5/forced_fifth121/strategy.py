"""Actual replies for the fixed fifth-move four blocked at 121.

The complete public verify.py gate is the prerequisite for the family claim.
Every returned permanent certificate is checked again at the actual position.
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

X5 = frozenset((1, 120, 122, 123, 124))
O4 = frozenset((4, 33, 62, 91))
O5 = O4 | {121}
PRIORITY = (0, 31, 24, 100)
a, b, c, d = PRIORITY
FRAMES = {
    'main': (X5, O5 | {a, b}, 3),
    'a': (X5 | {a}, O5 | {b, c}, 2),
    'b': (X5 | {b}, O5 | {a, c}, 2),
    'ac': (X5 | {a, c}, O5 | {b, d}, 1),
    'bc': (X5 | {b, c}, O5 | {a, d}, 1),
}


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


def initial():
    """O5=121 is the forced reply; return the resulting actual position."""
    assert not v.won(X5) and 121 in v.BOARD-X5-O4
    return 121, {'mode': 'prefix', 'x': sorted(X5), 'o': sorted(O5)}


class Family:
    def __init__(self, directory=HERE):
        self.directory = Path(directory)
        with gzip.open(self.directory/'strategy.json.gz', 'rt') as source:
            self.data = json.load(source, object_pairs_hook=v.unique_object)
        assert self.data['format'] == 'five-cube-forced-fifth121-v1'
        assert set(self.data['frames']) == set(FRAMES)
        self.coverage = {
            label: read_coverage(self.directory/(label+'.coverage.gz'), row['table']['total'])
            for label, row in self.data['frames'].items()
        }

    @staticmethod
    def direct(x, o, table, token):
        assert type(token) is int and 1 <= token <= len(table['supports'])
        final, axis, masks = table['supports'][token-1]
        final = frozenset(final)
        assert o < final and len(final) == len(o)+1 and not final & x
        reply, = final-o
        certificate = [axis, masks]
        v.check_cert(set(x), set(final), certificate)
        return reply, {'mode': 'OWIN' if v.won(final) else 'handoff',
                       'x': sorted(x), 'o': sorted(final), 'certificate': certificate}

    def eighth(self, x, o):
        assert len(x) == 8 and len(o) == 7 and not x & o and not v.won(x)
        labels = [label for label, (base, other, _) in FRAMES.items()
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
        return reply, {'mode': 'ninth', 'frame': label, 'index': index,
                       'x': sorted(x), 'o': sorted(o | {reply})}

    def ninth(self, node, x, o):
        late = self.data['frames'][node['frame']]['late'][str(node['index'])]
        table = late['table']
        assert o == frozenset(table['base_o'])
        index = index_of(x, table)
        return self.direct(x, o, table, late['coverage'][index])


def advance(node, xp, family):
    """Accept one actual X move and return O's reply and next state."""
    x, o = frozenset(node['x']), frozenset(node['o'])
    assert len(x) == len(o) and not x & o and not v.won(x) and not v.won(o)
    assert type(xp) is int and xp in v.BOARD-x-o
    xx = x | {xp}
    assert not v.won(xx)
    if node['mode'] == 'prefix':
        assert X5 <= x and O5 <= o and len(xx) in (6, 7)
        reply = next(p for p in PRIORITY if p not in xx | o)
        return reply, {'mode': 'eighth' if len(xx) == 7 else 'prefix',
                       'x': sorted(xx), 'o': sorted(o | {reply})}
    if node['mode'] == 'eighth':
        return family.eighth(xx, o)
    assert node['mode'] == 'ninth' and len(xx) == 9
    return family.ninth(node, xx, o)
