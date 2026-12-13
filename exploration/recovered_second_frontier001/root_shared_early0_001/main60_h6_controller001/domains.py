"""Independent starting geometry for the restricted main60 H6 controller."""
if not __debug__:
    raise RuntimeError("Assertions required")
from bisect import bisect_right
from itertools import combinations
from math import comb
from pathlib import Path
import hashlib
import json

HERE=Path(__file__).resolve().parent
ROOT=next(p for p in HERE.parents if (p/"ordinary-5x5x5/FiveCube/Board.lean").is_file())
CASE=ROOT/"ordinary-5x5x5"
BOARD=frozenset(range(125))
BASE=frozenset((0,1,120))
BEFORE=frozenset((4,31,33,62,91))
AFTER=BEFORE|{60}
VARIABLES=tuple(sorted(BOARD-BASE-BEFORE))
RANK={p:i for i,p in enumerate(VARIABLES)}
CHILD_VARIABLES=tuple(sorted(BOARD-BASE-AFTER))
CHILD_RANK={p:i for i,p in enumerate(CHILD_VARIABLES)}
RAW,ROOTS,INTERFACES=260130,253416,28636008
CHILD_TOTAL,CHILD_NONWINNING=7160245,7160234
CHILD_WINS=frozenset((2623,3377,6479,2266403,2376494,2845283,2973187,3380219,5337058,5546245,7160244))
assert len(VARIABLES)==117 and comb(117,3)==RAW
assert len(CHILD_VARIABLES)==116 and comb(116,4)==CHILD_TOTAL
assert ROOTS*113==INTERFACES

def encoded(value):
    return (json.dumps(value,sort_keys=True,separators=(",",":"),allow_nan=False)+"\n").encode()

def cells(raw):
    assert isinstance(raw,(list,tuple,set,frozenset))
    assert all(type(p) is int and p in BOARD for p in raw)
    out=frozenset(raw);assert len(out)==len(raw)
    return out

def bits(raw):
    return sum(1<<p for p in raw)

def lines():
    result=set()
    for a,b in combinations(range(125),2):
        x=(a//25,a//5%5,a%5);y=(b//25,b//5%5,b%5)
        delta=tuple(y[j]-x[j] for j in range(3))
        if any(v%4 for v in delta):continue
        step=tuple(v//4 for v in delta)
        if all(-1<=v<=1 for v in step):
            result.add(frozenset(25*(x[0]+k*step[0])+5*(x[1]+k*step[1])
                                +x[2]+k*step[2] for k in range(5)))
    assert len(result)==109
    return tuple(sorted(result,key=lambda edge:tuple(sorted(edge))))

LINES=lines()
MASKS=tuple(map(bits,LINES))
LIVE=tuple(edge for edge in MASKS if not edge&bits(BEFORE))

def won(raw):
    mask=bits(cells(raw))
    return any(mask&edge==edge for edge in MASKS)

def holes(x,o):
    x,o=cells(x),cells(o);assert not x&o
    xb,ob=bits(x),bits(o)
    return frozenset((edge&~xb).bit_length()-1 for edge in MASKS
                     if not edge&ob and (edge&xb).bit_count()==4)

def admits(raw):
    x=cells(raw)
    return len(x)==6 and BASE<=x and not x&BEFORE and 60 not in x and not won(x) and holes(x,BEFORE)<={60}

def positions():
    index=0
    for k in range(2,117):
        for j in range(1,k):
            for i in range(j):
                assert index==i+comb(j,2)+comb(k,3)
                yield index,BASE|{VARIABLES[i],VARIABLES[j],VARIABLES[k]}
                index+=1
    assert index==RAW

def index_of(raw):
    x=cells(raw)
    assert len(x)==6 and BASE<=x and not x&BEFORE
    return sum(comb(RANK[p],k) for k,p in enumerate(sorted(x-BASE),1))

def child_index(raw):
    x=cells(raw)
    assert len(x)==7 and BASE<=x and not x&AFTER
    return sum(comb(CHILD_RANK[p],k) for k,p in enumerate(sorted(x-BASE),1))

def child_decode(index):
    assert type(index) is int and 0<=index<CHILD_TOTAL
    left=index;limit=116;ranks=[]
    for k in range(4,0,-1):
        values=tuple(comb(i,k) for i in range(117))
        value=bisect_right(values,left,0,limit)-1
        assert value>=k-1
        ranks.append(value);left-=comb(value,k);limit=value
    assert left==0
    return BASE|{CHILD_VARIABLES[p] for p in ranks}

def excluded_predecessors():
    result={}
    for index in sorted(CHILD_WINS):
        x=child_decode(index);assert won(x)
        for removed in sorted(x-BASE):
            predecessor=x-{removed}
            assert len(predecessor)==6 and not won(predecessor)
            assert holes(predecessor,BEFORE)=={removed} and removed!=60
            assert predecessor not in result
            result[predecessor]={"child_index":index,"removed":removed}
    assert len(result)==44
    return result

def frame():
    return {"base_x6":sorted(BASE),"before_o5":sorted(BEFORE),"reply_o6":60,
        "raw_H6":RAW,"admitted_H6":ROOTS,"legal_X7_interfaces":INTERFACES,
        "forced_60_roots":114,"retiming_roots_excluded":44,
        "whole_H6_router_complete":False,"local_H6_only":True}
