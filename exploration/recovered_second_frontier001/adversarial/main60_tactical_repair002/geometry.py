"""Exact main60 fork tasks and pure-source tactical reply restrictions."""
if not __debug__:
    raise RuntimeError("Assertions required")
from itertools import combinations
from math import comb
from functools import lru_cache

BOARD=frozenset(range(125))
BASE=frozenset((0,1,120))
BEFORE=frozenset((4,31,33,60,62,91))
VARIABLES=tuple(sorted(BOARD-BASE-BEFORE))
RANK={p:i for i,p in enumerate(VARIABLES)}
TOTAL=comb(116,4)

def cells(raw):
    assert isinstance(raw,(list,tuple,set,frozenset))
    assert all(type(p) is int and p in BOARD for p in raw)
    out=frozenset(raw);assert len(out)==len(raw)
    return out

def make_lines():
    lines=set()
    for a,b in combinations(range(125),2):
        x=(a//25,a//5%5,a%5);y=(b//25,b//5%5,b%5)
        delta=tuple(y[j]-x[j] for j in range(3))
        if any(v%4 for v in delta):
            continue
        step=tuple(v//4 for v in delta)
        if not all(-1<=v<=1 for v in step):
            continue
        lines.add(frozenset(25*(x[0]+i*step[0])+5*(x[1]+i*step[1])+x[2]+i*step[2]
                            for i in range(5)))
    assert len(lines)==109
    assert all(len(a&b)<=1 for a,b in combinations(lines,2))
    return tuple(sorted(lines,key=lambda a:tuple(sorted(a))))

LINES=make_lines()
LIVE=tuple(line for line in LINES if not line&BEFORE)

def won(x):
    x=cells(x)
    return any(line<=x for line in LINES)

def holes(x,o):
    x,o=cells(x),cells(o);assert not x&o
    return frozenset(next(iter(line-x)) for line in LINES if not line&o and len(line&x)==4)

def index_of(x):
    x=cells(x);assert len(x)==7 and BASE<=x and not x&BEFORE
    return sum(comb(RANK[p],k) for k,p in enumerate(sorted(x-BASE),1))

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

def tail_pairs(x,o):
    x,o=cells(x),cells(o)
    tails=[line-x for line in LINES if not line&o and len(line&x)==3]
    return [(a,b) for a,b in combinations(tails,2) if a!=b and a&b]

def safe_replies(x,o):
    x,o=cells(x),cells(o);assert not x&o and not won(x)
    forced=holes(x,o)
    if len(forced)>1:
        return frozenset()
    choices=set(forced or (BOARD-x-o))
    for a,b in tail_pairs(x,o):
        choices.intersection_update(a|b)
    return frozenset(choices)

@lru_cache(maxsize=1)
def fork_tasks():
    triples=[]
    for line in LIVE:
        for extra in combinations(sorted(line-BASE),3-len(line&BASE)):
            triples.append((BASE|frozenset(extra),line))
    roots={}
    for (a,la),(b,lb) in combinations(triples,2):
        x=a|b
        if la==lb or len(x)!=7 or won(x) or holes(x,BEFORE):
            continue
        ta,tb=la-x,lb-x
        if len(ta)!=2 or len(tb)!=2 or not ta&tb:
            continue
        i=index_of(x);pairs=tail_pairs(x,BEFORE)
        assert len(pairs)==1
        u,v=pairs[0];center,=u&v
        allowed=safe_replies(x,BEFORE)
        assert len(allowed)==3 and allowed==u|v
        roots[i]={"index":i,"x7":sorted(x),"before_o6":sorted(BEFORE),
                  "admissible_O7":sorted(allowed),"reply":center,
                  "tails":sorted((sorted(u),sorted(v)))}
    assert len(roots)==54
    return tuple(roots[i] for i in sorted(roots))

def geometry():
    counts={"fork_roots":54,"admissible_root_replies":0,"child_bindings":0,
            "single_four_children":0,"quiet_children":0,"center_quiet_children":0}
    for task in fork_tasks():
        x=cells(task["x7"]);allowed=frozenset(task["admissible_O7"])
        for q in BOARD-x-BEFORE-allowed:
            # Choosing outside the three cells permits X to create two fours.
            xx=x|{task["reply"]}
            assert len(holes(xx,BEFORE|{q}))==2
        for q in allowed:
            counts["admissible_root_replies"]+=1;o=BEFORE|{q}
            for xp in BOARD-x-o:
                xx=x|{xp};assert not won(xx)
                hs=holes(xx,o);assert len(hs)<=1 and safe_replies(xx,o)
                assert not tail_pairs(xx,o)
                counts["child_bindings"]+=1
                counts["single_four_children" if hs else "quiet_children"]+=1
                if q==task["reply"]:
                    assert not hs
                    counts["center_quiet_children"]+=1
    assert counts=={"fork_roots":54,"admissible_root_replies":162,"child_bindings":17982,
                    "single_four_children":216,"quiet_children":17766,"center_quiet_children":5994}
    return {"format":"MAIN60-FORK-GEOMETRY-V1","candidate_only":True,"complete_source":False,
            "base_x":sorted(BASE),"before_o6":sorted(BEFORE),"raw_positions":TOTAL,
            "line_count":109,"counts":counts,"tasks":list(fork_tasks()),
            "reply_restriction_scope":"Pure or finite-pure source; no ordinary OWIN shortcut"}
