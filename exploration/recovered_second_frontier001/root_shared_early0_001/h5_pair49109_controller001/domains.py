"""Two literal H5 boards with actual O5=91 and accepted H6 premises."""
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
SELECTED=(49,109)
ROOTS=tuple(BASE|{p} for p in SELECTED)
FIXED_ROLES=("o30","o30_3100","o30_184","o30_4")
ROLES=(*FIXED_ROLES,"narrow90")
EARLY_ROLES=()
SHARED_REACHED_VALUES=frozenset()
SHARED_SOURCE_VALUES=()
SHARED_FAMILIES=[]
MAX_REMAINING=115
ORDINARY_FIXTURES=282
FIXTURE_BATCHES=16
ROLE_COUNTS={"o30":172,"o30_3100":48,"o30_4":4,"narrow90":2,"o30_184":4}
ROOT_ROLE_COUNTS={int(k):v for k,v in {"49":{"o30":86,"o30_3100":24,"o30_4":2,"narrow90":1,"o30_184":2},"109":{"o30":86,"o30_3100":24,"o30_4":2,"narrow90":1,"o30_184":2}}.items()}
FIXED_INDICES={name:frozenset(values) for name,values in {"o30":[27181,27182,27183,27185,27186,27187,27188,27189,27192,27193,27195,27199,27200,27201,27202,27203,27205,27207,27209,27210,27211,27212,27213,27214,27216,27217,27218,27219,27220,27223,27269,27314,27455,27504,27554,27605,27710,29249,30789,32385,34038,35749,37519,39349,43193,45209,49434,51645,53923,56269,66353,69054,74679,80608,83689,86849,90089,96813,100299,103869,107524,115093,119009,123014,127109,135573,139944,144409,148969,153625,158378,163229,168179,173185,173186,173187,173189,173191,173192,173193,173196,173197,173198,173203,173204,173205,173206,173207,173209,173210,173211,173213,173214,173215,173216,173217,173219,173220,173221,173223,173225,173226,173227,173228,173229,173230,173231,173234,173235,173236,173237,173238,173295,173351,173408,173466,173525,173585,173646,173771,173835,173900,173966,174033,174101,174240,174456,174530,174605,174681,174758,174836,174915,174995,175076,175241,175325,175410,175496,175583,175671,175760,175850,176126,176220,176315,176411,176705,178380,182057,183633,187310,188989,194449,198126,200014,203691,205685,211463,215140,217349,221026,223344,227021,233126,235665,239342,241993,245670,248434,252111],"o30_3100":[27184,27190,27191,27194,27196,27197,27204,27206,27215,27224,27360,27407,27657,41240,47289,58684,61169,63725,71829,77605,93410,111265,173188,173190,173194,173195,173199,173200,173201,173208,173218,173222,173224,173232,173233,173239,173708,174170,174311,174383,175158,175941,176805,192666,209362,229449,254989,258666],"o30_184":[27221,27222,176508,176606],"o30_4":[27198,131295,173202,176033]}.items()}
EARLY_ROUTES={}
assert not EARLY_ROUTES and set(FIXED_INDICES)==set(FIXED_ROLES)
for _r in FIXED_ROLES:
    for _s in FIXED_ROLES:
        if _r!=_s:assert not FIXED_INDICES[_r]&FIXED_INDICES[_s]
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
    if index in EARLY_ROUTES:
        role,reply,_,_=EARLY_ROUTES[index]
    elif 30 in x:
        role,reply="narrow90",90
    else:
        roles=[role for role in FIXED_ROLES if index in FIXED_INDICES[role]]
        assert len(roles)==1,"Unlisted fixed-O30 handoff"
        role,reply=roles[0],30
    return role,index,reply
def frame():
    return {"base_x":sorted(BASE),"before_o4":sorted(BEFORE),"selected_X5":list(SELECTED),
        "selected_O5":O5,"selected_H5_roots":2,"legal_X6_interfaces":230,"local_H5_only":True,
        "rank_semantics":"actual_free_cells","max_start_remaining":MAX_REMAINING}
