"""Independent owned32 geometry, with no candidate or coverage imports."""
if not __debug__:
    raise RuntimeError('Assertions required')
from itertools import product
from functools import lru_cache
from pathlib import Path

HERE = Path(__file__).resolve().parent
ROOT = next(p for p in HERE.parents if (p/'ordinary-5x5x5/FiveCube/Board.lean').is_file())
CASE = ROOT/'ordinary-5x5x5'
BOARD = frozenset(range(125))
X5 = frozenset((1,32,91,120,124))
O4 = frozenset((0,31,33,62))
D = O4|{24}
R = frozenset((43,81,100))
COUNTER_LINE = frozenset((24,43,62,81,100))


def geometry():
    result = set()
    for start in product(range(5),repeat=3):
        for delta in product((-1,0,1),repeat=3):
            if delta == (0,0,0):
                continue
            points = [tuple(start[k]+t*delta[k] for k in range(3)) for t in range(5)]
            if all(all(0 <= c < 5 for c in point) for point in points):
                result.add(frozenset(25*a+5*b+c for a,b,c in points))
    assert len(result) == 109 and COUNTER_LINE in result
    return tuple(sorted(result,key=lambda line:tuple(sorted(line))))


LINES = geometry()


def cells(raw):
    value = tuple(raw)
    assert all(type(p) is int and p in BOARD for p in value)
    assert len(value) == len(set(value))
    return frozenset(value)


def won(raw):
    x = cells(raw)
    return any(line <= x for line in LINES)


def holes(x,o):
    x,o = cells(x),cells(o);assert not x&o
    return {next(iter(line-x)) for line in LINES if not line&o and len(line&x) == 4}


def quiet(x,o):
    x,o = cells(x),cells(o);assert not x&o
    live = [line for line in LINES if not line&o]
    assert not any(line <= x for line in live)
    if any(len(line&x) == 4 for line in live):
        return False
    tails = [line-x for line in live if len(line&x) == 3]
    return not any(a != b and a&b for i,a in enumerate(tails) for b in tails[:i])


@lru_cache(maxsize=3)
def frame(marker):
    assert type(marker) is int and marker in R
    base = X5|{marker}
    before = D|{81} if marker == 100 else D|(R-{marker})
    variables = tuple(sorted(BOARD-base-before))
    assert len(base) == 6 and len(variables) == (113 if marker == 100 else 112)
    assert all(quiet(base|{p},before) for p in variables)
    return base,before,variables


def literal():
    return X5|{43,81},D|{100},67


def setup_census():
    assert len(X5) == 5 and len(O4) == 4 and not X5&O4 and 24 in BOARD-X5-O4
    assert quiet(X5,O4) and not won(D)
    sixths = BOARD-X5-D;assert len(sixths) == 115
    counts = {'sixths':115,'normal_sixths':0,'intercepted_sixths':0,
              'seventh_bindings':0,'counter_endpoint_bindings':0,'counter_other_bindings':0,
              'single_virtual_bindings':0,'early100_bindings':0,'literal_bindings':0}
    for xp in sorted(sixths):
        x6 = X5|{xp}
        if xp not in R:
            q6 = 100;counts['normal_sixths'] += 1
        else:
            q6 = max(R-{xp});counts['intercepted_sixths'] += 1
        o6 = D|{q6}
        assert q6 in BOARD-x6-D and not won(x6) and not won(o6)
        free = BOARD-x6-o6;assert len(free) == 113
        for p in sorted(free):
            x7 = x6|{p};assert not won(x7);counts['seventh_bindings'] += 1
            if xp not in R:
                if p in (43,81):
                    marker=p;base,o7,variables=frame(marker)
                    assert x7 == base|{xp} and o6|({43,81}-{p}) == o7
                    counts['counter_endpoint_bindings'] += 1
                else:
                    counts['counter_other_bindings'] += 1
            elif xp == 100:
                base,before,variables=frame(100)
                assert x6 == base and o6 == before and p in variables
                counts['early100_bindings'] += 1
            else:
                last=next(iter(R-{xp,q6}))
                if p == last:
                    xx,oo,q=literal();assert x7 == xx and o6 == oo
                    assert q in BOARD-x7-o6;counts['literal_bindings'] += 1
                else:
                    base,oo,variables=frame(xp)
                    assert x7 == base|{p} and p in variables and o6|{last} == oo
                    counts['single_virtual_bindings'] += 1
    assert counts == {'sixths':115,'normal_sixths':112,'intercepted_sixths':3,
                     'seventh_bindings':12995,'counter_endpoint_bindings':224,'counter_other_bindings':12432,
                     'single_virtual_bindings':224,'early100_bindings':113,'literal_bindings':2}
    return counts
