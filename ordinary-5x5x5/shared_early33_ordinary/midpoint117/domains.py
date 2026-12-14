"""Exact midpoint-fourth domain; independent of source discovery data."""
if not __debug__:
    raise RuntimeError("Assertions required")
from functools import lru_cache
from itertools import combinations, product
from math import comb
from pathlib import Path
import hashlib
import json

HERE = Path(__file__).resolve().parent
ROOT = next(p for p in HERE.parents if (p/"ordinary-5x5x5/FiveCube/Board.lean").is_file())
CASE = ROOT/"ordinary-5x5x5"
BOARD = frozenset(range(125))
BASE = frozenset((1,33,63,93))
BEFORE = frozenset((0,31,62))
AFTER = BEFORE | {124}
O5 = AFTER | {3}
IDENTITY = tuple(range(125))
XY = tuple(25*((p//5)%5)+5*(p//25)+p%5 for p in range(125))
FRAMES = {
    "midpoint": (BASE, O5 | {24}, 246905),
    "collision": (BASE | {24,104}, O5 | {4}, 113),
}
LITERAL = BASE | {3}


def encoded(value):
    return (json.dumps(value,sort_keys=True,separators=(",",":"),allow_nan=False)+"\n").encode()


def cells(raw,size=None):
    assert isinstance(raw,(list,tuple,set,frozenset))
    assert all(type(p) is int and p in BOARD for p in raw)
    result = frozenset(raw)
    assert len(result)==len(raw) and (size is None or len(result)==size)
    return result


def bits(x):
    return sum(1 << p for p in x)


def lines():
    result = set()
    for start in product(range(5),repeat=3):
        for step in product((-1,0,1),repeat=3):
            if next((v for v in step if v),0) != 1:
                continue
            if all(0 <= start[j]+4*step[j] < 5 for j in range(3)):
                result.add(frozenset(sum((start[j]+t*step[j])*(25,5,1)[j]
                                         for j in range(3)) for t in range(5)))
    assert len(result)==109
    return tuple(sorted(result,key=lambda e:tuple(sorted(e))))


LINES = lines()
MASKS = tuple(map(bits,LINES))


def won(x):
    value = bits(cells(x))
    return any(value & line == line for line in MASKS)


def holes(x,o):
    x,o = cells(x),cells(o)
    assert not x&o
    xb,ob = bits(x),bits(o)
    result = set()
    for line in MASKS:
        if not line & ob and (line & xb).bit_count()==4:
            missing = line & ~xb
            assert missing.bit_count()==1
            result.add(missing.bit_length()-1)
    return frozenset(result)


def image(raw,motion):
    assert motion in (IDENTITY,XY)
    return frozenset(motion[p] for p in cells(raw))


assert image(BASE,XY)==BASE and image(O5,XY)==O5
assert XY[24]==104 and XY[104]==24 and all(XY[XY[p]]==p for p in BOARD)
assert {image(e,XY) for e in LINES}==set(LINES)


def fifth(raw):
    x = cells(raw,5)
    assert BASE < x and not x&AFTER and not won(x)
    q = 123 if x==LITERAL else 3
    assert q in BOARD-x-AFTER
    h = holes(x,AFTER)
    assert len(h)<=1 and (not h or h=={q})
    return q


def sixth(raw):
    x = cells(raw,6)
    assert BASE < x and not x&O5 and not won(x) and not holes(x,O5)
    if 24 not in x:
        return 24,"midpoint",0
    if 104 not in x:
        return 104,"midpoint",1
    assert x==BASE|{24,104}
    return 4,"collision",0


@lru_cache(maxsize=2)
def source_ranks(name):
    base,before,_ = FRAMES[name]
    return {p:i for i,p in enumerate(sorted(BOARD-base-before))}


def source_index(name,x):
    base,before,total = FRAMES[name]
    x = cells(x,7)
    assert base<=x and not x&before
    ranks = source_ranks(name)
    index = sum(comb(ranks[p],j) for j,p in enumerate(sorted(x-base),1))
    assert 0 <= index < total
    return index


@lru_cache(maxsize=1)
def geometry():
    """Enumerate exact states only; no source receipt or policy is consulted."""
    starts = routes = sixths = 0
    q5_counts,route_hist,distinct_routes = {},{},{}
    fifth_fours,pending = [],{}
    for p in sorted(BOARD-BASE-AFTER):
        x5 = BASE|{p}
        q5 = fifth(x5)
        starts += 1
        q5_counts[str(q5)] = q5_counts.get(str(q5),0)+1
        hs = holes(x5,AFTER)
        if hs:
            fifth_fours.append({"x5":sorted(x5),"hole":next(iter(hs))})
        if x5==LITERAL:
            continue
        assert q5==3 and not won(O5)
        for xp in sorted(BOARD-x5-O5):
            x6 = x5|{xp}
            q,name,k = sixth(x6)
            o6 = O5|{q}
            motion = XY if k else IDENTITY
            cx,co = image(x6,motion),image(o6,motion)
            base,before,total = FRAMES[name]
            assert base<=cx and co==before and not won(o6)
            label = name+("_xy" if k else "_identity")
            route_hist[label] = route_hist.get(label,0)+1
            sixths += 1
            record = (q,name,k)
            assert x6 not in pending or pending[x6]==record
            pending[x6] = record
    assert starts==117 and sixths==13340 and len(pending)==6670
    seen = {name:bytearray(spec[2]) for name,spec in FRAMES.items()}
    callbacks = 0
    for x6,(q,name,k) in pending.items():
        motion = XY if k else IDENTITY
        o6 = O5|{q}
        label = name+("_xy" if k else "_identity")
        distinct_routes[label] = distinct_routes.get(label,0)+1
        for xp in sorted(BOARD-x6-o6):
            x7 = x6|{xp}
            assert not won(x7)
            cx,co = image(x7,motion),image(o6,motion)
            assert co==FRAMES[name][1]
            seen[name][source_index(name,cx)] = 1
            callbacks += 1
    reached = {name:sum(values) for name,values in seen.items()}
    assert callbacks==753710 and reached=={"midpoint":246905,"collision":113}
    third = frozenset((1,33,63))
    handled = histories = wins = adopts = 0
    unresolved,targets = [],{}
    for p in sorted(BOARD-third-BEFORE):
        x4 = third|{p}
        assert not won(x4) and not holes(x4,BEFORE)
        if p==124:
            unresolved.append({"x4":sorted(x4),"before_o3":sorted(BEFORE),
                               "no_actual_O4_selected":True})
            continue
        handled += 1
        for xp in sorted(BOARD-x4-AFTER):
            xx = x4|{xp}
            assert not won(xx)
            histories += 1
            if 93 not in xx:
                assert 93 in BOARD-xx-AFTER and won(AFTER|{93})
                wins += 1
            else:
                assert BASE < xx and len(xx)==5 and not xx&AFTER
                targets[xx] = targets.get(xx,0)+1
                adopts += 1
    assert (handled,histories,wins,adopts)==(118,13806,13572,234)
    assert len(targets)==117 and set(targets.values())=={2}
    return {
        "format":"MIDPOINT-EARLIER-ORDINARY-GEOMETRY-ASSESSMENT-V1",
        "geometry_only":True,"source_or_controller_completion_claimed":False,
        "lines":109,"core_x4":sorted(BASE),"before_o3":sorted(BEFORE),"proposed_o4":124,
        "fourth_adapter":{
            "fifth_roots":117,"initial_replies":q5_counts,"physical_fifth_fours":fifth_fours,
            "nonliteral_distinct_x6":6670,"nonliteral_x6_histories":13340,
            "nonliteral_routes":route_hist,"distinct_routes":distinct_routes,
            "nonliteral_distinct_x6_x7_bindings":753710,
            "nonliteral_ordered_x6_x7_bindings":1507420,"source_roots_reached":reached,
            "literal123_sixth_bindings":115,"literal123_seventh_bindings":12995,
            "all_sixth_bindings":13455,"all_ordered_seventh_bindings":1520415},
        "third_candidate":{
            "x3":sorted(third),"before_o2":[31,62],"proposed_o3":0,"fourth_inputs":119,
            "handled_fourths":handled,"handled_fifth_histories":histories,
            "actual_O5_wins":wins,"adopted_fifth_bindings":adopts,
            "distinct_fifth_targets":117,"each_fifth_target_multiplicity":2,
            "unresolved_fourth":unresolved},
        "limitations":[
            "Geometry and exact source inclusions only; the midpoint full receipt, literal123 and collision113 completed contracts are explicit premises.",
            "A new actual ordinary adapter, own fresh composition receipt and current transitive pins are required.",
            "No defense at the unresolved fourth is inferred; no complete third, second orbit, first class, empty-board or concrete Lean instance is claimed."]}
