"""Independent normal-prefix domains and actual occupied-board geometry."""
if not __debug__:raise RuntimeError('Assertions required')
from itertools import combinations,product
from math import comb
from pathlib import Path
import hashlib,json
HERE=Path(__file__).resolve().parent
ROOT=next(p for p in HERE.parents if (p/'ordinary-5x5x5/FiveCube/Board.lean').is_file())
CASE=ROOT/'ordinary-5x5x5';BOARD=frozenset(range(125))
BASE=frozenset((1,30));O3=frozenset((0,31,62));O4=O3|{124};O5=O4|{33}
NORMAL_BASE=BASE|{93};EARLY33_BASE=NORMAL_BASE|{33};EARLY91_BASE=NORMAL_BASE|{91}
VARIABLES=tuple(sorted(BOARD-BASE-O4));RANK={p:i for i,p in enumerate(VARIABLES)}
SIX_VARIABLES=tuple(sorted(BOARD-NORMAL_BASE-O5));SIX_RANK={p:i for i,p in enumerate(SIX_VARIABLES)}
assert len(VARIABLES)==119 and len(SIX_VARIABLES)==117

def lines():
    out=set()
    for a in product(range(5),repeat=3):
        for v in product((-1,0,1),repeat=3):
            if any(v) and all(0<=a[j]+4*v[j]<5 for j in range(3)):
                out.add(frozenset(sum((a[j]+t*v[j])*(25,5,1)[j] for j in range(3)) for t in range(5)))
    assert len(out)==109
    return tuple(sorted(out,key=lambda x:tuple(sorted(x))))
LINES=lines()
assert max(len(e&BASE)for e in LINES)==1
assert max(len(e&NORMAL_BASE)for e in LINES if not e&O4)==1
assert O4|{93} in LINES

def cells(raw,n=None):
    assert isinstance(raw,(list,tuple,set,frozenset)) and all(type(p)is int and p in BOARD for p in raw)
    x=frozenset(raw);assert len(x)==len(raw) and(n is None or len(x)==n)
    return x
def won(x):return any(e<=x for e in LINES)
def holes(x,o):return {next(iter(e-x))for e in LINES if not e&o and len(e&x)==4}
def fourth(raw):
    x=cells(raw,4);assert BASE<=x and not x&O4 and not won(x) and not holes(x,O3)
    return x
def fifth(raw):
    x=cells(raw,5);assert BASE<=x and not x&O4 and not won(x)
    if 93 in x:assert not holes(x,O4)
    return x
def sixth(raw):
    x=cells(raw,6);assert NORMAL_BASE<=x and not x&O5 and not won(x)
    return x
def index(x,base=NORMAL_BASE,rank=SIX_RANK):
    extras=sorted(rank[p]for p in x-base);assert len(extras)==3
    return sum(comb(p,k+1)for k,p in enumerate(extras))
def fifth_index(x):return index(x,BASE,RANK)
def fifths():
    for triple in combinations(VARIABLES,3):yield BASE|frozenset(triple)
def sixths():
    for triple in combinations(SIX_VARIABLES,3):yield NORMAL_BASE|frozenset(triple)
def encoded(value):return (json.dumps(value,sort_keys=True,separators=(',',':'),allow_nan=False)+'\n').encode()
def meta(p):
    p=Path(p);h=hashlib.sha256()
    with p.open('rb')as f:
        for block in iter(lambda:f.read(1<<20),b''):h.update(block)
    return {'bytes':p.stat().st_size,'sha256':h.hexdigest()}
def read(p):
    def pairs(raw):
        out=dict(raw);assert len(out)==len(raw);return out
    def bad(value):raise ValueError(value)
    return json.loads(Path(p).read_text(),object_pairs_hook=pairs,parse_constant=bad)
