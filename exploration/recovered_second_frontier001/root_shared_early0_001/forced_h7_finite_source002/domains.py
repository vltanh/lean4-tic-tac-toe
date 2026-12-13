"""Literal twenty-two-root ordinary forced-H7 domain."""
if not __debug__:raise RuntimeError("Assertions required")
from bisect import bisect_right
from itertools import combinations
from math import comb
from pathlib import Path

HERE=Path(__file__).resolve().parent
ROOT=next(p for p in HERE.parents if (p/"ordinary-5x5x5/FiveCube/Board.lean").is_file())
CASE=ROOT/"ordinary-5x5x5"
BOARD=frozenset(range(125))
BASE=frozenset((0,1,60,120))
O5=frozenset((4,31,33,62,91))
BEFORE=O5|{30}
VARIABLES=tuple(sorted(BOARD-BASE-BEFORE))
RANK={p:i for i,p in enumerate(VARIABLES)}
TOTAL=246905
INDICES=(748,753,1369,1438,1444,38578,42546,103098,104248,106877,108032,123740,140876,171301,181797,197571,198061,203431,203833,246791,246903,246904)
SHALLOW=(748,1369,1438,246903)
DEPTHS={i:1 if i in SHALLOW else 2 for i in INDICES}
assert len(VARIABLES)==115 and comb(115,3)==TOTAL and len(INDICES)==22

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

def index_of(raw):
    x=cells(raw);assert len(x)==7 and BASE<=x and not x&BEFORE
    i,j,k=sorted(RANK[p] for p in x-BASE)
    assert i<j<k;return i+comb(j,2)+comb(k,3)

def decode(index):
    assert type(index) is int and 0<=index<TOTAL
    k=bisect_right(tuple(comb(v,3) for v in range(116)),index)-1
    left=index-comb(k,3)
    j=bisect_right(tuple(comb(v,2) for v in range(116)),left)-1
    i=left-comb(j,2);assert 0<=i<j<k<115
    return BASE|{VARIABLES[i],VARIABLES[j],VARIABLES[k]}

def positions():
    for index in INDICES:
        x=decode(index);assert index_of(x)==index and not won(x) and not won(BEFORE)
        assert len(holes(x,BEFORE))==1
        yield index,x

def frame():
    return {"name":"alternate30_h7","base_x":sorted(BASE),"before_o":sorted(BEFORE),
        "degree":3,"variables":list(VARIABLES),"raw":TOTAL}

def statistics():
    return {"roots":22,"root_child_bindings":2442,"finite_nodes":139,
        "callbacks":15195,"terminals":15078,"pure_terminals":2442,
        "OWIN_terminals":12636,"max_remaining":2}

def scope():
    return {"frame":frame(),"literal_indices":list(INDICES),"positions":22,
        "local_H7_only":True,"complete_broad_H7_source":False,
        "whole_H6_router_complete":False,"ordinary_opening_complete":False,
        "concrete_Lean_instance":False}
