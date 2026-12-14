"""Read original local-support masks and check each returned actual defense."""
from functools import lru_cache
from pathlib import Path
import gzip
import json
import sys

if not __debug__:
    raise RuntimeError('Run with assertions enabled.')

HERE = Path(__file__).resolve().parent
CASE = HERE.parent
sys.path.insert(0, str(CASE))
from nonstar_companions import domains as d
from three_round import verify as v

WIN = 0xffffffff


def load(path=HERE/'proof.json.gz'):
    def reject_constant(value):
        raise ValueError('Nonfinite JSON constant: '+value)
    with gzip.open(path, 'rb') as source:
        raw = source.read((16 << 20)+1)
    assert len(raw) <= 16 << 20
    data = json.loads(raw, object_pairs_hook=v.unique_object, parse_constant=reject_constant)
    assert isinstance(data, dict) and set(data) == {'format', 'supports', 'frames', 'collisions'}
    assert data['format'] == 'five-cube-nonstar-companions-v1'
    supports = data['supports']
    assert isinstance(supports, list) and 0 < len(supports) <= 10000
    seen = set()
    for entry in supports:
        assert isinstance(entry, list) and len(entry) == 3
        final, axis, masks = entry
        o = v.cells(final)
        assert final == sorted(o) and len(o) == 8 and d.Q < o
        assert type(axis) is int and axis in range(3)
        assert isinstance(masks, list) and len(masks) == 5
        assert all(type(m) is int and 0 <= m < 1 << 25 for m in masks)
        key = tuple(final), axis, *masks
        assert key not in seen
        seen.add(key)
    rows = data['frames']
    reps = d.representatives()
    assert isinstance(rows, list) and len(rows) == len(reps) == 137
    for row, key in zip(rows, reps):
        assert isinstance(row, dict) and set(row) == {'line', 'hole', 'coverage'}
        line, h = key
        assert row['line'] == list(line) and type(row['hole']) is int and row['hole'] == h
        base, variables = d.specification(key)
        coverage = row['coverage']
        assert isinstance(coverage, list) and len(coverage) == 111
        for p, token in zip(variables, coverage):
            assert type(token) is int
            if p == h:
                assert token == WIN
            else:
                assert 1 <= token <= len(supports)
                assert supports[token-1][0] == sorted(d.Q | {h})
    rows = data['collisions']
    assert isinstance(rows, list) and len(rows) == 270
    for row, (line, h) in zip(rows, d.frames()):
        assert isinstance(row, dict) and set(row) == {'x', 'o', 'reply', 'certificate'}
        x, o = v.cells(row['x']), v.cells(row['o'])
        assert row['x'] == sorted(x) and row['o'] == sorted(o)
        assert x == d.A | {d.R, d.S} | (line-{h}) and o == d.C | {h}
        q = row['reply']
        assert type(q) is int and q in d.BOARD-x-o
        assert isinstance(row['certificate'], list)
    return data


@lru_cache(maxsize=16384)
def pull_back(axis, masks, swapped):
    actual_axis = (1-axis) if swapped and axis < 2 else axis
    result = [0]*5
    for p in d.BOARD:
        target = d.XY[d.F3[p]] if swapped else d.F3[p]
        q = v.ORIENTED[axis][target]
        if masks[q % 5] >> (q//5) & 1:
            a = v.ORIENTED[actual_axis][p]
            result[a % 5] |= 1 << (a//5)
    return actual_axis, tuple(result)


class CompanionFamily:
    def __init__(self, path=HERE/'proof.json.gz'):
        self.data = load(path)
        self.frames = dict(zip(d.representatives(), self.data['frames']))
        self.collisions = {(tuple(row['x']), tuple(row['o'])): row
                           for row in self.data['collisions']}

    def find(self, x8, h):
        """Pure defense for X8 against the virtual O7=C+{93}, replying h."""
        x = d.cells(x8, 8)
        rep, index, swapped = d.companion(x, h)
        token = self.frames[rep]['coverage'][index]
        assert 1 <= token <= len(self.data['supports'])
        _, axis, masks = self.data['supports'][token-1]
        other, values = pull_back(axis, tuple(masks), swapped)
        certificate = [other, list(values)]
        v.check_cert(set(x), set(d.C | {d.R, h}), certificate)
        return h, certificate

    def collision(self, x8, o7):
        x, o = d.cells(x8, 8), d.cells(o7, 7)
        key = tuple(sorted(x)), tuple(sorted(o))
        assert key in self.collisions
        row = self.collisions[key]
        q, certificate = row['reply'], row['certificate']
        assert q in d.BOARD-x-o
        v.check_cert(set(x), set(o) | {q}, certificate)
        return q, [certificate[0], list(certificate[1])]
