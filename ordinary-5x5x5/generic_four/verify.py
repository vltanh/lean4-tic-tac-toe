"""Replay all diagonal certificates and their four-move opening composition."""
from collections import Counter
from itertools import combinations
from pathlib import Path
import sys
import argparse
import subprocess

ROOT = Path(__file__).resolve().parents[2]
sys.path.insert(0, str(ROOT/'ordinary-5x5x5'))
from three_round.verify import BOARD, LINES, won

LS = {frozenset(line) for line in LINES}
X2 = {1,57}
O3 = {33,62,91}
O4 = O3|{4}
B = X2|{120}
D = [{0,31,93,124}, {24,43,81,100}, {20,41,83,104}]

def g(p):
    x,y,z = p//25,p//5%5,p%5
    return 25*x+5*(4-z)+(4-y)

def h(p):
    x,y,z = p//25,p//5%5,p%5
    return 25*(4-z)+5*y+(4-x)

def check():
    for f in (g,h):
        assert {f(p) for p in BOARD} == BOARD
        assert {frozenset(f(p) for p in line) for line in LS} == LS
        assert {f(p) for p in O4} == O4
    assert {g(p) for p in B} == {19,63,120}
    assert {h(p) for p in B} == {57,79,120}
    canonical1 = set()
    for p in (24,43,81,100):
        fixed = {19,63,120,p}
        for a in BOARD-fixed-(O4|{0})-{31,93,124}:
            canonical1.add(frozenset(fixed|{a}))
    assert len(canonical1) == 446
    canonical2 = {frozenset({57,79,120,p,q})
                  for p in (20,41,83,104) for q in (24,43,81,100)}
    assert len(canonical2) == 16
    families = Counter()
    roots = set()
    for t in combinations(sorted(BOARD-B-O4),2):
        x5 = B|set(t)
        assert len(x5)==5 and not x5&O4 and not won(x5)
        assert all(len(x5&line)<=3 for line in LS if not line&O4)
        k = next(i for i,d in enumerate(D) if not x5&d)
        reply = (0,24,104)[k]
        assert reply in BOARD-x5-O4
        oo = O4|{reply}
        if k==0:
            assert len(set(t))==2 and not set(t)&(B|oo|{31,93,124})
        elif k==1:
            assert frozenset(g(p) for p in x5) in canonical1
            assert {g(p) for p in oo} == O4|{0}
        else:
            assert frozenset(h(p) for p in x5) in canonical2
            assert {h(p) for p in oo} == O4|{0}
        families[k] += 1
        roots.add(frozenset(x5))
    assert families == {0:6441,1:446,2:16} and len(roots)==6903
    uses = Counter()
    counts = Counter()
    for t in combinations(sorted(BOARD-X2-O3-{4}),2):
        x4 = X2|set(t)
        assert len(x4)==4 and not x4&O4
        assert not any(x4<=line for line in LS)
        counts['roots'] += 1
        for q in BOARD-x4-O4:
            x5 = x4|{q}
            assert not won(x5)
            counts['histories'] += 1
            if 120 not in x5:
                assert 120 in BOARD-x5-O4 and won(O4|{120})
                counts['o_wins'] += 1
            else:
                key=frozenset(x5)
                assert key in roots
                uses[key] += 1
                counts['continuations'] += 1
    assert counts == {'roots':7021,'histories':821457,
                      'o_wins':800748,'continuations':20709}
    assert set(uses)==roots and set(uses.values())=={3}
    print('ROUTING CHECK ONLY:7,021 post-X4 roots;821,457 X4/X5 histories;'
          '800,748 immediate O wins;20,709 continuations through the6,903 '
          'five-X roots. Diagonal counts:',dict(families),flush=True)

if __name__=='__main__':
    assert __debug__, 'Run with Python assertions enabled'
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--routing-only',action='store_true',
                        help='check only the composition; do not claim a certified strategy')
    args=parser.parse_args()
    if not args.routing_only:
        for name in ('first_diagonal','diagonal_one','diagonal_two'):
            subprocess.run([sys.executable,str(ROOT/'ordinary-5x5x5'/name/'verify.py')],check=True)
    check()
    if not args.routing_only:
        print('VERIFIED ordinary nonlosing strategy from all7,021 positions '
              'X4={1,57,a,b}, O3={33,62,91}, with4 free: '
              'O4=4; permanent defense or O win by round10.',flush=True)
