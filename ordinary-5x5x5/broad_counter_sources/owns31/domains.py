"""Broad owns31 source obligations; one already-won root is unreachable."""
if not __debug__:raise RuntimeError('Assertions required')
from pathlib import Path
from collections import Counter
import json,sys
HERE=Path(__file__).resolve().parent;ROOT=HERE.parents[2];CASE=ROOT/'ordinary-5x5x5'
sys.path[:0]=[str(CASE),str(CASE/'strategy_extensions')]
from early81_guard import proof
BASE=frozenset({0,1,31,91,104});BEFORE=frozenset({4,20,33,43,62,78})
BOARD=frozenset(range(125));VARIABLES=tuple(sorted(BOARD-BASE-BEFORE))
PAIRS=tuple((VARIABLES[i],VARIABLES[j]) for j in range(1,114) for i in range(j))
LINES=proof.lines();TOTAL=6441
assert len(VARIABLES)==114 and len(PAIRS)==TOTAL
def decode(i):
    assert type(i)is int and 0<=i<TOTAL
    return BASE|set(PAIRS[i])
def index_of(x):
    x=frozenset(x);assert len(x)==7 and BASE<=x and not x&BEFORE
    i,j=sorted(VARIABLES.index(p) for p in x-BASE)
    return i+j*(j-1)//2
def holes(x,o=BEFORE):return proof.holes(x,o,LINES)
def won(x):return proof.v.won(x)
EXCLUDED=frozenset({index_of(BASE|{61,121})})
REQUIRED=frozenset(range(TOTAL))-EXCLUDED
assert len(REQUIRED)==6440
def census():
    counts=Counter();forced=[]
    for i in range(TOTAL):
        x=decode(i);assert index_of(x)==i
        hs=holes(x);w=won(x)
        assert w==(i in EXCLUDED)
        assert len(hs)<=1 and not proof.fork(x,BEFORE,LINES)
        counts['X_win' if w else 'current_four' if hs else 'quiet']+=1
        if hs:forced.append({'index':i,'x7':sorted(x),'hole':next(iter(hs))})
    assert counts=={'quiet':6216,'current_four':224,'X_win':1}
    return {'format':'BROAD-OWNS31-GEOMETRY-V1','base_x':sorted(BASE),'before_o':sorted(BEFORE),'counts':dict(counts),'excluded':sorted(EXCLUDED),'forced':forced,'source_complete':False}
if __name__=='__main__':
    report=census();(HERE/'geometry.json').write_text(json.dumps(report,sort_keys=True,indent=2)+'\n')
    print(json.dumps({k:v for k,v in report.items() if k!='forced'},sort_keys=True))
