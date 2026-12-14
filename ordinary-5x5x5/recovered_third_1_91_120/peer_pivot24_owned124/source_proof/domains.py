"""Independent exact geometry for the proof-owned fixed-O7 pivot24 sources."""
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
    def __init__(self, marker):
        assert type(marker) is int and marker in (43,81,100)
        self.marker=self.which=marker;self.name='owned124_ghost'+str(marker)
        self.base=frozenset((1,91,120,124,marker))
        self.before=frozenset((0,24,31,33,62))|({43,81,100}-{marker})
        self.degree,self.total=2,6328
        self.target=6319 if marker==100 else 6322
        self.variables=tuple(sorted(BOARD-self.base-self.before))
        self.order={p:i for i,p in enumerate(self.variables)}
        assert len(self.variables)==113 and len(self.base)==5 and len(self.before)==7
    def record(self):
        return {'name':self.name,'marker':self.marker,'base_x':sorted(self.base),
                'fixed_o7':sorted(self.before),'variables':list(self.variables),
                'degree':2,'raw_positions':6328,'quiet_positions':self.target}
    def positions(self):
        for j in range(1,113):
            for i in range(j):yield i+comb(j,2),self.base|{self.variables[i],self.variables[j]}
    def decode(self,index):
        assert type(index) is int and 0<=index<self.total
        j=1
        while comb(j+1,2)<=index:j+=1
        i=index-comb(j,2);assert 0<=i<j<113
        return self.base|{self.variables[i],self.variables[j]}
    def index_of(self,raw):
        x=cells(raw);assert len(x)==7 and self.base<=x and not x&self.before
        a,b=sorted(self.order[p] for p in x-self.base)
        index=a+comb(b,2);assert self.decode(index)==x
        return index
    def flags(self):
        out=bytearray(self.total)
        for i,x in self.positions():
            assert i==self.index_of(x)
            result=status(x,self.before);assert result['kind'] in ('quiet','four')
            out[i]=2 if result['kind']=='four' else 0
        assert out.count(0)==self.target and out.count(2)==self.total-self.target
        return bytes(out)


def won(x):
    x=cells(x)
    return any(line<=x for line in LINES)


def holes(x,o):
    x,o=cells(x),cells(o)
    assert not x&o
    return {next(iter(line-x)) for line in LINES if not line&o and len(line&x)==4}
