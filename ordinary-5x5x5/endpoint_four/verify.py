"""Compose the complete endpoint continuations from all119 fourth-move roots."""
from argparse import ArgumentParser
from collections import Counter
from itertools import combinations
from pathlib import Path
import subprocess
import sys

HERE=Path(__file__).resolve().parent
sys.path.insert(0,str(HERE.parent))
from three_round.verify import BOARD,LINES,won

B={1,4,57}
O3={33,62,91}
O4=O3|{0}
O5=O4|{124}
LS=tuple(frozenset(line) for line in LINES)

def check():
    assert len(B)==len(O3)==3 and not B&O3
    assert not any(B<=line for line in LS)
    assert all(line&O5 or len(line&B)<=1 for line in LS)
    early124={frozenset(B|{124,a}) for a in BOARD-B-{124}-O4}
    assert len(early124)==117
    roots={frozenset(B|set(extra))
           for extra in combinations(sorted(BOARD-B-O5),3)}
    assert len(roots)==260130
    inner={x for x in roots if 31 in x}
    assert len(inner)==6670 and len(roots-inner)==253460
    counts=Counter();early_uses=Counter();uses=Counter()
    for a in BOARD-B-O3:
        x4=B|{a}
        assert len(x4)==4 and not won(x4)
        counts['roots']+=1
        if a==0:
            assert x4=={0,1,4,57} and 3 in BOARD-x4-O3
            counts['early0_roots']+=1
            continue
        assert 0 in BOARD-x4-O3
        counts['normal_roots']+=1
        for b in BOARD-x4-O4:
            x5=x4|{b}
            assert not won(x5)
            counts['normal_x4_x5_histories']+=1
            if 124 in x5:
                key=frozenset(x5)
                assert key in early124
                early_uses[key]+=1
                counts['early124_histories']+=1
                continue
            assert 124 in BOARD-x5-O4
            counts['endpoint_x5_histories']+=1
            # The fixed X base has at most one mark on every live line;
            # at most three additional X marks cannot complete a line.
            for c in BOARD-x5-O5:
                x6=frozenset(x5|{c})
                assert x6 in roots
                uses[x6]+=1
                counts['endpoint_x6_histories']+=1
    assert counts=={'roots':119,'early0_roots':1,'normal_roots':118,
                    'normal_x4_x5_histories':13806,'early124_histories':234,
                    'endpoint_x5_histories':13572,'endpoint_x6_histories':1560780}
    assert set(early_uses)==early124 and set(early_uses.values())=={2}
    assert set(uses)==roots and set(uses.values())=={6}
    print('ROUTING CHECK ONLY: all119 endpoint fourth-move roots; '
          'one early0 root,117 early124 roots used twice, and260,130 '
          'six-X roots used six times.',dict(counts),flush=True)

if __name__=='__main__':
    assert __debug__,'Run with assertions enabled'
    parser=ArgumentParser(description=__doc__)
    parser.add_argument('--routing-only',action='store_true',
                        help='check only composition, without claiming a complete strategy')
    args=parser.parse_args()
    if not args.routing_only:
        for name in ('endpoint_zero','endpoint_early124','endpoint_eight','endpoint_inner'):
            subprocess.run([sys.executable,str(HERE.parent/name/'verify.py')],check=True)
    check()
    if not args.routing_only:
        print('VERIFIED ordinary nonlosing strategy from all119 positions '
              'X4={1,4,57,a}, O3={33,62,91}; O win or permanent defense '
              'by round9.',flush=True)
