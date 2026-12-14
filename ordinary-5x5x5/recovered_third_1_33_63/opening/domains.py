"""Exact ordinary third X3={1,33,63}, after O2={31,62}."""
if not __debug__:
    raise RuntimeError("Assertions required")
from collections import Counter
from itertools import product
from pathlib import Path
import json

HERE = Path(__file__).resolve().parent
ROOT = next(p for p in HERE.parents if (p/"ordinary-5x5x5/FiveCube/Board.lean").is_file())
CASE = ROOT/"ordinary-5x5x5"
BOARD = frozenset(range(125))
BASE = frozenset((1,33,63))
BEFORE = frozenset((31,62))
AFTER = BEFORE|{0}
MID_BASE = BASE|{93}
MID_BEFORE = AFTER|{124}
OTHER_BASE = BASE|{124}
OTHER_BEFORE = AFTER|{93}
EXPECTED = {"X3":[1,33,63],"before_O2":[31,62],"actual_O3":0,"lines":109,
            "fourth_roots":119,"ordinary_midpoint_fourths":118,"remaining_fourths":1,
            "fifth_histories":13923,"actual_O5_wins":13572,
            "midpoint_fifth_bindings":234,"midpoint_fifth_targets":117,
            "midpoint_fifth_multiplicity":2,"remaining_fifth_bindings":117}

def encoded(value):
    return (json.dumps(value,sort_keys=True,separators=(",",":"),allow_nan=False)+"\n").encode()

def cells(raw,size=None):
    assert isinstance(raw,(list,tuple,set,frozenset))
    assert all(type(p) is int and p in BOARD for p in raw)
    result = frozenset(raw)
    assert len(result)==len(raw) and (size is None or len(result)==size)
    return result

def lines():
    result = set()
    for a in product(range(5),repeat=3):
        for step in product((-1,0,1),repeat=3):
            if next((v for v in step if v),0)!=1:
                continue
            if all(0<=a[j]+4*step[j]<5 for j in range(3)):
                result.add(frozenset(sum((a[j]+t*step[j])*(25,5,1)[j]
                                         for j in range(3)) for t in range(5)))
    assert len(result)==109
    return tuple(sorted(result,key=lambda e:tuple(sorted(e))))

LINES = lines()

def won(raw):
    x = cells(raw)
    return any(e<=x for e in LINES)

def holes(raw,other):
    x,o = cells(raw),cells(other)
    assert not x&o
    return frozenset(next(iter(e-x)) for e in LINES if not e&o and len(e&x)==4)

def fourth(raw):
    x = cells(raw,4)
    assert BASE<x and not x&AFTER and not won(x) and not holes(x,AFTER)
    return 93 if x==OTHER_BASE else 124

def geometry():
    counts,targets = Counter(),Counter()
    for p in sorted(BOARD-BASE-AFTER):
        x4 = BASE|{p};q4 = fourth(x4);o4 = AFTER|{q4}
        assert q4 in BOARD-x4-AFTER and not won(o4)
        counts["fourth_roots"] += 1
        if p==124:
            assert x4==OTHER_BASE and o4==OTHER_BEFORE
            counts["remaining_fourths"] += 1
        else:
            assert o4==MID_BEFORE
            counts["ordinary_midpoint_fourths"] += 1
        for xp in sorted(BOARD-x4-o4):
            x5 = x4|{xp}
            assert not won(x5)
            counts["fifth_histories"] += 1
            if p==124:
                assert OTHER_BASE<x5 and not x5&OTHER_BEFORE
                counts["remaining_fifth_bindings"] += 1
            elif 93 not in x5:
                assert 93 in BOARD-x5-o4 and won(o4|{93})
                counts["actual_O5_wins"] += 1
            else:
                assert MID_BASE<x5 and not x5&MID_BEFORE
                targets[x5] += 1;counts["midpoint_fifth_bindings"] += 1
    assert len(targets)==117 and set(targets.values())=={2}
    report = {"X3":sorted(BASE),"before_O2":sorted(BEFORE),"actual_O3":0,"lines":109,
              **dict(counts),"midpoint_fifth_targets":len(targets),"midpoint_fifth_multiplicity":2}
    assert report==EXPECTED
    return report
