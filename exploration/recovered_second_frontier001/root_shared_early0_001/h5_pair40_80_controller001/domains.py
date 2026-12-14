"""Literal H5 pair40/80; the additional52 H6 premise remains unbound."""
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
SELECTED=(40,80)
ROOTS=tuple(BASE|{p} for p in SELECTED)
ROLES=("o30","o30_3100","o30_362","o30_184","o30_52","narrow90")
ROLE_COUNTS={"o30":48,"o30_3100":138,"o30_362":28,"o30_184":4,"o30_52":10,"narrow90":2}
O30_3100_INDICES=frozenset((26830,26838,26839,26840,26841,26843,26845,26850,26851,26852,26853,26854,26855,26856,26860,26861,26862,26863,26864,26973,27011,27090,27173,27305,27351,27446,27495,27545,27648,27701,29240,34029,35740,43184,45200,47280,49425,51636,53914,56260,58675,61160,63716,66309,66311,66312,66313,66314,66315,66317,66318,66320,66321,66322,66323,66324,66325,66326,66330,66339,66340,66342,66343,66347,66348,66349,66350,66352,66355,66356,66357,66358,66359,66360,66361,66362,66363,66419,66590,66649,66770,66895,66959,67024,67090,67294,67435,74670,75906,77596,78832,80599,81835,83680,84916,90080,100290,101526,103860,105096,111256,112492,115084,116320,119000,120236,123005,131286,145636,148960,150196,153616,158369,159605,168170,169406,178371,179607,183624,184860,188980,190216,194440,195676,201241,205676,206912,211454,212690,217340,218576,224571,235656,236892,241984,243220,248425,249661,))
O30_362_INDICES=frozenset((26833,26834,26835,26844,26936,27050,27398,41231,66319,66332,66333,66334,66344,66346,66709,66832,67364,71820,73056,86840,93401,94637,127100,154852,230676,254980,256216,))
O30_184_INDICES=frozenset((37510,39340,88076,91316,))
O30_52_INDICES=frozenset((26832,26837,26842,26847,66331,66354,67225,128336,132522,229440,))
assert tuple(map(len,(O30_3100_INDICES,O30_362_INDICES,O30_184_INDICES,O30_52_INDICES)))==(138,27,4,10)
assert all(not a&z for a,z in combinations((O30_3100_INDICES,O30_362_INDICES,O30_184_INDICES,O30_52_INDICES),2))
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
    role="narrow90" if 30 in x else "o30_52" if index in O30_52_INDICES else "o30_184" if index in O30_184_INDICES else "o30_362" if index in O30_362_INDICES else "o30_3100" if index in O30_3100_INDICES else "o30"
    return role,index,90 if role=="narrow90" else 30
def frame():
    return {"base_x":sorted(BASE),"before_o4":sorted(BEFORE),"selected_X5":list(SELECTED),
        "selected_O5":O5,"selected_H5_roots":2,"legal_X6_interfaces":230,"local_H5_only":True}
