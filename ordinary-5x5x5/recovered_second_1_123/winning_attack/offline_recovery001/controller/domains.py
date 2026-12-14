"""Exact ordinary prefixes; no discovery table is imported."""
if not __debug__:raise RuntimeError('Assertions required')
from itertools import product
from pathlib import Path
import json
HERE=Path(__file__).resolve().parent
ROOT=next(p for p in HERE.parents if (p/'ordinary-5x5x5/FiveCube/Board.lean').is_file())
BOARD=frozenset(range(125));BASE=frozenset((1,33,93,123));BEFORE=frozenset((0,31,62,124))
IDENTITY=tuple(range(125));XY=tuple(25*(p//5%5)+5*(p//25)+p%5 for p in range(125))
FRAMES={
 'endpoint':(frozenset((1,4,33,93,120,123)),frozenset((0,24,31,62,63,124)),113),
 'midpoint':(frozenset((1,33,63,93,123)),frozenset((0,3,24,31,62,124)),6441),
 'intercepted4':(frozenset((1,4,33,93,123)),frozenset((0,31,62,63,120,124)),6441),
 'main':(BASE,frozenset((0,4,31,62,63,124)),246905)}
def encoded(v):return (json.dumps(v,sort_keys=True,separators=(',',':'),allow_nan=False)+'\n').encode()
def cells(v,size=None):
 assert isinstance(v,(list,tuple,set,frozenset)) and all(type(p)is int and p in BOARD for p in v)
 x=frozenset(v);assert len(x)==len(v) and(size is None or len(x)==size);return x
def lines():
 out=set()
 for delta in product((-1,0,1),repeat=3):
  if next((p for p in delta if p),0)!=1:continue
  for a in product(range(5),repeat=3):
   if all(0<=a[j]+4*delta[j]<5 for j in range(3)):
    out.add(frozenset(sum((a[j]+i*delta[j])*(25,5,1)[j] for j in range(3))for i in range(5)))
 assert len(out)==109;return tuple(sorted(out,key=lambda e:tuple(sorted(e))))
LINES=lines()
def won(x):return any(e<=x for e in LINES)
def holes(x,o):return frozenset(next(iter(e-x))for e in LINES if not e&o and len(e&x)==4)
def image(x,m):return frozenset(m[p]for p in x)
assert all(XY[XY[p]]==p for p in BOARD) and {image(e,XY)for e in LINES}==set(LINES)
assert image(BASE,XY)==BASE and image(BEFORE,XY)==BEFORE
def initial(raw):
 x=cells(raw,5);assert BASE<=x and not x&BEFORE and not won(x)
 a,=x-BASE;q=3 if a==63 else 63
 assert q in BOARD-x-BEFORE and(not holes(x,BEFORE)or holes(x,BEFORE)=={q})
 return q
def select(raw,p):
 x=cells(raw,5);q5=initial(x);o=BEFORE|{q5}
 assert type(p)is int and p in BOARD-x-o
 xx=x|{p};assert not won(xx) and not holes(xx,o)
 a,=x-BASE
 if a==63:q,label,m=(104,'midpoint',XY)if 24 in xx else(24,'midpoint',IDENTITY)
 elif 4 not in xx:q,label,m=4,'main',IDENTITY
 elif 120 not in xx:q,label,m=120,'intercepted4',IDENTITY
 else:q,label,m=24,'endpoint',IDENTITY
 assert q in BOARD-xx-o
 base,before,_=FRAMES[label];assert base<=image(xx,m)and image(o|{q},m)==before
 return q,label,m
