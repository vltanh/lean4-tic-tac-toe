"""Independent quiet H7 geometry and deterministic bounded target selection."""
if not __debug__:
    raise RuntimeError("Assertions required")
from itertools import product
from math import comb

BOARD=frozenset(range(125))
BASE=frozenset((0,1,120))
BEFORE=frozenset((4,31,33,60,62,91))
VARIABLES=tuple(sorted(BOARD-BASE-BEFORE))
MAX_TARGETS=16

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

def xy(p):
    assert type(p) is int and p in BOARD
    return 25*((p//5)%5)+5*(p//25)+p%5

def flag(x):
    assert len(x)==7 and BASE<=x and not x&BEFORE
    if won(x):return 1
    hs=holes(x,BEFORE)
    assert len(hs)<=1,"Unexpected double-four in required H7 frame"
    if hs:return 2
    return 3 if tail_pairs(x,BEFORE) else 0

def selection(remaining,receipt):
    """Receipt pins are authenticated by the caller; classify every required zero independently."""
    assert remaining["format"]=="MAIN60-LITERAL4-REMAINING-V1"
    assert remaining["candidate_only"] is True and remaining["complete_source"] is False
    assert remaining["source_or_opening_completion_claim"] is False
    assert receipt["format"]=="MAIN60-LITERAL4-PROPAGATION-CHECK-V1"
    assert receipt["measurement_validated"] is True
    assert receipt["full_domain_selector_and_retained_equality"] is True
    assert receipt["candidate_only"] is True and receipt["complete_source"] is False
    assert receipt["native_game_queries"]==0 and receipt["source_or_opening_completion_claim"] is False
    assert receipt["baseline_covered"]==7153168 and receipt["input_originals"]==45693
    assert receipt["new_actual_originals"]==4
    indices=remaining["indices"]
    assert isinstance(indices,list) and indices==sorted(set(indices))
    assert all(type(i) is int and 0<=i<comb(116,4) for i in indices) and len(indices)<=7066
    assert receipt["remaining_required"]==len(indices) and receipt["covered"]==7160234-len(indices)
    counts={"0":0,"1":11,"2":0,"3":0};quiet=[]
    for i in indices:
        f=flag(decode(i));assert f!=1
        counts[str(f)]+=1
        if f==0:quiet.append(i)
    assert remaining["remaining_by_flag"]==receipt["remaining_by_flag"]==counts
    assert remaining["baseline_required_zeros"]==7066
    assert frozenset(map(xy,BASE))==BASE and frozenset(map(xy,BEFORE))==BEFORE
    assert {frozenset(map(xy,line)) for line in LINES}==set(LINES)
    qs=set(quiet)
    representatives=[i for i in quiet if (colex(frozenset(map(xy,decode(i)))) not in qs
                                        or i<=colex(frozenset(map(xy,decode(i)))))]
    count=min(MAX_TARGETS,len(representatives));assert count>0
    positions=[0] if count==1 else [j*(len(representatives)-1)//(count-1) for j in range(count)]
    chosen=[representatives[j] for j in positions]
    assert chosen==sorted(set(chosen)) and len(chosen)==count
    return {"required_zero_count":len(indices),"quiet_zero_count":len(quiet),
            "quiet_xy_representatives":len(representatives),"remaining_by_flag":counts,
            "maximum_targets":MAX_TARGETS,"selected_indices":chosen,
            "xy_scheduling_only":True,"certificate_or_coverage_claim":False}

def tasks(raw):
    assert isinstance(raw,list) and 1<=len(raw)<=MAX_TARGETS
    result=[]
    for ordinal,t in enumerate(raw):
        assert isinstance(t,dict) and set(t)=={"index","x7","before_o6","reply_order",
                                             "xy_image_index","selection_ordinal"}
        index=t["index"];x=cells(t["x7"]);choices=t["reply_order"]
        assert type(index) is int and colex(x)==index and decode(index)==x and flag(x)==0
        assert t["x7"]==sorted(x) and t["before_o6"]==sorted(BEFORE)
        assert t["selection_ordinal"]==ordinal and type(t["selection_ordinal"]) is int
        assert t["xy_image_index"]==colex(frozenset(map(xy,x)))
        assert isinstance(choices,list) and len(choices)==len(set(choices))==8
        assert all(type(q) is int for q in choices) and set(choices)<=safe_replies(x,BEFORE)
        result.append(dict(t))
    assert [t["index"] for t in result]==sorted({t["index"] for t in result})
    return result

def task_map(raw):
    return {t["index"]:t for t in tasks(raw)}

def make_tasks(selected,frequencies):
    assert isinstance(frequencies,dict)
    assert all(isinstance(q,str) and q==str(int(q)) and 0<=int(q)<125
               and type(n) is int and n>=0 for q,n in frequencies.items())
    result=[]
    for ordinal,index in enumerate(selected["selected_indices"]):
        x=decode(index);legal=BOARD-x-BEFORE
        first=(104,24) if ordinal%2 else (24,104)
        ranked=sorted(legal,key=lambda q:(-frequencies.get(str(q),0),q))
        replies=list(dict.fromkeys(q for q in (*first,*ranked) if q in legal))[:8]
        result.append({"index":index,"x7":sorted(x),"before_o6":sorted(BEFORE),
                       "reply_order":replies,"xy_image_index":colex(frozenset(map(xy,x))),
                       "selection_ordinal":ordinal})
    return tasks(result)

def flat(raw):
    return (isinstance(raw,list) and len(raw)==2 and type(raw[0]) is int and raw[0] in range(3)
            and isinstance(raw[1],list) and len(raw[1])==5
            and all(type(m) is int and 0<=m<1<<25 for m in raw[1]))

