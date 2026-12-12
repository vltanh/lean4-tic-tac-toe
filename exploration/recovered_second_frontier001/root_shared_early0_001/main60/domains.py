"""Exact shared early0 main60 H7 envelope, independent of a second X mark.

This domain definition makes no completed source or earlier-prefix claim.
Only actual X wins are excluded; single fours and quiet forks remain duties.
"""
if not __debug__:
    raise RuntimeError('Assertions required')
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
DEGREE = 4
TOTAL = comb(len(VARIABLES),DEGREE)
CHOOSE = {k:tuple(comb(i,k) for i in range(117)) for k in range(1,5)}
assert len(VARIABLES)==116 and TOTAL==7160245


def encoded(value):
    return (json.dumps(value,sort_keys=True,separators=(',',':'),allow_nan=False)+'\n').encode()


def cells(raw):
    assert isinstance(raw,(list,tuple,set,frozenset))
    assert all(type(p)is int and p in BOARD for p in raw)
    x=frozenset(raw)
    assert len(x)==len(raw)
    return x


def bits(raw):
    return sum(1<<p for p in raw)


def make_lines():
    result=set()
    for start in product(range(5),repeat=3):
        for step in product((-1,0,1),repeat=3):
            if not any(step) or not all(0<=start[j]+4*step[j]<5 for j in range(3)):
                continue
            result.add(frozenset(sum((start[j]+t*step[j])*(25,5,1)[j]
                                     for j in range(3)) for t in range(5)))
    assert len(result)==109 and all(len(a&b)<=1 for a,b in combinations(result,2))
    return tuple(sorted(result,key=lambda e:tuple(sorted(e))))


LINES=make_lines()
MASKS=tuple(map(bits,LINES))
LIVE=tuple(e for e in LINES if not e&BEFORE)
assert max(len(e&BASE) for e in LIVE)==1


def won(x):
    x=cells(x)
    return any(e<=x for e in LINES)


def holes(x,o=BEFORE):
    x,o=cells(x),cells(o)
    assert not x&o
    return frozenset(next(iter(e-x)) for e in LINES if not e&o and len(e&x)==4)


def index_of(raw):
    x=cells(raw)
    assert len(x)==7 and BASE<=x and not x&BEFORE
    return sum(comb(RANK[p],k) for k,p in enumerate(sorted(x-BASE),1))


def decode(index):
    assert type(index)is int and 0<=index<TOTAL
    original=index
    maximum=115
    extra=[]
    for k in range(4,0,-1):
        q=bisect_right(CHOOSE[k],index,0,maximum+1)-1
        assert q>=0
        extra.append(VARIABLES[q])
        index-=CHOOSE[k][q]
        maximum=q-1
    x=BASE|frozenset(extra)
    assert index==0 and index_of(x)==original
    return x


def positions():
    index=0
    for l in range(3,116):
        for k in range(2,l):
            for j in range(1,k):
                for i in range(j):
                    assert index==i+comb(j,2)+comb(k,3)+comb(l,4)
                    yield index,BASE|{VARIABLES[z] for z in (i,j,k,l)}
                    index+=1
    assert index==TOTAL


def classify(x,o=BEFORE):
    x,o=cells(x),cells(o)
    assert not x&o
    live=tuple(e for e in LINES if not e&o)
    if any(e<=x for e in live):
        return 1,()
    hs=holes(x,o)
    assert len(hs)<=1
    if hs:
        return 2,tuple(sorted(hs))
    tails=[e-x for e in live if len(e&x)==3]
    return (3 if any(a!=b and a&b for a,b in combinations(tails,2)) else 0),()


def status(x,o=BEFORE):
    kind,hs=classify(x,o)
    return {'kind':('quiet','X_win','four','fork')[kind],'holes':list(hs)}


WINS=frozenset(index_of(BASE|(e-BASE)) for e in LIVE if len(e-BASE)==4)


@lru_cache(maxsize=1)
def tactical():
    fours={}
    forks={}
    for e in LIVE:
        for h in e-BASE:
            seed=BASE|(e-{h})
            missing=7-len(seed)
            if missing<0:
                continue
            for extra in combinations(sorted(BOARD-seed-BEFORE-{h}),missing):
                x=seed|frozenset(extra)
                if won(x):
                    continue
                assert holes(x)=={h}
                i=index_of(x)
                assert i not in fours or fours[i]==h
                fours[i]=h
    triples=[]
    for e in LIVE:
        for extra in combinations(e-BASE,3-len(e&BASE)):
            triples.append((BASE|frozenset(extra),e))
    for (a,la),(b,lb) in combinations(triples,2):
        x=a|b
        if la==lb or len(x)>7:
            continue
        ta,tb=la-x,lb-x
        if len(ta)!=2 or len(tb)!=2 or ta==tb or not ta&tb:
            continue
        assert len(x)==7
        if won(x) or holes(x):
            continue
        tails=[e-x for e in LIVE if len(e&x)==3]
        allowed=set(BOARD-x-BEFORE)
        for u,v in combinations(tails,2):
            if u!=v and u&v:
                allowed&=u|v
        assert len(allowed)>0
        forks[index_of(x)]=tuple(sorted(allowed))
    assert not set(fours)&set(forks) and not WINS&(set(fours)|set(forks))
    return fours,forks


@lru_cache(maxsize=1)
def counts():
    fours,forks=tactical()
    return (TOTAL-len(WINS)-len(fours)-len(forks),len(WINS),len(fours),len(forks))


@lru_cache(maxsize=1)
def flags():
    fours,forks=tactical()
    out=bytearray(TOTAL)
    for i in WINS:out[i]=1
    for i in fours:out[i]=2
    for i in forks:out[i]=3
    result=bytes(out)
    assert tuple(result.count(k) for k in range(4))==counts()
    return result


def frame():
    c=counts()
    return {'base_x':sorted(BASE),'before_o6':sorted(BEFORE),'variables':list(VARIABLES),
            'degree':DEGREE,'raw_positions':TOTAL,'nonwinning_positions':TOTAL-c[1],
            'quiet_positions':c[0],'single_four_positions':c[2],
            'X_win_positions':c[1],'quiet_fork_positions':c[3]}


def geometry():
    return {**frame(),'classification_sha256':hashlib.sha256(flags()).hexdigest(),
            'excluded_X_win_indices':sorted(WINS),'live_line_base_multiplicities':dict(Counter(len(e&BASE) for e in LIVE)),
            'complete_source':False,'earlier_prefix_claim':False}


def replies(x,preferred=(124,93,24,104,20,100,90)):
    x=cells(x)
    kind,hs=classify(x)
    assert kind!=1
    if hs:
        return list(hs)
    choices=BOARD-x-BEFORE
    if kind==3:
        choices&=frozenset(tactical()[1][index_of(x)])
    rank={p:i for i,p in enumerate(dict.fromkeys(preferred))}
    return sorted(choices,key=lambda p:(rank.get(p,len(rank)),-sum((len(e&x)+1)**3 for e in LIVE if p in e),p))


if __name__=='__main__':
    print(json.dumps(geometry(),sort_keys=True))
