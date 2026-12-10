"""Exact central-ray geometry and a universal star-chase counterstrategy."""
from collections import Counter
from itertools import combinations
import json
try:
    from .forcing_clean import BOARD,LINES,xyz,point,won,threats
except ImportError:
    from forcing_clean import BOARD,LINES,xyz,point,won,threats


OUTER={p for p in BOARD if set(xyz(p))<={0,2,4}}
INNER={p for p in BOARD if set(xyz(p))<={1,2,3}}
CORE=OUTER|INNER
OUTSIDE=BOARD-CORE
RAYS=[l-{62} for l in LINES if 62 in l]
RAY_ID={p:i for i,r in enumerate(RAYS) for p in r}


def flip(p,a,b):return point(*(b if v==a else a if v==b else v for v in xyz(p)))


def geometry():
    assert len(CORE)==53 and len(OUTSIDE)==72
    assert len(RAYS)==13 and len(RAY_ID)==52 and set(RAY_ID)==CORE-{62}
    cycles={frozenset({p,flip(p,0,4),flip(p,1,3),flip(flip(p,0,4),1,3)})
            for p in OUTSIDE}
    assert len(cycles)==18 and set.union(*map(set,cycles))==OUTSIDE
    outer=[l for l in LINES if 62 not in l and len(l&OUTER)==3]
    inner=[l for l in LINES if 62 not in l and len(l&INNER)==3]
    assert len(outer)==len(inner)==36
    adjacent=0
    for cycle in cycles:
        ol=[l for l in outer if l-OUTER<=cycle]
        il=[l for l in inner if l-INNER<=cycle]
        assert len(ol)==len(il)==2
        core=set.union(*(set(l&OUTER) for l in ol),*(set(l&INNER) for l in il))
        assert len(core)==12
        assert sorted(Counter(RAY_ID[p] for p in core).values())==[2,2,4,4]
        for a in ol:
            for b in il:
                assert len((a-OUTER)&(b-INNER))==1
                marked=(a&OUTER)|(b&INNER)
                assert len(marked)==6
                assert sorted(Counter(RAY_ID[p] for p in marked).values())==[1,1,2,2]
                adjacent+=1
    planes=[]
    for k in range(3):planes.append({p for p in BOARD if xyz(p)[k]==2})
    for i,j in combinations(range(3),2):
        for sign in (-1,1):
            planes.append({p for p in BOARD if xyz(p)[i]-2==sign*(xyz(p)[j]-2)})
    assert len({frozenset(p) for p in planes})==9
    assert all(len(p)==25 and len(p&CORE)==17 and len(p&OUTSIDE)==8 for p in planes)
    assert all(sum(p in plane for plane in planes)==1 for p in OUTSIDE)
    assert all(sum(cycle<=plane for cycle in cycles)==2 for plane in planes)
    return {'central_rays':13,'outside_cycles':18,'adjacent_core_pairs':adjacent,
            'core_ray_multiplicities_per_cycle':[2,2,4,4],
            'central_planes':9,'outside_cells_per_plane':8}


def counterstrategy():
    outside={26,6,51,11,76,16}
    a=frozenset({1,26,51,76,101});b=frozenset({1,6,11,16,21})
    assert a in LINES and b in LINES and a&b=={1}
    assert outside<=OUTSIDE and a|b<=OUTSIDE
    # No mixed line contains two of these six outside marks. Thus any two
    # forced core caps still cannot create an immediate X threat.
    mixed=[l for l in LINES if len(l&CORE)==3]
    assert len(mixed)==72 and all(len(l&outside)<=1 for l in mixed)
    exterior=[l for l in LINES if not l&CORE]
    assert len(exterior)==24
    assert [l for l in exterior if len(l&outside)==3]==[b,a] or \
           [l for l in exterior if len(l&outside)==3]==[a,b]
    assert all(len(l&outside)<=3 for l in exterior)
    checked=0
    for i,r1 in enumerate(RAYS):
        for j,r2 in enumerate(RAYS):
            if i==j:continue
            for c1 in r1:
                for c2 in r2:
                    x8=outside|{c1,c2}
                    o7={62}|(r1-{c1})|(r2-{c2})
                    assert len(x8)==8 and len(o7)==7 and not x8&o7
                    assert not won(x8) and not won(o7) and not threats(x8,o7)
                    free_core=CORE-x8-o7
                    # Universal bound over every possible eighth core reply:
                    # one added core mark cannot raise an O line above3.
                    assert all(len(l&o7)+bool(l&free_core)<=3 for l in LINES if not l&x8)
                    x9=x8|{1}
                    assert len(a&x9)==len(b&x9)==4
                    assert a-x9=={101} and b-x9=={21}
                    assert not (a|b)&CORE
                    checked+=1
    assert checked==13*12*4*4==2496
    return {'first_four_x_moves':[26,6,51,11],
            'x5':'remaining cell of first chased ray',
            'x6_x7':[76,16],
            'x8':'remaining cell of second chased ray',
            'x9':1,'two_winning_holes':[21,101],
            'ordered_ray_and_cap_choices_checked':checked,
            'ordinary_x_win_by_move':10}


if __name__=='__main__':
    assert __debug__
    print(json.dumps({'geometry':geometry(),'central_chase_counterstrategy':counterstrategy()},indent=2))
