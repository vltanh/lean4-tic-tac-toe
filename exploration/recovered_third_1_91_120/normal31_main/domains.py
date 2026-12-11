"""Exact unproved normal-body H7 source for the O3=31 third candidate."""
if not __debug__:
    raise RuntimeError('Assertions required')

from bisect import bisect_right
from itertools import product
from math import comb
from pathlib import Path

HERE = Path(__file__).resolve().parent
ROOT = next(p for p in HERE.parents if (p/'ordinary-5x5x5/FiveCube/Board.lean').is_file())
CASE = ROOT/'ordinary-5x5x5'
BOARD = frozenset(range(125))
BASE = frozenset((1,91,93,120))
BEFORE = frozenset((0,31,33,62,90,124))
VARIABLES = tuple(sorted(BOARD-BASE-BEFORE))
RANK = {p:i for i,p in enumerate(VARIABLES)}
TOTAL = NONWINNING = 246905
EXPECTED = (246849,0,56,0)


def make_lines():
    rows = set()
    for step in product((-1,0,1),repeat=3):
        if next((a for a in step if a),0) != 1:
            continue
        for start in product(range(5),repeat=3):
            if all(0 <= start[i]+4*step[i] < 5 for i in range(3)):
                rows.add(frozenset(sum((start[i]+t*step[i])*(25,5,1)[i]
                                      for i in range(3)) for t in range(5)))
    assert len(rows)==109
    return tuple(sorted(rows,key=lambda x:tuple(sorted(x))))


LINES = make_lines()
LIVE = tuple(line for line in LINES if not line&BEFORE)
CHOOSE = {k:tuple(comb(i,k) for i in range(116)) for k in (2,3)}
assert len(VARIABLES)==115 and not BASE&BEFORE and comb(115,3)==TOTAL


def decode(index):
    assert type(index)is int and 0<=index<TOTAL
    k = bisect_right(CHOOSE[3],index)-1
    rem = index-CHOOSE[3][k]
    j = bisect_right(CHOOSE[2],rem,0,k)-1
    i = rem-CHOOSE[2][j]
    assert 0<=i<j<k<115
    return BASE|{VARIABLES[t] for t in (i,j,k)}


def index_of(raw):
    x=frozenset(raw)
    assert len(x)==7 and BASE<=x and not x&BEFORE
    i,j,k=sorted(RANK[p] for p in x-BASE)
    return i+comb(j,2)+comb(k,3)


def status(raw,o=BEFORE):
    x,o=frozenset(raw),frozenset(o)
    assert not x&o
    holes=set();tails=[]
    for line in LINES:
        if line&o:continue
        n=len(line&x)
        if n==5:return {'kind':'X_win','holes':[]}
        if n==4:holes.add(next(iter(line-x)))
        elif n==3:tails.append(line-x)
    assert len(holes)<=1,'Unanticipated double four'
    kind='four' if holes else ('fork' if any(a!=b and a&b for i,a in enumerate(tails)
                                            for b in tails[:i]) else 'quiet')
    return {'kind':kind,'holes':sorted(holes)}


def frame():
    return {'base_x':sorted(BASE),'before_o6':sorted(BEFORE),'variables':list(VARIABLES),
            'degree':3,'raw_positions':TOTAL,'nonwinning_positions':NONWINNING,
            'quiet_positions':246849,'single_four_positions':56,
            'X_win_positions':0,'quiet_fork_positions':0}


def replies(raw,preferred=(104,24,81,41,83,43,4,32,94,121)):
    x=frozenset(raw);s=status(x)
    assert s['kind']!='X_win'
    if s['holes']:return s['holes']
    rank={q:i for i,q in enumerate(dict.fromkeys(preferred))}
    return sorted(BOARD-x-BEFORE,key=lambda q:
                  (rank.get(q,len(rank)),-sum((len(line&x)+1)**3 for line in LIVE if q in line),q))
