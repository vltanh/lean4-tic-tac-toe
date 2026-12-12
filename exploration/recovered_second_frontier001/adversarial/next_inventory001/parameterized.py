"""Finite geometric assessment of a second-mark parameter; no new source claim."""
from collections import defaultdict
from itertools import combinations
from math import comb
from pathlib import Path
import hashlib,json,sys
import geometry as g
sys.path.insert(0,str(g.ROOT))
from exploration.recovered_second_frontier001.root_early124.controller_proof import domains as e
BOARD,LINES,M=g.BOARD,g.LINES,g.MOTIONS
P4=frozenset((0,31,62,124));P5=P4|{33};P6=P5|{91}
RANK=(4,1,2,3,0);RHO=tuple(25*RANK[p//25]+5*RANK[p//5%5]+RANK[p%5]for p in BOARD)

def image(x,m):return frozenset(m[p]for p in x)
def holes(x,o):return frozenset(next(iter(line-x))for line in LINES if not line&o and len(line&x)==4)
def won(x):return any(line<=x for line in LINES)
def fours(base,o,n):
 out=set()
 for line in LINES:
  if line&o:continue
  for h in line-base:
   x=base|(line-{h})
   if len(x)==n and not x&o and not won(x):out.add(x)
 return out

def specs(b):
 out={('early124/'+name):((base-{123})|{b},before)for name,(base,before)in e.SPECS.items()if name!='first_h3_collision'}
 A=frozenset((1,33,93,b));C=frozenset((1,91,93,b))
 out.update({'early33/main':(A,P4|{4,63}),'early33/midpoint':(A|{63},P4|{3,24}),
             'early33/endpoint':(A|{4,120},P4|{63,24}),'early33/intercepted4':(A|{4},P4|{63,120}),
             'normal/double':(frozenset((1,4,93,120,b)),P6),
             'early91/main24':(C,P5|{24}),'early91/corner':(C|{24,104},P5|{20})})
 for h in(90,92,94):out['early91/force'+str(h)]=(C|({90,92,94}-{h}),P5|{24,h})
 return {name:(frozenset(base),frozenset(o))for name,(base,o)in out.items()}

def catalog():
 out=[]
 for b in(121,123):
  for name,(base,o)in specs(b).items():
   if name=='early124/early91_main'and b==123:continue
   if name=='early33/intercepted4'and b==121:continue
   out.append({'name':str(b)+'/'+name,'base':base,'before':o,'ordinary':False})
 # This is a domain inclusion into the two named completed public theorems.
 # Their general union adapter still needs its own runtime/composition gate.
 out.append({'name':'published_inner_seventh_plus_both_inner_union','base':frozenset((1,91,124)),
             'before':frozenset((0,4,31,62,93,120)),'ordinary':True})
 return out

def companion_doubles():
 base=frozenset((3,93,120));o=frozenset((0,4,31,33,62,91,124));live=[x for x in LINES if not x&o];out=set()
 for a,b in combinations(live,2):
  if len(a&base)!=1 or len(b&base)!=1:continue
  for ha in a-base:
   for hb in b-base:
    x=base|(a-{ha})|(b-{hb})
    if len(x)==8 and not won(x)and len(holes(x,o))>=2:out.add(x)
 assert len(out)==18
 return out

def run():
 lookup=defaultdict(list)
 for source in catalog():
  for mi,m in enumerate(M):
   lookup[image(source['before'],m)].append((image(source['base'],m),source['name'],mi,source['ordinary']))
 double=companion_doubles();orbits=g.pair_orbits();orbit_of={p:i for i,orbit in enumerate(orbits)for p in orbit}
 rows=[]
 forbidden={0,1,31,33,62,91,93,120,124}
 for b in sorted(BOARD-forbidden):
  normal_base=frozenset((1,93,b));early_base=frozenset((1,124,b))
  normal_bad=[]
  for x in fours(normal_base,P4,5):
   if 33 not in x and holes(x,P4)!={33}:normal_bad.append({'x':sorted(x),'holes':sorted(holes(x,P4))})
  early_bad=[]
  for x in fours(early_base,e.O4,5):
   q=4 if 4 not in x else 64 if 64 not in x else 34
   if holes(x,e.O4)!={q}:early_bad.append({'x':sorted(x),'reply':q,'holes':sorted(holes(x,e.O4))})
  frames=[];uncovered_raw=0;reused_raw=0;pending_obstructions=[]
  for name,(base,o)in specs(b).items():
   if base&o:continue
   nx=len(o)+1;degree=nx-len(base)
   if degree<0:continue
   raw=comb(125-len(base)-len(o),degree)
   matches=[{'source':s,'motion':mi,'ordinary':ordinary}for bb,s,mi,ordinary in lookup[o]if bb<=base]
   if matches:reused_raw+=raw
   else:uncovered_raw+=raw
   extra=nx-1-len(base)
   live_bad=[sorted(line)for line in LINES if not line&o and extra>=0 and len(line&base)+min(extra,len(line-base))>=4]
   if live_bad:pending_obstructions.append({'frame':name,'live_lines':live_bad})
   frames.append({'frame':name,'base':sorted(base),'before':sorted(o),'raw':raw,'source_inclusions':matches[:2]})
  normal_matches=[];bad_doubles=[]
  target_o=P6|{120};target_base=frozenset((1,4,93,b))
  for label,bb in [('universal',frozenset((1,93,120))),('companion',frozenset((3,93,120)))]:
   for mi,m in enumerate(M):
    if image(frozenset((0,4,31,33,62,91,124)),m)!=target_o or not image(bb,m)<=target_base:continue
    excluded=[sorted(image(x,m))for x in double if target_base<=image(x,m)] if label=='companion' else []
    normal_matches.append({'source':label,'motion':mi,'excluded_double_fours':len(excluded)})
    if not bad_doubles:bad_doubles=sorted(excluded)
  rows.append({'b':b,'known':b in g.KNOWN or b==123,'pair_orbit':orbits[orbit_of[b]],'normal_fifth_outside_forced':sorted(normal_bad,key=lambda r:r['x']),
               'early124_fifth_outside_forced':sorted(early_bad,key=lambda r:r['x']),'pending_frame_four_obstructions':pending_obstructions,
               'normal_endpoint4_source_matches':normal_matches,'companion_virtual_double_four_occurrences':bad_doubles,'nominal_reused_raw':reused_raw,'nominal_new_raw':uncovered_raw,'frames':frames})
 rows.sort(key=lambda r:(not bool(r['normal_endpoint4_source_matches']),bool(r['normal_fifth_outside_forced']or r['early124_fifth_outside_forced']),r['nominal_new_raw']/len(r['pair_orbit']),r['b']))
 report={'format':'PARAMETERIZED-SECOND-FRAME-ASSESSMENT-V1','geometry_only':True,'new_source_or_controller_claim':False,
         'scope_notes':['The second b parameter replaces123 in fixed source marks only. These are candidate source-domain inclusions, not a completed generalized router.','Raw frame costs overcount overlaps and include tactical exclusions. Source matching does not establish forced-reply retiming or reachability.','Every explicit fifth outside-four is a genuine counterexample to copying the unchanged prescribed O5 move for that b.','Pending-frame obstructions identify full-frame safety obligations; their reachability must be separately checked.'],
         'rows':rows}
 raw=(json.dumps(report,sort_keys=True,separators=(',',':'))+'\n').encode();(g.HERE/'parameterized.json').write_bytes(raw)
 print(json.dumps({'sha256':hashlib.sha256(raw).hexdigest(),'candidates':[{'b':r['b'],'orbit':r['pair_orbit'],'new_raw':r['nominal_new_raw'],'reused_raw':r['nominal_reused_raw'],'normal_fifth_obstructions':len(r['normal_fifth_outside_forced']),'early_fifth_obstructions':len(r['early124_fifth_outside_forced']),'normal_endpoint4_sources':r['normal_endpoint4_source_matches'],'pending_obstructed_frames':len(r['pending_frame_four_obstructions']),'companion_exceptions':len(r['companion_virtual_double_four_occurrences'])}for r in rows if not r['known']][:20]},sort_keys=True))
if __name__=='__main__':run()
