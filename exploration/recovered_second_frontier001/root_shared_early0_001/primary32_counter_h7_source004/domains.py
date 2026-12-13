"""Exact mask-bound ordinary O7=32 counter domain."""
if not __debug__:raise RuntimeError("Assertions required")
from bisect import bisect_right
from itertools import combinations
from math import comb
from pathlib import Path
import base64
import hashlib
import json
HERE=Path(__file__).resolve().parent
ROOT=next(p for p in HERE.parents if (p/"ordinary-5x5x5/FiveCube/Board.lean").is_file())
CASE=ROOT/"ordinary-5x5x5"
BOARD=frozenset(range(125))
BASE=frozenset((0,1,60,120))
BEFORE=frozenset((4,30,31,33,62,91))
O7=32
FORCED_X8=34
H8_BASE=BASE|{FORCED_X8}
H8_BEFORE=BEFORE|{O7}
VARIABLES=tuple(sorted(BOARD-BASE-BEFORE))
H8_VARIABLES=tuple(sorted(BOARD-H8_BASE-H8_BEFORE))
RANK={p:i for i,p in enumerate(VARIABLES)}
H8_RANK={p:i for i,p in enumerate(H8_VARIABLES)}
TOTAL=246905
H8_TOTAL=234136
SELECTED=525
CANDIDATE_SUPPORTS=424
SUPPORTS=418
PUBLIC_BATCH_SIZE=128
RUNTIME_BATCH_SIZE=2048
PUBLIC_BATCHES=(SUPPORTS+PUBLIC_BATCH_SIZE-1)//PUBLIC_BATCH_SIZE
RUNTIME_BATCHES=(SELECTED+RUNTIME_BATCH_SIZE-1)//RUNTIME_BATCH_SIZE
DOMAIN_BYTES=81985
DOMAIN_SHA256="d29e3c51760e72aba2a33b2c3a9779418a5340338ec63a592e9d8d3b9ac4e789"
path=HERE/"selected_domain.json"
assert path.is_file() and not path.is_symlink() and path.stat().st_size==DOMAIN_BYTES
with path.open("rb") as stream:_raw=stream.read(DOMAIN_BYTES+1)
assert len(_raw)==DOMAIN_BYTES and hashlib.sha256(_raw).hexdigest()==DOMAIN_SHA256
def _pairs(items):
    out=dict(items);assert len(out)==len(items);return out
_DOMAIN=json.loads(_raw,object_pairs_hook=_pairs)
assert _DOMAIN["format"]=="PRIMARY32-525-COUNTER-DOMAIN-V1"
assert _DOMAIN["selected_positions"]==SELECTED and _DOMAIN["candidate_domain_only"] is True
assert _DOMAIN["complete_source"] is False
def _mask(name,total):
    item=_DOMAIN[name]
    assert set(item)=={"encoding","universe","bytes","sha256","base64","set_bits"}
    assert item["encoding"]=="LSB0-COLEX-BITSET-V1" and item["universe"]==total
    assert item["bytes"]==(total+7)//8
    assert type(item["set_bits"]) is int and item["set_bits"]==SELECTED
    raw=base64.b64decode(item["base64"],validate=True)
    assert base64.b64encode(raw).decode()==item["base64"]
    assert len(raw)==item["bytes"] and hashlib.sha256(raw).hexdigest()==item["sha256"]
    if total%8:assert raw[-1]>>(total%8)==0
    assert sum(v.bit_count() for v in raw)==SELECTED
    return raw
_H7_MASK=_mask("H7_mask",TOTAL)
_H8_MASK=_mask("H8_mask",H8_TOTAL)
INDICES=tuple(i for i in range(TOTAL) if _H7_MASK[i>>3]&(1<<(i&7)))
H8_INDICES=tuple(i for i in range(H8_TOTAL) if _H8_MASK[i>>3]&(1<<(i&7)))
INDEX_SET=frozenset(INDICES)
_COLEX2=tuple(comb(v,2) for v in range(116))
_COLEX3=tuple(comb(v,3) for v in range(116))
TO_H8=dict(zip(INDICES,H8_INDICES))
assert len(VARIABLES)==115 and comb(115,3)==TOTAL
assert len(H8_VARIABLES)==113 and comb(113,3)==H8_TOTAL
assert len(INDICES)==len(H8_INDICES)==SELECTED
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
        if any(v%4 for v in delta):continue
        step=tuple(v//4 for v in delta)
        if all(-1<=v<=1 for v in step):
            result.add(frozenset(25*(x[0]+k*step[0])+5*(x[1]+k*step[1])+x[2]+k*step[2] for k in range(5)))
    assert len(result)==109
    return tuple(sorted(result,key=lambda edge:tuple(sorted(edge))))
LINES=lines()
MASKS=tuple(map(bits,LINES))
def won(raw):
    x=bits(cells(raw));return any(x&edge==edge for edge in MASKS)
def live_max(x,o):
    x,o=cells(x),cells(o);assert not x&o
    return max((len(edge&x) for edge in LINES if not edge&o),default=0)
def positions():
    for k in range(2,115):
        for j in range(1,k):
            for i in range(j):
                yield i+comb(j,2)+comb(k,3),BASE|{VARIABLES[i],VARIABLES[j],VARIABLES[k]}
def index_of(raw):
    x=cells(raw);assert len(x)==7 and BASE<=x and not x&BEFORE
    i,j,k=sorted(RANK[p] for p in x-BASE)
    assert i<j<k;return i+comb(j,2)+comb(k,3)
def index8(raw):
    x=cells(raw);assert len(x)==8 and H8_BASE<=x and not x&H8_BEFORE
    i,j,k=sorted(H8_RANK[p] for p in x-H8_BASE)
    assert i<j<k;return i+comb(j,2)+comb(k,3)
def decode(index):
    assert type(index) is int and 0<=index<TOTAL
    k=bisect_right(_COLEX3,index)-1
    rest=index-comb(k,3)
    j=bisect_right(_COLEX2,rest)-1
    i=rest-comb(j,2);assert 0<=i<j<k<115
    return BASE|{VARIABLES[i],VARIABLES[j],VARIABLES[k]}
def frame():
    return {"name":"alternate30_h7","base_x":sorted(BASE),"before_o":sorted(BEFORE),
        "degree":3,"variables":list(VARIABLES),"raw":TOTAL}
def child_frame():
    return {"name":"alternate30_counter32_h8","base_x":sorted(H8_BASE),"before_o":sorted(H8_BEFORE),
        "degree":3,"variables":list(H8_VARIABLES),"raw":H8_TOTAL}
def scope():
    pins={name:{key:_DOMAIN[name][key] for key in ("encoding","universe","bytes","sha256")}
          for name in ("H7_mask","H8_mask")}
    return {"frame":frame(),"raw_positions":TOTAL,"selected_positions":SELECTED,
        "selected_H7_mask":pins["H7_mask"],"child_frame":child_frame(),"selected_H8_mask":pins["H8_mask"],
        "counter_O7":O7,"forced_X8":FORCED_X8,"max_reply_remaining":1}
def statistics():
    return {"roots":SELECTED,"callbacks":SELECTED*111,"counter_nodes":SELECTED,
        "actual_OWIN_deviations":SELECTED*110,"pure_handoffs":SELECTED,"max_remaining":1}
def public_range(number):
    assert type(number) is int and 0<=number<PUBLIC_BATCHES
    return range(number*PUBLIC_BATCH_SIZE+1,min((number+1)*PUBLIC_BATCH_SIZE,SUPPORTS)+1)
def runtime_range(number):
    assert type(number) is int and 0<=number<RUNTIME_BATCHES
    return range(number*RUNTIME_BATCH_SIZE,min((number+1)*RUNTIME_BATCH_SIZE,SELECTED))
def census():
    hist=[0]*5;parents=[0]*5
    for i in INDICES:
        x=decode(i);assert index_of(x)==i and not won(x)
        assert not {O7,FORCED_X8,90}&(x|BEFORE)
        n=live_max(x,BEFORE);assert n<4;parents[n]+=1
        assert not won(H8_BEFORE) and won(H8_BEFORE|{FORCED_X8})
        assert index8(x|{FORCED_X8})==TO_H8[i]
        n=live_max(x|{FORCED_X8},H8_BEFORE);assert n<4;hist[n]+=1
    assert parents==[0,8,427,90,0] and hist==[0,8,427,90,0]
    assert _DOMAIN["frame"]==frame() and _DOMAIN["child_frame"]==child_frame()
    return {"scope":scope(),"statistics":statistics(),"H7_live_max":parents,"H8_live_max":hist,
        "all_selected_X7_nonwinning":True,"all_counter_endpoints_legal":True}
