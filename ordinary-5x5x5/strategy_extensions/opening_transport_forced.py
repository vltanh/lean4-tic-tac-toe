"""A logical census of normal fours and a complete 110-root forced block.

The only proof data are sixteen original slice-support rows.  Local games,
crossing matchings, single-deletion domains, and all 110 actual roots are
freshly checked.  No source support book, SAT solver, or saved coverage is
read.  This remains a conditional normal-position result.
"""
from itertools import combinations
from math import comb
from pathlib import Path
import json
import sys

HERE=Path(__file__).resolve().parent
sys.path.insert(0,str(HERE.parent))
from four_round.verify import BOARD, LINES as RAW_LINES, covers_twice
from three_round.verify import check_cert, local_setup
from matching_reduction.alternating import deletion_frontier

LINES=tuple(map(frozenset,RAW_LINES))
B=frozenset({1,93,120})
Q=frozenset({0,4,31,33,62,91,124})


def normal_four_census():
    live=[line for line in LINES if not line&Q]
    stars=[line for line in live if line&B]
    other=[line for line in live if not line&B]
    assert len(live)==64 and len(stars)==10 and len(other)==54
    assert all(len(line&B)<=1 for line in live)
    assert all(not (a&b)-B for a,b in combinations(stars,2))
    assert all(len(a&b)<=1 for a,b in combinations(LINES,2))
    # The counting and uniqueness implications are proved in the companion
    # note.  These are the geometric hypotheses, not a 153-million-root loop.
    variables=BOARD-B-Q
    assert len(variables)==115
    winning=10*111+54
    star_fours=10*4*comb(111,2)
    other_fours=54*5*110
    assert winning==1164
    assert star_fours==244200 and other_fours==29700
    return {'total_normal_roots':comb(115,5),
            'already_x_winning':winning,
            'nonwinning_roots':comb(115,5)-winning,
            'base_star_four_roots':star_fours,
            'other_four_roots':other_fours,
            'unique_four_roots':star_fours+other_fours,
            'maximum_live_x_after_forced_block':3}


def unique_object(pairs):
    obj=dict(pairs)
    assert len(obj)==len(pairs),'Duplicate JSON object key'
    return obj


def forced_five_family():
    path=HERE/'opening_transport_forced5.json'
    data=json.loads(path.read_text(),object_pairs_hook=unique_object)
    assert set(data)=={'format','base_x','base_o','forced_x','reply','supports'}
    assert data['format']=='five-cube-forced-five-v1'
    assert data['base_x']==sorted(B) and data['base_o']==sorted(Q)
    assert data['forced_x']==[6,7,8,9] and type(data['reply']) is int and data['reply']==5
    fixed=B|set(data['forced_x']);o=Q|{5};domain=BOARD-fixed-o
    assert len(fixed)==7 and len(o)==8 and len(domain)==110
    assert not fixed&o and not any(line<=o for line in LINES)
    for a in domain:
        x=fixed|{a}
        assert not any(line<=x for line in LINES)
        holes={next(iter(line-x)) for line in LINES
               if not line&Q and len(line-x)==1}
        assert holes=={5}
        assert max(len(line&x) for line in LINES if not line&o)<=3
    rows=data['supports']
    assert isinstance(rows,list) and len(rows)==16
    assert len({json.dumps(row) for row in rows})==len(rows)
    union=set();fresh_comparisons=0;checked_roots=set()
    for row in rows:
        assert isinstance(row,list) and len(row)==2
        axis,masks=row
        assert type(axis) is int and axis in range(3)
        assert isinstance(masks,list) and len(masks)==5
        assert all(type(m) is int and 0<=m<1<<25 for m in masks)
        local,cross=local_setup(o,axis,tuple(masks))
        assert not local&(fixed|o)
        frontier=deletion_frontier(cross,BOARD-fixed-o-local)
        assert frontier is not None
        safe,matching=frontier
        assert len(matching)==2*len(cross)
        covered=set(domain&safe)
        assert covered
        # Recompute a matching for every deletion, including failures, to
        # check the alternating-path theorem's exact domain independently.
        for a in domain:
            actual=(a not in local and covers_twice(cross,BOARD-fixed-{a}-o-local))
            assert actual==(a in covered)
            fresh_comparisons+=1
            if actual and a not in checked_roots:
                check_cert(fixed|{a},o,row)
                checked_roots.add(a)
        union.update(covered)
    assert union==domain and checked_roots==domain
    # Coordinate exchange gives a second complete family using the same
    # sixteen certificates, with no new proof data.
    mapping=tuple(25*(p//5%5)+5*(p//25)+p%5 for p in range(125))
    assert {frozenset(mapping[p] for p in line) for line in LINES}==set(LINES)
    assert {mapping[p] for p in B}==B and {mapping[p] for p in Q}==Q
    assert {mapping[p] for p in fixed}==B|{26,27,28,29}
    assert mapping[5]==25
    assert len(fixed|{mapping[p] for p in fixed})>8
    return {'base_family_roots':len(domain),'forced_o_reply':5,
            'support_rows':len(rows),'support_bytes':path.stat().st_size,
            'fresh_single_deletion_comparisons':fresh_comparisons,
            'symmetry_image_forced_o_reply':25,
            'disjoint_roots_in_two_families':2*len(domain),
            'complete_permanent_defense_after_o8':True}


def verify():
    result={'normal_four_census':normal_four_census(),
            'completed_forced_five_family':forced_five_family()}
    print(json.dumps(result,indent=2))
    return result


if __name__=='__main__':
    if not __debug__:
        raise SystemExit('Run with Python assertions enabled.')
    verify()
