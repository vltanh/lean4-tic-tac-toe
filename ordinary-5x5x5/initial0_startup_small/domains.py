"""Exact ordinary root and independently regenerated startup geometry."""
if not __debug__:
    raise RuntimeError('Assertions are required.')
from pathlib import Path
import sys

CASE=Path(__file__).resolve().parents[1]
sys.path.insert(0,str(CASE))
from three_round import verify as v

BOARD=frozenset(v.BOARD)
LINES=tuple(frozenset(line) for line in v.LINES)
BASE=frozenset({0,1,24,104,120})
K=frozenset({4,33,62,91})
O5=K|{124}
BEFORE=O5|{100}
VARIABLES=tuple(sorted(BOARD-BASE-BEFORE))
RANK={p:i for i,p in enumerate(VARIABLES)}
PAIRS=tuple((VARIABLES[i],VARIABLES[j])
            for j in range(1,len(VARIABLES)) for i in range(j))
XY=tuple(25*(p//5%5)+5*(p//25)+p%5 for p in range(125))


def image(marks,flipped):
    return frozenset(XY[p] if flipped else p for p in marks)


def point(p,flipped):
    return XY[p] if flipped else p


def won(marks):
    return any(line<=marks for line in LINES)


def holes(x,o):
    return {next(iter(line-x)) for line in LINES if not line&o and len(line&x)==4}


def pair_index(x):
    x=frozenset(x)
    assert len(x)==7 and BASE<=x and x<=BOARD-BEFORE
    i,j=sorted(RANK[p] for p in x-BASE)
    index=j*(j-1)//2+i
    assert BASE|set(PAIRS[index])==x
    return index


def geometry():
    assert len(LINES)==109 and len(set(LINES))==109
    assert set(XY)==BOARD and all(XY[XY[p]]==p for p in BOARD)
    assert {frozenset(XY[p] for p in line) for line in LINES}==set(LINES)
    assert image(BASE,True)==BASE and image(O5,True)==O5
    assert XY[100]==20 and XY[20]==100
    assert max(len(line&BASE) for line in LINES if not line&O5)==2
    assert not won(BASE) and not won(K) and not won(O5) and not won(BEFORE)
    assert len(VARIABLES)==114 and len(PAIRS)==6441
    fours=0
    for pair in PAIRS:
        x=BASE|set(pair)
        assert not won(x)
        current=holes(x,BEFORE)
        assert len(current)<=1
        fours+=bool(current)
    assert fours==18
    histories=collisions=0
    for xp in BOARD-BASE-O5:
        x6=BASE|{xp}
        assert not won(x6) and not holes(x6,O5)
        flipped=xp==100
        reply=20 if flipped else 100
        assert reply in BOARD-x6-O5
        o6=O5|{reply}
        assert image(o6,flipped)==BEFORE
        for yp in BOARD-x6-o6:
            x7=x6|{yp}
            assert not won(x7)
            pair_index(image(x7,flipped))
            histories+=1;collisions+=flipped
    assert histories==12995 and collisions==113
    return {'source_parents':6441,'source_current_fours':18,'source_x_wins':0,
            'physical_x6_choices':115,'physical_x6_x7_histories':histories,
            'transported_collision_histories':collisions}
