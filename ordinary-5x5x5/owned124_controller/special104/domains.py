"""Exact 32 post-O7 obligations; geometry is independent of discovery."""
if not __debug__:
    raise RuntimeError('Assertions are required.')

from itertools import product
from functools import lru_cache
from pathlib import Path
import hashlib
import json

HERE = Path(__file__).resolve().parent
ROOT = next(p for p in HERE.parents if (p/'ordinary-5x5x5/FiveCube/Board.lean').is_file())
CASE = ROOT/'ordinary-5x5x5'
TASKS = HERE.parent/'selected104_tasks.json'
TASK_SHA = '49677764a4aa58f2224a9bf2bca4f9d7634e6d1dbef949d185b21420c1b1f3c7'
BOARD = frozenset(range(125))
BASE = frozenset({1, 104, 120, 124})
O = frozenset({0, 20, 33, 41, 62, 83, 91})
EXTRAS = {
    4868: (26,31,36), 8435: (40,42,43), 9101: (40,42,44),
    9137: (40,43,44), 9138: (42,43,44), 10253: (26,31,46),
    10367: (26,36,46), 10372: (31,36,46), 21178: (5,31,57),
    28405: (23,43,63), 66326: (21,61,81), 70299: (80,81,82),
    73074: (80,81,84), 73148: (80,82,84), 73149: (81,82,84),
    97066: (15,67,93), 98515: (78,88,93), 116795: (78,88,98),
    117121: (78,93,98), 117130: (88,93,98), 127082: (21,61,101),
    128298: (21,81,101), 128336: (61,81,101), 134729: (23,43,103),
    135603: (23,63,103), 135621: (43,63,103), 157202: (5,31,109),
    158126: (5,57,109), 158151: (31,57,109), 211716: (15,67,119),
    213432: (15,93,119), 213480: (67,93,119),
}

def unique(pairs):
    result = dict(pairs)
    assert len(result) == len(pairs), 'Duplicate JSON key.'
    return result

def read(path):
    return json.loads(Path(path).read_text(), object_pairs_hook=unique)

def meta(path):
    data = Path(path).read_bytes()
    return {'bytes': len(data), 'sha256': hashlib.sha256(data).hexdigest()}

def lines():
    result = set()
    for delta in product((-1,0,1), repeat=3):
        if next((q for q in delta if q), 0) != 1:
            continue
        for start in product(range(5), repeat=3):
            if all(0 <= a+4*b < 5 for a,b in zip(start,delta)):
                result.add(frozenset(sum((start[j]+i*delta[j])*(25,5,1)[j]
                                        for j in range(3)) for i in range(5)))
    assert len(result) == 109
    return tuple(sorted(result, key=lambda e: tuple(sorted(e))))

def targets():
    assert meta(TASKS)['sha256'] == TASK_SHA
    raw = read(TASKS)
    assert raw['format'] == 'OWNED124-SPECIAL104-PURE-TASKS-V1'
    assert raw['post_round'] == 7 and raw['required'] == 32
    rows = {row['index']: row for row in raw['targets']}
    assert len(rows) == len(raw['targets']) == 32 and set(rows) == set(EXTRAS)
    result = {}
    ls = lines()
    for index, extra in EXTRAS.items():
        x = BASE | set(extra)
        assert len(x) == len(O) == 7 and x.isdisjoint(O)
        assert rows[index]['x'] == sorted(x) and rows[index]['o'] == sorted(O)
        assert set(rows[index]['actual_x6']) == x-{104}
        assert not any(e <= x for e in ls)
        assert all(len(e & x) <= 3 for e in ls if not e & O)
        result[index] = frozenset(x)
    assert len(set(result.values())) == 32
    return result

def holes(x, o, ls):
    return {next(iter(e-x)) for e in ls if not e&o and len(e&x) == 4}

def won(x, ls):
    return any(e <= x for e in ls)

LINES = lines()

def status(x, o):
    x, o = frozenset(x), frozenset(o)
    live = [e for e in LINES if not e&o]
    hs = holes(x, o, live)
    tails = [e-x for e in live if len(e&x) == 3]
    return {'win': won(x, live), 'holes': sorted(hs),
            'fork': any(a != b and a&b for i,a in enumerate(tails) for b in tails[:i]),
            'maximum': max((len(e&x) for e in live), default=0)}

@lru_cache(maxsize=1)
def child_domain():
    parents = targets()
    roots = tuple(map(frozenset, sorted({tuple(sorted(x|{p}))
        for x in parents.values() for p in BOARD-x-O})))
    assert len(roots) == 3528
    index = {x:i for i,x in enumerate(roots)}
    bindings = {key:{p:index[x|{p}] for p in sorted(BOARD-x-O)}
                for key,x in parents.items()}
    assert sum(map(len, bindings.values())) == 3552
    states = [status(x,O) for x in roots]
    assert all(not s['win'] and len(s['holes']) <= 1 for s in states)
    assert sum(bool(s['holes']) for s in states) == 12
    return roots, bindings

@lru_cache(maxsize=512)
def capacity(o, axis):
    """Elementary necessary five-slice resource bound, used only to order search."""
    o = frozenset(o)
    coord = lambda p: (p//25,p//5%5,p%5)
    other = [a for a in range(3) if a != axis]
    live = [e for e in LINES if not e&o]
    total = 0
    for z in range(5):
        rows,cols = set(),set()
        for e in live:
            points=[coord(p) for p in e]
            if not all(c[axis]==z for c in points):
                continue
            if len({c[other[0]] for c in points})==1:
                rows.add(points[0][other[0]])
            elif len({c[other[1]] for c in points})==1:
                cols.add(points[0][other[1]])
        r,c=len(rows),len(cols)
        bound=max(3*min(r,c),2*max(r,c))
        if {r,c}=={3,4}:
            bound=max(bound,10)
        if not any(coord(p)[axis]==z for p in o):
            bound=max(bound,16)
        total+=bound
    return total+2*sum(len({coord(p)[axis] for p in e})>1 for e in live)
