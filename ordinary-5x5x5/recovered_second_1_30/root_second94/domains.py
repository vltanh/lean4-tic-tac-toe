"""Exact M12 board motion and actual second-position geometry."""
if not __debug__:
    raise RuntimeError('Assertions must remain enabled')
from itertools import product
from pathlib import Path
import hashlib
import json

HERE=Path(__file__).resolve().parent
ROOT=next(p for p in HERE.parents if (p/'ordinary-5x5x5/FiveCube/Board.lean').is_file())
CASE=ROOT/'ordinary-5x5x5'
BOARD=frozenset(range(125))
RANK=(0,3,2,1,4)
M=tuple(25*RANK[p//25]+5*RANK[p//5%5]+4-RANK[p%5] for p in range(125))
X1=frozenset((1,));O1=frozenset((62,))
PARENT_X2=frozenset((1,30));PARENT_O2=frozenset((31,62))
X2=frozenset((1,94));O2=frozenset((62,91))
THIRDS=BOARD-X2-O2


def cells(raw,n=None):
    assert isinstance(raw,(tuple,list,set,frozenset))
    assert all(type(p)is int and p in BOARD for p in raw)
    x=frozenset(raw)
    assert len(x)==len(raw) and (n is None or len(x)==n)
    return x


def image(raw):return frozenset(M[p] for p in cells(raw))


def build_lines():
    result=set()
    for delta in product((-1,0,1),repeat=3):
        if next((q for q in delta if q),0)!=1:continue
        for a in product(*[(range(5) if q==0 else (0,) if q>0 else (4,)) for q in delta]):
            result.add(frozenset(25*(a[0]+k*delta[0])+5*(a[1]+k*delta[1])+a[2]+k*delta[2] for k in range(5)))
    assert len(result)==109
    return tuple(sorted(result,key=lambda line:tuple(sorted(line))))


LINES=build_lines()
assert len(set(M))==125 and all(M[M[p]]==p for p in BOARD)
assert M[1]==1 and M[62]==62 and M[30]==94 and M[31]==91
assert image(PARENT_X2)==X2 and image(PARENT_O2)==O2
assert {image(line) for line in LINES}==set(LINES)


def won(x):return any(line<=x for line in LINES)
def holes(x,o):return {next(iter(line-x)) for line in LINES if not line&o and len(line&x)==4}
def encoded(value):return (json.dumps(value,sort_keys=True,separators=(',',':'),allow_nan=False)+'\n').encode()


def meta(path):
    h=hashlib.sha256();size=0
    with Path(path).open('rb') as stream:
        for part in iter(lambda:stream.read(1<<20),b''):h.update(part);size+=len(part)
    return {'bytes':size,'sha256':h.hexdigest()}


def read(path):
    def unique(items):
        result=dict(items);assert len(result)==len(items);return result
    def bad(value):raise ValueError('Nonfinite JSON: '+value)
    with Path(path).open('rb') as stream:raw=stream.read((64<<20)+1)
    assert len(raw)<=64<<20
    return json.loads(raw,object_pairs_hook=unique,parse_constant=bad)


def parent_prefix(a,b):
    """Literal prefix expectations only; no continuation or source hypothesis."""
    assert a in BOARD-PARENT_X2-PARENT_O2
    x3=PARENT_X2|{a};q3=4 if a==0 else 0;o3=PARENT_O2|{q3}
    assert b in BOARD-x3-o3
    x4=x3|{b}
    if a==0:return q3,(91 if b==33 else 33),'early0','identity'
    if 124 not in x4:return q3,124,'normal','identity'
    if 93 not in x4:return q3,93,'normal','M52'
    assert x4=={1,30,93,124}
    return q3,24,'collision','identity'
