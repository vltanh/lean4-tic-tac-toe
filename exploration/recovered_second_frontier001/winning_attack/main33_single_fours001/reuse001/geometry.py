"""Independent main33 single-four geometry for exact same-board book reuse.

Finite tactical feasibility is separate from pure-certificate existence.
"""
if not __debug__:
    raise RuntimeError("Assertions required")
from functools import lru_cache
from itertools import combinations
from math import comb

BOARD=frozenset(range(125))
BASE=frozenset((1,33,93))
BEFORE=frozenset((0,4,31,62,63,124))
VARIABLES=tuple(sorted(BOARD-BASE-BEFORE))
ORDER={p:i for i,p in enumerate(VARIABLES)}
TOTAL=comb(116,4)
COUNTS=(7154975,11,5223,36)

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
    assert len(wins)==11 and len(roots)==5223
    return tuple(roots[i] for i in sorted(roots))

@lru_cache(maxsize=1)
def flags():
    out=bytearray(TOTAL)
    for line in LIVE:
        full=BASE|line;n=7-len(full)
        if n>=0:
            for extra in combinations(sorted(BOARD-BEFORE-full),n):
                out[index_of(full|frozenset(extra))]=1
    for task in four_tasks():
        assert out[task["index"]]==0
        out[task["index"]]=2
    for a,b in combinations(LIVE,2):
        meet=a&b
        if not meet or meet&BASE:
            continue
        p,=meet;na,nb=3-len(a&BASE),3-len(b&BASE)
        if na+nb>4:
            continue
        for xa in combinations(sorted(a-BASE-{p}),na):
            for xb in combinations(sorted(b-BASE-{p}),nb):
                seed=BASE|frozenset(xa)|frozenset(xb);left=7-len(seed)
                if left<0:
                    continue
                for extra in combinations(sorted(BOARD-seed-BEFORE-{p}),left):
                    x=seed|frozenset(extra);i=index_of(x)
                    if out[i] in (1,2):
                        continue
                    if classify(x,BEFORE)[0]=="quiet_fork":
                        out[i]=3
    assert tuple(out.count(k) for k in range(4))==COUNTS
    return bytes(out)

LEGACY_INDICES={30:(897,902,8291,9722,9729,9760,9765,12171,12178,34901,68856,85005,98769,102255,102339,116409,116799,127881,127903,145438,145485,145514,145559,159629,159676,210615,211741,),121:(317,897,902,7662,8989,10536,10542,13069,13077,36708,53452,66156,71683,88241,102339,105909,105993,105994,110574,111770,120401,120796,132135,132158,150147,150193,164555,164603,209002,209502,216538,217688,),123:(897,902,8989,10536,10542,13069,13077,36708,71683,88241,102339,105909,105994,118403,119645,119668,120401,120796,132135,132158,150147,150193,164555,164603,216538,217688,220865,221375,221380,)}

def decode_source(index,mark):
    base=BASE|{mark};variables=tuple(sorted(BOARD-base-BEFORE))
    assert type(index) is int and 0<=index<comb(115,3)
    original=index;upper=114;extra=[]
    for k in range(3,0,-1):
        while comb(upper,k)>index:
            upper-=1
        assert upper>=k-1
        extra.append(variables[upper]);index-=comb(upper,k);upper-=1
    x=base|frozenset(extra)
    order={p:i for i,p in enumerate(variables)}
    assert index==0 and sum(comb(order[p],j) for j,p in enumerate(sorted(x-base),1))==original
    return x

@lru_cache(maxsize=1)
def targets():
    all_fours={t["index"]:t for t in four_tasks()}
    result=[]
    for mark,indices in sorted(LEGACY_INDICES.items()):
        assert tuple(sorted(set(indices)))==indices
        assert len(indices)=={30:27,121:32,123:29}[mark]
        assert sum(mark in t["x7"] for t in all_fours.values())==52
        for old_index in indices:
            x=decode_source(old_index,mark);i=index_of(x)
            assert i in all_fours and holes(x,BEFORE)=={all_fours[i]["reply"]}
            result.append({**all_fours[i],"source_fixed_mark":mark,"source_index":old_index})
    result.sort(key=lambda t:t["index"])
    assert len(result)==len({t["index"] for t in result})==88
    return tuple(result)

def flat(cert):
    return (isinstance(cert,list) and len(cert)==2 and type(cert[0]) is int and cert[0] in range(3)
            and isinstance(cert[1],list) and len(cert[1])==5
            and all(type(h) is int and 0<=h<1<<25 for h in cert[1]))

def shape(entry,task):
    assert isinstance(entry,dict) and set(entry)=={"reply","node"}
    x=cells(task["x7"]);q=entry["reply"]
    assert type(q) is int and q==task["reply"] and q in BOARD-x-BEFORE
    assert holes(x,BEFORE)=={q}
    o=BEFORE|{q};node=entry["node"]
    assert isinstance(node,dict) and set(node)=={"x","o","book","unknown"}
    assert cells(node["x"])==x and node["x"]==sorted(x)
    assert cells(node["o"])==o and node["o"]==sorted(o) and node["unknown"]==[]
    legal=BOARD-x-o
    assert len(legal)==111 and isinstance(node["book"],dict)
    assert set(node["book"])=={str(p) for p in legal}
    for xp in sorted(legal):
        value=node["book"][str(xp)]
        assert isinstance(value,list) and len(value)==2
        q8,cert=value
        assert type(q8) is int and q8 in BOARD-x-o-{xp} and flat(cert)
        xx=x|{xp};assert not won(xx) and not holes(xx,o)
    return x,o,node

def report():
    return {"format":"MAIN33-FOUR88-DOMAIN-V1","base_x":sorted(BASE),"before_o6":sorted(BEFORE),
            "line_count":109,"raw_positions":TOTAL,"all_single_four_roots":5223,"X_win_roots":11,
            "exact_rekeyed_roots":88,"exact_child_bindings":9768,
            "source_root_counts":{str(k):len(v) for k,v in LEGACY_INDICES.items()},
            "targets":list(targets())}
