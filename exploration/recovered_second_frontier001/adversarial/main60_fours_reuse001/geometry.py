"""Exact literal main60 four subset; no discovery selector is a premise."""
if not __debug__:
    raise RuntimeError("Assertions required")
from itertools import combinations
from math import comb
from functools import lru_cache
BOARD=frozenset(range(125))
BASE=frozenset((0,1,120))
BEFORE=frozenset((4,31,33,60,62,91))
DONOR_BASE=BASE|{30}
VARIABLES=tuple(sorted(BOARD-BASE-BEFORE))
DONOR_VARIABLES=tuple(sorted(BOARD-DONOR_BASE-BEFORE))
TOTAL=comb(116,4)
LEGACY_INDICES=(317,703,748,753,847,897,902,1369,1438,1444,6412,9567,9722,9729,38578,42546,51129,60818,103098,104248,104270,106877,108032,122453,123718,123740,126593,127881,127903,139473,140853,140876,144058,145438,145485,171301,181797,197571,198061,198066,203431,203833,246791,246903,246904,)

def cells(raw):
    assert isinstance(raw,(list,tuple,set,frozenset))
    assert all(type(p) is int and p in BOARD for p in raw)
    x=frozenset(raw);assert len(x)==len(raw)
    return x

def lines():
    result=set()
    for a,b in combinations(range(125),2):
        x=(a//25,a//5%5,a%5);y=(b//25,b//5%5,b%5)
        delta=tuple(y[j]-x[j] for j in range(3))
        if any(v%4 for v in delta):
            continue
        step=tuple(v//4 for v in delta)
        if not all(-1<=v<=1 for v in step):
            continue
        result.add(frozenset(sum((x[j]+t*step[j])*(25,5,1)[j]
                                for j in range(3)) for t in range(5)))
    assert len(result)==109 and all(len(a&b)<=1 for a,b in combinations(result,2))
    return tuple(sorted(result,key=lambda a:tuple(sorted(a))))

LINES=lines()
LIVE=tuple(a for a in LINES if not a&BEFORE)

def won(x):
    return any(a<=x for a in LINES)

def holes(x,o):
    return frozenset(next(iter(a-x)) for a in LINES if not a&o and len(a&x)==4)

def rank(x,base,variables):
    x=cells(x);assert len(x)==7 and base<=x and not x&BEFORE
    order={p:i for i,p in enumerate(variables)}
    extra=sorted(order[p] for p in x-base)
    assert len(extra)==7-len(base)
    return sum(comb(v,j+1) for j,v in enumerate(extra))

def decode(index,base=BASE,variables=VARIABLES):
    degree=7-len(base)
    assert type(index) is int and 0<=index<comb(len(variables),degree)
    original=index;upper=len(variables)-1;extra=[]
    for k in range(degree,0,-1):
        while comb(upper,k)>index:
            upper-=1
        assert upper>=k-1
        extra.append(variables[upper]);index-=comb(upper,k);upper-=1
    x=base|frozenset(extra)
    assert index==0 and rank(x,base,variables)==original
    return x

def index_of(x):
    return rank(x,BASE,VARIABLES)

@lru_cache(maxsize=1)
def four_tasks():
    found={};wins=set()
    for line in LIVE:
        fixed=BASE|line;n=7-len(fixed)
        if n>=0:
            for extra in combinations(sorted(BOARD-BEFORE-fixed),n):
                wins.add(index_of(fixed|frozenset(extra)))
        for h in sorted(line-BASE):
            fixed=BASE|(line-{h});n=7-len(fixed)
            if n<0:
                continue
            for extra in combinations(sorted(BOARD-BEFORE-fixed-{h}),n):
                x=fixed|frozenset(extra)
                if won(x):
                    continue
                assert holes(x,BEFORE)=={h}
                i=index_of(x)
                row={"index":i,"x7":sorted(x),"reply":h,"before_o6":sorted(BEFORE)}
                assert i not in found or found[i]==row
                found[i]=row
    assert len(wins)==11 and len(found)==5223
    assert sum(30 in t["x7"] for t in found.values())==52
    return tuple(found[i] for i in sorted(found))

@lru_cache(maxsize=1)
def targets():
    assert len(LEGACY_INDICES)==45 and tuple(sorted(set(LEGACY_INDICES)))==LEGACY_INDICES
    all_fours={t["index"]:t for t in four_tasks()}
    result=[]
    for old_index in LEGACY_INDICES:
        x=decode(old_index,DONOR_BASE,DONOR_VARIABLES)
        i=index_of(x);assert i in all_fours
        assert not won(x) and len(holes(x,BEFORE))==1
        result.append({**all_fours[i],"old_index":old_index})
    result.sort(key=lambda t:t["index"])
    assert len({t["index"] for t in result})==45
    return tuple(result)

def flat(cert):
    return (isinstance(cert,list) and len(cert)==2 and type(cert[0]) is int and cert[0] in range(3)
            and isinstance(cert[1],list) and len(cert[1])==5
            and all(type(h) is int and 0<=h<1<<25 for h in cert[1]))

def shape(entry,task):
    assert isinstance(entry,dict) and set(entry)=={"reply","node"}
    q=entry["reply"];x=cells(task["x7"])
    assert type(q) is int and q==task["reply"] and q in BOARD-x-BEFORE
    o=BEFORE|{q};assert holes(x,BEFORE)=={q}
    node=entry["node"]
    assert isinstance(node,dict) and set(node)=={"x","o","book","unknown"}
    assert cells(node["x"])==x and cells(node["o"])==o
    assert node["x"]==sorted(x) and node["o"]==sorted(o) and node["unknown"]==[]
    assert isinstance(node["book"],dict)
    legal=BOARD-x-o
    assert len(legal)==111 and set(node["book"])=={str(p) for p in legal}
    for xp in sorted(legal):
        value=node["book"][str(xp)]
        assert isinstance(value,list) and len(value)==2
        reply,cert=value
        assert type(reply) is int and reply in BOARD-x-o-{xp} and flat(cert)
        xx=x|{xp};assert not won(xx)
        hs=holes(xx,o);assert len(hs)<=1 and (not hs or hs=={reply})
    return x,o,node

def report():
    return {"format":"MAIN60-FOUR45-DOMAIN-V1","base_x":sorted(BASE),"before_o6":sorted(BEFORE),
            "line_count":109,"raw_positions":TOTAL,"all_single_four_roots":5223,
            "X_win_roots":11,"same_X30_four_roots":52,
            "exact_rekeyed_roots":45,"exact_child_bindings":4995,
            "targets":list(targets())}
