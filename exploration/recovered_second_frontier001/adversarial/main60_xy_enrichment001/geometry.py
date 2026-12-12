"""Exact XY proposal geometry for the fixed main60 H7 frame.

This module proves no certificate. Every mirrored allocation is still admitted
at its newly selected actual witness by the unchanged public checker.
"""
if not __debug__:
    raise RuntimeError("Assertions required")
from itertools import product
from math import comb

BASE=frozenset((0,1,120))
BEFORE=frozenset((4,31,33,60,62,91))
AXES=(1,0,2)
TOTAL=7160245
EXPECTED_COUNTS=(7154957,11,5223,54)


def xy(p):
    assert type(p) is int and 0<=p<125
    return 25*((p//5)%5)+5*(p//25)+p%5


def transpose(mask):
    assert type(mask) is int and 0<=mask<1<<25
    return sum(((mask>>(5*u+v))&1)<<(5*v+u) for u in range(5) for v in range(5))


def image(row,r):
    row=r.normalize(row)
    o,axis,masks=row
    answer=[sorted(xy(p) for p in o),AXES[axis],
            [transpose(h) for h in masks] if axis==2 else list(masks)]
    return r.normalize(answer)


def mirror_index(index,d):
    return d.index_of(frozenset(xy(p) for p in d.decode(index)))


def independent_lines():
    lines=set()
    for a,b,c in product((-1,0,1),repeat=3):
        step=(a,b,c)
        if not any(step) or next(v for v in step if v)!=1:
            continue
        for x,y,z in product(range(5),repeat=3):
            start=(x,y,z)
            if all(0<=start[k]+4*step[k]<5 for k in range(3)):
                lines.add(frozenset(25*(x+t*a)+5*(y+t*b)+z+t*c for t in range(5)))
    assert len(lines)==109
    return lines


def preflight(d,r):
    assert d.BASE==BASE and d.BEFORE==BEFORE and d.TOTAL==TOTAL
    assert d.DEGREE==4 and len(d.VARIABLES)==116 and comb(116,4)==TOTAL
    assert d.counts()==EXPECTED_COUNTS
    permutation=tuple(xy(p) for p in range(125))
    assert sorted(permutation)==list(range(125))
    assert all(xy(xy(p))==p for p in range(125))
    assert all(xy(p)==p for p in BASE|BEFORE)
    lines=independent_lines()
    assert lines==set(d.LINES)==set(map(frozenset,r.v.LINES))
    assert {frozenset(xy(p) for p in line) for line in lines}==lines
    slots=0
    for axis in range(3):
        for p in range(125):
            slot=r.v.ORIENTED[axis][p]
            plane,bit=slot%5,slot//5
            wanted=5*((5*(bit%5)+bit//5) if axis==2 else bit)+plane
            assert r.v.ORIENTED[AXES[axis]][xy(p)]==wanted
            slots+=1
    fours,forks=d.tactical()
    for i in d.WINS:
        j=mirror_index(i,d)
        assert j in d.WINS and mirror_index(j,d)==i
    for i,hole in fours.items():
        j=mirror_index(i,d)
        assert fours[j]==xy(hole) and mirror_index(j,d)==i
    for i,allowed in forks.items():
        j=mirror_index(i,d)
        assert tuple(sorted(xy(p) for p in allowed))==forks[j]
        assert mirror_index(j,d)==i
    for value in (False,-1,125,1.5):
        try:xy(value)
        except AssertionError:pass
        else:raise AssertionError("Cell type/range mutation accepted")
    for value in (False,-1,1<<25,1.5):
        try:transpose(value)
        except AssertionError:pass
        else:raise AssertionError("Mask type/range mutation accepted")
    for axis in range(3):
        row=[sorted(BEFORE|{100}),axis,[0,1,17,12345,(1<<25)-1]]
        assert image(image(row,r),r)==row
    return {"format":"MAIN60-XY-GEOMETRY-V1","candidate_only":True,
        "complete_source":False,"base_x":sorted(BASE),"before_o6":sorted(BEFORE),
        "raw_positions":TOTAL,"counts_by_flag":list(EXPECTED_COUNTS),
        "motion":list(permutation),"axis_map":list(AXES),
        "lines":109,"planar_slots":slots,"pointwise_fixed_frame":True,
        "tactical_classification_equivariant":True,
        "actual_public_certificate_replay":False}
