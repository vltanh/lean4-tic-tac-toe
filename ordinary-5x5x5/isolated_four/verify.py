"""Pure independent verification of the isolated post-X4 ordinary root.

No discovery library, SAT solver, or search catalog is imported.  Each table
entry is checked using the public exact local-game and matching verifier;
the ordinary controller is then exhaustively composed through X7.
"""
from argparse import ArgumentParser
from collections import Counter
from functools import lru_cache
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

B = {1, 57, 91, 120}
O3 = {4, 33, 62}
O4 = O3 | {31}
FRAMES = {
    'force93': (B | {93}, O4 | {0, 124}),
    'force124': (B | {124}, O4 | {0, 93}),
    'early0_inner': (B | {0}, O4 | {93, 124}),
    'collision0_104': (B | {0, 124}, O4 | {93, 104}),
    'collision93_24': (B | {93, 124}, O4 | {0, 24}),
}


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
        assert self.degree in (1, 2)
        self.variables = sorted(v.BOARD - self.x - self.o)
        assert d['variables'] == self.variables
        self.rank = {p: i for i, p in enumerate(self.variables)}
        total = comb(len(self.variables), self.degree)
        assert type(d['total']) is int and d['total'] == total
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


@lru_cache(maxsize=None)
def nonterminal(marks):
    return not v.won(set(marks))


def compose(tables):
    assert set(tables) == set(FRAMES)
    assert len(B) == 4 and len(O3) == 3 and not B & O3
    assert 31 in v.BOARD - B - O3
    assert not v.won(B) and not v.won(O4)
    # Every surviving line contains at most one of the four fixed X marks.
    # Through X7, only three more X marks can be added, so X cannot already
    # have won before any of the controller's responses below.
    assert all(O4.intersection(line) or len(B.intersection(line)) <= 1 for line in v.LINES)
    counter = {0, 31, 62, 93, 124}
    assert counter in [set(line) for line in v.LINES]
    branch_counts = Counter()
    x5_count = x6_count = x7_count = wins = handoffs = 0
    for a in sorted(v.BOARD - B - O4):
        x5_count += 1
        x5 = B | {a}
        q5 = 93 if a in {0, 124} else 0
        assert q5 in v.BOARD - x5 - O4
        o5 = O4 | {q5}
        assert nonterminal(frozenset(o5))
        for b in sorted(v.BOARD - x5 - o5):
            x6_count += 1
            x6 = x5 | {b}
            if {a, b} == {0, 124}:
                q6, label = 104, 'collision0_104'
            elif {a, b} == {93, 124}:
                q6, label = 24, 'collision93_24'
            elif a == 0:
                q6, label = 124, 'early0_inner'
            elif a == 124:
                q6, label = 0, 'force124'
            elif b == 124:
                q6, label = 93, 'force124'
            else:
                q6, label = 124, 'force93'
            assert q6 in v.BOARD - x6 - o5
            o6 = o5 | {q6}
            assert nonterminal(frozenset(o6))
            assert o6 == tables[label].o
            branch_counts[label] += 1
            for c in sorted(v.BOARD - x6 - o6):
                x7_count += 1
                x7 = x6 | {c}
                assert len(x7 - B) == 3 and not x7 & O4
                if label == 'force93' and 93 not in x7:
                    assert 93 in v.BOARD - x7 - o6
                    assert counter <= o6 | {93}
                    wins += 1
                else:
                    q7, _ = tables[label].lookup(x7, o6)
                    assert q7 in v.BOARD - x7 - o6
                    handoffs += 1
    assert branch_counts == {'force93': 13110, 'force124': 228, 'early0_inner': 114,
                             'collision0_104': 2, 'collision93_24': 1}
    assert (x5_count, x6_count, x7_count) == (117, 13455, 1520415)
    assert wins == 1442784 and handoffs == 77631 and wins + handoffs == x7_count
    assert v.max_round <= 8
    print('Verified the ordinary strategy after X4={1,57,91,120}, O3={4,33,62}:',
          'O4=31;', x5_count, 'X5 choices,', x6_count, 'X5/X6 histories,',
          x7_count, 'X5/X6/X7 histories;', wins, 'immediate O wins and',
          handoffs, 'uses of independently checked continuations; maximum round8.', flush=True)


if __name__ == '__main__':
    if not __debug__:
        raise SystemExit('Assertions required')
    p = ArgumentParser()
    p.add_argument('--tables', nargs='+', choices=list(FRAMES))
    a = p.parse_args()
    tables = {name: Table(name) for name in (a.tables or list(FRAMES))}
    if a.tables is None:
        compose(tables)
