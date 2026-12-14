"""Independent geometry. No discovery table or saved classification is read."""
if not __debug__:
    raise RuntimeError('Assertions required')
from array import array
from bisect import bisect_right
from collections import Counter
from functools import lru_cache
from itertools import product
from math import comb
from pathlib import Path
import hashlib
import json

HERE = Path(__file__).resolve().parent
ROOT = next(p for p in HERE.parents if (p/'ordinary-5x5x5/FiveCube/Board.lean').is_file())
CASE = ROOT/'ordinary-5x5x5'
BOARD = frozenset(range(125))
BASE = frozenset((1,91,93,120))
BEFORE = frozenset((0,31,33,62,90,124))
VARIABLES = tuple(sorted(BOARD-BASE-BEFORE))
RANK = {p:i for i,p in enumerate(VARIABLES)}
TOTAL = NONWINNING = 246905
WINS = frozenset()
COUNTS = (246849,0,56,0)
CHOOSE = {k:tuple(comb(i,k) for i in range(116)) for k in (2,3)}
assert len(VARIABLES) == 115 and comb(115,3) == TOTAL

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
    index = 0
    for k in range(2,115):
        for j in range(1,k):
            for i in range(j):
                assert index == i+comb(j,2)+comb(k,3)
                yield index,BASE|{VARIABLES[i],VARIABLES[j],VARIABLES[k]}
                index += 1
    assert index == TOTAL

def index_of(raw):
    x = cells(raw)
    assert BASE <= x and len(x) == 7 and not x & BEFORE
    i,j,k = sorted(RANK[p] for p in x-BASE)
    return i+comb(j,2)+comb(k,3)

def decode(index):
    assert type(index) is int and 0 <= index < TOTAL
    k = bisect_right(CHOOSE[3],index)-1
    rem = index-CHOOSE[3][k]
    j = bisect_right(CHOOSE[2],rem,0,k)-1
    i = rem-CHOOSE[2][j]
    assert 0 <= i < j < k < 115
    return BASE|{VARIABLES[i],VARIABLES[j],VARIABLES[k]}

@lru_cache(maxsize=1)
def flags():
    result = bytes(classify_bits(bits(x),LIVE)[0] for _,x in positions())
    assert len(result) == TOTAL and tuple(result.count(k) for k in range(4)) == COUNTS
    assert {i for i,k in enumerate(result) if k == 1} == WINS
    return result

def frame():
    return {'base_x':sorted(BASE),'before_o6':sorted(BEFORE),'variables':list(VARIABLES),
            'degree':3,'raw_positions':TOTAL,'nonwinning_positions':NONWINNING,
            'quiet_positions':246849,'single_four_positions':56,
            'X_win_positions':0,'quiet_fork_positions':0}

def geometry():
    classes = flags()
    return {'raw_positions':TOTAL,'nonwinning_positions':NONWINNING,
            'quiet_positions':COUNTS[0],'excluded_X_win_indices':sorted(WINS),
            'current_four_positions':COUNTS[2],'quiet_fork_positions':COUNTS[3],
            'classification_sha256':hashlib.sha256(classes).hexdigest()}
