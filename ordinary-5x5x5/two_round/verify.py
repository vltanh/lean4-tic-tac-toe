"""Compose an ordinary defense from X2={1,57}, O2={33,62}."""
from argparse import ArgumentParser
from collections import Counter
from pathlib import Path
import subprocess
import sys

HERE=Path(__file__).resolve().parent
sys.path.insert(0,str(HERE.parent))
from three_round.verify import BOARD,LINES,won

X2={1,57}
O2={33,62}

def check():
    assert len(X2)==len(O2)==2 and not X2&O2
    assert not any(X2<=set(line) for line in LINES)
    counts=Counter();main_roots=Counter();early_roots=Counter()
    for a in BOARD-X2-O2:
        x3=X2|{a}
        q3=4 if a==91 else 91
        assert q3 in BOARD-x3-O2
        o3=O2|{q3}
        counts['x3_choices']+=1
        for b in BOARD-x3-o3:
            x4=x3|{b}
            assert len(x4)==4 and not x4&o3 and not won(x4)
            counts['x3_x4_histories']+=1
            if a==91:
                assert o3=={4,33,62}
                early_roots[frozenset(x4)]+=1
                if b==31:
                    assert x4=={1,31,57,91}
                    assert 83 in BOARD-x4-o3
                    counts['early91_exception']+=1
                else:
                    assert {1,57,91}<=x4 and 31 in BOARD-x4-o3
                    counts['early91']+=1
            else:
                assert o3=={33,62,91}
                main_roots[frozenset(x4)]+=1
                if 4 in x4:
                    assert {1,4,57}<=x4
                    counts['endpoint_four']+=1
                else:
                    assert 4 in BOARD-x4-o3
                    counts['generic_four']+=1
    assert counts=={'x3_choices':121,'x3_x4_histories':14399,
                    'generic_four':14042,'endpoint_four':238,
                    'early91':118,'early91_exception':1}
    assert len(main_roots)==7140 and set(main_roots.values())=={2}
    assert len(early_roots)==119 and set(early_roots.values())=={1}
    print('ROUTING CHECK ONLY: all 121 third X moves and 14,399 third/fourth '
          'move histories reach exactly the stated constituent roots.',
          dict(counts),flush=True)

if __name__=='__main__':
    assert __debug__,'Run with assertions enabled'
    parser=ArgumentParser(description=__doc__)
    parser.add_argument('--routing-only',action='store_true',
                        help='check only composition, without claiming a complete strategy')
    args=parser.parse_args()
    if not args.routing_only:
        for name in ('generic_four','endpoint_four','early91','early91_exception'):
            subprocess.run([sys.executable,str(HERE.parent/name/'verify.py')],check=True)
    check()
    if not args.routing_only:
        print('VERIFIED ordinary nonlosing strategy from '
              'X2={1,57}, O2={33,62}.',flush=True)
