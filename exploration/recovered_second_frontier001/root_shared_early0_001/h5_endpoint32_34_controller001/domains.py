"""Two exact H5 boards, actual O5=91, and their completed H6 children."""
if not __debug__:raise RuntimeError("Assertions required")
import json
from itertools import combinations
from math import comb
from pathlib import Path
HERE=Path(__file__).resolve().parent
ROOT=next(p for p in HERE.parents if (p/"ordinary-5x5x5/FiveCube/Board.lean").is_file())
CASE=ROOT/"ordinary-5x5x5"
BOARD=frozenset(range(125))
BASE=frozenset((0,1,60,120))
BEFORE=frozenset((4,31,33,62))
O5=91
AFTER=BEFORE|{O5}
SELECTED=(32,34)
ROOTS=tuple(BASE|{p} for p in SELECTED)
ROLES=("o30","narrow90")
ROLE_COUNTS={"o30":228,"narrow90":2}
GLOBAL_BASE=frozenset((0,1,120))
GLOBAL_VARIABLES=tuple(sorted(BOARD-GLOBAL_BASE-AFTER))
GLOBAL_RANK={p:i for i,p in enumerate(GLOBAL_VARIABLES)}
def encoded(value):
    return (json.dumps(value,sort_keys=True,separators=(",",":"),allow_nan=False)+"\n").encode()
def cells(raw):
    assert isinstance(raw,(list,tuple,set,frozenset))
    assert all(type(p) is int and p in BOARD for p in raw)
    result=frozenset(raw);assert len(result)==len(raw)
    return result
def lines():
    result=set()
    for a,z in combinations(range(125),2):
        x=(a//25,a//5%5,a%5);y=(z//25,z//5%5,z%5)
        delta=tuple(y[j]-x[j] for j in range(3))
        if any(v%4 for v in delta):continue
        step=tuple(v//4 for v in delta)
        if all(-1<=v<=1 for v in step):
            result.add(frozenset(25*(x[0]+k*step[0])+5*(x[1]+k*step[1])+x[2]+k*step[2] for k in range(5)))
    assert len(result)==109
    return tuple(sorted(result,key=lambda row:tuple(sorted(row))))
LINES=lines()
def won(raw):
    x=cells(raw);return any(line<=x for line in LINES)
def holes(x,o):
    x,o=cells(x),cells(o);assert not x&o
    return {next(iter(line-x)) for line in LINES if not line&o and len(line&x)==4}
def global_index(raw):
    x=cells(raw);assert len(x)==6 and GLOBAL_BASE<=x and not x&AFTER
    i,j,k=sorted(GLOBAL_RANK[p] for p in x-GLOBAL_BASE)
    return i+comb(j,2)+comb(k,3)
def start(raw):
    x=cells(raw);assert x in ROOTS and len(x)==5 and not x&BEFORE
    assert O5 not in x|BEFORE and not won(x) and not won(BEFORE) and not won(AFTER)
    assert not holes(x,AFTER)
    return x
def route(x6):
    x=cells(x6);assert len(x)==6 and BASE<=x and any(root<=x for root in ROOTS)
    assert not x&AFTER and not won(x)
    role="narrow90" if 30 in x else "o30"
    return role,global_index(x),90 if role=="narrow90" else 30
def frame():
    return {"base_x":sorted(BASE),"before_o4":sorted(BEFORE),"selected_X5":list(SELECTED),
        "selected_O5":O5,"selected_H5_roots":2,"legal_X6_interfaces":230,"local_H5_only":True}
