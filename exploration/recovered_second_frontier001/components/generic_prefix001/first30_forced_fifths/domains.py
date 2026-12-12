"""Independent exact roots and the canonical-to-actual board permutation."""
if not __debug__:
    raise RuntimeError('Assertions required')
from itertools import combinations, product
from pathlib import Path
import hashlib
import json

HERE = Path(__file__).resolve().parent
ROOT = next(p for p in HERE.parents if (p/'ordinary-5x5x5/FiveCube/Board.lean').is_file())
CASE = ROOT/'ordinary-5x5x5'
BOARD = frozenset(range(125))
BASE = frozenset((30, 93))
BEFORE = frozenset((0, 31, 62, 124))
OLD_BASE = frozenset((1, 120))
OLD_BEFORE = frozenset((4, 33, 62, 91))
RANK = (1, 4, 2, 0, 3)
MOTION = tuple(25*RANK[p//25]+5*RANK[p//5 % 5]+4-RANK[p % 5] for p in range(125))
PULL = tuple(MOTION.index(p) for p in range(125))
CARRIERS = (frozenset((5, 30, 55, 80, 105)), frozenset((25, 30, 35, 40, 45)))
ROOTS = {BASE | (line-{h}): h for line in CARRIERS for h in line-{30}}
assert len(ROOTS) == 8


def encoded(value):
    return (json.dumps(value, sort_keys=True, separators=(',', ':'), allow_nan=False)+'\n').encode()


def meta(path):
    digest = hashlib.sha256(); size = 0
    with Path(path).open('rb') as stream:
        for part in iter(lambda: stream.read(1 << 20), b''):
            digest.update(part); size += len(part)
    return {'bytes': size, 'sha256': digest.hexdigest()}


def unique_object(items):
    result = {}
    for key, value in items:
        assert key not in result, ('Duplicate JSON key', key)
        result[key] = value
    return result


def read(path):
    raw = Path(path).read_bytes()
    assert len(raw) <= 4 << 20
    return json.loads(raw, object_pairs_hook=unique_object,
                      parse_constant=lambda value: (_ for _ in ()).throw(ValueError(value)))


def cells(raw, size=None):
    assert isinstance(raw, (list, tuple, set, frozenset))
    assert all(type(p) is int and p in BOARD for p in raw)
    result = frozenset(raw)
    assert len(result) == len(raw) and (size is None or len(result) == size)
    return result


def image(raw):
    return frozenset(MOTION[p] for p in raw)


def pull(raw):
    return frozenset(PULL[p] for p in raw)


def lines():
    result = set()
    for start in product(range(5), repeat=3):
        for step in product((-1, 0, 1), repeat=3):
            if next((v for v in step if v), 0) != 1:
                continue
            if all(0 <= start[j]+4*step[j] < 5 for j in range(3)):
                result.add(frozenset(sum((start[j]+t*step[j])*(25, 5, 1)[j]
                                        for j in range(3)) for t in range(5)))
    assert len(result) == 109 and all(len(a & b) <= 1 for a, b in combinations(result, 2))
    return tuple(sorted(result, key=lambda e: tuple(sorted(e))))


LINES = lines()


def won(x):
    return any(e <= x for e in LINES)


def holes(x, o):
    return frozenset(next(iter(e-x)) for e in LINES if not e & o and len(e & x) == 4)


def entry(x5, before_o4):
    x, o = cells(x5, 5), cells(before_o4, 4)
    assert o == BEFORE and x in ROOTS and not x & o and not won(x)
    h = ROOTS[x]
    assert holes(x, o) == {h} and h in BOARD-x-o
    return x, h
