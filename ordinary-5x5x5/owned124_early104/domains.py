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
BASE = frozenset((1,104,120,124))
BEFORE = frozenset((0,4,20,33,62,91))
O5 = BEFORE-{4}
VARIABLES = tuple(sorted(BOARD-BASE-BEFORE))
RANK = {p:i for i,p in enumerate(VARIABLES)}
TOTAL, NONWINNING, REQUIRED = 246905,246902,246901
WINS = frozenset((209612,227481,246904))
OPTIONAL = 109649
COUNTS = (245856,3,1040,6)
# These fifteen quiet H6 entries are dispatched elsewhere in the declared
# opening route. Their earlier proofs are not premises of this larger source:
# every nonwinning H7 state, including the optional one, is proved here.
OTHER_ENTRY_PAIRS = frozenset(((12,19),(19,24),(19,100),(24,45),(24,95),
    (24,105),(24,115),(30,90),(34,94),(41,83),(43,81),(52,79),
    (90,92),(90,94),(92,94)))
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
LIVE5 = tuple(e for e in MASKS if not e & bits(O5))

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
    assert result[OPTIONAL] == 0
    return result

def frame():
    return {'base_x':sorted(BASE),'before_o6':sorted(BEFORE),'variables':list(VARIABLES),
            'degree':3,'raw_positions':TOTAL,'nonwinning_positions':NONWINNING,
            'required_positions':REQUIRED,'optional_already_completed_index':OPTIONAL}

def route_census():
    """Bind the required route independently, without a historical report premise."""
    arrivals = array('B',[0])*TOTAL
    prefixes = quiet_before_split = 0
    omitted = set()
    for j in range(1,115):
        for i in range(j):
            x6 = BASE|{VARIABLES[i],VARIABLES[j]}
            if classify_bits(bits(x6),LIVE5)[0] != 0:
                continue
            assert 4 in BOARD-x6-O5
            quiet_before_split += 1
            pair = tuple(sorted(x6-BASE))
            if pair in OTHER_ENTRY_PAIRS:
                omitted.add(pair)
                continue
            prefixes += 1
            for xp in BOARD-x6-BEFORE:
                index = index_of(x6|{xp})
                assert index not in WINS
                arrivals[index] += 1
    assert quiet_before_split == 6546 and omitted == OTHER_ENTRY_PAIRS
    assert prefixes == 6531 and sum(arrivals) == 738003
    assert {i for i,n in enumerate(arrivals) if not n} == WINS|{OPTIONAL}
    counts = Counter(arrivals)
    assert counts == {0:4,1:17,2:2666,3:244218}
    return {'required_route_positions':REQUIRED,'optional_nonroute_position':OPTIONAL,
            'quiet_H6_before_other_entry_split':quiet_before_split,
            'declared_other_entry_H6_pairs':sorted(map(list,omitted)),
            'quiet_H6_predecessors':prefixes,'ordered_H6_H7_bindings':sum(arrivals),
            'required_arrival_multiplicities':{str(n):counts[n] for n in (1,2,3)},
            'required_binding_sha256':hashlib.sha256(arrivals.tobytes()).hexdigest()}

def geometry():
    classes = flags()
    return {'raw_positions':TOTAL,'nonwinning_positions':NONWINNING,
            'quiet_positions':COUNTS[0],'excluded_X_win_indices':sorted(WINS),
            'current_four_positions':COUNTS[2],'quiet_fork_positions':COUNTS[3],
            'classification_sha256':hashlib.sha256(classes).hexdigest(),**route_census()}
