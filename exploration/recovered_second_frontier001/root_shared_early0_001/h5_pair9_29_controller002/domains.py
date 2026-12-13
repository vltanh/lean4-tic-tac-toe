"""Exact H5 boards 9/29, actual O5=91, and four completed H6 children."""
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
SELECTED=(9,29)
ROOTS=tuple(BASE|{p} for p in SELECTED)
ROLES=("o30","o30_3100","o30_362","narrow90")
ROLE_COUNTS={"o30":84,"o30_3100":136,"o30_362":8,"narrow90":2}
O30_3100_INDICES=frozenset((26251,26252,26255,26262,26269,26277,26286,26296,26307,26319,26332,26346,26361,26451,26517,26541,26561,26564,26565,26566,26568,26569,26570,26571,26572,26573,26576,26577,26581,26582,26585,26676,26696,26706,26726,26789,26802,26822,26856,26907,26927,26964,26982,27002,27021,27061,27081,27102,27144,27164,27251,27276,27296,27322,27342,27369,27389,27417,27437,27466,27486,27516,27536,27619,27672,27692,34000,34020,35711,35731,37501,39331,41202,41222,43155,43175,45191,47251,47271,53885,53905,56231,56251,58666,61151,63687,63707,66315,71791,71811,74641,77567,77587,80570,80590,83651,83671,86811,90051,93372,93392,111227,111247,115055,115075,118971,122976,127071,127091,131257,148931,148951,153607,158340,158360,163211,168141,168161,178342,178362,183595,188951,188971,205647,205667,211425,211445,217331,223326,229411,229431,248396,248416,254951,254971,))
O30_362_INDICES=frozenset((26253,26254,26377,26574,26583,26584,58646,131277,))
assert len(O30_3100_INDICES)==135 and len(O30_362_INDICES)==8
assert not O30_3100_INDICES&O30_362_INDICES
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
    index=global_index(x)
    role="narrow90" if 30 in x else "o30_362" if index in O30_362_INDICES else "o30_3100" if index in O30_3100_INDICES else "o30"
    return role,index,90 if role=="narrow90" else 30
def frame():
    return {"base_x":sorted(BASE),"before_o4":sorted(BEFORE),"selected_X5":list(SELECTED),
        "selected_O5":O5,"selected_H5_roots":2,"legal_X6_interfaces":230,"local_H5_only":True}
