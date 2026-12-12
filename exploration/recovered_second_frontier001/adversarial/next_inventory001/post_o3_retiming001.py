"""Exact occupied-board O2/O3 retiming census; no new completed adapter claim."""
from collections import defaultdict, Counter
from itertools import combinations
from pathlib import Path
import hashlib,importlib.util,json
import geometry as g
HERE=g.HERE;ROOT=g.ROOT;PUBLIC=ROOT.parent/'lean4-publication';CASE=PUBLIC/'ordinary-5x5x5'
BOARD=g.BOARD;M=g.MOTIONS;O2=frozenset((33,62))
INPUTS=[]
def read(p):
 INPUTS.append(p);return json.loads(p.read_text())
def load_domain():
 path=CASE/'owned124_openings/domains.py';INPUTS.append(path)
 spec=importlib.util.spec_from_file_location('retiming_owned_domains',path);mod=importlib.util.module_from_spec(spec);spec.loader.exec_module(mod);return mod
def image(x,m):return frozenset(m[p]for p in x)
def roots(xs):return [sorted(x)for x in sorted(xs,key=lambda x:tuple(sorted(x)))]
def digest(xs):return hashlib.sha256('\n'.join(','.join(map(str,sorted(x)))for x in sorted(xs,key=lambda x:tuple(sorted(x)))).encode()).hexdigest()
def catalog():
 rows=[]
 def add(label,x,o,q,conditional=False,premise='completed named source'):
  x,o=frozenset(x),frozenset(o);assert len(x)==3 and len(o)==2 and not x&o and q in BOARD-x-o
  rows.append({'label':label,'x':sorted(x),'before':sorted(o),'reply':q,'conditional':conditional,'premise':premise})
 ext=CASE/'strategy_extensions';d=load_domain()
 baseline=read(ext/'endpoint0_120_reuse.json');front=read(ext/'opening_frontier_union.json')
 regular0={frozenset(x)for x in front['third_roots']}
 initial={frozenset(x)for x in baseline['third_roots']};assert len(initial)==284
 for x in initial:add('endpoint0_120_reuse',x,O2,91 if x in regular0 or x=={0,1,120} else 0 if x=={1,4,120} else 4)
 for label,q in [('normal_fiber_openings',91),('normal_pair24_openings',91),('early81_openings',4),('general43_openings',4)]:
  report=read(ext/(label+'_replay.json'))
  for x in report['inventory']['new_third_roots']:add(label,x,O2,q)
 marker=read(CASE/'marker114_guard/openings_verified.json')
 for x in marker['inventory']['new_third_roots']:add('marker114',x,O2,4)
 broad=read(CASE/'broad_counter_openings/verified.json')
 for x in broad['target_thirds']:add('broad120',x,O2,4)
 last4=read(CASE/'last4_controller/verified.json');assert last4['complete_third'] is True
 add('last4', (0,1,4),O2,3)
 lift=read(CASE/'owned124_openings/verified.json');assert lift['complete'] is True
 for x in lift['new_third_roots']:add('owned124_openings',x,O2,91)
 # Also retain the completed fourth-union closure as an explicit adapter premise,
 # rather than discarding a valid alternate O3=91 at a priority-selected root.
 old4,old3=d.old_inventory();new4,_,_,_=d.census();regular=d.third_closure(old4|new4.keys());assert len(regular)==425
 for x in regular:add('regular_fourth_union',x,O2,91,premise='all119 exact fourth entries in completed old/owned union; thin adapter not implemented here')
 third=read(CASE/'recovered_third_1_91_120/opening_lifts/verified.json');assert third['complete_third'] is True
 add('third31',(1,91,120),O2,31)
 # These are whole completed second contracts; include their original O3 policy,
 # even when a historical fixed-O2 inventory chose a different source.
 for p in BOARD-{1,121,31,62}:add('second121',(1,121,p),(31,62),{0:4,124:120,120:124}.get(p,0))
 INPUTS.extend([CASE/'two_round_121/domains.py',CASE/'two_round_121/strategy.py'])
 for p in BOARD-{1,57,33,62}:add('second57',(1,57,p),O2,4 if p==91 else 91)
 INPUTS.append(CASE/'strategy_extensions/early_third_bypass.cjs')
 for p in BOARD-{1,123,31,62}:add('second123',(1,123,p),(31,62),{0:93,120:124,124:93}.get(p,0),True)
 INPUTS.extend([ROOT/'exploration/recovered_second_frontier001/root_opening123/domains.py',ROOT/'exploration/recovered_second_frontier001/root_opening123/strategy.py',ROOT/'exploration/recovered_second_frontier001/root_opening123/prior_three.py'])
 return rows

def routes(rows,conditional=False,retime=False):
 out=defaultdict(dict)
 for i,row in enumerate(rows):
  if row['conditional']and not conditional:continue
  x,o=frozenset(row['x']),frozenset(row['before']);after=o|{row['reply']}
  for mi,m in enumerate(M):
   xx,oo=image(x,m),image(after,m)
   if 1 not in xx:continue
   assert 62 in oo and not xx&oo
   qs=sorted(oo-{62})if retime else [next(iter(image(o,m)-{62}))]
   for q2 in qs:
    q3,=oo-{62,q2}
    assert q2 not in xx and q3 not in xx|{q2,62}
    out[q2].setdefault(xx,{'catalog_row':i,'motion':mi,'actual_O3':q3,'retimed':image(o,m)!={62,q2}})
 return out

def seconds(table):
 full={};mins={}
 for b in sorted(BOARD-{1,62}):
  candidates=[]
  for q,known in table.items():
   if q in(1,b,62):continue
   needed={frozenset((1,b,p))for p in BOARD-{1,b,q,62}}
   missing=needed-known.keys();assert len(needed)==121
   candidates.append((len(missing),q,missing))
   if not missing:full.setdefault(b,[]).append(q)
  n,q,missing=min(candidates,key=lambda a:a[:2]);mins[b]={'O2':q,'missing':n,'thirds':roots(missing)}
 return {str(k):sorted(v)for k,v in full.items()},mins

def run():
 rows=catalog();results={};tables={}
 for cond in(False,True):
  for retime in(False,True):
   key=('conditional123_'if cond else'published_')+('retimed'if retime else'ordered')
   t=routes(rows,cond,retime);tables[key]=t;full,mins=seconds(t)
   results[key]={'complete_second_candidates':full,'O2_choices':sorted(t),'third_entries':sum(map(len,t.values())),'b30':mins[30],'b34':mins[34],'no_new_completed_contract_claim':True}
 exact=[]
 for b in(30,34):
  for a in(0,120,124):
   x=frozenset((1,b,a));matches={}
   for key,t in tables.items():
    row=t.get(31,{}).get(x)
    if row:matches[key]={**row,'source':rows[row['catalog_row']]}
   exact.append({'x3':sorted(x),'before_O2':[31,62],'witnesses':matches})
 for key in('published_retimed','conditional123_retimed'):
  base=key.replace('retimed','ordered');t=tables[key];old=tables[base]
  results[key]['new_retimed_thirds_at_O2_31']=roots(set(t.get(31,{}))-set(old.get(31,{})))
 pins={}
 for p in set(INPUTS+[Path(__file__),HERE/'geometry.py']):
  raw=p.read_bytes();prefix='public/'if p.is_relative_to(PUBLIC)else'research/'
  pins[prefix+str(p.relative_to(PUBLIC if p.is_relative_to(PUBLIC)else ROOT))]={'bytes':len(raw),'sha256':hashlib.sha256(raw).hexdigest()}
 out={'format':'POST-O3-RETIMING-ASSESSMENT-V1','geometry_only':True,'new_completed_adapter_claim':False,'source_catalog':rows,'source_catalog_count':len(rows),'motions':192,'occupied_board_retiming_rule':'After a completed source O3, either noncenter O mark may be the actual previous O2 if X3 and the final O3 set match exactly; retain the source post-O3 state unchanged and return the other actual O reply.','conditional_second123_not_assumed_complete':True,'results':results,'six_exact_prior_queries':exact,'input_pins':dict(sorted(pins.items()))}
 raw=(json.dumps(out,sort_keys=True,separators=(',',':'))+'\n').encode();path=HERE/'post_o3_retiming001.json';path.write_bytes(raw)
 print(json.dumps({'path':str(path.relative_to(ROOT)),'sha256':hashlib.sha256(raw).hexdigest(),'seconds':{k:v['complete_second_candidates']for k,v in results.items()},'six_queries':exact,'b30_31retiming_additions':len(results['conditional123_retimed']['new_retimed_thirds_at_O2_31'])},sort_keys=True))
if __name__=='__main__':run()
