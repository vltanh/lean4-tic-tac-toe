"""Exact ordinary domains, independent of any second-marker choice."""
if not __debug__:
    raise RuntimeError('Assertions required')
from functools import lru_cache
from itertools import combinations,product
from math import comb
from pathlib import Path
import hashlib,json

HERE=Path(__file__).resolve().parent
ROOT=next(p for p in HERE.parents if (p/'ordinary-5x5x5/FiveCube/Board.lean').is_file())
CASE=ROOT/'ordinary-5x5x5'
BOARD=frozenset(range(125));BASE=frozenset((1,93))
BEFORE=frozenset((0,31,33,62,124));O6=BEFORE|{91}
ENDPOINTS=frozenset((4,120));DOUBLE=BASE|ENDPOINTS
VARIABLES=tuple(sorted(BOARD-BASE-O6))
RAW_H6=comb(117,4);RAW_H7=comb(117,5)


def encoded(value):return (json.dumps(value,sort_keys=True,separators=(',',':'),allow_nan=False)+'\n').encode()


def meta(path):
    h=hashlib.sha256();size=0
    with Path(path).open('rb')as stream:
        for part in iter(lambda:stream.read(1<<20),b''):h.update(part);size+=len(part)
    return {'bytes':size,'sha256':h.hexdigest()}


def cells(raw,size=None):
    assert isinstance(raw,(list,tuple,set,frozenset)) and all(type(p)is int and p in BOARD for p in raw)
    value=frozenset(raw);assert len(value)==len(raw) and (size is None or len(value)==size)
    return value


def lines():
    out=set()
    for start in product(range(5),repeat=3):
        for step in product((-1,0,1),repeat=3):
            if next((v for v in step if v),0)!=1:continue
            if all(0<=start[j]+4*step[j]<5 for j in range(3)):
                out.add(frozenset(sum((start[j]+t*step[j])*(25,5,1)[j]for j in range(3))for t in range(5)))
    assert len(out)==109 and all(len(a&b)<=1 for a,b in combinations(out,2))
    return tuple(sorted(out,key=lambda e:tuple(sorted(e))))


LINES=lines()


def won(x):return any(e<=x for e in LINES)


def holes(x,o):return frozenset(next(iter(e-x))for e in LINES if not e&o and len(e&x)==4)


@lru_cache(maxsize=1)
def guard72():
    path=HERE.parent/'guards.json';raw=json.loads(path.read_bytes())
    assert raw['ordinary_H7_guards']==72 and raw['actual_before_o6']==sorted(O6)
    result=frozenset(cells(row['x7'],7)for row in raw['entries']);assert len(result)==72
    return result


def entry(raw):
    x=cells(raw,6);assert BASE<=x and not x&O6 and not won(x)
    hs=holes(x,BEFORE);assert len(hs)<=1
    return x,next(iter(hs))if hs else 91


def seven(raw):
    x=cells(raw,7);assert BASE<=x and not x&O6 and not won(x)
    hs=holes(x,O6);assert len(hs)<=1
    h=next(iter(hs))if hs else None
    if x in guard72():return x,'guard72',h,None
    owned=x&ENDPOINTS
    if len(owned)==2:return x,'double',h,None
    if owned:
        r=next(iter(owned));mate=next(iter(ENDPOINTS-owned))
        if h is None or h==mate:return x,'one_endpoint',mate,r
        assert h not in ENDPOINTS
        return x,'occupied_block',h,r
    if h is None:return x,'immediate_counter',4,120
    if h in ENDPOINTS:return x,'immediate_counter',h,next(iter(ENDPOINTS-{h}))
    return x,'dual_after_block',h,None


def first91_selector(x):
    x=cells(x,7);assert BASE|{91}<=x and not x&BEFORE
    q=next((p for p in (24,104,20)if p not in x),None)
    assert q is not None
    return q


def double_shadow(x,h):
    x=cells(x,8);assert DOUBLE<=x and h in BOARD-x-O6
    return next((p for p in sorted(x-DOUBLE)if holes(x-{p},O6)=={h}),None)
