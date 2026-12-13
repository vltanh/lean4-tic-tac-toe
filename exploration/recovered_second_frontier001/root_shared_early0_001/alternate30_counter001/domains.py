"""Exact ordinary H7 counter domain and its two pending H8 child domains."""
if not __debug__:raise RuntimeError("Assertions required")
from itertools import product
from math import comb
from pathlib import Path

HERE=Path(__file__).resolve().parent
ROOT=next(p for p in HERE.parents if (p/"ordinary-5x5x5/FiveCube/Board.lean").is_file())
BOARD=frozenset(range(125))
BASE=frozenset((0,1,60,120))
BEFORE=frozenset((4,30,31,33,62,91))
VARIABLES=tuple(sorted(BOARD-BASE-BEFORE))
H8_VARIABLES=tuple(p for p in VARIABLES if p not in (32,34))
PARENT_RAW=246905
H8_RAW=234136
PARENTS=227864
ALL_COUNTER_PARENTS=234080
INTERFACES=PARENTS*111
OFF_COUNTER_WINS=PARENTS*110
PRIMARY="alternate30_counter32_h8"
ALTERNATE="alternate30_counter34_h8"
NAMES=(PRIMARY,ALTERNATE)
SWITCH_PARENTS=frozenset([8990,12895,13070,13077,71684,163084,164556,164603])
PRIMARY_EXCLUDED=frozenset([243,317,494,703,748,753,847,897,902,1369,1438,1444,7631,11151,11316,11321,27358,34903,35343,35747,35752,38621,44563,46686,51085,55253,66105,67883,95967,97071,97091,99571,100682,100701,114077,114447,115666,115686,115996,116011,118406,119648,119668,130735,132067,132088,153377,154803,154848,157207,159631,159651,161309,171399,186564,187044,187049,192209,192603,192607,227919,234024,234134,234135])
ALTERNATE_SELECTED=frozenset([7631,11151,11316,11321,66105,153377,154803,154848])

def build_lines():
    result=set()
    for direction in product((-1,0,1),repeat=3):
        if next((x for x in direction if x),0)!=1:continue
        for start in product(range(5),repeat=3):
            if all(0<=p+4*q<5 for p,q in zip(start,direction)):
                result.add(frozenset(sum((start[j]+k*direction[j])*(25,5,1)[j]
                                        for j in range(3)) for k in range(5)))
    assert len(result)==109
    return tuple(sorted(result,key=lambda e:tuple(sorted(e))))
LINES=build_lines()
assert len(VARIABLES)==115 and len(H8_VARIABLES)==113
assert comb(115,3)==PARENT_RAW and comb(113,3)==H8_RAW
assert len(PRIMARY_EXCLUDED)==64 and len(ALTERNATE_SELECTED)==8
assert ALTERNATE_SELECTED<=PRIMARY_EXCLUDED and len(SWITCH_PARENTS)==8

def cells(raw,size=None):
    assert isinstance(raw,(list,tuple,set,frozenset))
    assert all(type(p) is int and p in BOARD for p in raw)
    value=frozenset(raw)
    assert len(value)==len(raw) and (size is None or len(value)==size)
    return value

def won(x):return any(e<=x for e in LINES)
def holes(x,o):return {next(iter(e-x)) for e in LINES if not e&o and len(e&x)==4}

def rank(extra,variables):
    positions={p:i for i,p in enumerate(variables)}
    indices=sorted(positions[p] for p in extra)
    assert len(indices)==3
    return sum(comb(v,j+1) for j,v in enumerate(indices))

def decode(index,base,variables):
    assert type(index) is int and 0<=index<comb(len(variables),3)
    left=index;indices=[];upper=len(variables)-1
    for size in (3,2,1):
        while comb(upper,size)>left:upper-=1
        indices.append(upper);left-=comb(upper,size);upper-=1
    assert left==0
    return base|frozenset(variables[i] for i in indices)

def parent_index(raw):
    x=cells(raw,7)
    assert BASE<=x and not x&BEFORE
    return rank(x-BASE,VARIABLES)

def parent_decode(index):return decode(index,BASE,VARIABLES)

def admits(raw):
    x=cells(raw)
    return len(x)==7 and BASE<=x and not x&BEFORE and not x&{32,34,90} and not won(x) and not holes(x,BEFORE)

def route(raw):
    x=cells(raw,7);assert admits(x)
    return 34 if parent_index(x) in SWITCH_PARENTS else 32

def name_for_reply(q):
    assert type(q) is int and q in (32,34)
    return PRIMARY if q==32 else ALTERNATE

def forced_cell(name):
    assert name in NAMES
    return 34 if name==PRIMARY else 32

def before(name):
    assert name in NAMES
    return BEFORE|{32 if name==PRIMARY else 34}

def base(name):
    assert name in NAMES
    return BASE|{forced_cell(name)}

def h8_index(name,raw):
    x=cells(raw,8);bb=base(name);oo=before(name)
    assert bb<=x and not x&oo
    return rank(x-bb,H8_VARIABLES)

def h8_decode(name,index):return decode(index,base(name),H8_VARIABLES)

def selected(name,index,scope="without90"):
    assert name in NAMES and type(index) is int and 0<=index<H8_RAW
    assert scope in ("without90","all")
    chosen=index not in PRIMARY_EXCLUDED if name==PRIMARY else index in ALTERNATE_SELECTED
    return chosen and (scope=="all" or 90 not in h8_decode(name,index))

def target_count(name,scope="without90"):
    assert name in NAMES and scope in ("without90","all")
    return (227856 if scope=="without90" else 234072) if name==PRIMARY else 8

def frame(name):
    return {"name":name,"base_x":sorted(base(name)),"before_o":sorted(before(name)),
            "degree":3,"variables":list(H8_VARIABLES),"raw":H8_RAW}

def child_domains(scope="without90"):
    assert scope in ("without90","all")
    forbidden=[90] if scope=="without90" else []
    return {"format":"ALTERNATE30-H8-DOMAINS-V1","scope":scope,"domains":{
        PRIMARY:{"frame":frame(PRIMARY),"selection":{"mode":"all_except","excluded_indices":sorted(PRIMARY_EXCLUDED),
                                                    "forbidden_X":forbidden},
                 "target_count":target_count(PRIMARY,scope)},
        ALTERNATE:{"frame":frame(ALTERNATE),"selection":{"mode":"only","indices":sorted(ALTERNATE_SELECTED),
                                                        "forbidden_X":forbidden},
                   "target_count":8}},
        "total_targets":PARENTS if scope=="without90" else ALL_COUNTER_PARENTS}

def domain():
    return {"format":"ALTERNATE30-COUNTER-DOMAIN-V1","base_x7":sorted(BASE),"before_o6":sorted(BEFORE),
        "parent_raw":PARENT_RAW,"delegated_X90_parent_count":6441,"admitted_H7":PARENTS,"legal_X8_interfaces":INTERFACES,
        "actual_off_counter_O8_wins":OFF_COUNTER_WINS,"forced_H8_handoffs":PARENTS,
        "switched_parent_indices":sorted(SWITCH_PARENTS),"child_domains":child_domains(),
        "whole_H6_router_complete":False,"ordinary_opening_complete":False}

def parents():
    for k in range(2,len(VARIABLES)):
        for j in range(1,k):
            for i in range(j):
                yield i+comb(j,2)+comb(k,3),BASE|{VARIABLES[i],VARIABLES[j],VARIABLES[k]}
