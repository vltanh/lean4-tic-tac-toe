"""Independent finite geometry of the normal O5=124 route."""
if not __debug__:
    raise RuntimeError('Assertions required')
from itertools import combinations, product
from pathlib import Path
import hashlib
import json

HERE = Path(__file__).resolve().parent
ROOT = next(p for p in HERE.parents if (p/'ordinary-5x5x5/FiveCube/Board.lean').is_file())
CASE = ROOT/'ordinary-5x5x5'
BOARD = frozenset(range(125))
BASE = frozenset((1,91,120))
BEFORE = frozenset((0,31,33,62))
O5 = BEFORE|{124}
B93 = BASE|{93}
PREP = (90,94,92)
PROVIDERS = ('main','early90','owned94')

def cells(raw):
    assert isinstance(raw,(list,tuple,set,frozenset))
    assert all(type(p) is int and p in BOARD for p in raw)
    assert len(raw) == len(set(raw))
    return frozenset(raw)

def encoded(value):
    return (json.dumps(value,sort_keys=True,separators=(',',':'),allow_nan=False)+'\n').encode()

def lines():
    out = set()
    for step in product((-1,0,1),repeat=3):
        if next((v for v in step if v),0) != 1:continue
        for start in product(range(5),repeat=3):
            if all(0 <= start[j]+4*step[j] < 5 for j in range(3)):
                out.add(frozenset(sum((start[j]+k*step[j])*(25,5,1)[j] for j in range(3))
                                  for k in range(5)))
    assert len(out) == 109
    return tuple(sorted(out,key=lambda x:tuple(sorted(x))))

LINES = lines()

def won(x):
    return any(line <= x for line in LINES)

def holes(x,o):
    return {next(iter(line-x)) for line in LINES if not line&o and len(line&x) == 4}

def fifths():
    for pair in combinations(sorted(BOARD-BASE-O5),2):
        yield BASE|frozenset(pair)

def validate_fifth(raw):
    x = cells(raw)
    assert len(x) == 5 and BASE <= x and not x&O5
    assert not won(x) and not holes(x,BEFORE)
    return x

def sixth(raw):
    x = cells(raw)
    assert len(x) == 6 and BASE <= x and not x&O5 and not won(x)
    if 93 not in x:
        assert 93 in BOARD-x-O5 and won(O5|{93})
        return 93,None
    q = next(p for p in PREP if p not in x)
    forced = holes(x,O5)
    assert len(forced) <= 1 and (not forced or forced == {q})
    assert not holes(x,O5|{q})
    return q,PROVIDERS[PREP.index(q)]

def frame(name):
    assert name in PROVIDERS
    i = PROVIDERS.index(name)
    return B93|frozenset(PREP[:i]),O5|{PREP[i]}

def geometry():
    digest = hashlib.sha256();starts=arrivals=wins=0;continuing={}
    for x5 in fifths():
        assert validate_fifth(x5) == x5;starts += 1
        # A first fifth mark cannot leave a live four under this prefix.
        assert max(len(line&x5) for line in LINES if not line&O5) <= 3
        for xp in sorted(BOARD-x5-O5):
            x = x5|{xp};q,name = sixth(x);arrivals += 1
            if name is None:wins += 1
            else:
                base,o = frame(name)
                assert base <= x and o == O5|{q} and not x&o
                key = tuple(sorted(x));old = continuing.setdefault(key,[name,0])
                assert old[0] == name;old[1] += 1
            digest.update(encoded([sorted(x5),xp,q,name]))
    expected = {'main':6555,'early90':114,'owned94':1}
    observed = {name:sum(row[0] == name for row in continuing.values()) for name in PROVIDERS}
    assert starts == 6786 and arrivals == 780390 and wins == 760380
    assert len(continuing) == 6670 and observed == expected
    assert all(row[1] == 3 for row in continuing.values())
    return {'fifth_roots':starts,'actual_X6_calls':arrivals,'actual_O6_wins':wins,
            'continuing_X6_histories':arrivals-wins,'distinct_continuing_X6':len(continuing),
            'continuing_by_provider':observed,'distinct_X7_bindings':753710,
            'source_bindings':{'main':740715,'early90':12882,'owned94':113},
            'setup_sha256':digest.hexdigest()}
