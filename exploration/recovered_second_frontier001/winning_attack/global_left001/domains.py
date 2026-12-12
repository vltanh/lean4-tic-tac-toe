"""Independent degree-five geometry for candidate repairs only."""
from itertools import product
from math import comb

BOARD = frozenset(range(125))
BASE = frozenset((1, 4, 93))
BEFORE = frozenset((0, 31, 33, 62, 91, 120, 124))
VARIABLES = tuple(sorted(BOARD-BASE-BEFORE))
OFFSET = {p:i for i,p in enumerate(VARIABLES)}
TOTAL = comb(115, 5)
LINES = set()
for step in product((-1,0,1), repeat=3):
    if not any(step): continue
    for start in product(*[range(5) if d==0 else (0,) if d==1 else (4,) for d in step]):
        LINES.add(frozenset(sum((start[j]+k*step[j])*(25,5,1)[j] for j in range(3)) for k in range(5)))
assert len(LINES)==109 and len(VARIABLES)==115 and TOTAL==153476148
LINES = tuple(sorted(LINES,key=lambda s:tuple(sorted(s))))
LIVE = tuple(line for line in LINES if not line&BEFORE)
assert all(len(line&BASE)<=1 for line in LIVE)

def index(x):
    x=frozenset(x)
    assert BASE<=x and len(x)==8 and not x&BEFORE
    ranks=sorted(OFFSET[p] for p in x-BASE)
    return sum(comb(r,k) for k,r in enumerate(ranks,1))

def decode(i):
    assert type(i)is int and 0<=i<TOTAL
    original=i;maximum=114;extra=set()
    for k in range(5,0,-1):
        while maximum>=0 and comb(maximum,k)>i: maximum-=1
        assert maximum>=0
        extra.add(VARIABLES[maximum]);i-=comb(maximum,k);maximum-=1
    x=BASE|extra
    assert i==0 and index(x)==original
    return frozenset(x)

def won(x): return any(line<=x for line in LINES)
def holes(x,o=BEFORE):
    return {next(iter(line-x)) for line in LINES if not line&o and len(line&x)==4}

def exclusions():
    wins=set()
    for line in LIVE:
        need=line-BASE
        if len(need)==5: wins.add(index(BASE|need))
        else:
            assert len(need)==4
            wins.update(index(BASE|need|{p}) for p in VARIABLES if p not in need)
    doubles=set()
    carriers=[line for line in LIVE if len(line&BASE)==1]
    for ai,a in enumerate(carriers):
        for b in carriers[ai+1:]:
            for ha in a-BASE:
                for hb in b-BASE:
                    x=BASE|(a-{ha})|(b-{hb})
                    if len(x)==8 and not won(x) and len(holes(x))>1: doubles.add(index(x))
    assert len(wins)==1164 and len(doubles)==18 and not wins&doubles
    return wins,doubles

def legal_replies(x):
    assert not won(x)
    hs=holes(x)
    assert len(hs)<=1
    if hs:return hs
    allowed=set(BOARD-x-BEFORE)
    pairs=[line-x for line in LIVE if len(line&x)==3]
    for i,a in enumerate(pairs):
        for b in pairs[i+1:]:
            if len(a&b)==1 and len(a|b)==3: allowed.intersection_update(a|b)
    return allowed
