"""Finite guard domains, regenerated without discovery inputs."""
if not __debug__:
    raise RuntimeError('Assertions required')
from functools import lru_cache
from itertools import combinations, product
from pathlib import Path
import hashlib
import json

HERE = Path(__file__).resolve().parent
ROOT = next(p for p in HERE.parents if (p/'ordinary-5x5x5/FiveCube/Board.lean').is_file())
CASE = ROOT/'ordinary-5x5x5'
BOARD = frozenset(range(125))
R = frozenset((43,81,100))
PAIRS = ((43,81),(43,100))
BRANCHES = ('owned124','early0')
COUNTER_LINE = frozenset((24,43,62,81,100))


def cells(raw):
    assert isinstance(raw,(list,tuple,set,frozenset))
    assert all(type(p) is int and p in BOARD for p in raw)
    assert len(raw) == len(set(raw))
    return frozenset(raw)


def lines():
    found = set()
    for direction in product((-1,0,1),repeat=3):
        if next((v for v in direction if v),0) != 1:
            continue
        for origin in product(range(5),repeat=3):
            if all(0 <= origin[j]+4*direction[j] < 5 for j in range(3)):
                found.add(frozenset(sum((origin[j]+t*direction[j])*(25,5,1)[j]
                                       for j in range(3)) for t in range(5)))
    assert len(found) == 109
    return tuple(sorted(found,key=lambda line:tuple(sorted(line))))


LINES = lines()


def won(x):
    return any(line <= x for line in LINES)


def holes(x,o):
    return {next(iter(line-x)) for line in LINES if not line&o and len(line&x) == 4}


def quiet(x,o):
    live = [line for line in LINES if not line&o]
    if any(len(line&x) >= 4 for line in live):
        return False
    tails = [line-x for line in live if len(line&x) == 3]
    return not any(a != b and a&b for a,b in combinations(tails,2))


def prefix(branch):
    assert branch in BRANCHES
    if branch == 'owned124':
        return frozenset((1,91,120,124)),frozenset((0,24,31,33,62))
    return frozenset((0,1,91,120)),frozenset((24,31,33,62,124))


def virtual_markers(branch):
    assert branch in BRANCHES
    return (43,81,100) if branch == 'owned124' else (43,81)


def literal_pairs(branch):
    assert branch in BRANCHES
    return PAIRS if branch == 'owned124' else ((43,81),)


@lru_cache(maxsize=2)
def roots(branch):
    base,before = prefix(branch)
    found = {}
    for pair in combinations(sorted(BOARD-base-before),2):
        x = base|set(pair)
        assert not won(x)
        forced = holes(x,before)
        if forced:
            assert len(forced) == 1
            h = next(iter(forced))
            assert h not in R and h in BOARD-x-before
            key = branch+'_'+str(h)
            assert key not in found
            found[key] = (frozenset(x),before,h)
    expected = (121,122,123) if branch == 'owned124' else (2,3,4,30,60,90)
    assert set(found) == {branch+'_'+str(h) for h in expected}
    return dict(sorted(found.items()))


def frame(branch,name,marker):
    assert type(marker) is int and marker in virtual_markers(branch)
    x,before,h = roots(branch)[name]
    base = x|{marker};o = before|{h}|(R-{marker})
    variables = tuple(sorted(BOARD-base-o))
    assert len(base) == 7 and len(o) == 8 and not base&o and len(variables) == 110
    return base,o,variables


def actual100_frame(branch,name):
    assert branch == 'early0'
    x,before,h = roots(branch)[name]
    base,o = x|{100},before|{h,81}
    variables = tuple(sorted(BOARD-base-o))
    assert len(base) == len(o) == 7 and len(variables) == 111 and not base&o
    return base,o,variables


def literal(branch,name,pair):
    pair = tuple(pair);assert pair in literal_pairs(branch)
    x,before,h = roots(branch)[name]
    x = x|set(pair);o = before|{h}|(R-set(pair))
    assert len(x) == 8 and len(o) == 7 and not x&o and not won(x)
    return frozenset(x),frozenset(o)


def pair_key(pair):
    pair = tuple(sorted(pair));assert pair in PAIRS
    return ','.join(map(str,pair))


def encoded(value):
    return (json.dumps(value,sort_keys=True,separators=(',',':'),allow_nan=False)+'\n').encode()


def census(branch):
    rows = roots(branch);digest = hashlib.sha256();normal,intercept,literal_calls = 0,0,0
    x7calls = x8calls = 0
    for name,(x6,before,h) in rows.items():
        o6 = before|{h}
        assert not won(o6) and COUNTER_LINE in LINES and COUNTER_LINE <= o6|R
        for marker in virtual_markers(branch):
            base,o8,variables = frame(branch,name,marker)
            assert all(quiet(base|{p},o8) for p in variables)
        for p in sorted(BOARD-x6-o6):
            x7 = x6|{p};assert quiet(x7,o6)
            q7 = max(R-{p}) if p in R else 100
            o7 = o6|{q7};assert q7 in BOARD-x7-o6 and not won(o7)
            x7calls += 1
            if p in R:intercept += 1
            else:normal += 1
            for xp in sorted(BOARD-x7-o7):
                x8 = x7|{xp};assert not won(x8) and len(holes(x8,o7)) <= 1
                if branch == 'early0' and p == 100:
                    base,oo,variables = actual100_frame(branch,name)
                    assert x7 == base and o7 == oo and xp in variables
                    route = 'actual100'
                elif p in R:
                    mate = next(iter(R-{p,q7}))
                    if xp == mate:
                        pair = tuple(sorted((p,xp)));assert pair in literal_pairs(branch)
                        assert literal(branch,name,pair) == (x8,o7)
                        route = 'literal';literal_calls += 1
                    else:
                        base,oo,variables = frame(branch,name,p)
                        assert xp in variables and x8 == base|{xp} and oo == o7|{mate}
                        route = 'single_virtual'
                else:
                    route = 'dual_endpoint' if xp in (43,81) else 'dual_preview'
                    for marker in (43,81):
                        base,oo,variables = frame(branch,name,marker)
                        assert p in variables and base|{p} == x7|{marker}
                        assert oo == o7|({43,81}-{marker})
                digest.update(encoded([name,p,q7,xp,route]));x8calls += 1
    n = len(rows)
    assert (normal,intercept,x7calls,x8calls,literal_calls) == (110*n,3*n,113*n,12543*n,(3 if branch == 'owned124' else 2)*n)
    return {'branch':branch,'forced_H6_roots':n,'virtual_frames':len(virtual_markers(branch))*n,
            'virtual_H8_positions':110*len(virtual_markers(branch))*n,
            'actual100_H8_positions':0 if branch == 'owned124' else 111*n,
            'distinct_literal_H8_positions':len(literal_pairs(branch))*n,
            'ordered_double_interceptions':literal_calls,'actual_X7_bindings':x7calls,
            'actual_X8_bindings':x8calls,'normal_X7':normal,'endpoint_X7':intercept,
            'all_virtual_positions_quiet':True,'excluded_virtual_positions':[],
            'binding_sha256':digest.hexdigest()}
