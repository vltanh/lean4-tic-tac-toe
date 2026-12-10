"""Actual replies for the complete normal-O6, unique-hole93 continuation."""
from pathlib import Path
import gzip
import json
import sys

if not __debug__:
    raise RuntimeError('Run with Python assertions enabled.')

HERE = Path(__file__).resolve().parent
CASE = HERE.parent
sys.path.insert(0, str(CASE))
from three_round import verify as v

A = frozenset((1, 120))
C = frozenset((0, 4, 33, 62, 91, 124))
O7 = C | {93}
LINES = tuple(map(frozenset, v.LINES))


def holes(x, o):
    return {next(iter(line - x)) for line in LINES
            if not line & o and len(line & x) == 4}


class EndpointFamily:
    def __init__(self, path=HERE / 'collisions.json.gz'):
        with gzip.open(path, 'rb') as source:
            raw = source.read((2 << 20) + 1)
        assert len(raw) <= 2 << 20
        def reject_constant(value):
            raise ValueError('Nonfinite JSON constant: ' + value)
        data = json.loads(raw, object_pairs_hook=v.unique_object, parse_constant=reject_constant)
        assert set(data) == {'format', 'count', 'max_round', 'roots'}
        assert data['format'] == 'five-cube-normal-hole93-complete-v1'
        assert type(data['count']) is int and data['count'] == 444
        assert type(data['max_round']) is int and data['max_round'] == 8
        assert isinstance(data['roots'], list) and len(data['roots']) == 444
        self.rows = {}
        for row in data['roots']:
            assert set(row) == {'x', 'o', 'reply', 'certificate'}
            x, o = v.cells(row['x']), v.cells(row['o'])
            key = tuple(sorted(x))
            assert key not in self.rows and o == O7 and len(x) == 8
            assert not x & o and not v.won(x)
            q = row['reply']
            assert type(q) is int and q in v.BOARD - x - o
            self.rows[key] = q, row['certificate']
        assert len(self.rows) == 444

    def find(self, x):
        assert len(x) == 8 and A | {31} <= x <= v.BOARD
        assert not x & O7 and not v.won(x)
        q, certificate = self.rows[tuple(sorted(x))]
        assert q in v.BOARD - x - O7
        v.check_cert(set(x), set(O7) | {q}, certificate)
        return q, certificate


def start(x7):
    x = frozenset(x7)
    assert len(x) == 7 and A <= x <= v.BOARD
    assert all(type(p) is int for p in x)
    assert not x & C and 93 not in x and not v.won(x)
    assert holes(x, C) == {93}
    assert not holes(x, O7)
    return 93, {'x': sorted(x), 'o': sorted(O7), 'mode': 'hole93'}


def advance(node, xp, family):
    assert node['mode'] == 'hole93'
    x, o = frozenset(node['x']), frozenset(node['o'])
    assert o == O7 and holes(x, C) == {93}
    assert len(x) == 7 and A <= x and not x & o
    assert type(xp) is int and xp in v.BOARD - x - o
    xx = x | {xp}
    assert not v.won(xx)
    if 31 not in xx:
        assert 31 in v.BOARD - xx - o and v.won(o | {31})
        return 31, {'x': sorted(xx), 'o': sorted(o | {31}), 'mode': 'OWIN'}
    q, certificate = family.find(xx)
    return q, {'x': sorted(xx), 'o': sorted(o | {q}),
               'mode': 'handoff', 'certificate': certificate}
