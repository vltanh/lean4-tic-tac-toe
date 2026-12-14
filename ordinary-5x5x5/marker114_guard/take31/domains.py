"""Exact marker114 take31 source domain; no completeness assumption."""
if not __debug__: raise RuntimeError('Assertions required')
from pathlib import Path
from itertools import combinations
import json,sys
HERE=Path(__file__).resolve().parent
ROOT=HERE.parents[2]
CASE=ROOT/'ordinary-5x5x5'
sys.path[:0]=[str(CASE),str(CASE/'strategy_extensions')]
from early81_guard import proof
BASE=frozenset({0,1,91,104,114})
BEFORE=frozenset({4,20,31,33,43,62})
BOARD=frozenset(range(125))
VARIABLES=tuple(sorted(BOARD-BASE-BEFORE))
PAIRS=tuple((VARIABLES[i],VARIABLES[j]) for j in range(1,114) for i in range(j))
LINES=proof.lines()
assert len(VARIABLES)==114 and len(PAIRS)==6441

def decode(index):
 assert type(index)is int and index in range(6441)
 return BASE|set(PAIRS[index])

def index_of(x):
 x=frozenset(x);assert len(x)==7 and BASE<=x and not x&BEFORE
 ranks=sorted(VARIABLES.index(p) for p in x-BASE);assert len(ranks)==2
 i,j=ranks;return i+j*(j-1)//2

def holes(x,o=BEFORE):return proof.holes(set(x),set(o),LINES)
def won(x):return proof.v.won(set(x))

def regenerate():
 from collections import Counter
 counts=Counter();forced=[]
 for i in range(6441):
  x=decode(i);assert index_of(x)==i and not x&BEFORE
  if won(x):counts['win']+=1
  hs=holes(x)
  if hs:counts['four']+=1;forced.append({'index':i,'x7':sorted(x),'holes':sorted(hs)})
  else:counts['quiet']+=1
  if len(hs)>1:counts['double']+=1
  if proof.fork(x,BEFORE,LINES):counts['fork']+=1
 assert counts=={'quiet':6435,'four':6}
 return {'format':'RECOVERED-FIBER114-TAKE31-GEOMETRY-V1','base_x':sorted(BASE),
         'before_o':sorted(BEFORE),'degree':2,'variables':list(VARIABLES),'total':6441,
         'counts':dict(counts),'forced':forced,'source_complete':False}

if __name__=='__main__':
 r=regenerate();p=HERE/'geometry.json';raw=json.dumps(r,sort_keys=True,indent=2)+'\n'
 if p.exists():assert p.read_text()==raw
 else:p.write_text(raw)
 print(json.dumps({k:v for k,v in r.items() if k!='variables'},sort_keys=True))
