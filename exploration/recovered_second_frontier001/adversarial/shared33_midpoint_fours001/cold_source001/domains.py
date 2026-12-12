"""Independent exhaustive midpoint56 source geometry; no discovery imports."""
if not __debug__:
    raise RuntimeError("Assertions required")
from itertools import combinations, product
from math import comb
import hashlib

BOARD = frozenset(range(125))
BASE = frozenset((1,33,63,93))
BEFORE = frozenset((0,3,24,31,62,124))
VARIABLES = tuple(sorted(BOARD-BASE-BEFORE))
RANK = {p:i for i,p in enumerate(VARIABLES)}
TOTAL = comb(len(VARIABLES),3)
assert len(VARIABLES) == 115 and TOTAL == 246905

def cells(raw):
    assert isinstance(raw,(list,tuple,set,frozenset))
    assert all(type(p) is int and p in BOARD for p in raw)
    out = frozenset(raw)
    assert len(out) == len(raw)
    return out

def bits(x):
    return sum(1 << p for p in x)

def lines():
    result = set()
    for direction in product((-1,0,1),repeat=3):
        if next((v for v in direction if v),0) != 1:
            continue
        starts = [range(5) if d == 0 else (0,) if d == 1 else (4,)
                  for d in direction]
        for start in product(*starts):
            result.add(frozenset(25*(start[0]+k*direction[0])
                +5*(start[1]+k*direction[1])+start[2]+k*direction[2]
                for k in range(5)))
    assert len(result) == 109
    assert all(len(a&b) <= 1 for a,b in combinations(result,2))
    return tuple(sorted(result,key=lambda e:tuple(sorted(e))))

LINES = lines()
MASKS = tuple(map(bits,LINES))

def won(x):
    mask = bits(x)
    return any(mask & e == e for e in MASKS)

def holes(x,o):
    assert not x&o
    return frozenset(next(iter(e-x)) for e in LINES if not e&o and len(e&x)==4)

def classify(x,live):
    mask = bits(x)
    hs, seen, fork = set(), 0, False
    for edge in live:
        n = (edge&mask).bit_count()
        if n == 5:
            return 1, ()
        if n == 4:
            tail = edge & ~mask
            assert tail.bit_count() == 1
            hs.add(tail.bit_length()-1)
        elif n == 3:
            tail = edge & ~mask
            fork |= bool(tail&seen)
            seen |= tail
    assert len(hs) <= 1
    if hs:
        return 2, tuple(hs)
    return (3,()) if fork else (0,())

def index_of(x):
    x = cells(x)
    assert len(x)==7 and BASE<=x and not x&BEFORE
    ranks = sorted(RANK[p] for p in x-BASE)
    assert len(ranks)==3
    return sum(comb(p,k) for k,p in enumerate(ranks,1))

def geometry():
    live = tuple(e for e in MASKS if not e&bits(BEFORE))
    flags = bytearray(TOTAL)
    roots = {}
    index = 0
    for k in range(2,115):
        for j in range(1,k):
            for i in range(j):
                assert index == i+comb(j,2)+comb(k,3)
                x = BASE|{VARIABLES[i],VARIABLES[j],VARIABLES[k]}
                kind, hs = classify(x,live)
                flags[index] = kind
                if kind == 2:
                    h, = hs
                    assert index_of(x)==index and h in BOARD-x-BEFORE
                    roots[index] = (x,h)
                index += 1
    assert index == TOTAL
    assert tuple(flags.count(k) for k in range(4)) == (246849,0,56,0)
    actual_children = set()
    for index,(x,h) in roots.items():
        o = BEFORE|{h}
        legal = BOARD-x-o
        assert len(legal)==111 and holes(x,BEFORE)=={h}
        post_live = tuple(e for e in MASKS if not e&bits(o))
        for xp in legal:
            xx = x|{xp}
            assert classify(xx,post_live)==(0,())
            actual_children.add((tuple(sorted(xx)),tuple(sorted(o))))
    assert len(actual_children)==6216
    report = {"base_x":sorted(BASE),"before_o6":sorted(BEFORE),
              "raw_H7_positions":TOTAL,"quiet_H7_positions":246849,
              "single_four_roots":56,"X_wins":0,"quiet_forks":0,
              "independent_109_lines_and_full_colex_census":True,
              "classification_sha256":hashlib.sha256(flags).hexdigest(),
              "root_child_bindings":6216,"distinct_actual_H8_boards":6216,
              "all_post_block_H8_quiet":True,
              "roots":[{"index":i,"x7":sorted(x),"forced_O7":h}
                       for i,(x,h) in roots.items()]}
    return roots,report
