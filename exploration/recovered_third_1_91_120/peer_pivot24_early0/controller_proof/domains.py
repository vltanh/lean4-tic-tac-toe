"""Exact actual setup and forced-block geometry for early0/O5=24."""
if not __debug__:raise RuntimeError('Assertions required')
from collections import Counter
from itertools import combinations,product
from pathlib import Path
import hashlib,json
HERE=Path(__file__).resolve().parent
ROOT=next(p for p in HERE.parents if (p/'ordinary-5x5x5/FiveCube/Board.lean').is_file())
CASE=ROOT/'ordinary-5x5x5';BOARD=frozenset(range(125))
F=frozenset((0,1,91,120));O4=frozenset((31,33,62,124));D=O4|{24};R=frozenset((43,81,100))
def lines():
    out=set()
    for start in product(range(5),repeat=3):
        for direction in product((-1,0,1),repeat=3):
            if direction==(0,0,0):continue
            points=[tuple(start[k]+t*direction[k] for k in range(3)) for t in range(5)]
            if all(all(0<=v<5 for v in p) for p in points):out.add(frozenset(25*a+5*b+c for a,b,c in points))
    assert len(out)==109
    return tuple(sorted(out,key=lambda e:tuple(sorted(e))))
LINES=lines()
def cells(raw):
    value=tuple(raw);assert all(type(p) is int and p in BOARD for p in value)
    assert len(value)==len(set(value));return frozenset(value)
def won(x):return any(e<=x for e in LINES)
def holes(x,o):return {next(iter(e-x)) for e in LINES if not e&o and len(e&x)==4}
def status(x,o):
    assert not x&o
    if won(x):return 'win'
    h=holes(x,o)
    if h:return 'four' if len(h)==1 else 'double_four'
    tails=[e-x for e in LINES if not e&o and len(e&x)==3]
    return 'fork' if any(a!=b and a&b for i,a in enumerate(tails) for b in tails[:i]) else 'quiet'
def encoded(value):return (json.dumps(value,sort_keys=True,separators=(',',':'),allow_nan=False)+'\n').encode()
def key(x):return ','.join(map(str,sorted(x)))
def xy(p):return 25*(p//5%5)+5*(p//25)+p%5
def transform(x):return frozenset(map(xy,x))
def physical_fifths():return tuple(sorted(BOARD-F-O4))
def canonical_fifths():return tuple(sorted(BOARD-F-D-R))
def initial_forced():
    result={}
    for a,b in combinations(canonical_fifths(),2):
        x=F|{a,b};h=holes(x,D);assert status(x,D) in ('quiet','four')
        if h:
            assert len(h)==1;result[key(x)]={'x6':sorted(x),'hole':next(iter(h))}
    assert len(result)==6;return result
def forced_sevenths():
    result={};initial=initial_forced()
    for marker in (43,81):
        mate=81 if marker==43 else 43
        for a,b in combinations(canonical_fifths(),2):
            x=F|{marker,a,b};h=holes(x,D|{100});assert status(x,D|{100}) in ('quiet','four')
            if not h:continue
            assert len(h)==1;old=x-{marker}
            row={'marker':marker,'q6':100,'mate':mate,'x7':sorted(x),'before_o6':sorted(D|{100}),'hole':next(iter(h)),
                 'route':'initial_guard' if key(old) in initial else 'endpoint_guard'}
            if row['route']=='initial_guard':row['guard_x6']=sorted(old)
            result[key(x)]=row
    assert len(result)==18 and Counter(r['route'] for r in result.values())=={'initial_guard':12,'endpoint_guard':6}
    return result
def geometry():
    assert transform(F)==F and transform(O4)==O4 and {transform(e) for e in LINES}==set(LINES)
    physical,canonical=physical_fifths(),canonical_fifths();assert len(physical)==117 and len(canonical)==113
    normalization={str(a):xy(a) if a in R|{24} else a for a in physical}
    assert set(normalization.values())==set(canonical)
    distinct=Counter();dual=[];ordered=Counter();digest=hashlib.sha256()
    for a,b in combinations(canonical,2):
        x=F|{a,b};kind=status(x,D)
        if kind=='four':route='initial_forced'
        else:
            assert kind=='quiet';unsafe=[r for r in sorted(R) if status(x|{r},D|(R-{r}))!='quiet']
            assert len(unsafe)<=1;q=unsafe[0] if unsafe else 100
            route='switch_counter' if q!=100 else 'default_counter';dual.append([sorted(x),q,sorted(R-{q})])
        distinct[route]+=1
    for a in canonical:
        for xp in sorted(BOARD-(F|{a})-D):
            x=F|{a,xp};route='owned_endpoint' if xp in R else 'initial_forced' if holes(x,D) else 'dual'
            ordered[route]+=1;digest.update(encoded([a,xp,route]))
    assert distinct=={'initial_forced':6,'default_counter':6316,'switch_counter':6}
    assert ordered=={'initial_forced':12,'dual':12644,'owned_endpoint':339}
    return {'fourth_x':sorted(F),'before_o4':sorted(O4),'canonical_o5':24,'physical_fifths':117,'canonical_fifths':113,
            'normalization':normalization,'physical_sixth_histories':13455,'canonical_sixth_histories':12995,
            'distinct_normal_sixths':dict(distinct),'ordered_canonical_sixths':dict(ordered),
            'initial_forced':initial_forced(),'forced_sevenths':forced_sevenths(),
            'dual_binding_sha256':hashlib.sha256(encoded(dual)).hexdigest(),'canonical_setup_sha256':digest.hexdigest()}
if __name__=='__main__':print(json.dumps(geometry(),sort_keys=True))
