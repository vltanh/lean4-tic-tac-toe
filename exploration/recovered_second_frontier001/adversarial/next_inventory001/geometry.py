"""Exact next-frontier geometry. No new source or opening theorem is asserted."""
from collections import Counter,defaultdict
from itertools import combinations,permutations,product
from math import comb
from pathlib import Path
import hashlib,json,time
HERE=Path(__file__).resolve().parent
ROOT=next(p for p in HERE.parents if(p/'ordinary-5x5x5/FiveCube/Board.lean').is_file())
BOARD=frozenset(range(125));CENTER=62
KNOWN={0:33,4:93,37:33,57:33,67:93,87:93,120:33,121:31,124:93}
CONDITIONAL={123:31}

def lines():
 out=set()
 for delta in product((-1,0,1),repeat=3):
  if not any(delta):continue
  starts=[range(5)if v==0 else(0,)if v==1 else(4,)for v in delta]
  for start in product(*starts):out.add(frozenset(sum((start[j]+t*delta[j])*(25,5,1)[j]for j in range(3))for t in range(5)))
 assert len(out)==109
 return tuple(sorted(out,key=lambda e:tuple(sorted(e))))
LINES=lines()

def motions():
 out=set()
 for rank in permutations(range(5)):
  if any(rank[4-p]!=4-rank[p]for p in range(5)):continue
  for axes in permutations(range(3)):
   for flips in product((0,1),repeat=3):
    row=[]
    for p in range(125):
     xyz=(p//25,p//5%5,p%5);v=[4-rank[xyz[a]]if b else rank[xyz[a]]for a,b in zip(axes,flips)]
     row.append(25*v[0]+5*v[1]+v[2])
    out.add(tuple(row))
 assert len(out)==192
 for m in out:assert m[62]==62 and {frozenset(m[p]for p in e)for e in LINES}==set(LINES)
 return tuple(sorted(out))
MOTIONS=motions()

def closure(known):
 out={}
 for second,q in sorted(known.items()):
  for mi,m in enumerate(MOTIONS):
   x={m[1],m[second]}
   if 1 not in x:continue
   other,=x-{1};reply=m[q]
   assert reply not in x|{62}
   out.setdefault(other,{'source_second':second,'source_O2':q,'actual_O2':reply,'motion':mi,'historical_X_order_reversed':m[1]!=1})
 return out

def pair_orbits():
 unseen=set(BOARD-{1,62});out=[]
 while unseen:
  s=min(unseen);orbit={next(iter({m[1],m[s]}-{1}))for m in MOTIONS if 1 in(m[1],m[s])}
  assert s in orbit and orbit<=unseen
  out.append(sorted(orbit));unseen-=orbit
 return out

def residual_refinement():
 live=[e for e in LINES if 62 not in e];assert len(live)==96
 adj=[set()for _ in range(125+len(live))]
 for j,e in enumerate(live,125):
  for p in e:adj[p].add(j);adj[j].add(p)
 seconds=sorted(BOARD-{1,62})
 colors=[[2 if p==62 else 1 if p in(1,s)else 0 if p<125 else 3 for p in range(len(adj))]for s in seconds]
 old_count=len(set(v for row in colors for v in row));rounds=0
 while True:
  signatures=[[(row[p],tuple(sorted(row[q]for q in adj[p])))for p in range(len(adj))]for row in colors]
  ranks={s:i for i,s in enumerate(sorted({s for row in signatures for s in row}))}
  colors=[[ranks[s]for s in row]for row in signatures];rounds+=1
  if len(ranks)==old_count:break
  old_count=len(ranks);assert rounds<64
 groups=defaultdict(list)
 for s,row in zip(seconds,colors):groups[tuple(sorted(Counter(row).items()))].append(s)
 classes=sorted(groups.values(),key=lambda x:x[0]);full=pair_orbits()
 assert all(any(set(orbit)<=set(part)for part in classes)for orbit in full)
 return {'live_lines':96,'rounds':rounds,'classes':classes,'class_count':len(classes),'full_line_motion_pair_orbits':full,'full_line_motion_orbit_count':len(full),'same_partition':classes==full,'interpretation':'Different stable color histograms rigorously exclude residual-X-line isomorphism. Equal histograms alone are not an isomorphism proof.'}

def run():
 started=time.monotonic();before=closure(KNOWN);after=closure(KNOWN|CONDITIONAL);ref=residual_refinement()
 report={'format':'NEXT-SECOND-GEOMETRY-V1','conditional_geometry_only':True,'new_opening_claim':False,'full_line_automorphisms':len(MOTIONS),'stabilizer_X1_O1':sum(m[1]==1 for m in MOTIONS),'listed_published_seconds':sorted(KNOWN),'direct_second_closure':before,'conditional_second123_closure':after,'new_seconds_from_exact_board_transport':sorted(set(after)-set(KNOWN)-set(CONDITIONAL)),'residual_graph':ref}
 raw=(json.dumps(report,sort_keys=True,separators=(',',':'))+'\n').encode();(HERE/'geometry.json').write_bytes(raw)
 print(json.dumps({'known_closure':sorted(before),'with123_closure':sorted(after),'residual_class_count':ref['class_count'],'full_pair_orbits':ref['full_line_motion_orbit_count'],'same_partition':ref['same_partition'],'seconds':time.monotonic()-started,'sha256':hashlib.sha256(raw).hexdigest()},sort_keys=True))
if __name__=='__main__':run()
