"""Two literal H5 boards with authenticated retimed H6 provider handoffs."""
if not __debug__:raise RuntimeError("Assertions required")
import json
from itertools import combinations
from math import comb
from pathlib import Path
HERE=Path(__file__).resolve().parent
ROOT=next(p for p in HERE.parents if (p/"ordinary-5x5x5/FiveCube/Board.lean").is_file())
CASE=ROOT/"ordinary-5x5x5"
BOARD=frozenset(range(125))
BASE=frozenset((0,1,60,120))
BEFORE=frozenset((4,31,33,62))
SELECTED=(30,90)
ROOTS=tuple(BASE|{p} for p in SELECTED)
ACTUAL_O5={30:90,90:30}
CANONICAL_BEFORE=BEFORE|{91}
FIXED_ROLES=("o30",)
EARLY_ROLES=("exceptional3","exceptional4")
RETIMED_ROLES=("o30","narrow90")
ROLES=("o30","narrow90","exceptional3","exceptional4")
MAX_REMAINING=115
ROLE_COUNTS={"o30":114,"narrow90":114,"exceptional3":1,"exceptional4":1}
ORDINARY_FIXTURES=351
FIXTURE_BATCHES=18
GLOBAL_BASE=frozenset((0,1,120))
GLOBAL_VARIABLES=tuple(sorted(BOARD-GLOBAL_BASE-CANONICAL_BEFORE))
GLOBAL_RANK={p:i for i,p in enumerate(GLOBAL_VARIABLES)}
NARROW_BASE=BASE|{30}
NARROW_AFTER=CANONICAL_BEFORE|{90}
NARROW_VARIABLES=tuple(sorted(BOARD-NARROW_BASE-NARROW_AFTER))
def encoded(value):
    return (json.dumps(value,sort_keys=True,separators=(",",":"),allow_nan=False)+"\n").encode()
def cells(raw):
    assert isinstance(raw,(list,tuple,set,frozenset))
    assert all(type(p) is int and p in BOARD for p in raw)
    result=frozenset(raw);assert len(result)==len(raw)
    return result
def lines():
    result=set()
    for a,z in combinations(range(125),2):
        x=(a//25,a//5%5,a%5);y=(z//25,z//5%5,z%5)
        delta=tuple(y[j]-x[j] for j in range(3))
        if any(v%4 for v in delta):continue
        step=tuple(v//4 for v in delta)
        if all(-1<=v<=1 for v in step):
            result.add(frozenset(25*(x[0]+k*step[0])+5*(x[1]+k*step[1])+x[2]+k*step[2] for k in range(5)))
    assert len(result)==109
    return tuple(sorted(result,key=lambda row:tuple(sorted(row))))
LINES=lines()
def won(raw):
    x=cells(raw);return any(line<=x for line in LINES)
def holes(x,o):
    x,o=cells(x),cells(o);assert not x&o
    return {next(iter(line-x)) for line in LINES if not line&o and len(line&x)==4}
def selected(raw):
    x=cells(raw);values=set(SELECTED)&x
    assert len(values)==1
    return next(iter(values))
def o5(raw):
    return ACTUAL_O5[selected(raw)]
def after(raw):
    return BEFORE|{o5(raw)}
def global_index(raw):
    x=cells(raw);assert len(x)==6 and GLOBAL_BASE<=x and not x&CANONICAL_BEFORE
    i,j,k=sorted(GLOBAL_RANK[p] for p in x-GLOBAL_BASE)
    return i+comb(j,2)+comb(k,3)
def start(raw):
    x=cells(raw);assert x in ROOTS and len(x)==5 and not x&BEFORE
    q=o5(x);oo=after(x)
    assert q not in x|BEFORE and not won(x) and not won(BEFORE) and not won(oo)
    assert not holes(x,oo)
    return x
def route(raw):
    x=cells(raw);assert len(x)==6 and BASE<=x
    v=selected(x);root=BASE|{v};oo=after(root)
    assert root<=x and not x&oo and not won(x)
    xp=next(iter(x-root))
    if xp==91:
        return ("exceptional3" if v==30 else "exceptional4"),0,20,20
    if v==30:assert xp in NARROW_VARIABLES
    role="narrow90" if v==30 else "o30"
    index=NARROW_VARIABLES.index(xp) if v==30 else global_index(x)
    canonical=90 if v==30 else 30
    assert canonical in oo and 91 not in x|oo
    assert CANONICAL_BEFORE|{canonical}==oo|{91}
    return role,index,91,canonical
def frame():
    return {"base_x":sorted(BASE),"before_o4":sorted(BEFORE),"selected_X5":list(SELECTED),
        "selected_O5":[90,30],"selected_H5_roots":2,"legal_X6_interfaces":230,
        "local_H5_only":True,"rank_semantics":"actual_free_cells","max_start_remaining":MAX_REMAINING,
        "retimed_provider_starts":228,"exceptional_provider_starts":2,
        "retimed_actual_O6":91,"exceptional_actual_O6":20}
