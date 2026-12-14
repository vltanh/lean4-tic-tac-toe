"""Pure replay of the early-124 endpoint strategy, including every move order."""
from argparse import ArgumentParser
from collections import Counter
from itertools import combinations
from math import comb
from pathlib import Path
import struct
import gzip
import json
import sys

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parent))
import three_round.verify as v

S = {1, 4, 57, 124}
O4 = {0, 33, 62, 91}
FRAMES = {
    'main': (S, O4 | {64, 120}),
    'pinned120': (S | {120}, O4 | {64, 100}),
    'collision120100': (S | {100, 120}, O4 | {64, 20}),
    'early64': (S | {64}, O4 | {34, 120}),
    'early64_120': (S | {64, 120}, O4 | {34, 100}),
}
TOTALS = {'main': 246905, 'pinned120': 6441, 'collision120100': 113,
          'early64': 6441, 'early64_120': 113}


def load_json(path):
    with gzip.open(path, 'rt', encoding='utf-8') as stream:
        return json.load(stream, object_pairs_hook=v.unique_object)


class Table:
    def __init__(self, label):
        self.label = label
        path = HERE / (label + '.json.gz')
        d = load_json(path)
        self.x, self.o = FRAMES[label]
        assert d['format'] == 'five-cube-response-core-v1'
        assert v.cells(d['x_base']) == self.x
        assert v.cells(d['o_before_reply']) == self.o
        self.degree = len(self.o) + 1 - len(self.x)
        assert type(d['degree']) is int and d['degree'] == self.degree
        assert self.degree in (1, 2, 3)
        self.variables = sorted(v.BOARD - self.x - self.o)
        assert d['variables'] == self.variables
        self.rank = {p: i for i, p in enumerate(self.variables)}
        total = comb(len(self.variables), self.degree)
        assert type(d['total']) is int and d['total'] == total == TOTALS[label]
        assert d['excluded_wins'] == []
        with gzip.open(HERE / (label + '.coverage.gz'), 'rb') as stream:
            raw = stream.read()
        assert len(raw) == 4 * total
        coverage = [t[0] for t in struct.iter_unpack('<I', raw)]
        assert type(d['covered']) is int and d['covered'] == sum(bool(t) for t in coverage)
        late_path = HERE / (label + '_late.json.gz')
        late = load_json(late_path) if late_path.exists() else {}
        missing = {str(i) for i, t in enumerate(coverage) if not t}
        assert set(late) == missing, (label, 'missing or unused late repair', missing - set(late), set(late) - missing)
        supports = d['supports']
        assert isinstance(supports, list)
        for row in supports:
            assert isinstance(row, dict) and set(row) == {'reply', 'axis', 'masks'}
            q, axis, masks = row['reply'], row['axis'], row['masks']
            assert type(q) is int and q in v.BOARD - self.x - self.o
            assert type(axis) is int and axis in range(3)
            assert isinstance(masks, list) and len(masks) == 5
            assert all(type(m) is int and 0 <= m < 1 << 25 for m in masks)
            local, _ = v.local_setup(frozenset(self.o | {q}), axis, tuple(masks))
            assert not local & (self.x | self.o | {q})
        self.responses = [None] * total
        direct = later = 0
        for points in combinations(self.variables, self.degree):
            index = self.code(points)
            assert self.responses[index] is None
            x = self.x | set(points)
            assert len(x) == 7 and len(self.o) == 6 and not v.won(x) and not v.won(self.o)
            token = coverage[index]
            if token:
                assert 1 <= token <= len(supports)
                row = supports[token - 1]
                q, cert = row['reply'], [row['axis'], row['masks']]
                direct += 1
            else:
                row = late[str(index)]
                assert type(row['index']) is int and row['index'] == index
                assert row['variables'] == list(points)
                assert v.cells(row['x']) == x and v.cells(row['o']) == self.o
                assert row['unknown'] == []
                q, cert = row['reply'], row['certificate']
                later += 1
            assert type(q) is int and q in v.BOARD - x - self.o
            v.max_round = max(v.max_round, len(self.o) + 1)
            if isinstance(cert, dict):
                v.verify_node(cert, (x, self.o | {q}))
            else:
                v.check_cert(x, self.o | {q}, cert)
            self.responses[index] = [q, cert]
        assert all(entry is not None for entry in self.responses)
        assert v.max_round <= 8
        print('Verified', label, total, 'positions;', direct, 'direct H7 entries,',
              later, 'late repairs.', flush=True)

    def code(self, points):
        return sum(comb(self.rank[p], j) for j, p in enumerate(sorted(points), 1))

    def lookup(self, x, o):
        assert o == self.o and self.x <= x
        points = sorted(x - self.x)
        assert len(points) == self.degree and set(points) <= set(self.variables)
        return self.responses[self.code(points)]


def compose(tables):
    assert set(tables) == set(FRAMES)
    assert len(S) == len(O4) == 4 and not S & O4
    assert not v.won(S) and not v.won(O4)
    pair_lines = [set(line) for line in v.LINES if not O4.intersection(line) and len(S.intersection(line)) > 1]
    assert pair_lines == [{4, 34, 64, 94, 124}]
    counts = Counter()
    x5_count = x6_count = x7_count = 0
    for a in sorted(v.BOARD - S - O4):
        x5_count += 1
        x5 = S | {a}
        assert not v.won(x5)
        q5 = 34 if a == 64 else 64
        assert q5 in v.BOARD - x5 - O4
        o5 = O4 | {q5}
        base = S | ({64} if a == 64 else set())
        # This also rules out all early X6 wins and every X7 win, before
        # consulting any table.  It leaves live fours for adaptive O7 to block.
        assert all(set(line) & o5 or len(set(line) & base) <= 1 for line in v.LINES)
        assert not v.won(o5)
        for b in sorted(v.BOARD - x5 - o5):
            x6_count += 1
            x6 = x5 | {b}
            if a == 64:
                q6, label = (100, 'early64_120') if b == 120 else (120, 'early64')
            elif 120 not in x6:
                q6, label = 120, 'main'
            elif 100 not in x6:
                q6, label = 100, 'pinned120'
            else:
                q6, label = 20, 'collision120100'
            assert q6 in v.BOARD - x6 - o5
            o6 = o5 | {q6}
            assert not v.won(o6) and o6 == tables[label].o
            counts[label] += 1
            for c in sorted(v.BOARD - x6 - o6):
                x7_count += 1
                x7 = x6 | {c}
                assert len(x7 - base) <= 3 and not x7 & o5
                q7, _ = tables[label].lookup(x7, o6)
                assert q7 in v.BOARD - x7 - o6
    assert counts == {'main': 13110, 'pinned120': 228, 'collision120100': 2,
                      'early64': 114, 'early64_120': 1}
    assert (x5_count, x6_count, x7_count) == (117, 13455, 1520415)
    assert v.max_round <= 8
    print('Verified the ordinary early124 strategy after X5={1,4,57,124,a}, O4={0,33,62,91}:',
          x5_count, 'legal a values,', x6_count, 'X5/X6 histories,', x7_count,
          'X5/X6/X7 histories; maximum handoff round', v.max_round, flush=True)


if __name__ == '__main__':
    if not __debug__:
        raise SystemExit('Assertions required')
    p = ArgumentParser()
    p.add_argument('--tables', nargs='+', choices=list(FRAMES))
    a = p.parse_args()
    tables = {name: Table(name) for name in (a.tables or list(FRAMES))}
    if a.tables is None:
        compose(tables)
