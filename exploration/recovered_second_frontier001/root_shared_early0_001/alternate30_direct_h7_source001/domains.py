"""Broad O6=30 H7 frame with an authenticated literal direct-source domain."""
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
BEFORE=frozenset((4,30,31,33,62,91))
VARIABLES=tuple(sorted(BOARD-BASE-BEFORE))
RANK={p:i for i,p in enumerate(VARIABLES)}
TOTAL=246905
MASK_BYTES=(TOTAL+7)//8
SELECTED=186095
assert len(VARIABLES)==115 and comb(115,3)==TOTAL and MASK_BYTES==30864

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
    for k in range(2,115):
        for j in range(1,k):
            for i in range(j):
                yield i+comb(j,2)+comb(k,3),BASE|{VARIABLES[i],VARIABLES[j],VARIABLES[k]}

def index_of(raw):
    x=cells(raw);assert len(x)==7 and BASE<=x and not x&BEFORE
    i,j,k=sorted(RANK[p] for p in x-BASE)
    assert i<j<k;return i+comb(j,2)+comb(k,3)

def decode(index):
    assert type(index) is int and 0<=index<TOTAL
    k=bisect_right(tuple(comb(v,3) for v in range(116)),index)-1
    rest=index-comb(k,3)
    j=bisect_right(tuple(comb(v,2) for v in range(116)),rest)-1
    i=rest-comb(j,2);assert 0<=i<j<k<115
    return BASE|{VARIABLES[i],VARIABLES[j],VARIABLES[k]}

def selected(mask,index):
    assert isinstance(mask,bytes) and len(mask)==MASK_BYTES
    assert type(index) is int and 0<=index<TOTAL
    return bool(mask[index//8]&(1<<(index%8)))

def frame(name="alternate30_h7"):
    assert name in ("alternate30_h7","alternate30_quiet_endpoint_h7")
    return {"name":name,"base_x":sorted(BASE),"before_o":sorted(BEFORE),
        "degree":3,"variables":list(VARIABLES),"raw":TOTAL}

def census(mask):
    assert isinstance(mask,bytes) and len(mask)==MASK_BYTES and mask[-1]>>1==0
    counts=[0]*4;chosen=[0]*4;forced=[];flags=bytearray(TOTAL)
    live=tuple(edge for edge in LINES if not edge&BEFORE)
    assert len(live)==71 and max(len(edge&BASE) for edge in live)==1
    for index,x in positions():
        assert index_of(x)==index
        kind=classify(x);flags[index]=kind;counts[kind]+=1
        if selected(mask,index):
            assert not won(x);chosen[kind]+=1
            holes_now=holes(x,BEFORE);assert len(holes_now)<=1
            if holes_now:forced.append({"index":index,"hole":next(iter(holes_now))})
    assert counts[1]==0 and sum(counts)==TOTAL and sum(chosen)==SELECTED
    assert chosen[1]==0 and chosen[2]==len(forced)==4
    return {"frame":frame(),"raw_positions":TOTAL,"selected_positions":SELECTED,
        "raw_counts":counts,"selected_counts":chosen,"selected_forced":forced,
        "all_selected_X7_nonwinning":True,"all_initial_forced_holes_unique":True},bytes(flags)
