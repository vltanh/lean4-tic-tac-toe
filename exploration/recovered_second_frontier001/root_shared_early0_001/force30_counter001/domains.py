"""Independent geometry of the 114-root ordinary force30 counter controller."""
if not __debug__:raise RuntimeError("Assertions required")
from itertools import combinations
from math import comb
from pathlib import Path
import json
HERE=Path(__file__).resolve().parent
ROOT=next(p for p in HERE.parents if (p/"ordinary-5x5x5/FiveCube/Board.lean").is_file())
CASE=ROOT/"ordinary-5x5x5"
BOARD=frozenset(range(125))
BASE=frozenset((0,1,60,90,120))
BEFORE=frozenset((4,31,33,62,91))
AFTER=BEFORE|{30}
ENDPOINTS=frozenset((32,34))
VARIABLES=tuple(sorted(BOARD-BASE-AFTER))
REGULAR=tuple(v for v in VARIABLES if v not in ENDPOINTS)
COUNTER=frozenset(range(30,35))
COUNTS={"roots":114,"X7_interfaces":12882,"immediate_endpoint_bindings":224,
        "exceptional_endpoint_bindings":224,"collision_bindings":2,
        "delayed_states":12432,"delayed_handoffs":12432,"O8_win_branches":1367520}
assert len(VARIABLES)==114 and len(REGULAR)==112 and comb(112,2)==6216

def cells(raw):
    assert isinstance(raw,(list,tuple,set,frozenset))
    assert all(type(p) is int and p in BOARD for p in raw)
    value=frozenset(raw);assert len(value)==len(raw);return value

def bits(raw):return sum(1<<p for p in raw)

def lines():
    result=set()
    for a,b in combinations(range(125),2):
        x=(a//25,a//5%5,a%5);y=(b//25,b//5%5,b%5)
        delta=tuple(y[j]-x[j] for j in range(3))
        if any(p%4 for p in delta):continue
        step=tuple(p//4 for p in delta)
        if all(-1<=p<=1 for p in step):
            result.add(frozenset(25*(x[0]+k*step[0])+5*(x[1]+k*step[1])
                +x[2]+k*step[2] for k in range(5)))
    assert len(result)==109
    return tuple(sorted(result,key=lambda edge:tuple(sorted(edge))))
LINES=lines()
MASKS=tuple(map(bits,LINES))
LIVE=tuple(edge for edge in LINES if not edge&AFTER)
assert len(LIVE)==71 and COUNTER in LINES

def won(raw):
    x=cells(raw)
    return any(edge<=x for edge in LINES)

def holes(x,o):
    x,o=cells(x),cells(o);assert not x&o
    return frozenset(next(iter(edge-x)) for edge in LINES if not edge&o and len(edge&x)==4)

def live_max(x,o):
    x,o=cells(x),cells(o)
    return max((len(edge&x) for edge in LINES if not edge&o),default=0)

def variable(raw):
    x=cells(raw)
    assert len(x)==6 and BASE<=x and not x&BEFORE and 30 not in x
    extra=x-BASE;assert len(extra)==1
    value=next(iter(extra));assert value in VARIABLES
    assert not won(x) and holes(x,BEFORE)=={30} and live_max(x,AFTER)<=2
    return value

def positions():
    for value in VARIABLES:yield value,BASE|{value}

def endpoint_key(value,endpoint):
    assert value in REGULAR and endpoint in ENDPOINTS
    return "endpoint"+str(endpoint)+"-v"+str(value)

def targets():
    rows={}
    for value in REGULAR:
        for endpoint in sorted(ENDPOINTS):
            reply=66-endpoint
            rows[endpoint_key(value,endpoint)]={"x":sorted(BASE|{value,endpoint}),
                "before":sorted(AFTER),"reply":reply,"o":sorted(AFTER|{reply}),
                "root_variable":value,"endpoint":endpoint}
    rows["collision"]={"x":sorted(BASE|ENDPOINTS),"before":sorted(AFTER),"reply":None}
    assert len(rows)==225
    return rows

TARGETS=targets()

def candidate_frame(name):
    assert name in ("endpoint32","endpoint34","collision")
    base=BASE|(ENDPOINTS if name=="collision" else {int(name[-2:])})
    degree=7-len(base);variables=sorted(BOARD-base-AFTER)
    return {"name":"force30_"+name,"base_x":sorted(base),"before_o":sorted(AFTER),
        "degree":degree,"variables":variables,"raw":comb(len(variables),degree)}

def frame():
    return {"base_x5":sorted(BASE),"before_o5":sorted(BEFORE),"reply_o6":30,
        "after_o6":sorted(AFTER),"endpoints":sorted(ENDPOINTS),"counts":COUNTS,
        "endpoint_targets":224,"collision_targets":1,"H6_live_max":2,
        "local_H6_only":True,"whole_H6_router_complete":False}

def census():
    root_rows=[{"v":v,"max_live_X6":live_max(x,AFTER)} for v,x in positions()]
    assert max(row["max_live_X6"] for row in root_rows)==2
    assert live_max(BASE,AFTER)==1 and not won(AFTER) and won(AFTER|ENDPOINTS)
    for _,x in positions():variable(x)
    tasks=[{"v":row["root_variable"],"endpoint_x":row["endpoint"],"reply_o":row["reply"],
        "x7":row["x"],"o7":row["o"]} for key,row in TARGETS.items() if key!="collision"]
    return {"root_bounds":root_rows,"endpoint_tasks":tasks,
        "collision":{"x7":sorted(BASE|ENDPOINTS),"before_o6":sorted(AFTER)},
        "counts":COUNTS,"distinct_delayed_X8":6216}
