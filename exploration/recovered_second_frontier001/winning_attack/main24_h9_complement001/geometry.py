"""Independent main24 residual H7/H8/H9 geometry; no certificate premise."""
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

def board_key(x,o):
    x,o=cells(x),cells(o)
    assert not x&o
    return ",".join(map(str,sorted(x)))+"|"+",".join(map(str,sorted(o)))

def obligations(seed):
    assert seed["format"]=="MAIN24-H9-COMPLEMENT-SEED-V1"
    assert seed["candidate_only"] is True and seed["complete_source"] is False
    assert seed["base_x"]==sorted(BASE) and seed["before_o6"]==sorted(BEFORE)
    expected={"parents":33,"known_H8_bindings":3612,"missing_H8_bindings":51,
              "pre_O8_boards":27,"post_O8_boards":15,"flat_graft_poststates":3,
              "finite_poststates":12,"H9_physical_children":1308,
              "retained_finite_children":0}
    assert seed["expected"]==expected
    indices=seed["target_indices"]
    assert indices==sorted(set(indices)) and len(indices)==33
    assert set(seed["entries"])==set(seed["parent_sources"])==set(map(str,indices))
    domain={t["index"]:t for t in four_tasks()}
    posts={};pre=set();known=missing=0
    for i in indices:
        t=domain[i];entry=seed["entries"][str(i)];node=entry["node"]
        assert set(entry)=={"reply","node"} and entry["reply"]==t["reply"]
        x=cells(t["x7"]);o=BEFORE|{entry["reply"]}
        assert set(node)=={"x","o","book","unknown"}
        assert node["x"]==sorted(x) and node["o"]==sorted(o)
        legal=BOARD-x-o;assert len(legal)==111
        assert isinstance(node["book"],dict) and isinstance(node["unknown"],list)
        assert node["unknown"]==sorted(set(node["unknown"])) and node["unknown"]
        assert all(type(p) is int and p in legal for p in node["unknown"])
        assert set(node["book"])|{str(p) for p in node["unknown"]}=={str(p) for p in legal}
        assert not set(node["book"])&{str(p) for p in node["unknown"]}
        known+=len(node["book"]);missing+=len(node["unknown"])
        source=seed["parent_sources"][str(i)]
        assert type(source["batch"]) is int and source["batch"] in range(23) and source["batch"]!=19
        for xp in node["unknown"]:
            xx=x|{xp};kind,hs=classify(xx,o)
            assert kind=="single_four" and len(hs)==1
            q=next(iter(hs));assert safe_replies(xx,o)=={q}
            oo=o|{q};pk=board_key(xx,oo)
            assert not won(xx) and not won(oo)
            row=posts.setdefault(pk,{"key":pk,"x8":sorted(xx),"o8":sorted(oo),"bindings":[]})
            assert row["x8"]==sorted(xx) and row["o8"]==sorted(oo)
            before_key=board_key(xx,o);pre.add(before_key)
            row["bindings"].append({"batch":source["batch"],"parent":i,"arrival":xp,
                                    "reply":q,"pre_key":before_key})
    assert known==3612 and missing==51 and len(pre)==27 and len(posts)==15
    flat_keys=set(seed["flat_donors"])
    assert len(flat_keys)==3 and flat_keys<set(posts)
    children={}
    for pk,row in sorted(posts.items()):
        row["bindings"].sort(key=lambda t:(t["batch"],t["parent"],t["arrival"]))
        assert len({(t["parent"],t["arrival"]) for t in row["bindings"]})==len(row["bindings"])
        row["mode"]="flat_graft" if pk in flat_keys else "finite"
        x,o=cells(row["x8"]),cells(row["o8"])
        legal=sorted(BOARD-x-o);assert len(legal)==109
        for xp in legal:
            xx=x|{xp};kind,hs=classify(xx,o)
            assert kind=="quiet" and not hs and safe_replies(xx,o)
            if pk in flat_keys:
                continue
            key=board_key(xx,o);assert key not in children
            children[key]={"key":key,"x9":sorted(xx),"before_o8":sorted(o),
                           "post_key":pk,"arrival":xp,
                           "bindings":[[a["parent"],a["arrival"],xp] for a in row["bindings"]]}
    assert len(children)==1308
    assert sum(len(p["bindings"]) for p in posts.values() if p["mode"]=="flat_graft")==3
    return {"format":"MAIN24-H9-COMPLEMENT-OBLIGATIONS-V1","candidate_only":True,
            "complete_source":False,"expected":expected,"posts":dict(sorted(posts.items())),
            "children":dict(sorted(children.items()))}
