"""Independent finite domain and exact source-to-actual line automorphism."""
if not __debug__:
    raise RuntimeError('Assertions required.')
from functools import lru_cache
from itertools import combinations, product
from math import comb
from pathlib import Path
import hashlib
import json

HERE = Path(__file__).resolve().parent
ROOT = next(p for p in HERE.parents if (p/'ordinary-5x5x5/FiveCube/Board.lean').is_file())
CASE = ROOT/'ordinary-5x5x5'
BOARD = frozenset(range(125))
BASE = frozenset((1,91,123,124))
BEFORE = frozenset((0,4,31,62,93,120))
OLD_BEFORE = frozenset((0,4,33,62,91,124))
OLD_INNER = frozenset((1,31,120))
OLD_BOTH = OLD_INNER | {93}
RANK = (4,1,2,3,0)
MOTION = tuple(25*(4-RANK[p//25])+5*(4-RANK[p//5 % 5])+RANK[p % 5]
               for p in range(125))
VARIABLES = tuple(sorted(BOARD-BASE-BEFORE))
TOTAL = comb(len(VARIABLES),3)


def encoded(value):
    return (json.dumps(value,sort_keys=True,separators=(',',':'),allow_nan=False)+'\n').encode()


def meta(path):
    path=Path(path); h=hashlib.sha256()
    with path.open('rb') as stream:
        for block in iter(lambda:stream.read(1<<20),b''): h.update(block)
    return {'bytes':path.stat().st_size,'sha256':h.hexdigest()}


def image(points):
    return frozenset(MOTION[p] for p in points)


def cells(raw,size=None):
    assert isinstance(raw,(list,tuple,set,frozenset))
    assert all(type(p) is int and p in BOARD for p in raw)
    value=frozenset(raw)
    assert len(value)==len(raw) and (size is None or len(value)==size)
    return value


def build_lines():
    lines=set()
    for direction in product((-1,0,1),repeat=3):
        if next((q for q in direction if q),0)!=1: continue
        for start in product(range(5),repeat=3):
            if all(0<=p+4*q<5 for p,q in zip(start,direction)):
                lines.add(frozenset(sum((start[j]+t*direction[j])*(25,5,1)[j]
                                       for j in range(3)) for t in range(5)))
    assert len(lines)==109 and all(len(e)==5 for e in lines)
    assert all(len(e&f)<=1 for e,f in combinations(lines,2))
    return tuple(sorted(lines,key=lambda e:tuple(sorted(e))))


LINES=build_lines()


def won(x): return any(e<=x for e in LINES)


def holes(x,o):
    return {next(iter(e-x)) for e in LINES if not e&o and len(e&x)==4}


def position(raw):
    x=cells(raw,7)
    assert BASE<=x and not x&BEFORE and not won(x)
    return x


@lru_cache(maxsize=1)
def forced_roots():
    result={}
    for e in LINES:
        if e&BEFORE or len(e&BASE)!=1: continue
        for h in sorted(e-BASE):
            x=BASE|(e-{h})
            assert len(x)==7 and holes(x,BEFORE)=={h} and not won(x)
            assert 33 not in x and h!=33
            key=tuple(sorted(x)); assert key not in result
            result[key]=h
    assert len(result)==48
    return result


def geometry():
    assert len(VARIABLES)==115 and TOTAL==246905
    assert len(set(MOTION))==125 and all(MOTION[MOTION[p]]==p for p in BOARD)
    assert {image(e) for e in LINES}==set(LINES)
    assert image(OLD_BEFORE)==BEFORE and image(OLD_INNER)=={1,91,124}
    assert MOTION[93]==33 and MOTION[123]==123
    assert all(e&BEFORE or len(e&BASE)<=1 for e in LINES)
    # At most one fixed X lies on each live line. Three extra X marks cannot
    # win or make two fours. Two triples meeting at a future fork need at
    # least four extra X marks, so no quiet member has a one-move fork.
    forced=forced_roots(); counts={'inner_seventh':0,'both_inner':0}
    digest=hashlib.sha256()
    for extra in combinations(VARIABLES,3):
        x=BASE|frozenset(extra); old=image(x)
        assert len(old)==7 and OLD_INNER<=old and not old&OLD_BEFORE
        branch='both_inner' if 33 in x else 'inner_seventh'
        if branch=='both_inner': assert OLD_BOTH<=old
        else: assert 93 not in old
        counts[branch]+=1
        digest.update(encoded([sorted(x),branch,sorted(old)]))
    assert counts=={'inner_seventh':240464,'both_inner':6441}
    assert counts['inner_seventh']==comb(114,3) and counts['both_inner']==comb(114,2)
    ordinary=collision=0
    for points,h in forced.items():
        x=frozenset(points); actual_o=BEFORE|{h}
        assert not holes(x,actual_o)
        for p in BOARD-x-actual_o:
            xx=x|{p}; assert not won(xx)
            if p==33: collision+=1
            else:
                assert holes(xx,BEFORE|{33})=={h}
                assert actual_o|{33}==BEFORE|{33,h}
                ordinary+=1
    assert (ordinary,collision)==(5280,48)
    return {'raw':TOTAL,'nonwinning':TOTAL,'quiet':TOTAL-48,'single_fours':48,
            'wins':0,'double_fours':0,'quiet_forks':0,'source_domains':counts,
            'source_domain_bindings':sum(counts.values()),
            'forced_source_reply_bindings':48,'forced_child_bindings':5328,
            'forced_ordinary_retimings':ordinary,'forced_collision_bindings':collision,
            'target33_owned_fours':0,'maximum_fixed_X_on_live_line':1,
            'motion_preserves_109_lines':True,'motion_is_involution':True,
            'binding_sha256':digest.hexdigest()}
