"""Exact post-O7 main domains, independently regenerated from 109 lines."""
if not __debug__:
    raise RuntimeError('Assertions required')
from collections import Counter
from itertools import product
from math import comb
from pathlib import Path

HERE = Path(__file__).resolve().parent
ROOT = next(p for p in HERE.parents if (p / 'ordinary-5x5x5').is_dir())
CASE = ROOT / 'ordinary-5x5x5'
BOARD = frozenset(range(125))
B = frozenset((1, 120, 124))
O5 = frozenset((0, 20, 33, 62, 91))
R = frozenset((41, 83, 104))
TOTAL, SAFE, FOURS, WINS = 234136, 233764, 371, 1


def board_lines():
    lines = set()
    for direction in product((-1, 0, 1), repeat=3):
        leading = next((v for v in direction if v), 0)
        if leading != 1:
            continue
        for start in product(range(5), repeat=3):
            end = tuple(start[a] + 4 * direction[a] for a in range(3))
            if not all(0 <= v < 5 for v in end):
                continue
            cells = frozenset(25 * (start[0] + t * direction[0]) +
                              5 * (start[1] + t * direction[1]) +
                              start[2] + t * direction[2] for t in range(5))
            assert len(cells) == 5 and cells not in lines
            lines.add(cells)
    assert len(lines) == 109
    return tuple(sorted(lines, key=lambda e: tuple(sorted(e))))


LINES = board_lines()


def bits(cells):
    return sum(1 << p for p in cells)


LM = tuple(bits(e) for e in LINES)


def won(cells):
    marks = bits(cells)
    return any(m & marks == m for m in LM)


def classify_bits(x, live):
    holes, tails = set(), []
    for line in live:
        n = (line & x).bit_count()
        if n == 5:
            return 1
        if n == 4:
            holes.add(line & ~x)
        elif n == 3:
            tails.append(line & ~x)
    assert len(holes) <= 1, 'multiple finishing holes'
    if holes:
        return 2
    if any(a != b and a & b for i, a in enumerate(tails) for b in tails[:i]):
        return 3
    return 0


class Frame:
    def __init__(self, ghost):
        assert type(ghost) is int and ghost in (41, 83)
        self.ghost = ghost
        self.base = B | {ghost}
        self.o = O5 | (R - {ghost})
        self.variables = tuple(sorted(BOARD - self.base - self.o - {4}))
        self.rank = {p: i for i, p in enumerate(self.variables)}
        self.live = tuple(m for m in LM if not m & bits(self.o))
        assert len(self.base) == 4 and len(self.o) == 7
        assert len(self.variables) == 113 and comb(113, 3) == TOTAL
        assert not self.base & self.o and not won(self.base) and not won(self.o)

    def index_of(self, raw):
        x = frozenset(raw)
        assert len(x) == 7 and self.base <= x and not x & self.o
        extra = x - self.base
        assert len(extra) == 3 and extra <= self.rank.keys()
        i, j, k = sorted(self.rank[p] for p in extra)
        return i + comb(j, 2) + comb(k, 3)

    def decode(self, index):
        assert type(index) is int and 0 <= index < TOTAL
        k = 2
        while comb(k + 1, 3) <= index:
            k += 1
        residue = index - comb(k, 3)
        j = 1
        while comb(j + 1, 2) <= residue:
            j += 1
        i = residue - comb(j, 2)
        assert 0 <= i < j < k < 113
        return self.base | {self.variables[i], self.variables[j], self.variables[k]}

    def positions(self):
        for k in range(2, 113):
            for j in range(1, k):
                for i in range(j):
                    index = i + comb(j, 2) + comb(k, 3)
                    x = self.base | {self.variables[i], self.variables[j], self.variables[k]}
                    yield index, x

    def flags(self):
        flags = bytearray(TOTAL)
        for index, x in self.positions():
            flags[index] = classify_bits(bits(x), self.live)
        assert Counter(flags) == {0: SAFE, 1: WINS, 2: FOURS}
        return bytes(flags)
