"""Independent exact geometry for the two small ordinary early90 sources."""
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
        assert name=='early100'
        self.name=name;self.which=0
        self.base=frozenset((0,1,91,100,120))
        self.before=frozenset((24,31,33,62,81,124))
        self.degree,self.total=2,6441
        self.variables=tuple(sorted(BOARD-self.base-self.before));assert len(self.variables)==114
        self.order={p:i for i,p in enumerate(self.variables)}
    def record(self):
        return {'name':self.name,'base_x':sorted(self.base),'before_o6':sorted(self.before),'variables':list(self.variables),'degree':2,'total':6441}
    def positions(self):
        for j in range(1,114):
            for i in range(j):yield i+comb(j,2),self.base|{self.variables[i],self.variables[j]}
    def decode(self,index):
        assert type(index)is int and 0<=index<6441
        j=1
        while comb(j+1,2)<=index:j+=1
        return self.base|{self.variables[index-comb(j,2)],self.variables[j]}
    def index_of(self,raw):
        x=cells(raw);assert len(x)==7 and self.base<=x and not x&self.before
        a,b=sorted(self.order[p] for p in x-self.base);index=a+comb(b,2)
        assert self.decode(index)==x;return index
    def flags(self):
        flags=bytearray(6441)
        for i,x in self.positions():
            assert self.index_of(x)==i
            st=status(x,self.before);assert st['kind'] in ('quiet','four')
            flags[i]=2 if st['kind']=='four' else 0
        assert flags.count(0)==6429 and flags.count(2)==12
        return bytes(flags)
    def replies(self,x):
        x=cells(x);assert self.index_of(x)>=0
        holes=status(x,self.before)['holes']
        if holes:return holes
        priority=(20,16,40,60,79,90,95,103,116,23,83,2,43,52,4)
        free=BOARD-x-self.before
        return [p for p in priority if p in free]+sorted(free-set(priority))
