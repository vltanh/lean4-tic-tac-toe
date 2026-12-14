"""Exact second-position domain and verified coordinate/rank symmetries."""
if not __debug__:
    raise RuntimeError("Assertions required")
from functools import lru_cache
from itertools import permutations,product
from pathlib import Path
import hashlib
import json

HERE = Path(__file__).resolve().parent
ROOT = next(p for p in HERE.parents if (p/"ordinary-5x5x5/FiveCube/Board.lean").is_file())
CASE = ROOT/"ordinary-5x5x5"
BOARD = frozenset(range(125))
FIRST_X = 1
O1 = frozenset((62,))
X2 = frozenset((0,1))
O2 = frozenset((33,62))
LAST4 = frozenset((0,1,4))
THIRDS = frozenset(X2|{p} for p in BOARD-X2-O2)
BROAD_THIRDS = THIRDS-{LAST4}
ROOTS = (frozenset((0,1)),frozenset((1,4)))
SECOND_REPLIES = (33,93)

def cells(raw):
    assert isinstance(raw,(list,tuple,set,frozenset))
    assert all(type(p) is int and p in BOARD for p in raw)
    value = frozenset(raw)
    assert len(value) == len(raw)
    return value

def encoded(value):
    return (json.dumps(value,sort_keys=True,separators=(",",":"),allow_nan=False)+"\n").encode()

def unique(pairs):
    result = {}
    for key,value in pairs:
        if key in result:
            raise ValueError("Duplicate JSON key")
        result[key] = value
    return result

def read(path):
    path = Path(path)
    assert path.stat().st_size <= 8<<20
    def bad(value):
        raise ValueError("Nonfinite JSON")
    return json.loads(path.read_text(),object_pairs_hook=unique,parse_constant=bad)

def meta(path):
    path = Path(path)
    h = hashlib.sha256()
    with path.open("rb") as stream:
        for part in iter(lambda:stream.read(1<<20),b""):
            h.update(part)
    return {"bytes":path.stat().st_size,"sha256":h.hexdigest()}

@lru_cache(maxsize=1)
def lines():
    answer = set()
    for direction in product((-1,0,1),repeat=3):
        if direction == (0,0,0) or next(z for z in direction if z) < 0:
            continue
        for start in product(range(5),repeat=3):
            points = [tuple(start[j]+k*direction[j] for j in range(3)) for k in range(5)]
            if all(all(0 <= z < 5 for z in point) for point in points):
                answer.add(frozenset(25*a+5*b+c for a,b,c in points))
    assert len(answer) == 109
    return frozenset(answer)

def won(raw):
    x = cells(raw)
    return any(line <= x for line in lines())

def mirror(p):
    """Fix 1 and 62, exchange 0/4 and 33/93; not merely a rigid rotation."""
    assert type(p) is int and p in BOARD
    rank = (0,3,2,1,4)
    return 25*rank[p//25]+5*rank[p//5%5]+4-rank[p%5]

MAPPINGS = (tuple(range(125)),tuple(mirror(p) for p in range(125)))
INVERSES = tuple(tuple(m.index(p) for p in range(125)) for m in MAPPINGS)

def image(raw,orientation):
    assert type(orientation) is int and orientation in (0,1)
    return frozenset(MAPPINGS[orientation][p] for p in cells(raw))

def preimage(raw,orientation):
    assert type(orientation) is int and orientation in (0,1)
    return frozenset(INVERSES[orientation][p] for p in cells(raw))

@lru_cache(maxsize=1)
def all_motions():
    ranks = [r for r in permutations(range(5)) if all(r[4-i] == 4-r[i] for i in range(5))]
    assert len(ranks) == 8
    result = set()
    for rank in ranks:
        for axes in permutations(range(3)):
            for flip in product((False,True),repeat=3):
                mapping = []
                for p in range(125):
                    point = (p//25,p//5%5,p%5)
                    target = [4-rank[point[a]] if f else rank[point[a]] for a,f in zip(axes,flip)]
                    mapping.append(25*target[0]+5*target[1]+target[2])
                result.add(tuple(mapping))
    assert len(result) == 192
    return tuple(sorted(result))

def symmetry_census():
    motions = all_motions()
    group = set(motions)
    for motion in motions:
        assert len(set(motion)) == 125 and motion[62] == 62
        assert {frozenset(motion[p] for p in line) for line in lines()} == lines()
    # Independently verify closure rather than count an unverified map list.
    assert all(tuple(a[b[p]] for p in range(125)) in group for a in motions for b in motions)
    anchored = [m for m in motions if m[FIRST_X] == FIRST_X]
    pairs = {tuple(sorted((m[0],m[1]))) for m in motions}
    ordered = {(m[1],m[0]) for m in motions}
    after_o2 = {(tuple(sorted((m[0],m[1]))),m[33]) for m in motions}
    fixed = {}
    for motion in anchored:
        fixed.setdefault(tuple(sorted((motion[0],motion[1]))),set()).add(motion[33])
    assert fixed == {(0,1):{33},(1,4):{93}}
    assert len(anchored) == 4 and len(pairs) == len(ordered) == len(after_o2) == 96
    assert len({m[1] for m in motions}) == 48
    assert len(THIRDS) == 121 and len(BROAD_THIRDS) == 120
    for orientation,motion in enumerate(MAPPINGS):
        assert motion in group and INVERSES[orientation] == motion
        assert image(X2,orientation) == ROOTS[orientation]
        assert image(O1,orientation) == O1 and motion[33] == SECOND_REPLIES[orientation]
        assert motion[1] == 1 and image(LAST4,orientation) == LAST4
    return {
        "verified_line_automorphisms":192,"independent_line_count":109,
        "first_X_fixed_at":1,"first_O_fixed_at":62,
        "first_X_stabilizer_size":4,"physical_second_positions_with_first_X_fixed":2,
        "physical_roots":[{"x2":sorted(x),"before_o1":[62],"actual_O2":q}
                          for x,q in zip(ROOTS,SECOND_REPLIES)],
        "unrestricted_pair_orbit_in_verified_group":96,
        "unrestricted_ordered_two_X_history_orbit":96,
        "unrestricted_after_O2_state_orbit":96,"first_X_orbit":48,
        "unrestricted_pair_orbit_sha256":hashlib.sha256(encoded(sorted(pairs))).hexdigest(),
        "motion_group_sha256":hashlib.sha256(encoded(motions)).hexdigest(),
        "canonical_third_children":121,"broad_children":120,"last4_children":1,
        "two_is_the_fixed_first_mark_count_not_the_unrestricted_orbit":True
    }
