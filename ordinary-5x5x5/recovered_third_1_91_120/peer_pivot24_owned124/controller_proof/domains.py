"""Independent ordinary geometry after X4={1,91,120,124}."""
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
BOARD=frozenset(range(125))
F=frozenset((1,91,120,124))
O4=frozenset((0,31,33,62))
D=O4|{24}
R=frozenset((43,81,100))


def lines():
    out=set()
    for start in product(range(5),repeat=3):
        for direction in product((-1,0,1),repeat=3):
            if direction==(0,0,0):continue
            pts=[tuple(start[k]+t*direction[k] for k in range(3)) for t in range(5)]
            if all(all(0<=c<5 for c in pt) for pt in pts):
                out.add(frozenset(25*a+5*b+c for a,b,c in pts))
    assert len(out)==109
    return tuple(sorted(out,key=lambda e:tuple(sorted(e))))


LINES=lines()
def cells(raw):
    raw=tuple(raw)
    assert all(type(p) is int and p in BOARD for p in raw) and len(raw)==len(set(raw))
    return frozenset(raw)
def won(x):return any(e<=x for e in LINES)
def holes(x,o):return {next(iter(e-x)) for e in LINES if not e&o and len(e&x)==4}
def status(x,o):
    assert not x&o
    if won(x):return 'win'
    h=holes(x,o)
    if h:return 'four' if len(h)==1 else 'double_four'
    tails=[e-x for e in LINES if not e&o and len(e&x)==3]
    if any(a!=b and a&b for i,a in enumerate(tails) for b in tails[:i]):return 'fork'
    return 'quiet'
def encoded(value):return (json.dumps(value,sort_keys=True,separators=(',',':'),allow_nan=False)+'\n').encode()
def key(x):return ','.join(map(str,sorted(x)))
def xy(p):return 25*(p//5%5)+5*(p//25)+p%5
def transform(x):return frozenset(map(xy,x))
def physical_fifths():return tuple(sorted(BOARD-F-O4))
def canonical_fifths():return tuple(sorted(BOARD-F-D-R))


class BothFrame:
    def __init__(self,marker):
        assert type(marker) is int and marker in (81,100)
        self.marker=marker
        self.base=F|{43,marker}
        self.before=D|({81,100}-{marker})
        self.variables=tuple(sorted(BOARD-self.base-self.before))
        assert len(self.variables)==113 and len(self.before)==6
    def record(self):
        return {'marker':self.marker,'base_x6':sorted(self.base),'before_o6':sorted(self.before),'variables':list(self.variables)}
    def positions(self):
        for xp in self.variables:yield xp,self.base|{xp}
    def extra(self,raw):
        x=cells(raw);assert len(x)==7 and self.base<=x and not x&self.before
        xp=next(iter(x-self.base));assert xp in self.variables
        return xp


def initial_forced():
    result={}
    for a,b in combinations(canonical_fifths(),2):
        x=F|{a,b};h=holes(x,D)
        assert status(x,D) in ('quiet','four')
        if h:
            assert len(h)==1
            result[key(x)]={'x6':sorted(x),'hole':next(iter(h))}
    assert len(result)==3
    return result


def forced_sevenths():
    result={}
    initial=initial_forced()
    for marker in sorted(R):
        q=max(R-{marker});mate=next(iter(R-{marker,q}));before=D|{q}
        for a,b in combinations(canonical_fifths(),2):
            x=F|{marker,a,b};h=holes(x,before)
            assert status(x,before) in ('quiet','four')
            if not h:continue
            assert len(h)==1
            row={'marker':marker,'q6':q,'mate':mate,'x7':sorted(x),'before_o6':sorted(before),'hole':next(iter(h))}
            old=x-{marker}
            row['route']='initial_guard' if key(old) in initial else 'endpoint_guard'
            if row['route']=='initial_guard':row['guard_x6']=sorted(old)
            result[key(x)]=row
    assert len(result)==21 and Counter(r['route'] for r in result.values())=={'initial_guard':9,'endpoint_guard':12}
    return result


def geometry():
    assert transform(F)==F and transform(O4)==O4
    assert {transform(e) for e in LINES}==set(LINES)
    assert len(physical_fifths())==117 and len(canonical_fifths())==113
    normalization={str(a):xy(a) if a in R|{24} else a for a in physical_fifths()}
    assert set(normalization.values())==set(canonical_fifths())
    distinct,ordered=Counter(),Counter();digest=hashlib.sha256();dual=[]
    for a,b in combinations(canonical_fifths(),2):
        x=F|{a,b};kind=status(x,D)
        if kind=='four':route='initial_forced'
        else:
            assert kind=='quiet'
            unsafe=[r for r in sorted(R) if status(x|{r},D|(R-{r}))!='quiet']
            assert len(unsafe)<=1
            q=unsafe[0] if unsafe else 100
            route='switch_counter' if q!=100 else 'default_counter'
            endpoints=sorted(R-{q});dual.append((sorted(x),q,endpoints))
        distinct[route]+=1
    for a in canonical_fifths():
        for xp in sorted(BOARD-(F|{a})-D):
            x=F|{a,xp}
            route='owned_endpoint' if xp in R else 'initial_forced' if holes(x,D) else 'dual'
            ordered[route]+=1;digest.update(encoded([a,xp,route]))
    both={str(m):BothFrame(m).record() for m in (81,100)}
    for m in (81,100):assert all(status(x,BothFrame(m).before)=='quiet' for _,x in BothFrame(m).positions())
    assert dict(distinct)=={'default_counter':6319,'switch_counter':6,'initial_forced':3}
    assert dict(ordered)=={'dual':12650,'owned_endpoint':339,'initial_forced':6}
    return {'fourth_x':sorted(F),'before_o4':sorted(O4),'canonical_o5':24,'normalization':normalization,
            'physical_fifths':117,'canonical_fifths':113,'canonical_sixth_histories':12995,
            'physical_sixth_histories':13455,'distinct_normal_sixths':dict(distinct),
            'ordered_canonical_sixths':dict(ordered),'initial_forced':initial_forced(),
            'forced_sevenths':forced_sevenths(),'both_frames':both,'dual_binding_sha256':hashlib.sha256(encoded(dual)).hexdigest(),
            'canonical_setup_sha256':digest.hexdigest()}


if __name__=='__main__':print(json.dumps(geometry(),sort_keys=True))
