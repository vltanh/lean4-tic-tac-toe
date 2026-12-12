"""Independent b30 normal geometry and exact public-source motions."""
if not __debug__:
    raise RuntimeError('Assertions required')
from itertools import combinations,product
from pathlib import Path
from math import comb
import hashlib,json
HERE=Path(__file__).resolve().parent
ROOT=next(p for p in HERE.parents if (p/'ordinary-5x5x5/FiveCube/Board.lean').is_file())
CASE=ROOT/'ordinary-5x5x5'
BOARD=frozenset(range(125));BASE=frozenset((1,30,93))
BEFORE=frozenset((0,31,33,62,124));O6=BEFORE|{91}
ENDPOINTS=frozenset((4,120));DOUBLE=BASE|ENDPOINTS
Q=O6|{4}
GHOST4_MOTION=(33, 30, 32, 34, 31, 48, 45, 47, 49, 46, 38, 35, 37, 39, 36, 28, 25, 27, 29, 26, 43, 40, 42, 44, 41, 108, 105, 107, 109, 106, 123, 120, 122, 124, 121, 113, 110, 112, 114, 111, 103, 100, 102, 104, 101, 118, 115, 117, 119, 116, 58, 55, 57, 59, 56, 73, 70, 72, 74, 71, 63, 60, 62, 64, 61, 53, 50, 52, 54, 51, 68, 65, 67, 69, 66, 8, 5, 7, 9, 6, 23, 20, 22, 24, 21, 13, 10, 12, 14, 11, 3, 0, 2, 4, 1, 18, 15, 17, 19, 16, 83, 80, 82, 84, 81, 98, 95, 97, 99, 96, 88, 85, 87, 89, 86, 78, 75, 77, 79, 76, 93, 90, 92, 94, 91)
DOUBLE_MOTION=(33, 30, 32, 34, 31, 108, 105, 107, 109, 106, 58, 55, 57, 59, 56, 8, 5, 7, 9, 6, 83, 80, 82, 84, 81, 48, 45, 47, 49, 46, 123, 120, 122, 124, 121, 73, 70, 72, 74, 71, 23, 20, 22, 24, 21, 98, 95, 97, 99, 96, 38, 35, 37, 39, 36, 113, 110, 112, 114, 111, 63, 60, 62, 64, 61, 13, 10, 12, 14, 11, 88, 85, 87, 89, 86, 28, 25, 27, 29, 26, 103, 100, 102, 104, 101, 53, 50, 52, 54, 51, 3, 0, 2, 4, 1, 78, 75, 77, 79, 76, 43, 40, 42, 44, 41, 118, 115, 117, 119, 116, 68, 65, 67, 69, 66, 18, 15, 17, 19, 16, 93, 90, 92, 94, 91)
DOUBLE_INVERSE=tuple(DOUBLE_MOTION.index(p) for p in BOARD)

def encoded(value):return (json.dumps(value,sort_keys=True,separators=(',',':'),allow_nan=False)+'\n').encode()
def read(path):
    def unique(items):
        out=dict(items);assert len(out)==len(items);return out
    def bad(value):raise ValueError(value)
    return json.loads(Path(path).read_bytes(),object_pairs_hook=unique,parse_constant=bad)
def meta(path):
    path=Path(path);h=hashlib.sha256();size=0
    with path.open('rb') as f:
        for b in iter(lambda:f.read(1<<20),b''):h.update(b);size+=len(b)
    return {'bytes':size,'sha256':h.hexdigest()}
def cells(raw,size=None):
    assert isinstance(raw,(list,tuple,set,frozenset)) and all(type(p) is int and p in BOARD for p in raw)
    x=frozenset(raw);assert len(x)==len(raw) and (size is None or len(x)==size);return x

def lines():
    out=set()
    for delta in product((-1,0,1),repeat=3):
        if not any(delta):continue
        starts=[range(5) if d==0 else (0,) if d==1 else (4,) for d in delta]
        for start in product(*starts):out.add(frozenset(sum((start[j]+t*delta[j])*(25,5,1)[j] for j in range(3)) for t in range(5)))
    assert len(out)==109
    assert all(len(a&b)<=1 for a,b in combinations(out,2))
    return tuple(sorted(out,key=lambda e:tuple(sorted(e))))
LINES=lines()
def image(x,m):return frozenset(m[p] for p in x)
def won(x):return any(e<=x for e in LINES)
def holes(x,o):return frozenset(next(iter(e-x)) for e in LINES if not e&o and len(e&x)==4)
for m in (GHOST4_MOTION,DOUBLE_MOTION):
    assert set(m)==BOARD and {image(e,m) for e in LINES}==set(LINES)
assert image(Q,GHOST4_MOTION)==O6|{120}
assert image({1,93,120},GHOST4_MOTION)<=BASE|{4}
assert image({0,4,33,62,91,124},DOUBLE_MOTION)==O6
assert image({1,31,93,120},DOUBLE_MOTION)<=DOUBLE
assert all(e&Q or len(e&(BASE|{120}))<=1 for e in LINES)
assert all(e&(O6|{120}) or len(e&(BASE|{4}))<=1 for e in LINES)
assert all(e&O6 or len(e&DOUBLE)<=1 for e in LINES)
DOUBLE_VARIABLES=tuple(sorted(BOARD-DOUBLE-O6))
assert len(DOUBLE_VARIABLES)==114 and comb(114,2)==6441

def double_position(raw):
    x=cells(raw,7);assert DOUBLE<=x and not x&O6 and not won(x) and not holes(x,O6);return x

def four_roots(base,o,size,avoid=()):
    free=BOARD-base-o-frozenset(avoid);out={}
    for e in LINES:
        if e&o:continue
        for h in e-base:
            need=(e-{h})-base
            if not need<=free or len(base|need)>size:continue
            for extra in combinations(sorted(free-need-{h}),size-len(base|need)):
                x=base|need|frozenset(extra)
                if not won(x):out.setdefault(x,set()).add(h)
    assert all(holes(x,o)==hs and len(hs)==1 for x,hs in out.items())
    return out

def guard_census():
    first=[];occupied={};ordered=[]
    for x6,hs in four_roots(BASE,BEFORE,6,(91,)).items():
        h=next(iter(hs))
        if h==91:continue
        x=x6|{91};o=BEFORE|{h}
        assert not won(x) and not holes(x,o)
        first.append({'kind':'first91','x':sorted(x),'before':sorted(o),'hole':h,'x6':sorted(x6)})
    first.sort(key=lambda r:(r['x'],r['before']))
    for r,mate in ((4,120),(120,4)):
        for x7,hs in four_roots(BASE|{r},O6,7,(mate,)).items():
            h=next(iter(hs));assert h not in ENDPOINTS
            x=x7|{mate};o=O6|{h};assert not won(x) and not holes(x,o)
            k=(tuple(sorted(x)),tuple(sorted(o)))
            occupied.setdefault(k,{'kind':'occupied_mate','x':sorted(x),'before':sorted(o),'hole':h})
            ordered.append({'source_x7':sorted(x7),'owned_endpoint':r,'arrival':mate,'hole':h,'target':k})
    rows=first+[occupied[k]for k in sorted(occupied)];lookup={}
    for i,row in enumerate(rows):
        row['index']=i;lookup[(tuple(row['x']),tuple(row['before']))]=i
    for row in ordered:row['target_index']=lookup[row.pop('target')]
    return {'format':'B30-NORMAL-GUARD-GEOMETRY-V1','geometry_only':True,'new_completed_source_claim':False,'first91_roots':len(first),'occupied_mate_roots':len(occupied),'occupied_mate_orderings':len(ordered),'entries':rows,'ordered_occupied_bindings':ordered}
