"""Exact actual frames and line geometry for the normal second123 route."""
if not __debug__:
    raise RuntimeError('Assertions required')
from itertools import product
from pathlib import Path
import hashlib,json

HERE=Path(__file__).resolve().parent
ROOT=next(p for p in HERE.parents if (p/'ordinary-5x5x5/FiveCube/Board.lean').is_file())
CASE=ROOT/'ordinary-5x5x5'
BOARD=frozenset(range(125));BASE=frozenset((1,93,123))
BEFORE=frozenset((0,31,33,62,124));O6=BEFORE|{91}
ENDPOINTS=frozenset((4,120));DOUBLE=BASE|ENDPOINTS
Q=O6|{4}
RANK=(4,1,2,3,0)
RHO=tuple(25*RANK[p//25]+5*RANK[p//5%5]+RANK[p%5] for p in range(125))

def lines():
    result=set()
    for delta in product((-1,0,1),repeat=3):
        if not any(delta):continue
        starts=[range(5) if t==0 else (0,) if t==1 else (4,) for t in delta]
        for p in product(*starts):
            result.add(frozenset(sum((p[j]+i*delta[j])*(25,5,1)[j] for j in range(3)) for i in range(5)))
    assert len(result)==109
    out=tuple(sorted(result,key=lambda e:tuple(sorted(e))))
    assert all(len(a&b)<=1 for i,a in enumerate(out) for b in out[:i])
    return out

LINES=lines();MASKS=tuple(sum(1<<p for p in e) for e in LINES)
assert {frozenset(RHO[p] for p in e) for e in LINES}==set(LINES)
assert frozenset(RHO[p] for p in Q)==O6|{120}
assert {RHO[p] for p in BASE|{4}}=={3,93,120,121}

def cells(raw,size=None):
    assert isinstance(raw,(list,tuple,set,frozenset)) and all(type(p)is int and p in BOARD for p in raw)
    value=frozenset(raw);assert len(value)==len(raw) and (size is None or len(value)==size)
    return value

def won(x):return any(e<=x for e in LINES)
def holes(x,o):return frozenset(next(iter(e-x)) for e in LINES if not e&o and len(e&x)==4)
def encoded(value):return (json.dumps(value,sort_keys=True,separators=(',',':'),allow_nan=False)+'\n').encode()
def meta(p):
    p=Path(p);h=hashlib.sha256()
    with p.open('rb')as f:
        for part in iter(lambda:f.read(1<<20),b''):h.update(part)
    return {'bytes':p.stat().st_size,'sha256':h.hexdigest()}

def entry(raw):
    x=cells(raw,6)
    assert BASE<=x and not x&(BEFORE|{91}) and not won(x)
    hs=holes(x,BEFORE);assert len(hs)<=1
    return x,next(iter(hs)) if hs else 91

def seven(raw):
    x=cells(raw,7);assert BASE<=x and not x&O6 and not won(x)
    hs=holes(x,O6);assert len(hs)<=1
    h=next(iter(hs)) if hs else None;owned=x&ENDPOINTS
    if len(owned)==2:
        assert h is None
        return x,'double',None,None
    if len(owned)==1:
        r=next(iter(owned));mate=next(iter(ENDPOINTS-owned))
        if h is None:return x,'one_endpoint',mate,r
        assert h not in ENDPOINTS
        return x,'occupied_block',h,r
    if h is None:return x,'immediate_counter',4,120
    if h in ENDPOINTS:return x,'immediate_counter',h,next(iter(ENDPOINTS-{h}))
    return x,'dual_after_block',h,None
