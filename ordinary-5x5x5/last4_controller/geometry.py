"""Exact last4 setup and finite guard obligations; no unproved source accepted."""
if not __debug__:raise RuntimeError('Assertions required')
from collections import Counter
from itertools import combinations,product
from pathlib import Path
import hashlib,json
HERE=Path(__file__).resolve().parent
ROOT=next(p for p in HERE.parents if (p/'ordinary-5x5x5/FiveCube/Board.lean').is_file())
BOARD=frozenset(range(125));F=frozenset({0,1,4})
O2=frozenset({33,62});O3=O2|{3};O4=O3|{20};D=O4|{104}
PAIR=frozenset({41,83});SECOND=frozenset({63,123})
BOTH=F|PAIR;EARLY=F|{104};CORNER=EARLY|{93}
def xy(p):return 25*(p//5%5)+5*(p//25)+p%5
def image(s,flip=False):return frozenset(xy(p)if flip else p for p in s)
def lines():
 out=set()
 for a in product(range(5),repeat=3):
  for d in product((-1,0,1),repeat=3):
   if not any(d):continue
   ps=[tuple(a[j]+k*d[j]for j in range(3))for k in range(5)]
   if all(0<=t<5 for p in ps for t in p):out.add(frozenset(25*p[0]+5*p[1]+p[2]for p in ps))
 assert len(out)==109
 return tuple(sorted(out,key=lambda s:tuple(sorted(s))))
LINES=lines();BITS=tuple(sum(1<<p for p in e)for e in LINES)
LIVE={}
def status(x,o):
 xb=sum(1<<p for p in x);ob=sum(1<<p for p in o)
 live=LIVE.setdefault(ob,tuple(e for e in BITS if not e&ob))
 hs=set();tails=[];mx=0
 for e in live:
  n=(e&xb).bit_count();mx=max(mx,n)
  if n==4:hs.add((e&~xb).bit_length()-1)
  elif n==3:tails.append(e&~xb)
 return {'win':mx==5,'holes':sorted(hs),'fork':any(a!=b and a&b for i,a in enumerate(tails)for b in tails[:i]),'max_live':mx}
def census(base,o,size):
 variables=sorted(BOARD-base-o);n=size-len(base);stats=Counter();fours=[]
 for extra in combinations(variables,n):
  x=base|set(extra);s=status(x,o)
  stats['positions']+=1;stats['maximum_'+str(s['max_live'])]+=1
  if s['win']:stats['wins']+=1
  elif s['holes']:
   stats['fours']+=1;stats['multiple_holes']+=len(s['holes'])>1
   fours.append({'x':sorted(x),'holes':s['holes']})
  elif s['fork']:stats['forks']+=1
  else:stats['quiet']+=1
 return {'base_x':sorted(base),'o':sorted(o),'size_x':size,'variables':variables,'counts':dict(sorted(stats.items())),'fours':fours}
def meta(p):
 b=p.read_bytes();return {'bytes':len(b),'sha256':hashlib.sha256(b).hexdigest()}
def run():
 assert {image(e,True)for e in LINES}==set(LINES)
 assert image(F,True)==F and image(O3,True)==O3
 assert frozenset({20,41,62,83,104})in LINES
 assert frozenset({3,33,63,93,123})in LINES
 counts=Counter();canon4=set();canon5=Counter();old=[]
 for p in sorted(BOARD-F-O3):
  x4=F|{p};counts['physical_X4']+=1
  assert not status(x4,O3)['win']
  if p==120:
   counts['completed_endpoint0_fourth']+=1
   assert O3|{91}==frozenset({3,33,62,91})
   old.append({'x4':sorted(x4),'before_o3':sorted(O3),'actual_O4':91,'source':'endpoint0_120.strategy.start','source_reply':3,'source_before_o3':[33,62,91],'post_o4':sorted(O3|{91})})
   counts['completed_endpoint0_X5_histories']+=117
   continue
  flip=p in (20,104);q=xy(20) if flip else 20
  assert q in BOARD-x4-O3
  cx,co=image(x4,flip),image(O3|{q},flip)
  assert co==O4 and F<=cx and not cx&{20,104,120}
  canon4.add(cx);counts['reflected_X4']+=flip
  for t in sorted(BOARD-x4-(O3|{q})):
   xx=x4|{t};cxx=image(xx,flip);assert not status(xx,O3|{q})['win']
   assert status(cxx,O4)['max_live']<=3 and not status(cxx,O4)['holes'] and not status(cxx,O4)['fork']
   canon5[cxx]+=1;counts['physical_normal_X4_X5']+=1
   if 104 in cxx:counts['physical_early104_X5']+=1
   elif PAIR<=cxx:counts['physical_both_primary_X5']+=1
   elif cxx&PAIR:counts['physical_one_primary_X5']+=1
   else:counts['physical_dual_X5']+=1
 assert counts['physical_X4']==119 and counts['physical_normal_X4_X5']+counts['completed_endpoint0_X5_histories']==13923
 assert len(canon4)==116 and len(canon5)==6902
 normal={x for x in canon5 if 104 not in x};early={x for x in canon5 if 104 in x}
 assert len(normal)==6786 and len(early)==116
 categories=Counter('both'if PAIR<=x else'one'if x&PAIR else'dual'for x in normal)
 assert categories=={'dual':6555,'one':230,'both':1}
 assert all(status(x,D)['max_live']<=3 and not status(x,D)['holes']for x in normal)
 # Every one-owned endpoint interception is exactly the same after-X6
 # board as the fixed both-owned fifth followed by its remaining variable.
 both_arrivals=Counter()
 for x5 in normal:
  if len(x5&PAIR)!=1:continue
  g,=x5&PAIR;mate,=PAIR-{g}
  x6=x5|{mate};assert BOTH<=x6 and len(x6)==6
  both_arrivals[x6]+=1
 assert len(both_arrivals)==115 and set(both_arrivals.values())=={2}
 both_x6=census(BOTH,D,6)
 assert both_x6['counts']['positions']==115 and both_x6['counts']['quiet']==115
 frames={}
 # New companion H7 reply sources. Each H6 root is base5+one variable.
 for g in sorted(SECOND):
  mate,=SECOND-{g}
  base=EARLY|{g};o=O4|{93,mate}
  frames['early104_'+str(g)]=census(base,o,7)
  s=frames['early104_'+str(g)]['counts'];assert s['positions']==6441 and not s.get('wins')and not s.get('forks')and not s.get('multiple_holes')
  h6=census(base,o,6);assert h6['counts']['positions']==114 and not any(h6['counts'].get(k,0)for k in('wins','fours','forks'))
  frames['early104_'+str(g)]['H6']=h6['counts']
 # Small equal-turn H7 source fibers for the both-primary fifth.
 for g in sorted(SECOND):
  mate,=SECOND-{g};base=BOTH|{g};o=D|{93,mate}
  frames['both_primary_'+str(g)]=census(base,o,7)
  s=frames['both_primary_'+str(g)]['counts'];assert s['positions']==112 and not any(s.get(k,0)for k in('wins','fours','forks'))
 # Exact fifth104/93 interception: O5=24, normally O6=100.
 corner_o5=O4|{24};corner_o6=corner_o5|{100}
 assert status(CORNER,O4)['max_live']<=2
 for g in(43,81):
  mate=81 if g==43 else 43;base=CORNER|{g};o=corner_o6|{mate}
  frames['early93_'+str(g)]=census(base,o,7)
  s=frames['early93_'+str(g)]['counts'];assert s['positions']==112 and not any(s.get(k,0)for k in('wins','fours','forks'))
 literals=[
  {'name':'both_primary_early93','x':sorted(BOTH|{93}),'before_o':sorted(D),'O_move_number':6,'reply':'unassigned','next_X_children':113},
  {'name':'both_primary_both_secondary','x':sorted(BOTH|SECOND),'before_o':sorted(D|{93}),'O_move_number':7,'reply':'unassigned','next_X_children':111},
  {'name':'early104_both_secondary','x':sorted(EARLY|SECOND),'before_o':sorted(O4|{93}),'O_move_number':6,'reply':'unassigned','next_X_children':113},
  {'name':'early93_early100','x':sorted(CORNER|{100}),'before_o':sorted(corner_o5),'O_move_number':6,'reply':112,'reply_is_hypothesis':True,'next_X_children':113},
  {'name':'early93_both_secondary','x':sorted(CORNER|{43,81}),'before_o':sorted(corner_o6),'O_move_number':7,'reply':'unassigned','next_X_children':111},
 ]
 for row in literals:
  row['geometry']=status(frozenset(row['x']),frozenset(row['before_o']))
  assert not row['geometry']['win'] and not row['geometry']['holes'] and not row['geometry']['fork']
  if type(row['reply'])is int:assert row['reply']in BOARD-set(row['x'])-set(row['before_o'])
 return {'format':'LAST4-COMPONENTS-CONTROLLER-GEOMETRY-V1','complete':False,'source_certificates_proved':False,'lines':109,'root_x3':sorted(F),'root_o2':sorted(O2),'actual_O3':3,'normalization':'At X4=20 or104 use XY; at120 adopt completed endpoint0 with actualO4=91; otherwise identity andO4=20.','counts':dict(sorted(counts.items())),'canonical_fourths':len(canon4),'canonical_fifths':len(canon5),'canonical_normal_fifths':len(normal),'canonical_early104_fifths':len(early),'normal_fifth_partition':dict(categories),'both_primary_X6_domain':both_x6,'one_owned_to_both_owned_histories':sum(both_arrivals.values()),'completed_earlier_reuse':old,'new_source_obligations':frames,'literal_obligations':literals,'scope':'Geometry and source-contract reduction only. Main sources, new small/companion sources, literals and complete actual controller gate remain necessary.','proof_inputs':{str(Path(__file__).relative_to(ROOT)):meta(Path(__file__))}}
if __name__=='__main__':
 r=run();p=HERE/'geometry.json';p.write_text(json.dumps(r,sort_keys=True,indent=2)+'\n')
 print(json.dumps({'counts':r['counts'],'normal':r['normal_fifth_partition'],'frames':{k:v['counts']for k,v in r['new_source_obligations'].items()},'literals':r['literal_obligations'],'report_sha256':meta(p)['sha256']},sort_keys=True))
