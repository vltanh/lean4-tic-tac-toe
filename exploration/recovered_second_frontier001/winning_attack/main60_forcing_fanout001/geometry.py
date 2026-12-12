"""Independent main60 forcing fanout domain and exact finite obligations.

Geometry does not imply existence of any pure certificate.
"""
if not __debug__:
    raise RuntimeError("Assertions required")
from functools import lru_cache
from itertools import combinations
from math import comb

BOARD=frozenset(range(125))
BASE=frozenset((0,1,120))
BEFORE=frozenset((4,31,33,60,62,91))
VARIABLES=tuple(sorted(BOARD-BASE-BEFORE))
ORDER={p:i for i,p in enumerate(VARIABLES)}
TOTAL=comb(116,4)
COUNTS=(7154957,11,5223,54)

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
def four_map():
    return {t["index"]:t for t in four_tasks()}

def group_key(x,o):
    x,o=cells(x),cells(o)
    assert len(x) in (8,9) and len(o)==len(x)-1 and not x&o
    return ",".join(map(str,sorted(x)))+"|"+",".join(map(str,sorted(o)))

def post_key(x,o):
    x,o=cells(x),cells(o)
    assert len(x)==len(o)==8 and not x&o
    return ",".join(map(str,sorted(x)))+"|"+",".join(map(str,sorted(o)))

def groups(tasks):
    out={}
    for t in tasks:
        assert four_map().get(t["index"])==t
        x=cells(t["x7"]);o=BEFORE|{t["reply"]}
        assert not won(x) and holes(x,BEFORE)=={t["reply"]}
        assert len(BOARD-x-o)==111
        for xp in sorted(BOARD-x-o):
            xx=x|{xp};key=group_key(xx,o)
            row=out.setdefault(key,{"x8":sorted(xx),"before_o7":sorted(o),"bindings":[]})
            assert row["x8"]==sorted(xx) and row["before_o7"]==sorted(o)
            row["bindings"].append([t["index"],xp])
    for row in out.values():
        row["bindings"].sort()
        assert len({tuple(v) for v in row["bindings"]})==len(row["bindings"])
    return dict(sorted(out.items()))

@lru_cache(maxsize=1)
def tactical_groups():
    """Construct every new H8 four from an open three before its arrival."""
    out={}
    for t in four_tasks():
        x=cells(t["x7"]);o=BEFORE|{t["reply"]}
        for line in LINES:
            if line&o or len(line&x)!=3:
                continue
            for xp in sorted(line-x):
                xx=x|{xp};kind,hs=classify(xx,o)
                assert kind=="single_four" and len(hs)==1
                q=next(iter(hs));assert safe_replies(xx,o)=={q}
                key=group_key(xx,o)
                row=out.setdefault(key,{"x8":sorted(xx),"before_o7":sorted(o),
                                       "forced_reply":q,"bindings":[]})
                assert row["forced_reply"]==q
                binding=[t["index"],xp]
                if binding not in row["bindings"]:
                    row["bindings"].append(binding)
    for row in out.values():
        row["bindings"].sort()
        assert len(row["bindings"])==2
    assert len(out)==108 and sum(len(v["bindings"]) for v in out.values())==216
    parents={i for v in out.values() for i,_ in v["bindings"]}
    assert len(parents)==108
    return dict(sorted(out.items()))

def tactical_indices():
    return frozenset(i for row in tactical_groups().values() for i,_ in row["bindings"])

def select(zeros,known45,known128,batch,maximum=128):
    """A disjoint literal slice of the accepted 002 complement, not a validity premise."""
    assert type(maximum) is int and maximum==128
    assert type(batch) is int and 0<=batch<24
    assert zeros==sorted(zeros,key=lambda t:t["index"])
    zero_set={t["index"] for t in zeros}
    assert len(zero_set)==len(zeros)==3121
    assert all(four_map().get(t["index"])==t for t in zeros)
    assert len(known45)==45 and len(known128)==128 and not set(known45)&set(known128)
    assert set(known45)|set(known128)<=set(four_map())
    assert len(zero_set&set(known45))==31 and len(zero_set&set(known128))==127
    eligible=[t for t in zeros if t["index"] not in set(known45)|set(known128)]
    assert len(eligible)==2963 and not {t["index"] for t in eligible}&tactical_indices()
    selected=eligible[128*batch:128*(batch+1)]
    assert len(selected)==(128 if batch<23 else 19)
    return selected,[t["index"] for t in selected]

def selected_plan(zeros,known45,known128,batch,plan):
    assert plan["geometry_only"] is True and plan["complete_source"] is False
    assert plan["source_pool_head"]=="12a41752e3cb5d1d96acf943a3686fe8bae5d62b"
    assert plan["base_x"]==sorted(BASE) and plan["before_o6"]==sorted(BEFORE)
    assert plan["remaining_four_parents"]==2963 and plan["H8_bindings"]==328893
    assert plan["all_remaining_H8_quiet"] is True and plan["remaining_tactical_parents"]==0
    eligible=[t for t in zeros if t["index"] not in set(known45)|set(known128)]
    assert plan["targets"]==eligible and len(plan["batches"])==24
    for k,row in enumerate(plan["batches"]):
        expected=[t["index"] for t in eligible[128*k:128*(k+1)]]
        assert row=={"batch":k,"count":len(expected),"indices":expected}
    selected,priority=select(zeros,known45,known128,batch)
    assert plan["batches"][batch]["indices"]==priority
    return selected,priority

def structure(tasks):
    h8=groups(tasks);posts={};h9={};quiet=forced=0
    all_tactical=tactical_groups()
    for key,row in h8.items():
        x,o=cells(row["x8"]),cells(row["before_o7"])
        kind,hs=classify(x,o)
        assert kind in ("quiet","single_four") and safe_replies(x,o)
        if not hs:
            quiet+=len(row["bindings"])
            continue
        forced+=len(row["bindings"])
        q=next(iter(hs))
        assert all_tactical[key]["forced_reply"]==q
        assert set(map(tuple,row["bindings"]))<=set(map(tuple,all_tactical[key]["bindings"]))
        oo=o|{q};pk=post_key(x,oo)
        post=posts.setdefault(pk,{"x8":sorted(x),"o8":sorted(oo),"origins":[]})
        post["origins"].append({"group_key":key,"reply":q,"bindings":row["bindings"]})
    for pk,post in posts.items():
        post["origins"].sort(key=lambda v:v["group_key"])
        x,o=cells(post["x8"]),cells(post["o8"])
        legal=sorted(BOARD-x-o);assert len(legal)==109
        for xp in legal:
            xx=x|{xp};kind,hs=classify(xx,o)
            assert kind=="quiet" and not hs and safe_replies(xx,o)
            key=group_key(xx,o)
            assert key not in h9
            bindings=sorted([i,p,xp] for origin in post["origins"] for i,p in origin["bindings"])
            h9[key]={"x9":sorted(xx),"before_o8":sorted(o),"post_key":pk,
                     "arrival":xp,"bindings":bindings}
    summary={"parents":len(tasks),"H8_bindings":111*len(tasks),
             "distinct_H8":len(h8),"quiet_H8_bindings":quiet,"forced_H8_bindings":forced,
             "distinct_forced_H8":sum(len(p["origins"]) for p in posts.values()),
             "post_O8_states":len(posts),"potential_H9_bindings":sum(len(v["bindings"]) for v in h9.values()),
             "distinct_potential_H9":len(h9),"all_H9_quiet":True}
    assert quiet+forced==summary["H8_bindings"]
    return {"h8":h8,"posts":dict(sorted(posts.items())),"h9":dict(sorted(h9.items())),"summary":summary}

def shape_partial(node,x,o,budget=2):
    """Structural candidate readiness only; the cold gate replays independently."""
    x,o=cells(x),cells(o)
    assert len(x)==len(o) and not x&o and not won(x)
    if (isinstance(node,list) and len(node)==2 and type(node[0]) is int and node[0] in range(3)
        and isinstance(node[1],list) and len(node[1])==5
        and all(type(h) is int and 0<=h<1<<25 for h in node[1])):
        return True,0,1,0
    assert budget>0 and isinstance(node,dict) and set(node)=={"x","o","book","unknown"}
    assert node["x"]==sorted(x) and node["o"]==sorted(o)
    assert isinstance(node["book"],dict) and isinstance(node["unknown"],list)
    legal=BOARD-x-o
    unknown=node["unknown"]
    assert unknown==sorted(set(unknown)) and all(type(p) is int and p in legal for p in unknown)
    assert set(node["book"])|{str(p) for p in unknown}=={str(p) for p in legal}
    assert not set(node["book"])&{str(p) for p in unknown}
    complete=not unknown;depth=1;terminals=0;missing=len(unknown)
    for k,value in node["book"].items():
        assert str(int(k))==k and int(k) in legal and isinstance(value,list) and len(value)==2
        xp=int(k);q,child=value
        assert type(q) is int and q in BOARD-x-o-{xp}
        xx,oo=x|{xp},o|{q};assert not won(xx)
        hs=holes(xx,o);assert len(hs)<=1 and (not hs or hs=={q})
        ready,remaining,leaves,gaps=shape_partial(child,xx,oo,budget-1)
        complete=complete and ready;depth=max(depth,1+remaining)
        terminals+=leaves;missing+=gaps
    assert depth<=budget
    return complete,depth,terminals,missing
