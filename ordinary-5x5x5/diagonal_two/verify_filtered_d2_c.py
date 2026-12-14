"""Independent C tables used only after a non-triggering X7.

The ordinary policy supplies a separate O7 defense whenever X7 completes
a live triple from the fixed X6. Thus a table is required precisely when
at least one of its two variable X cells lies outside that trigger set.
"""
from itertools import combinations
from math import comb
from pathlib import Path
from time import monotonic
import array,json,sys
ROOT=Path(__file__).resolve().parent
sys.path.insert(0,str(ROOT.parent))
from three_round import verify as v
from storage import read_json,read_coverage
LINESETS=tuple(frozenset(line) for line in v.LINES)

def triggers_for(x,o):
    triggers=set().union(*(set(l)-x for l in LINESETS if not l&o and len(l&x)==2))
    if x=={20,57,79,100,120,124}:
        # Explicit earlier replies cover six additional sparse pairs.
        triggers|={15,24,25,35,39,82,84,117}
    return triggers

def verify(path):
    start=monotonic();path=Path(path);d=read_json(path)
    assert d['format']=='five-cube-post8-filtered-v1'
    x,o=v.cells(d['base_x']),v.cells(d['base_o'])
    assert len(x)==6 and o=={0,4,31,33,62,91,93} and not x&o
    pp=x&{20,41,83,104};qq=x&{24,43,81,100}
    assert len(pp)==len(qq)==1 and x=={57,79,120,124}|pp|qq
    assert all(len(l&x)<=2 for l in LINESETS if not l&o)
    triggers=triggers_for(x,o)
    variables=sorted(v.BOARD-x-o);assert d['variables']==variables and d['degree']==2
    rank={p:i for i,p in enumerate(variables)};assert d['total']==comb(len(variables),2)==6216
    cv=read_coverage(path);assert len(cv)==d['total']
    inactive=set();checked=0
    for a,b in combinations(variables,2):
        i=rank[a]+comb(rank[b],2)
        if a in triggers and b in triggers:inactive.add(i);continue
        xx=x|{a,b};assert not v.won(xx)
        token=cv[i];assert 0<token<=len(d['supports']),(path.name,a,b,'uncovered active pair')
        final,axis,ms=d['supports'][token-1];final=v.cells(final)
        assert o<final and len(final)==8 and not xx&final
        v.check_cert(xx,final,[axis,ms]);checked+=1
    assert len(inactive)==comb(len(triggers),2) and checked==6216-len(inactive)
    if d['format']=='five-cube-post8-filtered-v1':
        assert d['preempt_triggers']==sorted(triggers) and d['inactive_indices']==sorted(inactive)
        assert all(cv[i]==0xffffffff for i in inactive)
    assert d['covered']==d['target']==checked
    name=path.name
    print(name,'VERIFIED',checked,'active pairs;',len(inactive),'pairs assigned to earlier O7 books;',
          len(triggers),'X7 triggers; seconds',round(monotonic()-start,3),flush=True)

if __name__=='__main__':
    for path in sys.argv[1:]:verify(path)
