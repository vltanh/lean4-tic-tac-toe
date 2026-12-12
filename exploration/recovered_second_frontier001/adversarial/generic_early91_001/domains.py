"""Exact shared early91 routing domains; no completed policy is assumed here."""
if not __debug__:
    raise RuntimeError('Assertions required')
from pathlib import Path
from itertools import combinations
from math import comb
if __package__:
    from .source_proof import domains as p
else:
    from source_proof import domains as p
HERE=Path(__file__).resolve().parent
ROOT,CASE,BOARD,LINES=p.ROOT,p.CASE,p.BOARD,p.LINES
BASE=p.B;BEFORE=p.O5;H=p.H
PURE_NAMES=('main24','corner20','force90','force92','force94')
cells,won,holes,encoded=p.cells,p.won,p.holes,p.encoded
XY=tuple(25*(i//5%5)+5*(i//25)+i%5 for i in range(125))
assert {frozenset(XY[i]for i in e)for e in LINES}==set(LINES)
assert frozenset(XY[i]for i in BASE)==BASE and frozenset(XY[i]for i in BEFORE)==BEFORE

def image(raw,flip):
    assert type(flip)is int and flip in(0,1)
    x=cells(raw);return frozenset(XY[i]for i in x)if flip else x

def select(raw):
    x=cells(raw);assert BASE<=x and not x&BEFORE
    return next((q for q in (24,104,20)if q not in x),None)

def selected_frame(raw):
    x=cells(raw);assert len(x)==7 and BASE<=x and not x&BEFORE and not won(x)
    q=select(x);assert q is not None,'No free member of the pure selector domain'
    if q==20:return q,'corner20',0,x
    flip=int(q==104);return q,'main24',flip,image(x,flip)

def initial_choice(raw):
    x=cells(raw);assert len(x)==6 and BASE<=x and not x&BEFORE and not won(x)
    hs=holes(x,BEFORE);assert len(hs)<=1
    if hs:return next(iter(hs)),'forced_wait'
    q=select(x)
    if q is None:
        assert x==BASE|{20,24,104};return 4,'literal_wait'
    return q,'selector_wait'

def initial_positions():
    variables=sorted(BOARD-BASE-BEFORE)
    assert len(variables)==117 and comb(117,3)==260130
    for k in range(2,len(variables)):
        for j in range(1,k):
            for i in range(j):yield i+comb(j,2)+comb(k,3),BASE|{variables[i],variables[j],variables[k]}

def selector_positions(q):
    assert q in(24,104,20)
    b=BASE if q==24 else BASE|{24}if q==104 else BASE|{24,104}
    before=BEFORE|{q};degree=7-len(b)
    for extra in combinations(sorted(BOARD-b-before),degree):yield b|frozenset(extra)

def selector_index(q,x):
    assert q in(24,104,20)
    b=BASE if q==24 else BASE|{24}if q==104 else BASE|{24,104}
    before=BEFORE|{q};variables=sorted(BOARD-b-before)
    order={v:i for i,v in enumerate(variables)}
    x=cells(x);assert len(x)==7 and b<=x and not x&before
    return sum(comb(order[v],k)for k,v in enumerate(sorted(x-b),1))

def pending_positions(h):
    assert h in H
    f=p.Frame('force'+str(h))
    for extra in combinations(f.variables,2):yield f.base|frozenset(extra)

