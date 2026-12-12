"""Exact third/fourth interfaces for the ordinary X2={1,30} opening."""
if not __debug__:
    raise RuntimeError('Assertions must remain enabled')
from itertools import product
from pathlib import Path
import hashlib
import json

HERE=Path(__file__).resolve().parent
ROOT=next(p for p in HERE.parents if (p/'ordinary-5x5x5/FiveCube/Board.lean').is_file())
BOARD=frozenset(range(125))
X2=frozenset((1,30))
O2=frozenset((31,62))
O3=O2|{0}
NORMAL_O4=O3|{124}
COLLISION=X2|{93,124}
THIRDS=BOARD-X2-O2
RANK=(1,0,2,4,3)
# This is the reviewed M52, including the exchange of the first two axes.
M52=tuple(25*RANK[p//5%5]+5*RANK[p//25]+RANK[p%5] for p in range(125))
TRANSPORTS={'identity':tuple(range(125)),'M52':M52}


def lines():
    out=set()
    for delta in product((-1,0,1),repeat=3):
        if not any(delta):continue
        starts=[range(5) if t==0 else (0,) if t==1 else (4,) for t in delta]
        for start in product(*starts):
            out.add(frozenset(sum((start[j]+i*delta[j])*(25,5,1)[j]
                                 for j in range(3)) for i in range(5)))
    assert len(out)==109
    return tuple(sorted(out,key=lambda x:tuple(sorted(x))))


LINES=lines()


def cells(raw,n=None):
    assert isinstance(raw,(tuple,list,set,frozenset))
    assert all(type(p)is int and p in BOARD for p in raw)
    x=frozenset(raw)
    assert len(x)==len(raw) and (n is None or len(x)==n)
    return x


def image(raw,motion='M52'):
    m=TRANSPORTS[motion]
    return frozenset(m[p] for p in cells(raw))


assert all(M52[M52[p]]==p for p in BOARD)
assert {image(line) for line in LINES}==set(LINES)
assert image(X2)==X2 and image(O3)==O3 and M52[124]==93


def won(x):return any(line<=x for line in LINES)


def holes(x,o):
    return frozenset(next(iter(line-x)) for line in LINES
                     if not line&o and len(line&x)==4)


def fourth_route(raw):
    x=cells(raw,4)
    assert X2<=x and not x&O3 and not won(x) and not holes(x,O3)
    if 124 not in x:return 'normal','identity',124
    if 93 not in x:return 'normal','M52',93
    assert x==COLLISION
    return 'collision','identity',24


def encoded(value):
    return (json.dumps(value,sort_keys=True,separators=(',',':'),allow_nan=False)+'\n').encode()


def meta(path):
    path=Path(path);h=hashlib.sha256()
    with path.open('rb') as stream:
        for block in iter(lambda:stream.read(1<<20),b''):h.update(block)
    return {'bytes':path.stat().st_size,'sha256':h.hexdigest()}


def read(path):
    def unique(items):
        answer=dict(items);assert len(answer)==len(items);return answer
    def bad(value):raise ValueError('Nonfinite JSON: '+value)
    with Path(path).open('rb') as stream:raw=stream.read((64<<20)+1)
    assert len(raw)<=64<<20
    return json.loads(raw,object_pairs_hook=unique,parse_constant=bad)
