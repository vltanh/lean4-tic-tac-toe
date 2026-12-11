"""Independent geometry for the two broad pure ghost envelopes."""
if not __debug__:
    raise RuntimeError("Assertions required")

from bisect import bisect_right
from collections import Counter
from itertools import product
from math import comb
from pathlib import Path
import hashlib

HERE = Path(__file__).resolve().parent
ROOT = next(p for p in HERE.parents if (p/"ordinary-5x5x5/FiveCube/Board.lean").is_file())
CASE = ROOT/"ordinary-5x5x5"
BOARD = frozenset(range(125))
F = frozenset((0, 1, 91))
D = frozenset((4, 20, 33, 43, 62))
R = frozenset((41, 83, 104))
TOTAL = comb(114, 3)
assert TOTAL == 240464
REASONS = ("safe", "X_win", "current_four", "quiet_fork")


def board_lines():
    result = set()
    for direction in product((-1, 0, 1), repeat=3):
        if next((d for d in direction if d), 0) != 1:
            continue
        for start in product(range(5), repeat=3):
            if all(0 <= p+4*d < 5 for p, d in zip(start, direction)):
                result.add(frozenset(sum((start[a]+t*direction[a])*(25, 5, 1)[a]
                                        for a in range(3)) for t in range(5)))
    assert len(result) == 109 and all(len(line) == 5 for line in result)
    return tuple(sorted(result, key=lambda line: tuple(sorted(line))))


LINES = board_lines()
LINE_MASKS = tuple(sum(1 << p for p in line) for line in LINES)
C2 = tuple(comb(i, 2) for i in range(115))
C3 = tuple(comb(i, 3) for i in range(115))


def frame(ghost):
    assert type(ghost) is int and ghost in (41, 83)
    base = F | {ghost}
    o = D | (R-{ghost})
    variables = tuple(sorted(BOARD-base-o))
    assert len(base) == 4 and len(o) == 7 and len(variables) == 114
    return base, o, variables


def decode(ghost, index):
    assert type(index) is int and 0 <= index < TOTAL
    base, _, variables = frame(ghost)
    k = bisect_right(C3, index)-1
    rest = index-C3[k]
    j = bisect_right(C2, rest, 0, k)-1
    i = rest-C2[j]
    assert 0 <= i < j < k < 114
    return base | {variables[i], variables[j], variables[k]}


def index_of(ghost, x):
    base, o, variables = frame(ghost)
    x = frozenset(x)
    assert len(x) == 7 and base <= x and not x & o
    i, j, k = sorted(variables.index(p) for p in x-base)
    return i+C2[j]+C3[k]


def classify(ghost):
    """Classify every colex state without using native or saved flags."""
    base, o, variables = frame(ghost)
    fixed = sum(1 << p for p in base)
    occupied_o = sum(1 << p for p in o)
    live = [line for line in LINE_MASKS if not line & occupied_o]
    variable_bits = [1 << p for p in variables]
    flags = bytearray(TOTAL)
    index = 0
    for k in range(2, 114):
        for j in range(1, k):
            partial = fixed | variable_bits[k] | variable_bits[j]
            for i in range(j):
                assert index == i+C2[j]+C3[k]
                x = partial | variable_bits[i]
                tails = []
                four = win = False
                for line in live:
                    n = (line & x).bit_count()
                    if n == 5:
                        win = True
                        break
                    if n == 4:
                        four = True
                    elif n == 3:
                        tails.append(line & ~x)
                if win:
                    reason = 1
                elif four:
                    reason = 2
                else:
                    reason = 3 if any(a != b and a & b for z, a in enumerate(tails)
                                      for b in tails[:z]) else 0
                flags[index] = reason
                index += 1
    assert index == TOTAL
    counts = Counter(REASONS[n] for n in flags)
    # This assertion is a cross-check of the independently generated census,
    # not a replacement for its explicit per-position flags.
    expected = {"safe": 239738 if ghost == 41 else 239750,
                "X_win": 2, "current_four": 706,
                "quiet_fork": 18 if ghost == 41 else 6}
    assert counts == expected
    report = {"format": "RECOVERED-BROAD-GHOST-GEOMETRY-V1", "ghost": ghost,
              "base_x": sorted(base), "fixed_o": sorted(o), "variables": list(variables),
              "degree": 3, "raw_positions": TOTAL, "counts": dict(counts),
              "classification_sha256": hashlib.sha256(flags).hexdigest(),
              "excluded": {str(i): REASONS[n] for i, n in enumerate(flags) if n},
              "source_complete": False}
    return flags, report
