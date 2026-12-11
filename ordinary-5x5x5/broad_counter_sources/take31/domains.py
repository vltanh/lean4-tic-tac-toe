"""Independent take31 source and actual-start geometry."""
if not __debug__:
    raise RuntimeError("Assertions are required.")
from bisect import bisect_right
from itertools import product
from math import comb
from pathlib import Path

ROOT = next(p for p in Path(__file__).resolve().parents
            if (p / "ordinary-5x5x5/FiveCube/Board.lean").is_file())
CASE = ROOT / "ordinary-5x5x5"
BOARD = frozenset(range(125))
BASE = frozenset({0, 1, 91, 104})
BEFORE = frozenset({4, 20, 31, 33, 43, 62})
VARIABLES = tuple(sorted(BOARD - BASE - BEFORE))
RANK = {p: i for i, p in enumerate(VARIABLES)}
TOTAL = comb(len(VARIABLES), 3)
assert len(VARIABLES) == 115 and TOTAL == 246905
CHOOSE = {k: tuple(comb(i, k) for i in range(116)) for k in (2, 3)}

def lines():
    answer = set()
    for direction in product((-1, 0, 1), repeat=3):
        if next((d for d in direction if d), 0) != 1:
            continue
        for start in product(range(5), repeat=3):
            if all(0 <= a + 4*d < 5 for a, d in zip(start, direction)):
                answer.add(frozenset(sum((start[j]+t*direction[j])*(25, 5, 1)[j]
                                          for j in range(3)) for t in range(5)))
    assert len(answer) == 109
    return tuple(sorted(answer, key=lambda e: tuple(sorted(e))))
LINES = lines()

def decode(index):
    assert type(index) is int and 0 <= index < TOTAL
    k = bisect_right(CHOOSE[3], index) - 1
    remainder = index - CHOOSE[3][k]
    j = bisect_right(CHOOSE[2], remainder, 0, k) - 1
    i = remainder - CHOOSE[2][j]
    assert 0 <= i < j < k < 115
    return BASE | {VARIABLES[t] for t in (i, j, k)}

def index_of(x):
    x = frozenset(x)
    assert len(x) == 7 and BASE <= x and not x & BEFORE
    i, j, k = sorted(RANK[p] for p in x - BASE)
    return i + comb(j, 2) + comb(k, 3)

def status(x, o=BEFORE):
    x, o = frozenset(x), frozenset(o)
    assert not x & o
    live = [e for e in LINES if not e & o]
    if any(e <= x for e in live):
        return {"kind": "X_win", "holes": []}
    hs = {next(iter(e-x)) for e in live if len(e & x) == 4}
    if hs:
        return {"kind": "four", "holes": sorted(hs)}
    tails = [e-x for e in live if len(e & x) == 3]
    fork = any(a != b and a & b for i, a in enumerate(tails) for b in tails[:i])
    return {"kind": "fork" if fork else "quiet", "holes": []}

def frame():
    return {"base_x": sorted(BASE), "before_o6": sorted(BEFORE),
            "variables": list(VARIABLES), "degree": 3, "raw_positions": TOTAL}

def census():
    counts = {"quiet": 0, "four": 0, "fork": 0, "X_win": 0}
    for index in range(TOTAL):
        x = decode(index)
        assert index_of(x) == index
        counts[status(x)["kind"]] += 1
    assert counts == {"quiet": 246510, "four": 388, "fork": 6, "X_win": 1}
    return {"frame": frame(), "counts": counts, "nonwinning_positions": 246904,
            "source_complete": False}

O5 = BEFORE-{31}
EXCLUDED_INDEX = index_of(BASE | {26, 52, 78})
EXCLUDED = frozenset({EXCLUDED_INDEX})
REQUIRED = TOTAL-1
assert EXCLUDED_INDEX == 55752 and REQUIRED == 246904

def classify():
    """Fresh Python flags, compared byte-for-byte with the independent native census."""
    base = sum(1 << p for p in BASE)
    live = tuple(sum(1 << p for p in line) for line in LINES if not line & BEFORE)
    values = tuple(1 << p for p in VARIABLES)
    flags = bytearray(TOTAL)
    counts = [0, 0, 0, 0]
    index = 0
    for k in range(2, 115):
        for j in range(1, k):
            for i in range(j):
                x = base | values[i] | values[j] | values[k]
                four, kind, tails = False, 0, []
                for line in live:
                    n = (line & x).bit_count()
                    if n == 5:
                        kind = 1
                        break
                    if n == 4:
                        four = True
                    elif n == 3:
                        tails.append(line & ~x)
                if kind != 1:
                    if four:
                        kind = 2
                    elif any(a != b and a & b for pos, a in enumerate(tails)
                             for b in tails[:pos]):
                        kind = 3
                flags[index] = kind
                counts[kind] += 1
                index += 1
    assert index == TOTAL and counts == [246510, 1, 388, 6]
    assert {i for i, flag in enumerate(flags) if flag == 1} == EXCLUDED
    return bytes(flags)

def initial_x6():
    """All6551 quiet starts with31free, before actual O6=31."""
    seen = 0
    excluded = []
    for j in range(1, 115):
        for i in range(j):
            x = BASE | {VARIABLES[i], VARIABLES[j]}
            kind = status(x, O5)
            if kind["kind"] != "quiet":
                assert kind["kind"] == "four" and len(kind["holes"]) == 1
                excluded.append((tuple(sorted(x-BASE)), kind["holes"][0]))
                continue
            assert len(x) == 6 and not x & O5 and 31 not in x
            seen += 1
            yield frozenset(x)
    assert seen == 6551
    assert set(excluded) == {((26,52),78), ((26,78),52),
                            ((52,78),26), ((61,121),31)}
