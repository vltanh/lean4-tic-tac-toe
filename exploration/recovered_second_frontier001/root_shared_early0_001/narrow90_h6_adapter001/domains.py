"""The114 ordinary H6 starts consuming the completed narrow force90 H7 frame."""
if not __debug__:
    raise RuntimeError("Assertions required")
from itertools import combinations, product
from math import comb
from pathlib import Path
import hashlib
import json

HERE=Path(__file__).resolve().parent
ROOT=next(p for p in HERE.parents if (p/"ordinary-5x5x5/FiveCube/Board.lean").is_file())
CASE=ROOT/"ordinary-5x5x5"
BOARD=frozenset(range(125))
BASE=frozenset((0,1,30,60,120))
BEFORE=frozenset((4,31,33,62,91))
AFTER=BEFORE|{90}
VARIABLES=tuple(sorted(BOARD-BASE-AFTER))
RANK={p:i for i,p in enumerate(VARIABLES)}
ROOTS,INTERFACES,CHILDREN=114,12882,6441
EXPECTED_HANDOFF_SHA256="fe064a142a7c8c5093a69dfd85d5ba0505fb148dfef33c7e0d19d05b82c64869"
EXPECTED_FINITE_SHA256="778ec8fb79112248cdcdf2b058ea2b974ae4cdd5afc8bbeed50f0878ef5332d7"
EXPECTED_ADMISSION={"bytes":3488,"sha256":"535b59d68eb3e985b11096f95b37a5e0534769fdc86be1b2496060b116ab5cef"}
EXPECTED_INTERFACES={"bytes":209431,"sha256":"b0fd7ba968b178fcea95003f495ea54ad11d5352d0357eaff31a70703f2a8d11"}
EXPECTED_MULTIPLICITY={"bytes":6441,"sha256":"c06c6a64060c5b6e2e4f581f3ef8e4bddd6ad3b8dec069f9d28c96c8ed49cb07"}
assert len(VARIABLES)==ROOTS and comb(ROOTS,2)==CHILDREN and ROOTS*113==INTERFACES

def encoded(value):
    return (json.dumps(value,sort_keys=True,separators=(",",":"),allow_nan=False)+"\n").encode()

def cells(raw):
    assert isinstance(raw,(list,tuple,set,frozenset))
    assert all(type(p) is int and p in BOARD for p in raw)
    x=frozenset(raw)
    assert len(x)==len(raw)
    return x

def lines():
    result=set()
    for direction in product((-1,0,1),repeat=3):
        if next((v for v in direction if v),0)!=1:
            continue
        for start in product(range(5),repeat=3):
            if all(0<=start[j]+4*direction[j]<5 for j in range(3)):
                result.add(frozenset(sum((start[j]+k*direction[j])*(25,5,1)[j] for j in range(3))
                                     for k in range(5)))
    assert len(result)==109 and all(len(a&b)<=1 for a,b in combinations(result,2))
    return tuple(sorted(result,key=lambda e:tuple(sorted(e))))
LINES=lines()

def won(raw):
    x=cells(raw)
    return any(edge<=x for edge in LINES)

def holes(raw_x,raw_o):
    x,o=cells(raw_x),cells(raw_o)
    assert not x&o
    return frozenset(next(iter(edge-x)) for edge in LINES if not edge&o and len(edge&x)==4)

def admits(raw):
    x=cells(raw)
    return len(x)==6 and BASE<=x and not x&AFTER and not won(x)

def parent_index(x):
    base=frozenset((0,1,120))
    rank={p:i for i,p in enumerate(sorted(BOARD-base-BEFORE))}
    return sum(comb(rank[p],j) for j,p in enumerate(sorted(x-base),1))

def positions():
    for v in VARIABLES:
        x=BASE|{v}
        assert admits(x) and holes(x,BEFORE)=={90} and not holes(x,AFTER)
        yield parent_index(x),x,v

def child_index(raw):
    x=cells(raw)
    assert len(x)==7 and BASE<=x and not x&AFTER
    ranks=sorted(RANK[p] for p in x-BASE)
    assert len(ranks)==2
    return ranks[0]+comb(ranks[1],2)

def frame():
    return {"base_x6":sorted(BASE),"before_o5":sorted(BEFORE),"reply_o6":90,
            "raw_H6":115,"admitted_H6":ROOTS,"legal_X7_interfaces":INTERFACES,
            "child_H7":CHILDREN,"each_child_multiplicity":2,
            "local_H6_only":True,"whole_H6_router_complete":False}

def child_frame():
    return {"name":"force90","base_x":sorted(BASE),"before_o":sorted(AFTER),
            "degree":2,"variables":list(VARIABLES),"raw":CHILDREN}

def geometry():
    parents=[];interfaces=[];multiplicity=bytearray(CHILDREN)
    for index,x,v in positions():
        assert not won(x) and not won(AFTER) and holes(x,BEFORE)=={90}
        parents.append([index,sorted(x),v])
        n=0
        for xp in sorted(BOARD-x-AFTER):
            xx=x|{xp}
            assert not won(xx) and not holes(xx,AFTER)
            child=child_index(xx)
            interfaces.append([index,xp,child]);multiplicity[child]+=1;n+=1
        assert n==113
    meta=lambda raw:{"bytes":len(raw),"sha256":hashlib.sha256(raw).hexdigest()}
    assert meta(encoded(parents))==EXPECTED_ADMISSION
    assert meta(encoded(interfaces))==EXPECTED_INTERFACES
    assert meta(multiplicity)==EXPECTED_MULTIPLICITY and set(multiplicity)=={2}
    return {"format":"NARROW90-H6-GEOMETRY-COMPLETE-V1","frame":frame(),
            "admission":EXPECTED_ADMISSION,"interfaces":EXPECTED_INTERFACES,
            "multiplicity":EXPECTED_MULTIPLICITY,"all_after_O6_and_X7_nonwinning":True,
            "all_starts_have_unique_winning_hole90":True,"all_X7_quiet":True,
            "excluded_X6_win":[0,1,30,60,90,120],
            "finite_child_index":14,
            "finite_parent_interfaces":[row for row in interfaces if row[2]==14]}
