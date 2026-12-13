"""Exact additional341 H6 starts whose every X7 belongs to the literal direct H7 source."""
if not __debug__:raise RuntimeError("Assertions required")
from bisect import bisect_right
from hashlib import sha256
from itertools import combinations,product
from math import comb
from pathlib import Path
import json

HERE=Path(__file__).resolve().parent
ROOT=next(p for p in HERE.parents if (p/"ordinary-5x5x5/FiveCube/Board.lean").is_file())
CASE=ROOT/"ordinary-5x5x5"
BOARD=frozenset(range(125))
BASE=frozenset((0,1,60,120))
BEFORE=frozenset((4,31,33,62,91))
AFTER=BEFORE|{30}
VARIABLES=tuple(sorted(BOARD-BASE-AFTER))
RANK={p:i for i,p in enumerate(VARIABLES)}
RAW,STARTS,INTERFACES,CHILD_RAW=6555,341,38533,246905
ADMITTED=(154,159,237,249,327,343,351,352,353,354,355,356,357,358,359,360,361,362,363,364,365,366,367,368,369,370,371,372,373,374,375,376,377,378,379,380,381,382,383,384,385,386,387,388,389,390,391,392,393,394,395,396,397,398,399,400,401,402,403,404,405,433,434,462,463,482,491,492,493,498,502,523,524,555,556,588,589,596,597,601,615,617,620,621,622,623,626,627,657,658,693,694,730,731,768,769,776,807,808,815,847,848,855,888,889,904,905,921,930,931,938,973,974,1017,1018,1062,1063,1108,1109,1155,1156,1203,1204,1252,1253,1281,1302,1303,1310,1348,1352,1353,1354,1361,1405,1406,1433,1437,1447,1453,1457,1458,1459,1466,1503,1512,1513,1520,1567,1568,1575,1594,1623,1624,1675,1680,1681,1696,1738,1739,1797,1798,1857,1858,1918,1919,1980,1981,2043,2044,2107,2108,2115,2172,2173,2180,2238,2239,2305,2306,2373,2374,2442,2443,2512,2513,2520,2539,2583,2584,2629,2630,2633,2634,2644,2650,2654,2655,2656,2659,2660,2663,2668,2669,2671,2679,2680,2682,2683,2684,2693,2728,2729,2802,2803,2877,2878,2953,2954,3005,3030,3031,3108,3109,3187,3188,3267,3268,3404,3405,3423,3425,3430,3431,3434,3438,3446,3454,3476,3513,3514,3521,3559,3569,3571,3597,3598,3605,3643,3682,3683,3768,3769,3792,3855,3856,3863,3871,3943,3944,4032,4033,4122,4123,4146,4187,4188,4192,4212,4213,4214,4241,4305,4306,4398,4399,4444,4454,4492,4493,4587,4588,4633,4683,4684,4691,4729,4780,4781,4788,4826,4878,4879,4951,4972,4977,4978,4985,5023,5028,5033,5042,5077,5078,5178,5179,5280,5281,5383,5384,5391,5429,5487,5488,5533,5592,5593,5698,5699,5702,5805,5806,5851,5878,5913,5914,6022,6023,6132,6133,6140,6178,6243,6244,6355,6356,6363,6401,6411,6468,6469,)
ADMITTED_SET=frozenset(ADMITTED)
MASK_PIN={"bytes":30864,"sha256":"78fb1f5ffe15a4130014c201d246cef9fa1aafb2b05f8d8269f95ae514d2ee36"}
GEOMETRY_TRANSCRIPT={"bytes":623758,"sha256":"f85ae6c64df534bb821a3a49c15339b1379395cfa36d560725c6a661242f926f"}
assert len(VARIABLES)==115 and comb(115,2)==RAW and comb(115,3)==CHILD_RAW
assert len(ADMITTED)==len(ADMITTED_SET)==STARTS and tuple(sorted(ADMITTED))==ADMITTED
assert STARTS*113==INTERFACES

def encoded(value):
    return (json.dumps(value,sort_keys=True,separators=(",",":"),allow_nan=False)+"\n").encode()

def cells(raw):
    assert isinstance(raw,(list,tuple,set,frozenset))
    assert all(type(p) is int and p in BOARD for p in raw)
    result=frozenset(raw);assert len(result)==len(raw);return result

def lines():
    out=set()
    for step in product((-1,0,1),repeat=3):
        if step==(0,0,0) or next(v for v in step if v)!=1:continue
        for start in product(range(5),repeat=3):
            end=tuple(start[j]+4*step[j] for j in range(3))
            if not all(0<=p<5 for p in end):continue
            out.add(frozenset(25*(start[0]+k*step[0])+5*(start[1]+k*step[1])+start[2]+k*step[2] for k in range(5)))
    assert len(out)==109
    return tuple(sorted(out,key=lambda edge:tuple(sorted(edge))))
LINES=lines()

def won(raw):
    x=cells(raw);return any(line<=x for line in LINES)

def holes(raw,o):
    x,o=cells(raw),cells(o);assert not x&o
    return frozenset(next(iter(line-x)) for line in LINES if not line&o and len(line&x)==4)

def index_of(raw):
    x=cells(raw);assert len(x)==6 and BASE<=x and not x&AFTER
    i,j=sorted(RANK[p] for p in x-BASE)
    assert 0<=i<j<115;return i+comb(j,2)

def decode(index):
    assert type(index) is int and 0<=index<RAW
    j=bisect_right(tuple(comb(v,2) for v in range(116)),index)-1
    i=index-comb(j,2);assert 0<=i<j<115
    return BASE|{VARIABLES[i],VARIABLES[j]}

def admits(raw):
    x=cells(raw)
    return len(x)==6 and BASE<=x and not x&AFTER and 90 not in x and index_of(x) in ADMITTED_SET

def positions():
    for index in ADMITTED:
        x=decode(index);assert admits(x);yield index,x

def child_index(raw):
    x=cells(raw);assert len(x)==7 and BASE<=x and not x&AFTER
    i,j,k=sorted(RANK[p] for p in x-BASE)
    assert 0<=i<j<k<115;return i+comb(j,2)+comb(k,3)

def child_frame():
    return {"name":"alternate30_h7","base_x":sorted(BASE),"before_o":sorted(AFTER),
        "degree":3,"variables":list(VARIABLES),"raw":CHILD_RAW}

def child_scope():
    return {"frame":child_frame(),"selected_positions":186095,"selected_mask":MASK_PIN,
        "literal_selected_domain_only":True}

def frame():
    return {"base_x6":sorted(BASE),"before_o5":sorted(BEFORE),"reply_o6":30,
        "raw_guard_H6":RAW,"admitted_H6":STARTS,"legal_X7_interfaces":INTERFACES,
        "exclude_owned90":True,"child_scope":child_scope(),"max_start_remaining":1,
        "whole_H6_router_complete":False,"ordinary_opening_complete":False,"concrete_Lean_instance":False}

def geometry(mask):
    assert isinstance(mask,bytes)
    assert {"bytes":len(mask),"sha256":sha256(mask).hexdigest()}==MASK_PIN and mask[-1]>>1==0
    selected=lambda i:bool(mask[i//8]&(1<<(i%8)))
    reconstructed=[]
    for index in range(RAW):
        x=decode(index)
        if 90 not in x and all(selected(child_index(x|{p})) for p in BOARD-x-AFTER):
            reconstructed.append(index)
    assert tuple(reconstructed)==ADMITTED
    live=tuple(line for line in LINES if not line&AFTER)
    assert len(live)==71 and max(len(line&BASE) for line in live)==1
    assert not won(BEFORE) and not won(AFTER)
    records=[];multiplicity=[0]*CHILD_RAW;forced=0
    for index,x in positions():
        assert not won(x) and not holes(x,BEFORE) and 30 in BOARD-x-BEFORE
        for p in sorted(BOARD-x-AFTER):
            xx=x|{p};assert not won(xx)
            child=child_index(xx);assert selected(child)
            hs=holes(xx,AFTER);assert len(hs)<=1
            forced+=bool(hs);multiplicity[child]+=1
            records.append([index,p,child])
    assert len(records)==INTERFACES
    raw=encoded(records);assert {"bytes":len(raw),"sha256":sha256(raw).hexdigest()}==GEOMETRY_TRANSCRIPT
    hist={str(n):multiplicity.count(n) for n in range(4)}
    assert sum(multiplicity)==INTERFACES
    return {"format":"ALTERNATE30-DIRECT341-H6-GEOMETRY-V1","frame":frame(),
        "admitted_indices":list(ADMITTED),"raw_guard_positions":RAW,"admitted_positions":STARTS,
        "outside_guard_domain":RAW-STARTS,"X7_interfaces":INTERFACES,
        "actual_X6_wins":0,"actual_X7_wins":0,"actual_prior_O_wins":0,
        "all_O6_replies_legal":True,"all_H6_initial_X_threats_empty":True,
        "all_X7_children_selected":True,"forced_X7_interfaces":forced,
        "child_multiplicity":hist,"interface_transcript":GEOMETRY_TRANSCRIPT}

