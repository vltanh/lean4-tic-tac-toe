"""Independent geometry for the two last4 primary frames."""
if not __debug__:
    raise RuntimeError("Assertions required.")
from bisect import bisect_right
from functools import lru_cache
from itertools import combinations, product
from math import comb
from pathlib import Path

ROOT = next(p for p in Path(__file__).resolve().parents
            if (p/"ordinary-5x5x5/FiveCube/Board.lean").is_file())
CASE = ROOT/"ordinary-5x5x5"
BOARD = frozenset(range(125))
TOTAL = 246905
QUIET = 246849
FORCED = 56
CHOOSE = {k: tuple(comb(i,k) for i in range(116)) for k in (2,3)}

def lines():
    answer = set()
    for direction in product((-1,0,1), repeat=3):
        if next((v for v in direction if v),0) != 1:
            continue
        for start in product(range(5), repeat=3):
            if all(0 <= a+4*d < 5 for a,d in zip(start,direction)):
                answer.add(frozenset(sum((start[j]+t*direction[j])*(25,5,1)[j]
                                          for j in range(3)) for t in range(5)))
    assert len(answer) == 109
    return tuple(sorted(answer,key=lambda e:tuple(sorted(e))))
LINES = lines()
BITS = tuple(sum(1<<p for p in line) for line in LINES)

@lru_cache(maxsize=128)
def live_lines(ob):
    return tuple(e for e in BITS if not e & ob)

def status(x,o):
    x,o = frozenset(x),frozenset(o)
    assert not x & o
    xb,ob = sum(1<<p for p in x),sum(1<<p for p in o)
    holes,tails = set(),[]
    for line in live_lines(ob):
        n = (line & xb).bit_count()
        if n == 5:
            return {"kind":"X_win","holes":[]}
        if n == 4:
            holes.add((line & ~xb).bit_length()-1)
        elif n == 3:
            tails.append(line & ~xb)
    if holes:
        return {"kind":"four","holes":sorted(holes)}
    fork = any(a != b and a & b for i,a in enumerate(tails) for b in tails[:i])
    return {"kind":"fork" if fork else "quiet","holes":[]}

class Frame:
    def __init__(self,ghost):
        assert type(ghost) is int and ghost in (41,83)
        self.ghost = ghost
        self.base = frozenset((0,1,4,ghost))
        self.before = frozenset((3,20,33,62,104,124-ghost))
        self.variables = tuple(sorted(BOARD-self.base-self.before))
        self.rank = {p:i for i,p in enumerate(self.variables)}
        assert len(self.base) == 4 and len(self.before) == 6
        assert not self.base & self.before and len(self.variables) == 115
        assert comb(115,3) == TOTAL

    def decode(self,index):
        assert type(index) is int and 0 <= index < TOTAL
        k = bisect_right(CHOOSE[3],index)-1
        rest = index-CHOOSE[3][k]
        j = bisect_right(CHOOSE[2],rest,0,k)-1
        i = rest-CHOOSE[2][j]
        assert 0 <= i < j < k < 115
        return self.base | {self.variables[t] for t in (i,j,k)}

    def index_of(self,x):
        x = frozenset(x)
        assert len(x) == 7 and self.base <= x and not x & self.before
        i,j,k = sorted(self.rank[p] for p in x-self.base)
        return i+comb(j,2)+comb(k,3)

    def classify(self):
        flags = bytearray(TOTAL)
        counts = [0,0,0,0]
        for index in range(TOTAL):
            x = self.decode(index)
            assert self.index_of(x) == index
            result = status(x,self.before)
            kind = {"quiet":0,"X_win":1,"four":2,"fork":3}[result["kind"]]
            assert len(result["holes"]) <= 1
            flags[index] = kind
            counts[kind] += 1
        assert counts == [QUIET,0,FORCED,0], counts
        return bytes(flags)

    def initial_x6(self):
        seen = 0
        for pair in combinations(self.variables,2):
            x = self.base | set(pair)
            assert status(x,self.before)["kind"] == "quiet"
            seen += 1
            yield frozenset(x)
        assert seen == 6555
