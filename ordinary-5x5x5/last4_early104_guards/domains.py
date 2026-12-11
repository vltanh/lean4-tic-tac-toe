"""Two exact early104 own100 H7 guards and their grouped H8 domains.

Geometry only. No completed source, coverage bitmap, or search result is a premise.
"""
if not __debug__:
    raise RuntimeError("Assertions required.")
from functools import lru_cache
from itertools import product
from pathlib import Path
import hashlib
import json
import os

HERE = Path(__file__).resolve().parent
ROOT = next(p for p in HERE.parents if (p/"ordinary-5x5x5/FiveCube/Board.lean").is_file())
CASE = ROOT/"ordinary-5x5x5"
BOARD = frozenset(range(125))
FRAMES = {
    "own100_63": ([0,1,4,63,100,104], [3,20,33,62,91,93,123], 15),
    "own100_123": ([0,1,4,100,104,123], [3,20,33,62,63,91,93], 15),
}


def encoded(value):
    return (json.dumps(value, sort_keys=True, separators=(",", ":"), allow_nan=False)+"\n").encode()


def unique(pairs):
    answer = {}
    for key, value in pairs:
        if key in answer:
            raise ValueError("Duplicate JSON key")
        answer[key] = value
    return answer


def bad_constant(value):
    raise ValueError("Nonfinite JSON constant")


def read(path):
    return json.loads(Path(path).read_text(), object_pairs_hook=unique, parse_constant=bad_constant)


def meta(path):
    path = Path(path)
    h = hashlib.sha256()
    with path.open("rb") as stream:
        for part in iter(lambda: stream.read(1 << 20), b""):
            h.update(part)
    return {"bytes": path.stat().st_size, "sha256": h.hexdigest()}


def atomic(path, value, immutable=False):
    path = Path(path)
    if immutable:
        assert not path.exists()
    path.parent.mkdir(parents=True, exist_ok=True)
    temporary = path.with_name(path.name+".next")
    raw = encoded(value)
    with temporary.open("wb") as stream:
        assert stream.write(raw) == len(raw)
        stream.flush()
        os.fsync(stream.fileno())
    temporary.replace(path)


def generate_lines():
    answer = set()
    for direction in product((-1,0,1), repeat=3):
        if not any(direction) or next(x for x in direction if x) != 1:
            continue
        for start in product(range(5), repeat=3):
            if not all(0 <= start[j]+4*direction[j] < 5 for j in range(3)):
                continue
            answer.add(frozenset(
                25*(start[0]+k*direction[0])+5*(start[1]+k*direction[1])+start[2]+k*direction[2]
                for k in range(5)))
    assert len(answer) == 109
    return tuple(sorted(answer, key=lambda e: tuple(sorted(e))))


LINES = generate_lines()
BITS = tuple(sum(1 << p for p in line) for line in LINES)


@lru_cache(maxsize=128)
def live_lines(ob):
    return tuple(e for e in BITS if not e & ob)


def status(x, o):
    x, o = frozenset(x), frozenset(o)
    xb, ob = sum(1 << p for p in x), sum(1 << p for p in o)
    holes, tails, maximum = set(), [], 0
    for e in live_lines(ob):
        count = (e & xb).bit_count()
        maximum = max(maximum, count)
        if count == 4:
            holes.add((e & ~xb).bit_length()-1)
        elif count == 3:
            tails.append(e & ~xb)
    return {"win": maximum == 5, "holes": sorted(holes),
            "fork": any(a != b and a & b for i, a in enumerate(tails) for b in tails[:i]),
            "maximum": maximum}


def capacity(o, axis):
    """Search-only necessary slice-resource screen; UNKNOWN remains unresolved."""
    o = frozenset(o)
    coord = lambda p: (p//25, p//5 % 5, p % 5)
    other = [a for a in range(3) if a != axis]
    live = [e for e in LINES if not e & o]
    total = 0
    for z in range(5):
        rows, cols = set(), set()
        for e in live:
            points = [coord(p) for p in e]
            if not all(c[axis] == z for c in points):
                continue
            if len({c[other[0]] for c in points}) == 1:
                rows.add(points[0][other[0]])
            elif len({c[other[1]] for c in points}) == 1:
                cols.add(points[0][other[1]])
        r, c = len(rows), len(cols)
        bound = max(3*min(r,c), 2*max(r,c))
        if {r,c} == {3,4}:
            bound = max(bound, 10)
        if not any(coord(p)[axis] == z for p in o):
            bound = max(bound, 16)
        total += bound
    return total+2*sum(len({coord(p)[axis] for p in e}) > 1 for e in live)


@lru_cache(maxsize=4)
def frame(name):
    assert name in FRAMES
    bx, oo, expected_fours = FRAMES[name]
    base, before = frozenset(bx), frozenset(oo)
    assert len(base) == 6 and len(before) == 7 and not base & before
    variables = tuple(sorted(BOARD-base-before))
    assert len(variables) == 112
    parents = tuple(base | {p} for p in variables)
    for x in parents:
        s = status(x, before)
        assert not s["win"] and not s["holes"] and not s["fork"]
    roots = tuple(base | {variables[i], variables[j]}
                  for j in range(1,112) for i in range(j))
    forced = {}
    for index, x in enumerate(roots):
        s = status(x, before)
        assert not s["win"] and len(s["holes"]) <= 1
        if s["holes"]:
            forced[index] = s["holes"][0]
    assert len(roots) == 6216 and len(forced) == expected_fours
    assert forced[2324] == 28 and forced[4185] == 103
    assert sum(status(x,before)["fork"] for x in roots) == 4
    return {"name": name, "base": base, "before": before, "variables": variables,
            "parents": parents, "roots": roots, "forced": forced}



if __name__ == "__main__":
    print(json.dumps({
        name: {"H7_parents": len(frame(name)["parents"]), "H8_states": len(frame(name)["roots"]),
               "ordered_H7_H8_bindings": 112*111, "forced": frame(name)["forced"],
               "complete_source": False}
        for name in FRAMES}, sort_keys=True))


def fork_safe(x,o):
    x,o=frozenset(x),frozenset(o)
    tails=[line-x for line in LINES if not line&o and len(line&x)==3]
    neighborhoods=[a|b for i,a in enumerate(tails)for b in tails[:i]if a!=b and a&b]
    assert neighborhoods
    return frozenset.intersection(*neighborhoods)-x-o


def original(ghost):
    assert type(ghost)is int and ghost in(63,123)
    return frozenset({0,1,4,104,ghost}),frozenset({3,20,33,62,93,186-ghost})

def owned91(ghost):
    base,before=original(ghost)
    x=base|{91,100};o=before|{31}
    children=tuple(sorted(BOARD-x-o))
    assert len(x)==len(o)==7 and not x&o and len(children)==111
    return x,o,children
