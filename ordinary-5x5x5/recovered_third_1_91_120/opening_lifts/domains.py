"""Independent finite opening geometry; no source completeness is inferred."""
if not __debug__:
    raise RuntimeError('Assertions required')
from collections import Counter
from itertools import combinations,product
from pathlib import Path
import hashlib
import json

HERE=Path(__file__).resolve().parent
ROOT=next(p for p in HERE.parents if (p/'ordinary-5x5x5/FiveCube/Board.lean').is_file())
CASE=ROOT/'ordinary-5x5x5'
TASK=HERE.parent
BOARD=frozenset(range(125))
P=frozenset((1,91,120))
O2=frozenset((33,62))
O3=O2|{31}
NORMAL_O4=O3|{0}
EARLY_O4=O3|{124}
PROVIDERS=('normal','owned124','early0')

def encoded(value):
    return (json.dumps(value,sort_keys=True,separators=(',',':'),allow_nan=False)+'\n').encode()

def meta(path):
    raw=Path(path).read_bytes()
    return {'bytes':len(raw),'sha256':hashlib.sha256(raw).hexdigest()}

def cells(raw,size=None):
    assert isinstance(raw,(list,tuple,set,frozenset))
    assert all(type(p) is int and p in BOARD for p in raw)
    x=frozenset(raw)
    assert len(x)==len(raw) and (size is None or len(x)==size)
    return x

def lines():
    answer=set()
    for start in product(range(5),repeat=3):
        for step in product((-1,0,1),repeat=3):
            if next((v for v in step if v),0)!=1:continue
            if all(0<=start[j]+4*step[j]<5 for j in range(3)):
                answer.add(frozenset(sum((start[j]+i*step[j])*(25,5,1)[j]
                                        for j in range(3)) for i in range(5)))
    assert len(answer)==109
    return tuple(sorted(answer,key=lambda x:tuple(sorted(x))))

LINES=lines()

def won(x):return any(line<=x for line in LINES)

def holes(x,o):
    return {next(iter(line-x)) for line in LINES if not line&o and len(line&x)==4}

def fourth(x4):
    x=cells(x4,4)
    assert P<=x and not x&O3 and not won(x)
    q=124 if 0 in x else 0
    assert q in BOARD-x-O3 and not holes(x,O3)
    return q,O3|{q}

def binding(x4,xp):
    x=cells(x4,4);q,o=fourth(x)
    assert type(xp) is int and xp in BOARD-x-o
    xx=x|{xp}
    assert not won(xx) and not holes(xx,o)
    name='early0' if 0 in x else 'owned124' if 124 in xx else 'normal'
    assert o==(EARLY_O4 if name=='early0' else NORMAL_O4)
    return name,xx,o

def fifth_domain(name):
    assert name in PROVIDERS
    if name=='normal':
        return {P|frozenset(pair) for pair in combinations(sorted(BOARD-P-NORMAL_O4-{124}),2)}
    base=P|({124} if name=='owned124' else {0})
    o=NORMAL_O4 if name=='owned124' else EARLY_O4
    return {base|{p} for p in BOARD-base-o}

def geometry():
    assert len(P)==3 and len(O2)==2 and not P&O2
    assert 31 in BOARD-P-O2 and not won(P) and not won(O3)
    # O3 blocks every line containing two of the three fixed X marks.
    assert all(line&O3 or len(line&P)<=1 for line in LINES)
    counts=Counter();seen={name:Counter() for name in PROVIDERS};digest=hashlib.sha256()
    fourths=0
    for p in sorted(BOARD-P-O3):
        x4=P|{p};q,o=fourth(x4);fourths+=1
        assert max(len(line&x4) for line in LINES if not line&o)<=2
        for xp in sorted(BOARD-x4-o):
            name,x5,before=binding(x4,xp)
            assert max(len(line&x5) for line in LINES if not line&before)<=3
            counts[name]+=1;seen[name][x5]+=1
            digest.update(encoded([p,q,xp,name,sorted(x5),sorted(before)]))
    assert fourths==119 and dict(counts)=={'early0':117,'normal':13572,'owned124':234}
    for name in PROVIDERS:
        assert set(seen[name])==fifth_domain(name)
        assert set(seen[name].values())==({1} if name=='early0' else {2})
    distinct={name:len(seen[name]) for name in PROVIDERS}
    assert distinct=={'normal':6786,'owned124':117,'early0':117}
    return {'format':'THIRD31-OPENING-GEOMETRY-V1','conditional_geometry_only':True,
            'complete_third_claimed':False,'root_x3':sorted(P),'before_o2':sorted(O2),
            'actual_O3':31,'fourth_replies':fourths,'fifth_histories':sum(counts.values()),
            'fifth_histories_by_provider':dict(counts),'distinct_fifths_by_provider':distinct,
            'no_X_win_or_current_four_before_O5':True,'binding_sha256':digest.hexdigest()}

if __name__=='__main__':
    data=geometry();path=HERE/'geometry.json';raw=encoded(data)
    if path.exists():assert path.read_bytes()==raw
    else:path.write_bytes(raw)
    print(json.dumps(data,indent=2,sort_keys=True))
