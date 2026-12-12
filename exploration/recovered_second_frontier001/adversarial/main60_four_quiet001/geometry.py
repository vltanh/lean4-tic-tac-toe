"""Exact four literal H7 duties and independent finite-child geometry."""
if not __debug__:
    raise RuntimeError("Assertions required")
from itertools import product
from math import comb

BOARD=frozenset(range(125))
BASE=frozenset((0,1,120))
BEFORE=frozenset((4,31,33,60,62,91))
VARIABLES=tuple(sorted(BOARD-BASE-BEFORE))
TASKS=(
 (2369,(0,1,6,17,18,19,120),(15,16,24,104,11,21,12,41)),
 (2373,(0,1,10,17,18,19,120),(15,16,24,104,5,20,41,83)),
 (1088383,(0,1,26,77,78,79,120),(75,76,104,24,51,101,52,41)),
 (1088405,(0,1,50,77,78,79,120),(75,76,104,24,25,100,41,83)),
)

def cells(raw):
    assert isinstance(raw,(list,tuple,set,frozenset))
    assert all(type(p) is int and 0<=p<125 for p in raw)
    assert len(set(raw))==len(raw)
    return frozenset(raw)

def lines():
    found=set()
    for start in product(range(5),repeat=3):
        for delta in product((-1,0,1),repeat=3):
            nonzero=[a for a in delta if a]
            if not nonzero or nonzero[0]!=1:
                continue
            end=tuple(a+4*b for a,b in zip(start,delta))
            if any(v<0 or v>4 for v in end):
                continue
            line=frozenset(25*(start[0]+k*delta[0])+5*(start[1]+k*delta[1])+start[2]+k*delta[2]
                           for k in range(5))
            assert len(line)==5
            found.add(line)
    assert len(found)==109
    assert all(len(a&b)<=1 for a in found for b in found if a!=b)
    return tuple(sorted(found,key=lambda x:tuple(sorted(x))))

LINES=lines()

def won(x):
    return any(line<=x for line in LINES)

def holes(x,o):
    return frozenset(next(iter(line-x)) for line in LINES if not line&o and len(line-x)==1)

def tails(x,o):
    return tuple(line-x for line in LINES if not line&o and len(line-x)==2)

def tail_pairs(x,o):
    ts=tails(x,o)
    return tuple((a,b) for k,a in enumerate(ts) for b in ts[:k] if a&b)

def safe_replies(x,o):
    assert not x&o
    hs=holes(x,o)
    if won(x) or len(hs)>1:
        return frozenset()
    choices=set(hs or BOARD-x-o)
    for a,b in tail_pairs(x,o):
        choices.intersection_update(a|b)
    return frozenset(choices)

def colex(x):
    assert len(x)==7 and BASE<=x and not x&BEFORE
    return sum(comb(VARIABLES.index(p),k) for k,p in enumerate(sorted(x-BASE),1))

def decode(index):
    assert type(index) is int and 0<=index<comb(116,4)
    original=index;extra=[];maximum=115
    for k in range(4,0,-1):
        q=maximum
        while comb(q,k)>index:
            q-=1
        assert q>=k-1
        extra.append(VARIABLES[q]);index-=comb(q,k);maximum=q-1
    x=BASE|frozenset(extra)
    assert index==0 and colex(x)==original
    return x

def tasks():
    result=[]
    for index,raw,choices in TASKS:
        x=cells(raw)
        assert colex(x)==index and decode(index)==x
        assert not won(x) and not holes(x,BEFORE) and not tail_pairs(x,BEFORE)
        assert len(choices)==len(set(choices))==8 and set(choices)<=safe_replies(x,BEFORE)
        result.append({"index":index,"x7":list(raw),"before_o6":sorted(BEFORE),"reply_order":list(choices)})
    return result

def task_map():
    return {t["index"]:t for t in tasks()}

def flat(raw):
    return (isinstance(raw,list) and len(raw)==2 and type(raw[0]) is int and raw[0] in range(3)
            and isinstance(raw[1],list) and len(raw[1])==5
            and all(type(m) is int and 0<=m<1<<25 for m in raw[1]))

def validate_reference(reference):
    assert reference["format"]=="MAIN60-FOUR-QUIET-LITERAL-GEOMETRY-V1"
    assert reference["geometry_only"] is True and reference["complete_source"] is False
    assert reference["base"]==sorted(BASE) and reference["before_o6"]==sorted(BEFORE)
    assert reference["lines"]==109 and reference["parents"]==4
    assert reference["all_actual_H8_bindings_checked"]==49728
    assert [r["index"] for r in reference["tasks"]]==[t["index"] for t in tasks()]
    checked=0
    for task,row in zip(tasks(),reference["tasks"]):
        x=cells(task["x7"])
        assert row["x7"]==sorted(x)
        assert sorted(map(sorted,row["initial_open_threes"]))==sorted(map(sorted,tails(x,BEFORE)))
        summaries=[]
        for q in sorted(BOARD-x-BEFORE):
            o=BEFORE|{q};counts=[0,0,0,0,0]
            for xp in sorted(BOARD-x-o):
                xx=x|{xp};hs=holes(xx,o);pairs=tail_pairs(xx,o)
                counts[0]+=won(xx);counts[1]+=len(hs)==1;counts[2]+=len(hs)>1
                counts[3]+=bool(pairs);counts[4]+=not safe_replies(xx,o);checked+=1
            summaries.append(dict(zip(("reply","H8_xwins","H8_single_fours","H8_double_fours",
                                       "H8_forks","H8_no_tactical_reply"),(q,*counts))))
        assert summaries==row["all_replies_summary"]
    fallback=[]
    for task in tasks():
        x=cells(task["x7"]);q=15 if task["index"]<1000000 else 75;o=BEFORE|{q}
        forced=[];quiet=0
        for xp in sorted(BOARD-x-o):
            xx=x|{xp};hs=holes(xx,o)
            assert not won(xx) and len(hs)<=1 and not tail_pairs(xx,o)
            if not hs:
                quiet+=1;continue
            h,=hs;oo=o|{h}
            assert len(BOARD-xx-oo)==109
            for yp in sorted(BOARD-xx-oo):
                xxx=xx|{yp}
                assert not won(xxx) and not holes(xxx,oo) and not tail_pairs(xxx,oo)
            forced.append({"xp":xp,"reply":h,"x8":sorted(xx),"before_o7":sorted(o),"all109_H9_quiet":True})
        fallback.append({"index":task["index"],"reply":q,"quiet_H8":quiet,"forced_H8":forced,
                         "H8_bindings":111,"H9_bindings":109*len(forced)})
    assert checked==49728 and fallback==reference["finite_fallback"]
    assert sum(r["quiet_H8"] for r in fallback)==440
    assert sum(r["H9_bindings"] for r in fallback)==436
    return {"literal_H7_roots":4,"all_O7_X8_bindings_checked":checked,"fallback_H8_bindings":444,
            "fallback_quiet_H8":440,"fallback_forced_H8":4,"fallback_quiet_H9":436,
            "geometry_only":True,"certificate_validity_claimed":False}
