"""Exact geometry of the ordinary endpoint-zero counter controllers."""
from itertools import combinations
from pathlib import Path
import sys

HERE = Path(__file__).resolve().parent
PUBLIC = next(p for p in (HERE.parent, HERE.parent/'ordinary-5x5x5',
                         HERE.parents[1]/'ordinary-5x5x5')
              if (p/'three_round/verify.py').is_file())
sys.path.insert(0, str(PUBLIC))
from three_round.verify import BOARD, LINES, won

B = frozenset({0,1,4,57})
O3 = frozenset({33,62,91})
O4 = O3 | {3}
MAIN_O6 = O4 | {24,100}
ALT_B = B | {24}
ALT_O6 = O4 | {104,20}
FRAMES = {
    'main81': (B | {81}, O4 | {24,100,43}),
    'main43': (B | {43}, O4 | {24,100,81}),
    'innercollision': (B | {43,81}, O4 | {24,100,120}),
    'innercollision120': (B | {43,81,120}, O4 | {24,100,124}),
    'early100': (B | {100}, O4 | {24,120}),
    'alt24_force83': (ALT_B | {83}, O4 | {104,20,41}),
    'alt24_force41': (ALT_B | {41}, O4 | {104,20,83}),
    'alt24_innercollision': (ALT_B | {41,83}, O4 | {104,20,120}),
}
BOOK_ROOTS = {
    'alt24_outer20': (B | {24,20}, O4 | {104}),
    'collision100120': (B | {100,120}, O4 | {24}),
}


def finishers(x,o):
    return set().union(*(set(line)-x for line in LINES
                         if not set(line)&o and len(set(line)&x)==4))


def early_fours(base,o,inner):
    """Enumerate every four before O7, and check its repair incidence bound."""
    degree = 7-len(base)
    assert len(o)==6 and not base&o and not won(base) and not won(o)
    live = [set(line) for line in LINES if not set(line)&o]
    assert all(len(line&base)+degree<=4 for line in live)
    result={}
    for line in live:
        needed=4-len(line&base)
        if needed>degree:
            continue
        assert needed==degree
        for points in combinations(sorted(line-base),needed):
            x=set(base)|set(points)
            assert len(x)==7 and not won(x)
            threats=finishers(x,o)
            assert len(threats)==1
            q=next(iter(threats))
            assert q in BOARD-x-o and not set(points)&set(inner) and q not in inner
            assert all(set(line)&(o|{q}) or len(set(line)&x)<=2 for line in LINES)
            assert points not in result or result[points]==q
            result[points]=q
    # An inner preemption cannot coincide with a four.
    for p in inner:
        assert all(len(line&(set(base)|{p}))+degree-1<=3 for line in live)
    return result


def verify():
    assert len(B)==4 and len(O3)==3 and 3 in BOARD-B-O3
    assert all(set(line)&O4 or len(set(line)&B)<=1 for line in LINES)
    assert {24,43,62,81,100} in [set(line) for line in LINES]
    assert {20,41,62,83,104} in [set(line) for line in LINES]
    main=early_fours(B,MAIN_O6,{43,81})
    alt=early_fours(ALT_B,ALT_O6,{41,83})
    assert len(main)==44 and len(alt)==6
    return main,alt


if __name__=='__main__':
    main,alt=verify()
    print('Verified O4=3 blocks the endpoint triple;44 main and6 alternate early fours,')
    print('all with one forced block and at most2 X marks on each remaining live line.')
