"""Independent complete actual bindings, using independently completed sources."""
if not __debug__:raise RuntimeError('Assertions required')
from collections import Counter
from itertools import product
from math import comb
from pathlib import Path
import argparse,hashlib,json,random,resource,sys,time
if __package__:from . import source as s
else:import source as s
d=s.d
EXPECTED='c715e28429e15fd00cfff3a876f0e26a2650778870ca1496e066c8cf6d096527'
def lines():
 out=set()
 for a,b,c in product(range(5),repeat=3):
  for u,v,w in product((-1,0,1),repeat=3):
   if next((z for z in(u,v,w)if z),0)!=1:continue
   if all(0<=z<5 for z in(a+4*u,b+4*v,c+4*w)):
    out.add(frozenset(25*(a+t*u)+5*(b+t*v)+c+t*w for t in range(5)))
 assert len(out)==109 and out==set(d.LINES);return out
def prefixes():
 base=frozenset((1,33,93,123));o4=frozenset((0,31,62,124));assert(base,o4)==(d.BASE,d.BEFORE)
 for a in sorted(d.BOARD-base-o4):
  x5=base|{a};q5=3 if a==63 else 63;o5=o4|{q5}
  for p in sorted(d.BOARD-x5-o5):
   x6=x5|{p}
   if a==63:q,label,k=(104,'midpoint',1)if p==24 else(24,'midpoint',0)
   elif a!=4 and p!=4:q,label,k=4,'main',0
   elif a!=120 and p!=120:q,label,k=120,'intercepted4',0
   else:q,label,k=24,'endpoint',0
   yield a,p,x5,o5,x6,o5|{q},q5,q,label,k
def specs():
 out={}
 for name,(base,before,total)in d.FRAMES.items():
  variables=sorted(d.BOARD-base-before);degree=7-len(base)
  assert comb(len(variables),degree)==total
  out[name]=(base,before,{p:i for i,p in enumerate(variables)},degree,total)
 return out
def index_of(x,spec):
 base,before,rank,degree,total=spec
 assert len(x)==7 and base<=x and not x&before
 extra=sorted(rank[p]for p in x-base);assert len(extra)==degree
 index=sum(comb(i,j+1)for j,i in enumerate(extra));assert 0<=index<total;return index
def geometry():
 ll=lines();frames=specs();counts=Counter();roots=set();h=hashlib.sha256()
 seen={name:bytearray(spec[-1])for name,spec in frames.items()}
 assert {frozenset(d.XY[p]for p in e)for e in ll}==ll
 for a,p,x5,o5,x6,o6,q5,q,label,k in prefixes():
  m=d.XY if k else d.IDENTITY;roots.add(a)
  assert d.initial(x5)==q5 and d.select(x5,p)==(q,label,m)
  assert not any(e<=x5 or e<=x6 for e in ll)
  assert not any(not e&o5 and len(e&x6)>=4 for e in ll)
  assert d.image(o6,m)==frames[label][1]
  counts[label+'_X6']+=1
  for xp in sorted(d.BOARD-x6-o6):
   x=d.image(x6|{xp},m);idx=index_of(x,frames[label]);seen[label][idx]=1
   h.update(bytes((a,p,xp,q5,q,tuple(d.FRAMES).index(label),k)));counts[label+'_X7']+=1
 assert len(roots)==117 and all(all(v)for v in seen.values())
 assert {n:counts[n+'_X6']for n in frames}=={'endpoint':2,'midpoint':115,'intercepted4':228,'main':13110}
 assert {n:counts[n+'_X7']for n in frames}=={'endpoint':226,'midpoint':12995,'intercepted4':25764,'main':1481430}
 assert h.hexdigest()==EXPECTED
 return{'fifth_roots':117,'sixth_histories':13455,'seventh_bindings':1520415,
        'routes':dict(counts),'source_domains':{n:len(v)for n,v in seen.items()},
        'all_source_roots_reached':True,'binding_sha256':h.hexdigest(),'independent_109_lines':True}
def run():
 started=time.monotonic();geo=geometry();family=s._SourceBoundFamily();pins=family.proof_inputs()
 old=s.runtime.state();frames=specs();ll=lines();counts=Counter();digest=hashlib.sha256()
 cache={n:[None]*spec[-1]for n,spec in frames.items()};starts={};fixtures={};book_fixtures={}
 for a in sorted(d.BOARD-d.BASE-d.BEFORE):
  x=d.BASE|{a};q,state=family.start(x)
  assert q==d.initial(x)and state['kind']=='await_sixth'
  assert state['x']==sorted(x)and state['o']==sorted(d.BEFORE|{q})
  starts[a]=state;counts['fifth_roots']+=1
 try:
  with s.runtime.bounded_runtime():
   for a,p,x5,o5,x6,o6,q5,q6,label,k in prefixes():
    q,state=family.step(starts[a],p);assert q==q6 and state['kind']=='await_seventh'
    assert state['x']==sorted(x6)and state['o']==sorted(o6)
    assert(state['frame'],state['motion'])==(label,k)and state['remaining']<starts[a]['remaining']
    fixtures.setdefault((label,k),state);counts['sixth_histories']+=1;m=d.XY if k else d.IDENTITY
    for xp in sorted(d.BOARD-x6-o6):
     xx=x6|{xp};canonical=d.image(xx,m);idx=index_of(canonical,frames[label]);item=cache[label][idx]
     if item is None:
      actual,child=family.step(state,xp);cq=m[actual]
      assert actual in d.BOARD-xx-o6 and child['reply']==actual
      assert child['x']==sorted(xx)and child['o']==sorted(o6|{actual})
      assert not any(e<=canonical for e in ll)
      hs={next(iter(e-canonical))for e in ll if not e&frames[label][1]and len(e&canonical)==4}
      assert len(hs)<=1 and(not hs or hs=={cq})
      expected,policy=family.families[label].reply(canonical)
      assert expected==cq and policy['x']==sorted(canonical)and policy['o']==sorted(frames[label][1]|{cq})
      if child['kind']=='source':
       assert child['policy']==policy and child['remaining']==policy['remaining']<state['remaining']
       assert(child['frame'],child['motion'])==(label,k)
       if policy['mode']=='book':book_fixtures.setdefault(label,child)
      else:assert child==s.terminal('OWIN',actual,xx,o6|{actual})
      item=(cq,policy['mode'],policy['remaining']);cache[label][idx]=item
      counts['unique_actual_source_callbacks']+=1;counts['source_'+policy['mode']]+=1
     cq,mode,remaining=item;actual=m[cq]
     assert actual in d.BOARD-xx-o6 and remaining<state['remaining']
     assert d.image(o6|{actual},m)==frames[label][1]|{cq}
     digest.update(bytes((a,p,xp,actual,tuple(d.FRAMES).index(label),k,remaining)))
     counts['seventh_bindings']+=1
    if counts['sixth_histories']%256==0:
     print(json.dumps({'phase':'actual_bindings',**counts,**s.runtime.collect_and_check()},sort_keys=True),flush=True)
   assert all(all(v is not None for v in data)for data in cache.values())
   assert counts['unique_actual_source_callbacks']==259900
   for state in book_fixtures.values():
    x,o=d.cells(state['x']),d.cells(state['o'])
    for xp in sorted(d.BOARD-x-o):
     q,child=family.step(state,xp)
     assert q in d.BOARD-x-o-{xp}and child['x']==sorted(x|{xp})and child['o']==sorted(o|{q})
     assert child['remaining']<state['remaining'];counts['finite_actual_continuations']+=1
   assert len(fixtures)==5
   for initial in fixtures.values():
    for last in(False,True):
     state=initial;calls=0
     while state['kind']not in('OWIN','DRAW'):
      x,o=d.cells(state['x']),d.cells(state['o']);free=sorted(d.BOARD-x-o);hs=sorted(d.holes(o,x))
      xp=hs[0]if len(hs)==1 else free[-1 if last else 0]
      q,child=family.step(state,xp);assert child['x']==sorted(x|{xp})
      if q is None:assert child==s.terminal('DRAW',None,x|{xp},o)
      else:
       assert q in d.BOARD-x-o-{xp}and child['o']==sorted(o|{q})
       if child['kind']=='source'and child['policy']['mode']=='pure':
        pp=child['policy'];s.v.check_cert(set(pp['x']),set(pp['o']),pp['certificate'])
        counts['continued_pure_certificates']+=1
      state=child;calls+=1;assert calls<=57
     counts['full_ordinary_fixtures']+=1;counts['terminal_'+state['kind']]+=1
   # A separate actual full-board boundary fixture, not an opening reachability
   # assertion. All109 lines contain both colors; the zero-support certificate
   # is freshly checked before the last X insertion.
   rng=random.Random(12333);available=sorted(d.BOARD-s.main.BASE-s.main.BEFORE)
   for _ in range(100000):
    full=s.main.BASE|set(rng.sample(available,63-len(s.main.BASE)));oo=d.BOARD-full
    if not d.won(full)and not d.won(oo):break
   else:raise AssertionError('No deterministic draw boundary fixture found')
   xp=min(full-s.main.BASE);xx=full-{xp};cert=[0,[0,0,0,0,0]]
   s.v.check_cert(set(xx),set(oo),cert)
   policy=s.main.pure_policy(xx,oo,cert);state=family.adopt('main',d.IDENTITY,policy,min(oo),xx,oo)
   q,child=family.step(state,xp);assert q is None and child==s.terminal('DRAW',None,full,oo)
   counts['exact_actual_full_board_DRAW_boundary']+=1
   s.runtime.collect_and_check()
 finally:assert s.runtime.state()==old
 class Exit(Exception):pass
 try:
  with s.runtime.bounded_runtime():
   with s.runtime.bounded_runtime():raise Exit()
 except Exit:pass
 assert s.runtime.state()==old
 assert counts['fifth_roots']==117 and counts['sixth_histories']==13455 and counts['seventh_bindings']==1520415
 assert counts['full_ordinary_fixtures']==10
 family.pin_check();assert pins==s.source_inputs()
 loaded=set()
 for module in tuple(sys.modules.values()):
  raw=getattr(module,'__file__',None)
  if raw:
   p=Path(raw).resolve()
   if p.is_file()and p.is_relative_to(d.ROOT):loaded.add(str(p.relative_to(d.ROOT)))
 assert loaded<=set(pins),sorted(loaded-set(pins))
 report={'format':s.VERIFIED,'complete_ordinary_fifth_family':True,'complete_second_opening':False,
         'X5_base':sorted(d.BASE),'before_O4':sorted(d.BEFORE),**geo,'counts':dict(sorted(counts.items())),
         'max_initial_remaining':family.max_initial_remaining,'source_max_reply_remaining':family.depths,
         'all_underlying_sources_default_complete':True,'all_ordered_bindings_checked':True,
         'repeated_bindings_use_exact_canonical_occupied_sets':True,'opaque_finite_payloads_preserved':True,
         'actual_only_OWIN':True,'source_archives_replayed_here':False,'runtime_restored':True,
         'loaded_repository_python_inputs_bound':True,'loaded_repository_python_count':len(loaded),
         'actual_binding_sha256':digest.hexdigest(),'proof_inputs':pins}
 s.atomic(d.HERE/'verified.json',report)
 metrics={'seconds':time.monotonic()-started,'peak_rss_kib':resource.getrusage(resource.RUSAGE_SELF).ru_maxrss,
          'receipt':s.meta(d.HERE/'verified.json')}
 s.atomic(d.HERE/'metrics.json',metrics)
 print(json.dumps({'complete_ordinary_fifth_family':True,**counts,**metrics},sort_keys=True),flush=True)
if __name__=='__main__':
 p=argparse.ArgumentParser();p.add_argument('--geometry-only',action='store_true');a=p.parse_args()
 if a.geometry_only:
  report={'conditional_geometry_only':True,'source_completeness_claimed':False,**geometry(),'proof_inputs':s.code_inputs()}
  s.atomic(d.HERE/'geometry.json',report);print(json.dumps(report,sort_keys=True))
 else:run()
