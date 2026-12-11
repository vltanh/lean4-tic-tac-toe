"""Exact original early104 frames and compact colex indices."""
if not __debug__:
    raise RuntimeError("Assertions required")
from functools import lru_cache
from itertools import product
from math import comb
from pathlib import Path
import hashlib
import json

HERE = Path(__file__).resolve().parent
ROOT = next(p for p in HERE.parents if (p/"ordinary-5x5x5/FiveCube/Board.lean").is_file())
CASE = ROOT/"ordinary-5x5x5"
BOARD = frozenset(range(125))
H7_TOTAL = 6441
MAIN_TOTAL = 234136
OWN100_TOTAL = 6216
MAIN_WINS = frozenset({55796,58307})
FORCED_HOLES = frozenset({26,29,52,54,78,79})


def cells(raw):
    assert isinstance(raw,(list,tuple,set,frozenset))
    assert all(type(p) is int and p in BOARD for p in raw)
    result = frozenset(raw)
    assert len(result) == len(raw)
    return result


def encoded(value):
    return (json.dumps(value,sort_keys=True,separators=(",",":"),allow_nan=False)+"\n").encode()


def unique(pairs):
    result = {}
    for key,value in pairs:
        if key in result:
            raise ValueError("Duplicate JSON key")
        result[key] = value
    return result


def read(path):
    path = Path(path)
    assert path.stat().st_size <= 8<<20
    def bad(value):
        raise ValueError("Nonfinite JSON value")
    return json.loads(path.read_text(),object_pairs_hook=unique,parse_constant=bad)


def meta(path):
    path = Path(path)
    digest = hashlib.sha256()
    with path.open("rb") as stream:
        for part in iter(lambda:stream.read(1<<20),b""):
            digest.update(part)
    return {"bytes":path.stat().st_size,"sha256":digest.hexdigest()}


def generate_lines():
    result = set()
    for direction in product((-1,0,1),repeat=3):
        if next((v for v in direction if v),0) != 1:
            continue
        for start in product(range(5),repeat=3):
            if all(0 <= start[j]+4*direction[j] < 5 for j in range(3)):
                result.add(frozenset(sum((start[j]+k*direction[j])*(25,5,1)[j]
                                         for j in range(3)) for k in range(5)))
    assert len(result) == 109
    return tuple(sorted(result,key=lambda e:tuple(sorted(e))))


LINES = generate_lines()
LINE_BITS = tuple(sum(1<<p for p in line) for line in LINES)


def won(x):
    if len(x) < 5:
        return False
    bits = sum(1<<p for p in x)
    return any(e & bits == e for e in LINE_BITS)


def holes(x,o):
    return frozenset(next(iter(line-x)) for line in LINES
                     if not line&o and len(line&x) == 4)


def colex(n,degree):
    if degree == 0:
        yield ()
        return
    for last in range(degree-1,n):
        for prefix in colex(last,degree-1):
            yield prefix+(last,)


def decode_positions(index,n,degree):
    assert type(index) is int and 0 <= index < comb(n,degree)
    if degree == 0:
        assert index == 0
        return ()
    last = degree-1
    while last+1 < n and comb(last+1,degree) <= index:
        last += 1
    rest = index-comb(last,degree)
    return decode_positions(rest,last,degree-1)+(last,)


class Frame:
    def __init__(self,ghost):
        assert type(ghost) is int and ghost in (63,123)
        self.ghost = ghost
        self.base = frozenset({0,1,4,104,ghost})
        self.before = frozenset({3,20,33,62,93,186-ghost})
        self.variables = tuple(sorted(BOARD-self.base-self.before))
        assert len(self.base) == 5 and len(self.before) == 6 and not self.base&self.before
        assert len(self.variables) == 114
        self.positions = {p:i for i,p in enumerate(self.variables)}
        self.main_before = self.before|{100}
        self.main_variables = tuple(sorted(BOARD-self.base-self.main_before))
        self.main_positions = {p:i for i,p in enumerate(self.main_variables)}
        self.own_base = self.base|{100}
        self.own_before = self.before|{91}
        self.own_variables = tuple(sorted(BOARD-self.own_base-self.own_before))
        self.own_positions = {p:i for i,p in enumerate(self.own_variables)}
        assert len(self.main_variables) == 113 and len(self.own_variables) == 112

    def h6(self,raw):
        x = cells(raw)
        assert len(x) == 6 and self.base < x and not x&self.before
        assert not won(x) and not holes(x,self.before)
        return x

    def h7(self,raw):
        x = cells(raw)
        assert len(x) == 7 and self.base < x and not x&self.before
        assert not won(x)
        return x

    def h7_index(self,raw):
        x = self.h7(raw)
        i,j = sorted(self.positions[p] for p in x-self.base)
        index = i+comb(j,2)
        assert 0 <= index < H7_TOTAL
        return index

    def decode7(self,index):
        i,j = decode_positions(index,114,2)
        x = self.base|{self.variables[i],self.variables[j]}
        assert self.h7_index(x) == index
        return x

    def main_index(self,raw):
        x = cells(raw)
        assert len(x) == 8 and self.base < x and not x&self.main_before
        i,j,k = sorted(self.main_positions[p] for p in x-self.base)
        index = i+comb(j,2)+comb(k,3)
        assert 0 <= index < MAIN_TOTAL
        return index

    def own_index(self,raw):
        x = cells(raw)
        assert len(x) == 8 and self.own_base < x and not x&self.own_before
        i,j = sorted(self.own_positions[p] for p in x-self.own_base)
        index = i+comb(j,2)
        assert 0 <= index < OWN100_TOTAL
        return index


@lru_cache(maxsize=2)
def frame(ghost):
    return Frame(ghost)
