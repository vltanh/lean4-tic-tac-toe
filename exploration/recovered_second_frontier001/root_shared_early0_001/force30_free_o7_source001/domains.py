"""Exact free-O7 force30 H7 domain and its ordinary H6 predecessors."""
if not __debug__:raise RuntimeError("Assertions required")
from bisect import bisect_right
from itertools import combinations
from math import comb
from pathlib import Path

HERE=Path(__file__).resolve().parent
ROOT=next(p for p in HERE.parents if (p/"ordinary-5x5x5/FiveCube/Board.lean").is_file())
CASE=ROOT/"ordinary-5x5x5"
BOARD=frozenset(range(125))
BASE=frozenset((0,1,60,90,120))
O5=frozenset((4,31,33,62,91))
BEFORE=O5|{30}
VARIABLES=tuple(sorted(BOARD-BASE-BEFORE))
RANK={p:i for i,p in enumerate(VARIABLES)}
TOTAL,H6_ROOTS,INTERFACES=6441,114,12882
assert len(VARIABLES)==114 and comb(114,2)==TOTAL and 2*TOTAL==INTERFACES

def cells(raw):
    assert isinstance(raw,(list,tuple,set,frozenset))
    assert all(type(p) is int and p in BOARD for p in raw)
    out=frozenset(raw);assert len(out)==len(raw);return out

def bits(raw):return sum(1<<p for p in raw)

def lines():
    result=set()
    for a,b in combinations(range(125),2):
        x=(a//25,a//5%5,a%5);y=(b//25,b//5%5,b%5)
        delta=tuple(y[j]-x[j] for j in range(3))
        if any(p%4 for p in delta):continue
        step=tuple(p//4 for p in delta)
        if all(-1<=p<=1 for p in step):
            result.add(frozenset(25*(x[0]+k*step[0])+5*(x[1]+k*step[1])
                +x[2]+k*step[2] for k in range(5)))
    assert len(result)==109
    return tuple(sorted(result,key=lambda edge:tuple(sorted(edge))))
LINES=lines()
MASKS=tuple(map(bits,LINES))

def won(raw):
    x=bits(cells(raw));return any(x&edge==edge for edge in MASKS)

def holes(x,o):
    x,o=cells(x),cells(o);assert not x&o
    return frozenset(next(iter(edge-x)) for edge in LINES if not edge&o and len(edge&x)==4)

def live_max(x,o):
    x,o=cells(x),cells(o)
    return max((len(edge&x) for edge in LINES if not edge&o),default=0)

def classify(raw):
    x=cells(raw)
    if won(x):return 1
    hs=holes(x,BEFORE)
    if hs:return 2
    tails=[edge-x for edge in LINES if not edge&BEFORE and len(edge&x)==3]
    return 3 if any(a!=b and a&b for i,a in enumerate(tails) for b in tails[:i]) else 0

def positions():
    for j in range(1,114):
        for i in range(j):yield i+comb(j,2),BASE|{VARIABLES[i],VARIABLES[j]}

def index_of(raw):
    x=cells(raw);assert len(x)==7 and BASE<=x and not x&BEFORE
    i,j=sorted(RANK[p] for p in x-BASE)
    assert i<j;return i+comb(j,2)

def decode(index):
    assert type(index) is int and 0<=index<TOTAL
    j=bisect_right(tuple(comb(v,2) for v in range(115)),index)-1
    i=index-comb(j,2);assert 0<=i<j<114
    return BASE|{VARIABLES[i],VARIABLES[j]}

def admits_h6(raw):
    x=cells(raw)
    return len(x)==6 and BASE<=x and not x&BEFORE and not won(x) and holes(x,O5)=={30}

def h6_positions():
    for v in VARIABLES:
        x=BASE|{v};assert admits_h6(x)
        yield v,x

def frame():
    return {"name":"force30_free_o7","base_x":sorted(BASE),"before_o":sorted(BEFORE),
        "degree":2,"variables":list(VARIABLES),"raw":TOTAL}

def controller_frame():
    return {"base_x6":sorted(BASE),"before_o5":sorted(O5),"reply_o6":30,
        "admitted_H6":H6_ROOTS,"legal_X7_interfaces":INTERFACES,
        "H7_predecessor_multiplicity":2,"whole_H6_router_complete":False,"local_H6_only":True}

def census():
    counts=[0]*4;multiplicity=[0]*TOTAL;maximum=0
    for index,x in positions():
        assert index_of(x)==index and decode(index)==x
        counts[classify(x)]+=1;maximum=max(maximum,live_max(x,BEFORE))
    for _,x in h6_positions():
        for xp in sorted(BOARD-x-BEFORE):
            xx=x|{xp};assert not won(xx)
            multiplicity[index_of(xx)]+=1
    assert counts==[TOTAL,0,0,0] and maximum==3 and multiplicity==[2]*TOTAL
    return {"frame":frame(),"controller_frame":controller_frame(),"counts":counts,
        "max_live_X7":maximum,"X7_interfaces":sum(multiplicity),"multiplicity":2}
