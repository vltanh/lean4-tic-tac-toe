"""Exact forty-four-root retiming domain and four completed-child routes."""
if not __debug__:
    raise RuntimeError("Assertions required")
from functools import lru_cache
from itertools import combinations, product
from math import comb
from pathlib import Path
import hashlib
import json

HERE=Path(__file__).resolve().parent
ROOT=next(p for p in HERE.parents if (p/"ordinary-5x5x5/FiveCube/Board.lean").is_file())
CASE=ROOT/"ordinary-5x5x5"
BOARD=frozenset(range(125))
BASE=frozenset((0,1,120))
BEFORE=frozenset((4,31,33,62,91))
MAIN_BEFORE=BEFORE|{60}
BROAD_BASE=BASE|{60}
BROAD_BEFORE=BEFORE|{30}
ROOTS,INTERFACES,MAIN_HANDOFFS,BROAD_HANDOFFS=44,4972,4928,44
MAIN_WINS=frozenset((2623,3377,6479,2266403,2376494,2845283,2973187,3380219,5337058,5546245,7160244))
DIRECT=frozenset((243,48873))
FINITE26=frozenset((317,494,703,847,897,902,51129,55798,104270,108053,122453,123718,126593,127881,127903,139473,140853,198066,203837,240463))
FINITE22=frozenset((748,753,1369,1438,1444,38578,42546,103098,104248,106877,108032,123740,140876,171301,181797,197571,198061,203431,203833,246791,246903,246904))
SPECIAL_ROLES={i:role for role,indices in (("direct",DIRECT),("finite26",FINITE26),("finite22",FINITE22)) for i in indices}
assert len(SPECIAL_ROLES)==44 and len(DIRECT)==2 and len(FINITE26)==20 and len(FINITE22)==22
ROLE_COUNTS={"main60":4928,"direct":2,"finite26":20,"finite22":22}
TRANSCRIPT={"bytes":124073,"sha256":"8ccb0005bf1f7bef391493c27d00f643ac05a7bb832dcfa01c1974f18a214a45"}

def encoded(value):
    return (json.dumps(value,sort_keys=True,separators=(",",":"),allow_nan=False)+"\n").encode()

def cells(raw):
    assert isinstance(raw,(list,tuple,set,frozenset))
    assert all(type(p) is int and p in BOARD for p in raw)
    result=frozenset(raw)
    assert len(result)==len(raw)
    return result

def build_lines():
    result=set()
    for direction in product((-1,0,1),repeat=3):
        if next((v for v in direction if v),0)!=1:
            continue
        for start in product(range(5),repeat=3):
            if all(0<=start[j]+4*direction[j]<5 for j in range(3)):
                result.add(frozenset(sum((start[j]+t*direction[j])*(25,5,1)[j]
                                         for j in range(3)) for t in range(5)))
    assert len(result)==109
    assert all(len(a&b)<=1 for a,b in combinations(result,2))
    return tuple(sorted(result,key=lambda edge:tuple(sorted(edge))))

LINES=build_lines()

def won(raw):
    x=cells(raw)
    return any(edge<=x for edge in LINES)

def holes(raw_x,raw_o):
    x,o=cells(raw_x),cells(raw_o)
    assert not x&o
    return frozenset(next(iter(edge-x)) for edge in LINES
                     if not edge&o and len(edge&x)==4)

def colex(raw,base,before,degree):
    x=cells(raw)
    assert base<=x and not x&before and len(x-base)==degree
    rank={p:i for i,p in enumerate(sorted(BOARD-base-before))}
    return sum(comb(rank[p],j) for j,p in enumerate(sorted(x-base),1))

@lru_cache(maxsize=1)
def positions():
    children={BASE|edge for edge in LINES if not edge&MAIN_BEFORE and len(BASE|edge)==7}
    assert len(children)==11
    assert {colex(x,BASE,MAIN_BEFORE,4) for x in children}==MAIN_WINS
    result={}
    for child in children:
        assert won(child)
        for q in child-BASE:
            x=child-{q}
            assert len(x)==6 and not won(x) and not x&BEFORE
            assert not x&{30,60,90} and q not in {30,60,90}
            assert holes(x,BEFORE)=={q}
            assert x not in result
            result[x]=q
    assert len(result)==ROOTS
    return tuple(sorted(((colex(x,BASE,BEFORE,3),x,q) for x,q in result.items())))

ROOT_REPLY={x:q for _,x,q in positions()}

def admits(raw):
    return cells(raw) in ROOT_REPLY

def route(x6,q,xp):
    x=cells(x6)
    assert ROOT_REPLY.get(x)==q and type(xp) is int
    actual_o=BEFORE|{q}
    assert xp in BOARD-x-actual_o and not won(actual_o)
    xx=x|{xp}
    assert not won(xx)
    if xp==60:
        role,base,virtual_o,actual_reply,degree="broad30",BROAD_BASE,BROAD_BEFORE,30,3
    else:
        role,base,virtual_o,actual_reply,degree="main60",BASE,MAIN_BEFORE,60,4
    assert base<=xx and not xx&virtual_o and not won(virtual_o)
    assert holes(xx,virtual_o)=={q} and not holes(virtual_o,xx)
    assert actual_reply in BOARD-xx-actual_o
    assert q in BOARD-xx-virtual_o
    assert virtual_o|{q}==actual_o|{actual_reply}
    index=colex(xx,base,virtual_o,degree)
    if role=="main60":
        assert index not in MAIN_WINS
    if role=="broad30":
        assert index in SPECIAL_ROLES
        role=SPECIAL_ROLES[index]
    return role,actual_reply,index

def frame():
    return {"base_x6":sorted(BASE),"before_o5":sorted(BEFORE),
            "reply_o6":"unique_winning_hole","admitted_H6":ROOTS,
            "legal_X7_interfaces":INTERFACES,"main60_handoffs":MAIN_HANDOFFS,
            "special_handoffs":BROAD_HANDOFFS,"role_handoffs":ROLE_COUNTS,
            "special_indices":{role:sorted(indices) for role,indices in (("direct",DIRECT),("finite26",FINITE26),("finite22",FINITE22))},
            "local_H6_only":True,
            "whole_H6_router_complete":False}

def geometry():
    regular=[];exceptional=[];parents=[];seen=set();role_rows=[];counts={role:0 for role in ROLE_COUNTS}
    for index,x,q in positions():
        parents.append([index,sorted(x),q])
        count=0
        for xp in sorted(BOARD-x-BEFORE-{q}):
            role,answer,child_index=route(x,q,xp)
            count+=1
            counts[role]+=1
            role_rows.append([index,xp,role,child_index,q,answer])
            if role=="main60":
                assert child_index not in seen
                seen.add(child_index)
                regular.append([index,xp,child_index,q,answer])
            else:
                exceptional.append([index,xp,child_index,q,answer])
        assert count==113
    raw=encoded(regular)
    assert {"bytes":len(raw),"sha256":hashlib.sha256(raw).hexdigest()}==TRANSCRIPT
    assert len(regular)==MAIN_HANDOFFS and len(exceptional)==BROAD_HANDOFFS
    assert counts==ROLE_COUNTS and {row[2] for row in exceptional}==set(SPECIAL_ROLES)
    role_raw=encoded(role_rows)
    return {"format":"RETIMING44-GEOMETRY-V2","frame":frame(),
            "parents":parents,"exceptional":exceptional,
            "main60_indices":sorted(seen),"regular_transcript":TRANSCRIPT,
            "role_transcript":{"bytes":len(role_raw),"sha256":hashlib.sha256(role_raw).hexdigest()},
            "role_handoffs":counts,"all_special_indices_bound":True,
            "all_actual_and_virtual_X7_nonwinning":True,
            "all_earlier_O_boards_nonwinning":True,
            "all_forced_replies_unique":True,"all_handoff_boards_identical":True}
