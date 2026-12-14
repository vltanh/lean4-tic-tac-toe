"""Independent proof geometry for four recovered second123 small sources."""
if not __debug__:
    raise RuntimeError('Assertions required')
from itertools import product
from math import comb
from pathlib import Path

HERE = Path(__file__).resolve().parent
ROOT = next(p for p in HERE.parents if (p/'ordinary-5x5x5/FiveCube/Board.lean').is_file())
CASE = ROOT/'ordinary-5x5x5'
BOARD = frozenset(range(125))


def lines():
    result = set()
    for start in product(range(5), repeat=3):
        for direction in product((-1, 0, 1), repeat=3):
            if direction == (0, 0, 0):
                continue
            points = [tuple(start[k]+t*direction[k] for k in range(3)) for t in range(5)]
            if all(all(0 <= c < 5 for c in point) for point in points):
                result.add(frozenset(25*a+5*b+c for a,b,c in points))
    assert len(result) == 109
    return tuple(sorted(result, key=lambda line: tuple(sorted(line))))


LINES = lines()


def cells(raw):
    value = tuple(raw)
    assert all(type(p) is int and p in BOARD for p in value)
    assert len(value) == len(set(value))
    return frozenset(value)


def status(x, o):
    x,o = cells(x),cells(o)
    assert not x&o
    live = [line for line in LINES if not line&o]
    if any(line <= x for line in live):
        return {'kind':'X_win','holes':[]}
    holes = sorted({next(iter(line-x)) for line in live if len(line&x)==4})
    if holes:
        return {'kind':'four' if len(holes)==1 else 'double_four','holes':holes}
    tails = [line-x for line in live if len(line&x)==3]
    fork = any(a!=b and a&b for i,a in enumerate(tails) for b in tails[:i])
    return {'kind':'fork' if fork else 'quiet','holes':[]}


class Frame:
    def __init__(self,name):
        specs={
            'double123':((1,4,93,120,123),(0,31,33,62,91,124),2,6441),
            'endpoint':((1,4,33,93,120,123),(0,24,31,62,63,124),1,113),
            'midpoint':((1,33,63,93,123),(0,3,24,31,62,124),2,6441),
            'intercepted4':((1,4,33,93,123),(0,31,62,63,120,124),2,6441),
        }
        assert name in specs
        self.name=name;self.which=tuple(specs).index(name)
        base,before,self.degree,self.total=specs[name]
        self.base,self.before=frozenset(base),frozenset(before)
        self.variables=tuple(sorted(BOARD-self.base-self.before))
        self.order={p:i for i,p in enumerate(self.variables)}
        assert not self.base&self.before and len(self.before)==6
        assert len(self.base)+self.degree==7
        assert comb(len(self.variables),self.degree)==self.total

    def record(self):
        return {'name':self.name,'base_x':sorted(self.base),'before_o6':sorted(self.before),
                'variables':list(self.variables),'degree':self.degree,'total':self.total}

    def positions(self):
        if self.degree==1:
            for i,p in enumerate(self.variables):
                yield i,self.base|{p}
        else:
            for j in range(1,len(self.variables)):
                for i in range(j):
                    yield i+comb(j,2),self.base|{self.variables[i],self.variables[j]}

    def decode(self, index):
        assert type(index) is int and 0<=index<self.total
        if self.degree==1:
            return self.base|{self.variables[index]}
        j=1
        while comb(j+1,2)<=index:
            j+=1
        i=index-comb(j,2)
        assert 0<=i<j<len(self.variables)
        return self.base|{self.variables[i],self.variables[j]}

    def index_of(self, raw):
        x=cells(raw)
        assert len(x)==7 and self.base<=x and not x&self.before
        extra=sorted(self.order[p] for p in x-self.base)
        assert len(extra)==self.degree
        index=extra[0] if self.degree==1 else extra[0]+comb(extra[1],2)
        assert self.decode(index)==x
        return index

    def flags(self):
        out=bytearray(self.total)
        for i,x in self.positions():
            assert i==self.index_of(x) and status(x,self.before)=={'kind':'quiet','holes':[]}
        return bytes(out)



def won(x):
    x=cells(x)
    return any(line<=x for line in LINES)


def holes(x,o):
    x,o=cells(x),cells(o)
    assert not x&o
    return {next(iter(line-x)) for line in LINES if not line&o and len(line&x)==4}
