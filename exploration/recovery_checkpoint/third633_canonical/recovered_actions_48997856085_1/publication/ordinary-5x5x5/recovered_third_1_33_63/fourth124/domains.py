"""Exact ordinary X4={1,33,63,124} routing, without source discovery."""
if not __debug__:
    raise RuntimeError("Assertions required")
from collections import Counter
from functools import lru_cache
from itertools import combinations, product
from math import comb
from pathlib import Path
import json

HERE = Path(__file__).resolve().parent
ROOT = next(p for p in HERE.parents if (p/"ordinary-5x5x5/FiveCube/Board.lean").is_file())
CASE = ROOT/"ordinary-5x5x5"
BOARD = frozenset(range(125))
BASE = frozenset((1,33,63,124))
BEFORE = frozenset((0,31,62))
AFTER = BEFORE|{93}
O5 = AFTER|{4}
O6 = O5|{120}
R = (0,3,2,1,4)
IDENTITY = tuple(range(125))
M12 = tuple(25*R[p//25]+5*R[p//5%5]+4-R[p%5] for p in range(125))
XY = tuple(25*(p//5%5)+5*(p//25)+p%5 for p in range(125))
MOTIONS = {"identity":IDENTITY,"M12":M12,"XY":XY}
NORMAL_BASE = frozenset((1,63,93,120))
NORMAL_BEFORE = frozenset((0,4,33,62,91,124))
EARLY_BASE = BASE|{120}
EARLY_BEFORE = O5|{20}
FRAMES = {
    "normal":(NORMAL_BASE,NORMAL_BEFORE,3,246905),
    "early120":(EARLY_BASE,EARLY_BEFORE,2,6441),
}
LEGACY_K = frozenset((4,33,62,91))
LEGACY_STARTS = {
    "initial":frozenset((0,1,63,93,120)),
    "alternate":frozenset((1,63,93,120,124)),
}

EXPECTED_GEOMETRY = {"X4":[1,33,63,124],"before_O3":[0,31,62],"actual_O4":93,"lines":109,"live_fixed_incidence":1,"fifth_routes":{"alternate":1,"initial":1,"setup":115},"fifth_roots":117,"ordered_setup_sixths":{"early120":115,"normal":13110},"physical_setup_X6":6670,"physical_setup_X6_multiplicity":{"1":115,"2":6555},"physical_setup_H7_callbacks":{"early120":12995,"normal":740715},"ordered_setup_H7_histories":{"early120":12995,"normal":1481430},"canonical_H7_roots":{"normal":246905,"early120":6441},"canonical_H7_history_multiplicities":{"normal":{"6":246905},"early120":{"2":6328,"3":113}},"ordered_normal_source_routes":{"both_inner":38646,"normal_seventh":1442784},"legacy_sixth_histories":230,"legacy_seventh_histories":25990,"all_sixth_histories":13455,"all_seventh_histories":1520415}

def encoded(value):
    return (json.dumps(value,sort_keys=True,separators=(",",":"),allow_nan=False)+"\n").encode()

def cells(raw,size=None):
    assert isinstance(raw,(list,tuple,set,frozenset))
    assert all(type(p) is int and p in BOARD for p in raw)
    result = frozenset(raw)
    assert len(result)==len(raw) and (size is None or len(result)==size)
    return result

def bits(raw):
    return sum(1<<p for p in raw)

def lines():
    result = set()
    for a in product(range(5),repeat=3):
        for step in product((-1,0,1),repeat=3):
            if next((n for n in step if n),0)!=1:
                continue
            if all(0<=a[j]+4*step[j]<5 for j in range(3)):
                result.add(frozenset(sum((a[j]+t*step[j])*(25,5,1)[j]
                                         for j in range(3)) for t in range(5)))
    assert len(result)==109
    return tuple(sorted(result,key=lambda e:tuple(sorted(e))))

LINES = lines()
MASKS = tuple(map(bits,LINES))

def won(raw):
    value = bits(cells(raw))
    return any(value&line==line for line in MASKS)

def holes(raw,other):
    x,o = cells(raw),cells(other)
    assert not x&o
    xb,ob = bits(x),bits(o)
    return frozenset((line&~xb).bit_length()-1 for line in MASKS
                     if not line&ob and (line&xb).bit_count()==4)

def image(raw,name):
    assert name in MOTIONS
    return frozenset(MOTIONS[name][p] for p in cells(raw))

for motion in MOTIONS.values():
    assert len(set(motion))==125 and all(motion[motion[p]]==p for p in BOARD)
    assert {frozenset(motion[p] for p in e) for e in LINES}==set(LINES)
assert image(AFTER,"M12")==LEGACY_K and image(O6,"M12")==NORMAL_BEFORE
assert image(BASE|{4},"M12")==LEGACY_STARTS["initial"]
assert image(BASE|{120},"M12")==LEGACY_STARTS["alternate"]
assert image(EARLY_BASE,"XY")==EARLY_BASE and image(O5,"XY")==O5
assert XY[20]==100 and XY[100]==20

def fifth(raw):
    x = cells(raw,5)
    assert BASE<x and not x&AFTER and not won(x) and not holes(x,AFTER)
    if 4 in x:
        assert x==BASE|{4}
        return "initial"
    if 120 in x:
        assert x==BASE|{120}
        return "alternate"
    assert 4 in BOARD-x-AFTER
    return "setup"

def sixth(raw):
    x = cells(raw,6)
    assert BASE<x and not x&O5 and not won(x) and not holes(x,O5)
    if 120 not in x:
        return 120,"normal","M12"
    if 20 not in x:
        return 20,"early120","identity"
    assert x==EARLY_BASE|{20} and 100 in BOARD-x-O5
    return 100,"early120","XY"

@lru_cache(maxsize=2)
def ranks(name):
    base,before,degree,total = FRAMES[name]
    return {p:i for i,p in enumerate(sorted(BOARD-base-before))}

def index(name,raw):
    base,before,degree,total = FRAMES[name]
    x = cells(raw,7)
    assert base<=x and not x&before and len(x-base)==degree
    value = sum(comb(ranks(name)[p],j) for j,p in enumerate(sorted(x-base),1))
    assert 0<=value<total
    return value

@lru_cache(maxsize=1)
def geometry():
    """Every prefix and source inclusion; no policy or source data consulted."""
    fixed_live = [e for e in LINES if not e&AFTER]
    assert max(len(e&BASE) for e in fixed_live)==1
    starts,ordered,pending,multiplicity = Counter(),Counter(),{},Counter()
    for p in sorted(BOARD-BASE-AFTER):
        x5 = BASE|{p}
        route = fifth(x5);starts[route] += 1
        if route!="setup":
            assert image(x5,"M12")==LEGACY_STARTS[route]
            continue
        for xp in sorted(BOARD-x5-O5):
            x6 = x5|{xp}
            q,name,motion = sixth(x6)
            assert FRAMES[name][0]<=image(x6,motion)
            assert image(O5|{q},motion)==FRAMES[name][1]
            record = (q,name,motion)
            assert x6 not in pending or pending[x6]==record
            pending[x6] = record;multiplicity[x6] += 1
            ordered[name] += 1
    assert starts=={"initial":1,"alternate":1,"setup":115}
    assert ordered=={"normal":13110,"early120":115} and len(pending)==6670
    assert Counter(multiplicity.values())=={2:6555,1:115}
    seen = {name:bytearray(spec[3]) for name,spec in FRAMES.items()}
    physical,histories,source_modes = Counter(),Counter(),Counter()
    for x6,(q,name,motion) in pending.items():
        for xp in sorted(BOARD-x6-(O5|{q})):
            x7 = x6|{xp}
            assert not won(x7)
            cx = image(x7,motion)
            at = index(name,cx)
            seen[name][at] += multiplicity[x6]
            physical[name] += 1;histories[name] += multiplicity[x6]
            if name=="normal":
                source_modes["both_inner" if 31 in cx else "normal_seventh"] += multiplicity[x6]
    reached = {name:sum(bool(n) for n in counts) for name,counts in seen.items()}
    hist = {name:{str(k):v for k,v in sorted(Counter(counts).items())}
            for name,counts in seen.items()}
    assert physical=={"normal":740715,"early120":12995}
    assert histories=={"normal":1481430,"early120":12995}
    assert reached=={"normal":246905,"early120":6441}
    assert hist=={"normal":{"6":246905},"early120":{"2":6328,"3":113}}
    assert source_modes=={"both_inner":38646,"normal_seventh":1442784}
    return {"X4":sorted(BASE),"before_O3":sorted(BEFORE),"actual_O4":93,
            "lines":109,"live_fixed_incidence":1,"fifth_routes":dict(sorted(starts.items())),
            "fifth_roots":117,"ordered_setup_sixths":dict(sorted(ordered.items())),
            "physical_setup_X6":6670,"physical_setup_X6_multiplicity":{"1":115,"2":6555},
            "physical_setup_H7_callbacks":dict(sorted(physical.items())),
            "ordered_setup_H7_histories":dict(sorted(histories.items())),
            "canonical_H7_roots":reached,"canonical_H7_history_multiplicities":hist,
            "ordered_normal_source_routes":dict(sorted(source_modes.items())),
            "legacy_sixth_histories":230,"legacy_seventh_histories":25990,
            "all_sixth_histories":13455,"all_seventh_histories":1520415}
