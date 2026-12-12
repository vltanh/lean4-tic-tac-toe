"""Independent main24 outside-carrier four domain and exact actual boards.

Finite tactical feasibility is separate from pure-certificate existence.
"""
if not __debug__:
    raise RuntimeError("Assertions required")
from functools import lru_cache
from itertools import combinations
from math import comb

BOARD=frozenset(range(125))
BASE=frozenset((1,91,93))
BEFORE=frozenset((0,24,31,33,62,124))
CARRIER=frozenset((90,92,94))
VARIABLES=tuple(sorted(BOARD-BASE-BEFORE))
ORDER={p:i for i,p in enumerate(VARIABLES)}
TOTAL=comb(116,4)
COUNTS=(7136248,123,4770,120,18984)

def cells(raw):
    assert isinstance(raw,(list,tuple,set,frozenset))
    assert all(type(p) is int and p in BOARD for p in raw)
    out=frozenset(raw);assert len(out)==len(raw)
    return out

def make_lines():
    found=set()
    for a,b in combinations(range(125),2):
        x=(a//25,a//5%5,a%5);y=(b//25,b//5%5,b%5)
        delta=tuple(y[j]-x[j] for j in range(3))
        if any(v%4 for v in delta):
            continue
        step=tuple(v//4 for v in delta)
        if not all(-1<=v<=1 for v in step):
            continue
        found.add(frozenset(25*(x[0]+i*step[0])+5*(x[1]+i*step[1])+x[2]+i*step[2]
                            for i in range(5)))
    assert len(found)==109
    assert all(len(a&b)<=1 for a,b in combinations(found,2))
    return tuple(sorted(found,key=lambda a:tuple(sorted(a))))

LINES=make_lines()
LIVE=tuple(line for line in LINES if not line&BEFORE)

def won(x):
    x=cells(x)
    return any(line<=x for line in LINES)

def holes(x,o):
    x,o=cells(x),cells(o);assert not x&o
    return frozenset(next(iter(line-x)) for line in LINES if not line&o and len(line&x)==4)

def tail_pairs(x,o):
    x,o=cells(x),cells(o);assert not x&o
    tails=[line-x for line in LINES if not line&o and len(line&x)==3]
    return tuple((a,b) for a,b in combinations(tails,2) if a!=b and a&b)

def classify(x,o):
    x,o=cells(x),cells(o);assert not x&o
    if won(x):
        return "X_win",frozenset()
    hs=holes(x,o)
    if len(hs)>1:
        return "double_four",hs
    if hs:
        return "single_four",hs
    return ("quiet_fork" if tail_pairs(x,o) else "quiet"),hs

def safe_replies(x,o):
    x,o=cells(x),cells(o);assert not x&o
    if won(x):
        return frozenset()
    hs=holes(x,o)
    if len(hs)>1:
        return frozenset()
    choices=set(hs or BOARD-x-o)
    for a,b in tail_pairs(x,o):
        choices.intersection_update(a|b)
    return frozenset(choices)

def index_of(x):
    x=cells(x);assert len(x)==7 and BASE<=x and not x&BEFORE
    return sum(comb(ORDER[p],k) for k,p in enumerate(sorted(x-BASE),1))

def decode(index):
    assert type(index) is int and 0<=index<TOTAL
    original=index;maximum=115;extra=[]
    for k in range(4,0,-1):
        q=maximum
        while comb(q,k)>index:
            q-=1
        assert q>=k-1
        extra.append(VARIABLES[q]);index-=comb(q,k);maximum=q-1
    x=BASE|frozenset(extra)
    assert index==0 and index_of(x)==original
    return x

@lru_cache(maxsize=1)
def four_tasks():
    roots={};wins=set()
    for line in LIVE:
        full=BASE|line;n=7-len(full)
        if n>=0:
            for extra in combinations(sorted(BOARD-BEFORE-full),n):
                wins.add(index_of(full|frozenset(extra)))
        for h in sorted(line-BASE):
            fixed=BASE|(line-{h});n=7-len(fixed)
            if n<0:
                continue
            for extra in combinations(sorted(BOARD-BEFORE-fixed-{h}),n):
                x=fixed|frozenset(extra)
                if won(x):
                    continue
                i=index_of(x)
                assert holes(x,BEFORE)=={h}
                task={"index":i,"x7":sorted(x),"before_o6":sorted(BEFORE),"reply":h}
                assert i not in roots or roots[i]==task
                roots[i]=task
    assert len(wins)==123
    required=[];delegated=[]
    for i,t in sorted(roots.items()):
        x=cells(t["x7"])
        if len(x&CARRIER)==2:
            assert CARRIER-x=={t["reply"]}
            delegated.append(i)
        else:
            required.append(t)
    assert len(required)==4770 and len(delegated)==18984
    return tuple(required)

def group_key(x,o):
    x,o=cells(x),cells(o);assert len(x)==8 and len(o)==7 and not x&o
    return ",".join(map(str,sorted(x)))+"|"+",".join(map(str,sorted(o)))

def groups(tasks):
    out={}
    for t in tasks:
        assert t in four_tasks()
        x=cells(t["x7"]);o=BEFORE|{t["reply"]}
        assert not won(x) and holes(x,BEFORE)=={t["reply"]}
        assert len(BOARD-x-o)==111
        for xp in sorted(BOARD-x-o):
            xx=x|{xp};key=group_key(xx,o)
            record=out.setdefault(key,{"x8":sorted(xx),"before_o7":sorted(o),"bindings":[]})
            assert record["x8"]==sorted(xx) and record["before_o7"]==sorted(o)
            record["bindings"].append([t["index"],xp])
    for record in out.values():
        record["bindings"].sort()
        assert len({tuple(a) for a in record["bindings"]})==len(record["bindings"])
    return dict(sorted(out.items()))

def selected_geometry(tasks):
    result={"parents":len(tasks),"H8_bindings":111*len(tasks),"distinct_actual_H8":0,
            "quiet_bindings":0,"single_four_bindings":0,"carrier_bindings":0,
            "X_win_bindings":0,"double_four_bindings":0,"quiet_fork_bindings":0,
            "empty_reply_bindings":0}
    for record in groups(tasks).values():
        x,o=cells(record["x8"]),cells(record["before_o7"])
        kind,hs=classify(x,o);n=len(record["bindings"])
        result["distinct_actual_H8"]+=1
        result[kind+"_bindings"]+=n
        if not safe_replies(x,o):
            result["empty_reply_bindings"]+=n
        if len(hs)==1:
            h,=hs;k,=o-BEFORE
            if h in CARRIER and CARRIER-{h}<=x:
                assert holes(x,BEFORE|{h})=={k}
                result["carrier_bindings"]+=n
    assert result["quiet_bindings"]+result["single_four_bindings"]==result["H8_bindings"]
    assert all(result[k]==0 for k in ("X_win_bindings","double_four_bindings",
                                     "quiet_fork_bindings","empty_reply_bindings"))
    return result
