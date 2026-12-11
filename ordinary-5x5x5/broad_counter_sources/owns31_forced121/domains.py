"""Degree-two actual O8 source after the broad owns31 forced O7 block."""
if not __debug__:raise RuntimeError('Assertions required')
from pathlib import Path
from collections import Counter
import json,sys
HERE=Path(__file__).resolve().parent;ROOT=HERE.parents[2];CASE=ROOT/'ordinary-5x5x5'
sys.path[:0]=[str(CASE),str(CASE/'strategy_extensions')]
from early81_guard import proof
BLOCK=int(HERE.name.removeprefix('owns31_forced'));assert BLOCK in (61,121)
OTHER=61 if BLOCK==121 else 121
BASE=frozenset({0,1,31,91,104,OTHER});BEFORE=frozenset({4,20,33,43,62,78,BLOCK})
BOARD=frozenset(range(125));VARIABLES=tuple(sorted(BOARD-BASE-BEFORE))
PAIRS=tuple((VARIABLES[i],VARIABLES[j]) for j in range(1,112) for i in range(j))
LINES=proof.lines();TOTAL=6216
assert len(VARIABLES)==112 and len(PAIRS)==TOTAL
def decode(i):
    assert type(i)is int and 0<=i<TOTAL
    return BASE|set(PAIRS[i])
def index_of(x):
    x=frozenset(x);assert len(x)==8 and BASE<=x and not x&BEFORE
    i,j=sorted(VARIABLES.index(p) for p in x-BASE)
    return i+j*(j-1)//2
def holes(x,o=BEFORE):return proof.holes(x,o,LINES)
def won(x):return proof.v.won(x)
EXCLUDED=frozenset();REQUIRED=frozenset(range(TOTAL))
def census():
    counts=Counter()
    assert all(len(line&BASE)<=1 for line in LINES if not line&BEFORE)
    for i in REQUIRED:
        x=decode(i);assert index_of(x)==i
        assert not won(x) and not holes(x) and not proof.fork(x,BEFORE,LINES)
        counts['quiet']+=1
    assert counts=={'quiet':6216}
    return {'format':'BROAD-OWNS31-FORCED-SOURCE-GEOMETRY-V1','base_x':sorted(BASE),
        'before_o':sorted(BEFORE),'block':BLOCK,'counts':dict(counts),'source_complete':False}
if __name__=='__main__':
    report=census();(HERE/'geometry.json').write_text(json.dumps(report,sort_keys=True,indent=2)+'\n')
    print(json.dumps(report,sort_keys=True))
