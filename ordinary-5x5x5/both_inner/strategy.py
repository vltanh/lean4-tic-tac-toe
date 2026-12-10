"""Actual H7 response lookup from original supports and a checked colex table."""
from functools import lru_cache
import gzip
import hashlib
import json
from pathlib import Path
import struct
import sys

if not __debug__:
    raise RuntimeError('Run this strategy with Python assertions enabled.')

HERE = Path(__file__).resolve().parent
CASE = HERE.parent
sys.path.insert(0, str(CASE))
from both_inner import domains as d
from three_round import verify as v

TABLE = HERE / 'table.json.gz'
COVERAGE = HERE / 'table.coverage.gz'


def reject_constant(value):
    raise ValueError('Non-finite JSON value: ' + value)


def read_json(path, compressed=False, limit=8 << 20):
    opener = gzip.open if compressed else open
    with opener(path, 'rt', encoding='utf-8') as source:
        text = source.read(limit + 1)
    assert len(text) <= limit
    return json.loads(text, object_pairs_hook=v.unique_object, parse_constant=reject_constant)


def load():
    manifest = read_json(HERE / 'manifest.json')
    assert set(manifest) == {'format', 'base_x', 'base_o', 'degree', 'total', 'supports',
                             'maximum_round', 'x_win_exclusions', 'files'}
    assert manifest['format'] == 'five-cube-both-inner-v1'
    assert manifest['base_x'] == sorted(d.B) and manifest['base_o'] == sorted(d.O)
    assert manifest['degree'] == 3 and manifest['total'] == d.TOTAL
    assert manifest['maximum_round'] == 7 and manifest['x_win_exclusions'] == 0
    assert set(manifest['files']) == {TABLE.name, COVERAGE.name}
    for path in (TABLE, COVERAGE):
        assert hashlib.sha256(path.read_bytes()).hexdigest() == manifest['files'][path.name]
    data = read_json(TABLE, True)
    assert set(data) == {'base_x', 'base_o', 'degree', 'variables', 'total', 'covered', 'supports'}
    assert data['base_x'] == sorted(d.B) and data['base_o'] == sorted(d.O)
    assert type(data['degree']) is int and data['degree'] == 3
    assert data['variables'] == list(d.VARIABLES)
    assert data['total'] == data['covered'] == d.TOTAL
    assert isinstance(data['supports'], list) and len(data['supports']) == manifest['supports']
    for final, axis, masks in data['supports']:
        o = v.cells(final)
        assert final == sorted(o) and len(o) == 7 and d.O < o and not o & d.B
        assert type(axis) is int and axis in range(3)
        assert isinstance(masks, list) and len(masks) == 5
        assert all(type(m) is int and 0 <= m < 1 << 25 for m in masks)
    with gzip.open(COVERAGE, 'rb') as source:
        coverage = source.read(4 * d.TOTAL + 1)
    assert len(coverage) == 4 * d.TOTAL
    return data, coverage, manifest


class Family:
    def __init__(self):
        self.data, self.coverage, self.manifest = load()

    def find(self, x7):
        x = d.position(x7)
        token, = struct.unpack_from('<I', self.coverage, 4 * d.index(x))
        assert 1 <= token <= len(self.data['supports'])
        final, axis, masks = self.data['supports'][token - 1]
        o = frozenset(final)
        q, = o - d.O
        assert q in d.BOARD - x - d.O
        certificate = [axis, list(masks)]
        v.check_cert(set(x), set(o), certificate)
        current_holes = d.holes(x, d.O)
        assert not current_holes or current_holes == {q}
        return q, certificate


@lru_cache(maxsize=1)
def family():
    return Family()


def respond(x7):
    """Return O's move and a permanent handoff at the exact actual position."""
    x = d.position(x7)
    q, certificate = family().find(x)
    return q, {'mode': 'handoff', 'x': sorted(x), 'o': sorted(d.O | {q}),
               'certificate': certificate}
