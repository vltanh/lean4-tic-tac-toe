"""Exact midpoint quiet-tail geometry; independent of candidate selectors."""
if not __debug__:
    raise RuntimeError("Assertions required")
from itertools import product
from math import comb
import hashlib
BOARD = frozenset(range(125))
BASE = frozenset((1,33,63,93))
BEFORE = frozenset((0,3,24,31,62,124))
VARIABLES = tuple(sorted(BOARD-BASE-BEFORE))
RANK = {p:i for i,p in enumerate(VARIABLES)}
TOTAL = comb(len(VARIABLES),3)
assert len(VARIABLES)==115 and TOTAL==246905

def cells(raw):
    assert isinstance(raw,(list,tuple,set,frozenset))
    assert all(type(p) is int and p in BOARD for p in raw)
    out=frozenset(raw)
    assert len(out)==len(raw)
    return out

def bits(x):
    return sum(1<<p for p in x)

def lines():
    found=set()
    for d in product((-1,0,1),repeat=3):
        if next((v for v in d if v),0)!=1:
            continue
        starts=[range(5) if a==0 else (0,) if a==1 else (4,) for a in d]
        for s in product(*starts):
            found.add(frozenset(25*(s[0]+k*d[0])+5*(s[1]+k*d[1])+s[2]+k*d[2] for k in range(5)))
    assert len(found)==109
    return tuple(sorted(found,key=lambda e:tuple(sorted(e))))
LINES=lines()
MASKS=tuple(map(bits,LINES))
LIVE=tuple(e for e in MASKS if not e&bits(BEFORE))

def won(x):
    mask=bits(x)
    return any(mask&e==e for e in MASKS)

def holes(x,o):
    return frozenset(next(iter(e-x)) for e in LINES if not e&o and len(e&x)==4)

def classify(x,o=BEFORE):
    mask=bits(x);seen=0;hs=set();fork=False
    for edge in (LIVE if o==BEFORE else tuple(e for e in MASKS if not e&bits(o))):
        n=(edge&mask).bit_count()
        if n==5:return 1,()
        if n==4:
            tail=edge&~mask
            hs.add(tail.bit_length()-1)
        elif n==3:
            tail=edge&~mask
            fork|=bool(seen&tail);seen|=tail
    if len(hs)>1:return 4,tuple(sorted(hs))
    if hs:return 2,tuple(hs)
    return (3,()) if fork else (0,())

def index_of(x):
    x=cells(x)
    assert len(x)==7 and BASE<=x and not x&BEFORE
    ranks=sorted(RANK[p] for p in x-BASE)
    assert len(ranks)==3
    return sum(comb(p,k) for k,p in enumerate(ranks,1))

def decode(index):
    assert type(index) is int and 0<=index<TOTAL
    rest=index;upper=114;ranks=[]
    for degree in (3,2,1):
        while comb(upper,degree)>rest:
            upper-=1
        ranks.append(upper);rest-=comb(upper,degree);upper-=1
    assert rest==0
    x=BASE|{VARIABLES[p] for p in ranks}
    assert index_of(x)==index
    return x

def full_flags():
    out=bytearray(TOTAL);index=0
    for k in range(2,115):
        for j in range(1,k):
            for i in range(j):
                assert index==i+comb(j,2)+comb(k,3)
                out[index]=classify(BASE|{VARIABLES[i],VARIABLES[j],VARIABLES[k]})[0]
                index+=1
    assert index==TOTAL and tuple(out.count(k) for k in range(5))==(246849,0,56,0,0)
    return bytes(out)

def validate_tasks(value):
    assert value["format"]=="SHARED33-MIDPOINT-QUIET-TASKS-V1"
    assert value["candidate_only"] is True and value["complete_source"] is False
    assert cells(value["base_x"])==BASE and value["base_x"]==sorted(BASE)
    assert cells(value["before_o6"])==BEFORE and value["before_o6"]==sorted(BEFORE)
    tasks=value["targets"]
    assert isinstance(tasks,list) and len(tasks)<=15
    assert value["remaining_quiet_count"]==len(tasks)
    indices=[r["index"] for r in tasks]
    assert indices==sorted(set(indices))
    for r in tasks:
        assert set(r)=={"index","x7","before_o6"}
        x=decode(r["index"])
        assert cells(r["x7"])==x and r["x7"]==sorted(x)
        assert cells(r["before_o6"])==BEFORE and r["before_o6"]==sorted(BEFORE)
        assert classify(x)==(0,()) and not won(x)
    return {r["index"]:decode(r["index"]) for r in tasks}
