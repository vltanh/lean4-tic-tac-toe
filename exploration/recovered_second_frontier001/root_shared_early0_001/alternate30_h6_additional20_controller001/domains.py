"""Exact 20-root O6=30 ordinary controller domain."""
if not __debug__:raise RuntimeError("Assertions required")
import base64
import hashlib
import json
from itertools import combinations
from math import comb
from pathlib import Path
HERE=Path(__file__).resolve().parent
ROOT=next(p for p in HERE.parents if (p/"ordinary-5x5x5/FiveCube/Board.lean").is_file())
CASE=ROOT/"ordinary-5x5x5"
BOARD=frozenset(range(125))
BASE=frozenset((0,1,60,120))
GLOBAL_BASE=frozenset((0,1,120))
BEFORE=frozenset((4,31,33,62,91))
O6=30
AFTER=BEFORE|{O6}
BROAD_BASE=BASE
BROAD_BEFORE=AFTER
ROLES=("direct","primary","alternate","finite26","finite22","finite4","narrow","primary002","primary004","primary005","primary006","primary007","primary008","primary009","primary010")
ROLE_COUNTS={"direct":974,"primary":1000,"alternate":0,"finite26":0,"finite22":0,"finite4":0,"narrow":0,"primary002":204,"primary004":50,"primary005":2,"primary006":4,"primary007":4,"primary008":2,"primary009":10,"primary010":10}
PROVIDER_DOMAINS={"direct":186095,"primary":53262,"alternate":362,
                  "finite26":26,"finite22":22,"finite4":4,"narrow":1,"primary002":6188,"primary004":525,"primary005":30,"primary006":150,"primary007":36,"primary008":34,"primary009":5,"primary010":5}
ROOTS_PATH="exploration/recovered_second_frontier001/root_shared_early0_001/alternate30_h6_additional20_controller001/roots20.json"
ROOTS_PIN={"bytes":515,"sha256":"9f7da74a62f508cd2247b2e7f461c08a72776afb7f6ba333c4faeb728f33004e"}
ROUTING_PIN={"bytes":330211,"sha256":"42daf1538b094e80de8752eb7d2b9b94f9c7110fd234ca4f2cf258a47c23d1ea"}
VARIABLES=tuple(sorted(BOARD-BASE-AFTER))
GLOBAL_VARIABLES=tuple(sorted(BOARD-GLOBAL_BASE-BEFORE))
RANK={p:i for i,p in enumerate(VARIABLES)}
GLOBAL_RANK={p:i for i,p in enumerate(GLOBAL_VARIABLES)}
assert len(VARIABLES)==115 and len(GLOBAL_VARIABLES)==117
def encoded(value):
    return (json.dumps(value,sort_keys=True,separators=(",",":"),allow_nan=False)+"\n").encode()
def _bound(path,pin):
    assert path.resolve()==path and path.is_file() and not path.is_symlink()
    assert path.stat().st_size==pin["bytes"]
    with path.open("rb") as stream:raw=stream.read(pin["bytes"]+1)
    assert {"bytes":len(raw),"sha256":hashlib.sha256(raw).hexdigest()}==pin
    def unique(items):
        out=dict(items);assert len(out)==len(items);return out
    return json.loads(raw,object_pairs_hook=unique)
_root_data=_bound(ROOT/ROOTS_PATH,ROOTS_PIN)
assert _root_data["format"]=="O30-H6-20-LITERAL-ROOTS-V1"
assert _root_data["count"]==20 and _root_data["source009_acceptance_required"] is True and _root_data["source010_acceptance_required"] is True
ROOT_ROWS=tuple(tuple(row) for row in _root_data["roots"])
assert len(ROOT_ROWS)==20 and list(ROOT_ROWS)==sorted(set(ROOT_ROWS))
ROOT_BY_INDEX={index:BASE|{a,z} for index,a,z in ROOT_ROWS}
ROOT_INDEX={x:i for i,x in ROOT_BY_INDEX.items()}
assert len(ROOT_INDEX)==20 and 131268 not in ROOT_BY_INDEX
_routing=_bound(HERE/"routing.json",ROUTING_PIN)
assert _routing["format"]=="O30-H6-20-ROUTING-V1"
assert _routing["roots"]==ROOTS_PIN
assert _routing["role_names"]==list(ROLES) and _routing["provider_domains"]==PROVIDER_DOMAINS
assert _routing["encoding"]=="U8-COLEX-ROLE-CODES-V1" and _routing["bytes"]==246905
_FLAGS=base64.b64decode(_routing["base64"],validate=True)
assert base64.b64encode(_FLAGS).decode()==_routing["base64"]
assert len(_FLAGS)==246905 and hashlib.sha256(_FLAGS).hexdigest()==_routing["sha256"]
assert set(_FLAGS)==set(range(16))
assert {role:_FLAGS.count(n+1) for n,role in enumerate(ROLES)}==PROVIDER_DOMAINS
assert _FLAGS.count(0)==160
def cells(raw):
    assert isinstance(raw,(list,tuple,set,frozenset))
    assert all(type(p) is int and p in BOARD for p in raw)
    result=frozenset(raw);assert len(result)==len(raw);return result
def bits(raw):return sum(1<<p for p in raw)
def lines():
    result=set()
    for a,z in combinations(range(125),2):
        x=(a//25,a//5%5,a%5);y=(z//25,z//5%5,z%5)
        delta=tuple(y[j]-x[j] for j in range(3))
        if any(v%4 for v in delta):continue
        step=tuple(v//4 for v in delta)
        if all(-1<=v<=1 for v in step):
            result.add(frozenset(25*(x[0]+k*step[0])+5*(x[1]+k*step[1])+x[2]+k*step[2] for k in range(5)))
    assert len(result)==109;return tuple(sorted(result,key=lambda edge:tuple(sorted(edge))))
LINES=lines()
MASKS=tuple(map(bits,LINES))
def won(raw):
    x=bits(cells(raw));return any(x&edge==edge for edge in MASKS)
def holes(x,o):
    x,o=cells(x),cells(o);assert not x&o
    return {next(iter(edge-x)) for edge in LINES if not edge&o and len(edge&x)==4}
def live_max(x,o):
    x,o=cells(x),cells(o);assert not x&o
    return max((len(edge&x) for edge in LINES if not edge&o),default=0)
def global_index(raw):
    x=cells(raw);assert len(x)==6 and GLOBAL_BASE<=x and not x&BEFORE
    i,j,k=sorted(GLOBAL_RANK[p] for p in x-GLOBAL_BASE)
    return i+comb(j,2)+comb(k,3)
def broad_index(raw):
    x=cells(raw);assert len(x)==7 and BASE<=x and not x&AFTER
    i,j,k=sorted(RANK[p] for p in x-BASE)
    return i+comb(j,2)+comb(k,3)
def route(raw):
    index=broad_index(raw);code=_FLAGS[index]
    assert 1<=code<=15
    role=ROLES[code-1]
    return role,index,4022 if role=="narrow" else index
def provider_indices(role):
    assert role in ROLES
    code=ROLES.index(role)+1
    return tuple(i for i,value in enumerate(_FLAGS) if value==code)
def pair_positions():
    for a,z in combinations(VARIABLES,2):
        x=BASE|{a,z};yield global_index(x),x
def frame():
    return {"base_x":sorted(BASE),"before_o5":sorted(BEFORE),"selected_O6":30,
        "global_base_x":sorted(GLOBAL_BASE),"global_raw_positions":260130,
        "local_pair_positions":6555,"selected_H6_roots":20}
def start(raw):
    x=cells(raw);assert x in ROOT_INDEX
    assert len(x)==6 and BASE<=x and not x&BEFORE and O6 not in x|BEFORE
    assert global_index(x)==ROOT_INDEX[x]
    assert not won(x) and not won(BEFORE) and holes(x,BEFORE)<={O6}
    assert not won(AFTER) and not holes(x,AFTER)
    return x
