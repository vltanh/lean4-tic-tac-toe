"""Independent exact geometry; exclusions are actual wins and double fours."""
from functools import lru_cache
from itertools import combinations, product
from math import comb
from pathlib import Path

HERE = Path(__file__).resolve().parent
ROOT = next(p for p in HERE.parents if (p / 'ordinary-5x5x5/FiveCube/Board.lean').is_file())
CASE = ROOT / 'ordinary-5x5x5'
BOARD = frozenset(range(125))
BASE = frozenset((1, 4, 93))
BEFORE = frozenset((0, 31, 33, 62, 91, 120, 124))
VARIABLES = tuple(sorted(BOARD - BASE - BEFORE))
RANK = {p: i for i, p in enumerate(VARIABLES)}
TOTAL = comb(115, 5)
TARGET = 153474966

def cells(value):
    values = list(value)
    assert all(type(p) is int and p in BOARD for p in values)
    assert len(values) == len(set(values))
    return frozenset(values)

def make_lines():
    lines = set()
    for start in product(range(5), repeat=3):
        for step in product((-1, 0, 1), repeat=3):
            if not any(step) or not all(0 <= start[j] + 4 * step[j] < 5 for j in range(3)): continue
            lines.add(frozenset(sum((start[j] + k * step[j]) * (25, 5, 1)[j] for j in range(3)) for k in range(5)))
    assert len(lines) == 109 and all(len(a & b) <= 1 for a, b in combinations(lines, 2))
    return tuple(sorted(lines, key=lambda e: tuple(sorted(e))))

LINES = make_lines()
LIVE = tuple(line for line in LINES if not line & BEFORE)
assert len(VARIABLES) == 115 and len(LIVE) == 64 and TOTAL == 153476148
assert all(len(line & BASE) <= 1 for line in LIVE)

def won(x): return any(line <= x for line in LINES)

def holes(x, o=BEFORE):
    return {next(iter(line - x)) for line in LINES if not line & o and len(line & x) == 4}

def index(x):
    x = cells(x)
    assert len(x) == 8 and BASE <= x and not x & BEFORE
    return sum(comb(RANK[p], k) for k, p in enumerate(sorted(x - BASE), 1))

def decode(i):
    assert type(i) is int and 0 <= i < TOTAL
    original = i; maximum = 114; extra = set()
    for k in range(5, 0, -1):
        while maximum >= 0 and comb(maximum, k) > i: maximum -= 1
        assert maximum >= 0
        extra.add(VARIABLES[maximum]); i -= comb(maximum, k); maximum -= 1
    x = BASE | extra
    assert i == 0 and index(x) == original
    return frozenset(x)

@lru_cache(maxsize=1)
def exclusions():
    wins = set()
    for line in LIVE:
        need = line - BASE
        if len(need) == 5: wins.add(index(BASE | need))
        else:
            assert len(need) == 4
            wins.update(index(BASE | need | {p}) for p in set(VARIABLES) - need)
    threats = [(line - BASE - {h}, h) for line in LIVE if len(line & BASE) == 1 for h in line - BASE]
    doubles = set()
    for (a, h), (b, k) in combinations(threats, 2):
        extra = a | b
        if len(extra) != 5 or h == k or h in BASE | extra or k in BASE | extra: continue
        x = BASE | extra
        if won(x): continue
        assert holes(x) == {h, k}
        doubles.add(index(x))
    assert len(wins) == 1164 and len(doubles) == 18 and not wins & doubles
    assert all(won(decode(i)) for i in wins)
    assert all(not won(decode(i)) and len(holes(decode(i))) == 2 for i in doubles)
    return frozenset(wins), frozenset(doubles)

def position(x):
    x = cells(x)
    assert len(x) == 8 and BASE <= x and not x & BEFORE
    assert not won(x) and len(holes(x)) <= 1
    return x

def geometry():
    wins, doubles = exclusions()
    return {'base_x': sorted(BASE), 'before_o7': sorted(BEFORE), 'variables': list(VARIABLES),
            'lines': [sorted(line) for line in LINES], 'total': TOTAL,
            'winning_indices': sorted(wins), 'double_four_indices': sorted(doubles), 'target': TARGET}

def tactical_samples():
    """One valid current-four witness per attainable hole, plus quiet forks."""
    forced = {}
    for line in LIVE:
        for h in sorted(line - BASE):
            seed = BASE | (line - {h}); need = 8 - len(seed)
            assert need in (1, 2)
            for extra in combinations(sorted(BOARD - seed - BEFORE - {h}), need):
                x = seed | frozenset(extra)
                if not won(x) and holes(x) == {h}:
                    forced.setdefault(h, x); break
    triples = []
    for line in LIVE:
        for extra in combinations(sorted(line - BASE), 3 - len(line & BASE)):
            triples.append((BASE | frozenset(extra), line))
    forks = {}
    for (a, la), (b, lb) in combinations(triples, 2):
        seed = a | b
        if la == lb or len(seed) > 8: continue
        aa, bb = la - seed, lb - seed
        if len(aa) != 2 or len(bb) != 2 or len(aa & bb) != 1: continue
        for extra in combinations(sorted(BOARD - seed - BEFORE), 8 - len(seed)):
            x = seed | frozenset(extra)
            if won(x) or holes(x): continue
            cc, dd = la - x, lb - x
            if len(cc) == len(dd) == 2 and len(cc & dd) == 1:
                forks[index(x)] = x
    assert forced and len(forks) == 2856
    return ({h: forced[h] for h in sorted(forced)}, {i: forks[i] for i in sorted(forks)[:16]})
