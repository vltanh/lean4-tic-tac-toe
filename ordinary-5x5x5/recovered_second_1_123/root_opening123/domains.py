"""Finite new-third routing for second123; source completeness is separate."""
if not __debug__:
    raise RuntimeError('Assertions must remain enabled')
from itertools import product
from pathlib import Path
import hashlib
import json

HERE = Path(__file__).resolve().parent
ROOT = next(p for p in HERE.parents if (p/'ordinary-5x5x5/FiveCube/Board.lean').is_file())
BOARD = frozenset(range(125))
X2 = frozenset((1,123))
O2 = frozenset((31,62))
PRIOR_THIRDS = frozenset((0,120,124))
NEW_THIRDS = BOARD-X2-O2-PRIOR_THIRDS
assert len(NEW_THIRDS) == 118
NORMAL_O4 = O2 | {0,124}
EARLY124_O4 = O2 | {0,120}
A = X2 | {93}
NORMAL_O5 = NORMAL_O4 | {33}


def lines():
    result = set()
    for delta in product((-1,0,1), repeat=3):
        if not any(delta):
            continue
        starts = [range(5) if t == 0 else (0,) if t == 1 else (4,) for t in delta]
        for start in product(*starts):
            result.add(frozenset(sum((start[j]+i*delta[j])*(25,5,1)[j]
                                    for j in range(3)) for i in range(5)))
    assert len(result) == 109
    return tuple(sorted(result, key=lambda x: tuple(sorted(x))))


LINES = lines()
MASKS = tuple(sum(1 << p for p in line) for line in LINES)
RANK = (4,1,2,3,0)
TRANSPORT = tuple(25*RANK[p//25]+5*RANK[p//5%5]+4-RANK[p%5] for p in range(125))
assert all(TRANSPORT[TRANSPORT[p]] == p for p in BOARD)
assert {frozenset(TRANSPORT[p] for p in line) for line in LINES} == set(LINES)
assert frozenset(TRANSPORT[p] for p in (33,62)) == O2
PRIOR_CANONICAL = {0:frozenset((1,120,123)),
                   120:frozenset((0,1,123)),124:frozenset((1,4,123))}
assert all(frozenset(TRANSPORT[p] for p in x) == X2 | {a}
           for a,x in PRIOR_CANONICAL.items())


def cells(value, size=None):
    assert isinstance(value, (tuple,list,set,frozenset))
    assert all(type(p) is int and p in BOARD for p in value)
    x = frozenset(value)
    assert len(x) == len(value) and (size is None or len(x) == size)
    return x


def won(x):
    return any(line <= x for line in LINES)


def holes(x,o):
    return frozenset(next(iter(line-x)) for line in LINES
                     if not line&o and len(line&x) == 4)


def fourth_reply(a,b):
    assert type(a) is int and a in NEW_THIRDS
    x3, o3 = X2 | {a}, O2 | {0}
    assert type(b) is int and b in BOARD-x3-o3
    q, route = (120,'early124') if b == 124 else (124,'normal')
    x, o = x3 | {b}, o3 | {q}
    assert q not in x|o3 and not won(x)
    assert o == (EARLY124_O4 if route == 'early124' else NORMAL_O4)
    return q, route


def fifth_route(raw):
    x = cells(raw,5)
    assert X2 <= x and not x&NORMAL_O4 and x&NEW_THIRDS
    assert not won(x)
    if 93 not in x:
        assert won(NORMAL_O4 | {93})
        return 'actual_OWIN', 93
    if 33 in x:
        return 'early33', None
    assert not holes(x,NORMAL_O4) or holes(x,NORMAL_O4) == {33}
    return 'normal_x6', 33


def sixth_route(raw):
    x = cells(raw,6)
    assert A <= x and not x&NORMAL_O5 and not won(x)
    return 'early91' if 91 in x else 'normal'


def encoded(value):
    return (json.dumps(value, sort_keys=True, separators=(',',':'), allow_nan=False)+'\n').encode()


def meta(path):
    raw = Path(path).read_bytes()
    return {'bytes':len(raw), 'sha256':hashlib.sha256(raw).hexdigest()}
