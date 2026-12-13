"""Independent geometry. No discovery table or saved classification is read."""
if not __debug__:
    raise RuntimeError('Assertions required')
from array import array
from bisect import bisect_right
from collections import Counter
from functools import lru_cache
from itertools import combinations, product
from math import comb
from pathlib import Path
import hashlib
import json

HERE = Path(__file__).resolve().parent
ROOT = next(p for p in HERE.parents if (p/'ordinary-5x5x5/FiveCube/Board.lean').is_file())
CASE = ROOT/'ordinary-5x5x5'
BOARD = frozenset(range(125))
BASE = frozenset((0,1,120))
BEFORE = frozenset((4,31,33,60,62,91))
VARIABLES = tuple(sorted(BOARD-BASE-BEFORE))
RANK = {p:i for i,p in enumerate(VARIABLES)}
TOTAL, NONWINNING = 7160245, 7160234
WINS = frozenset((2623, 3377, 6479, 2266403, 2376494, 2845283, 2973187, 3380219, 5337058, 5546245, 7160244))
COUNTS = (7154957,11,5223,54)
CHOOSE = {k:tuple(comb(i,k) for i in range(126)) for k in (1,2,3,4)}
assert len(VARIABLES) == 116 and comb(116,4) == TOTAL

def encoded(value):
    return (json.dumps(value,sort_keys=True,separators=(',',':'),allow_nan=False)+'\n').encode()

def cells(raw):
    assert isinstance(raw,(list,tuple,set,frozenset))
    assert all(type(p) is int and p in BOARD for p in raw)
    out = frozenset(raw)
    assert len(out) == len(raw)
    return out

def bits(raw):
    return sum(1 << p for p in raw)

def lines():
    result = set()
    for step in product((-1,0,1),repeat=3):
        if next((v for v in step if v),0) != 1:
            continue
        for start in product(range(5),repeat=3):
            if all(0 <= a+4*b < 5 for a,b in zip(start,step)):
                result.add(frozenset(sum((start[j]+i*step[j])*(25,5,1)[j]
                                         for j in range(3)) for i in range(5)))
    assert len(result) == 109
    return tuple(sorted(result,key=lambda e:tuple(sorted(e))))

LINES = lines()
MASKS = tuple(map(bits,LINES))
LIVE = tuple(e for e in MASKS if not e & bits(BEFORE))

def classify_bits(x, live):
    holes, tails = set(), []
    for edge in live:
        n = (edge & x).bit_count()
        if n == 5:
            return 1, ()
        if n == 4:
            hole = edge & ~x
            assert hole.bit_count() == 1
            holes.add(hole.bit_length()-1)
        elif n == 3:
            tails.append(edge & ~x)
    assert len(holes) <= 1, 'A multiple-hole root is not admitted by this source.'
    if holes:
        return 2, tuple(holes)
    if any(a != b and a & b for i,a in enumerate(tails) for b in tails[:i]):
        return 3, ()
    return 0, ()

def classify(x, o=BEFORE):
    x,o = cells(x),cells(o)
    assert not x & o
    return classify_bits(bits(x),LIVE if o == BEFORE else tuple(e for e in MASKS if not e & bits(o)))

def won(x):
    value = bits(cells(x))
    return any(e & value == e for e in MASKS)

def holes(x,o):
    x,o = cells(x),cells(o)
    assert not x & o
    return frozenset(next(iter(e-x)) for e in LINES if not e & o and len(e & x) == 4)

def positions():
    index=0
    for l in range(3,116):
        for k in range(2,l):
            for j in range(1,k):
                for i in range(j):
                    assert index==i+comb(j,2)+comb(k,3)+comb(l,4)
                    yield index,BASE|{VARIABLES[i],VARIABLES[j],VARIABLES[k],VARIABLES[l]}
                    index+=1
    assert index==TOTAL

def index_of(raw):
    x=cells(raw)
    assert BASE<=x and len(x)==7 and not x&BEFORE
    return sum(comb(RANK[p],k) for k,p in enumerate(sorted(x-BASE),1))

def decode(index):
    assert type(index)is int and 0<=index<TOTAL
    left=index;limit=len(VARIABLES);ranks=[]
    for k in range(4,0,-1):
        p=bisect_right(CHOOSE[k],left,0,limit)-1
        assert p>=k-1
        ranks.append(p);left-=comb(p,k);limit=p
    assert left==0
    return BASE|{VARIABLES[p] for p in ranks}

@lru_cache(maxsize=1)
def flags():
    # Independent finite carrier construction; the C++ gate scans every board.
    actual=[e for e in LINES if not e&BEFORE]
    assert max(len(e&BASE) for e in actual)==1
    assert all(len(a&b)<=1 for a,b in combinations(LINES,2))
    out=bytearray(TOTAL);unique_holes={}
    for edge in actual:
        seed=BASE|edge;left=7-len(seed)
        if left>=0:
            for extra in combinations(sorted(BOARD-seed-BEFORE),left):
                out[index_of(seed|frozenset(extra))]=1
    for edge in actual:
        for h in edge-BASE:
            seed=BASE|(edge-{h});left=7-len(seed)
            if left<0:continue
            for extra in combinations(sorted(BOARD-seed-BEFORE-{h}),left):
                x=seed|frozenset(extra);i=index_of(x)
                if out[i]==1:continue
                if i in unique_holes:assert unique_holes[i]==h
                unique_holes[i]=h;out[i]=2
    for a,b in combinations(actual,2):
        meet=a&b
        if not meet or meet&BASE:continue
        p,=meet;na,nb=3-len(a&BASE),3-len(b&BASE)
        if na+nb>4:continue
        for xa in combinations(sorted(a-BASE-{p}),na):
            for xb in combinations(sorted(b-BASE-{p}),nb):
                seed=BASE|frozenset(xa)|frozenset(xb);left=7-len(seed)
                if left<0:continue
                for extra in combinations(sorted(BOARD-seed-BEFORE-{p}),left):
                    x=seed|frozenset(extra);i=index_of(x)
                    if out[i] in (1,2):continue
                    if classify(x)[0]==3:out[i]=3
    assert tuple(out.count(k) for k in range(4))==COUNTS
    assert {i for i,k in enumerate(out) if k==1}==WINS
    return bytes(out)

def frame():
    return {'base_x':sorted(BASE),'before_o6':sorted(BEFORE),'variables':list(VARIABLES),
            'degree':4,'raw_positions':TOTAL,'nonwinning_positions':NONWINNING,
            'quiet_positions':COUNTS[0],'single_four_positions':COUNTS[2],
            'X_win_positions':COUNTS[1],'quiet_fork_positions':COUNTS[3]}

def geometry():
    classes=flags()
    return {'raw_positions':TOTAL,'nonwinning_positions':NONWINNING,
            'quiet_positions':COUNTS[0],'excluded_X_win_indices':sorted(WINS),
            'current_four_positions':COUNTS[2],'quiet_fork_positions':COUNTS[3],
            'classification_sha256':hashlib.sha256(classes).hexdigest()}
