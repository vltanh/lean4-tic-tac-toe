"""Exact main100 H8 frames and independent geometric classification."""
if not __debug__:
    raise RuntimeError('Assertions are required.')
from itertools import product
from math import comb
from pathlib import Path

HERE = Path(__file__).resolve().parent
ROOT = next(p for p in HERE.parents if (p/'ordinary-5x5x5/FiveCube/Board.lean').is_file())
CASE = ROOT/'ordinary-5x5x5'
BOARD = frozenset(range(125))
TOTAL = comb(113,3)


def lines():
    answer = set()
    for direction in product((-1,0,1),repeat=3):
        if next((a for a in direction if a),0) != 1: continue
        for start in product(range(5),repeat=3):
            if all(0 <= start[j]+4*direction[j] < 5 for j in range(3)):
                answer.add(frozenset(sum((start[j]+k*direction[j])*(25,5,1)[j]
                                         for j in range(3)) for k in range(5)))
    assert len(answer) == 109
    return tuple(sorted(answer,key=lambda e:tuple(sorted(e))))


LINES = lines()


def frame(ghost):
    assert type(ghost) is int and ghost in (63,123)
    base = frozenset({0,1,4,104,ghost})
    before = frozenset({3,20,33,62,93,186-ghost,100})
    variables = tuple(sorted(BOARD-base-before))
    assert len(variables) == 113
    return base,before,variables


def index_of(ghost,x):
    base,before,variables = frame(ghost)
    x = frozenset(x)
    assert len(x) == 8 and base <= x and not x&before
    a,b,c = sorted(variables.index(p) for p in x-base)
    return a+comb(b,2)+comb(c,3)


def decode(ghost,index):
    assert type(index) is int and 0 <= index < TOTAL
    base,before,variables = frame(ghost)
    k = 2
    while comb(k+1,3) <= index: k += 1
    rest = index-comb(k,3)
    j = 1
    while comb(j+1,2) <= rest: j += 1
    i = rest-comb(j,2)
    assert 0 <= i < j < k < 113
    return base | {variables[i],variables[j],variables[k]}


def classify(ghost):
    base,before,variables = frame(ghost)
    bb = sum(1<<p for p in base)
    live = tuple(sum(1<<p for p in e) for e in LINES if not e&before)
    values = tuple(1<<p for p in variables)
    flags,counts,index = bytearray(TOTAL),[0,0,0,0],0
    for k in range(2,113):
        for j in range(1,k):
            for i in range(j):
                x = bb|values[i]|values[j]|values[k]
                four,kind,tails = False,0,[]
                for e in live:
                    n = (e&x).bit_count()
                    if n == 5: kind=1;break
                    if n == 4: four=True
                    elif n == 3: tails.append(e&~x)
                if kind != 1:
                    if four: kind=2
                    elif any(a != b and a&b for pos,a in enumerate(tails) for b in tails[:pos]): kind=3
                flags[index]=kind;counts[kind]+=1;index+=1
    assert index == TOTAL and counts == [233416,2,712,6]
    assert [i for i,v in enumerate(flags) if v==1] == [55796,58307]
    return bytes(flags)


WINS=frozenset({55796,58307})
REQUIRED=TOTAL-len(WINS)
WIN=0xffffffff

def status(x,o):
    x,o=frozenset(x),frozenset(o)
    holes=set();tails=[]
    for line in LINES:
        if line&o:continue
        n=len(line&x)
        if n==5:return {'kind':'win','holes':[]}
        if n==4:holes.add(next(iter(line-x)))
        elif n==3:tails.append(line-x)
    assert len(holes)<=1
    if holes:return {'kind':'four','holes':sorted(holes)}
    if any(a!=b and a&b for j,a in enumerate(tails) for b in tails[:j]):
        return {'kind':'fork','holes':[]}
    return {'kind':'quiet','holes':[]}

class Frame:
    def __init__(self,ghost):
        self.ghost=ghost
        self.base,self.before,self.variables=frame(ghost)
        self.positions={p:i for i,p in enumerate(self.variables)}
    def index_of(self,raw):
        x=frozenset(raw)
        assert len(x)==len(raw)==8 and self.base<=x and not x&self.before
        i,j,k=sorted(self.positions[p] for p in x-self.base)
        result=i+comb(j,2)+comb(k,3)
        assert 0<=result<TOTAL
        return result
    def decode(self,index):return decode(self.ghost,index)
    def classify(self):return classify(self.ghost)
