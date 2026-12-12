"""Actual ordinary early33 play; finite source payloads remain opaque."""
if not __debug__:raise RuntimeError('Assertions required')
from copy import deepcopy
from pathlib import Path
import hashlib,json,sys
if __package__:from . import domains as d
else:import domains as d
sys.path.insert(0,str(d.ROOT))
from exploration.recovered_second_frontier001.b30.winning_attack.early33_main.source_proof import source as main
from exploration.recovered_second_frontier001.b30.winning_attack.early33_endpoint.source_proof import source as endpoint
from exploration.recovered_second_frontier001.b30.winning_attack.early33_midpoint.source_proof import source as midpoint
from exploration.recovered_second_frontier001.b30.winning_attack.early33_intercepted4.source_proof import source as intercepted4
SMALL={"endpoint":endpoint,"midpoint":midpoint,"intercepted4":intercepted4}
HERE,ROOT,BASE,BEFORE,BOARD=d.HERE,d.ROOT,d.BASE,d.BEFORE,d.BOARD
runtime,v=main.runtime,main.v
VERIFIED='B30-EARLY33-ACTUAL-VERIFIED-V1'
assert set(map(frozenset,v.LINES))==set(d.LINES)
class MissingSourceContract(RuntimeError):pass
def meta(p):
 p=Path(p);h=hashlib.sha256()
 with p.open('rb')as f:
  for part in iter(lambda:f.read(1<<20),b''):h.update(part)
 return {'bytes':p.stat().st_size,'sha256':h.hexdigest()}
def read(p):
 def bad(x):raise ValueError(x)
 return json.loads(Path(p).read_text(),object_pairs_hook=v.unique_object,parse_constant=bad)
def atomic(p,obj):
 p=Path(p);p.parent.mkdir(parents=True,exist_ok=True);temp=p.with_name(p.name+'.next')
 temp.write_bytes(d.encoded(obj));temp.replace(p)
def code_inputs():
 paths={HERE/name for name in('__init__.py','domains.py','source.py','verify.py')}
 for p in tuple(paths):
  for parent in p.parents:
   if parent==ROOT:break
   init=parent/'__init__.py'
   if init.is_file():paths.add(init)
 return {str(p.relative_to(ROOT)):meta(p)for p in sorted(paths)}
def source_inputs():
 pins=code_inputs()
 for group in[main.proof_inputs(),*(SMALL[n].proof_inputs()for n in d.FRAMES if n!='main')]:
  for name,pin in group.items():
   assert name not in pins or pins[name]==pin
   pins[name]=pin
 return dict(sorted(pins.items()))
def completed_receipt():
 p=HERE/'verified.json'
 if not p.is_file():raise MissingSourceContract('The complete early33 actual gate is missing.')
 r=read(p);assert r['format']==VERIFIED and r['complete_ordinary_fifth_family']is True
 assert r['X5_base']==sorted(BASE)and r['before_O4']==sorted(BEFORE)
 assert (r['fifth_roots'],r['sixth_histories'],r['seventh_bindings'])==(117,13455,1520415)
 assert r['proof_inputs']==source_inputs();return r
def proof_inputs():
 completed_receipt();return{**source_inputs(),str((HERE/'verified.json').relative_to(ROOT)):meta(HERE/'verified.json')}
def terminal(kind,q,x,o):
 assert kind in('OWIN','DRAW')and not x&o and not d.won(x)
 if kind=='OWIN':assert q is not None and len(x)==len(o)and d.won(o)
 else:assert q is None and x|o==BOARD and len(x)==63 and len(o)==62 and not d.won(o)
 return{'kind':kind,'reply':q,'remaining':0,'x':sorted(x),'o':sorted(o)}
class _SourceBoundFamily:
 """The composition gate may use this only after all source receipts pass."""
 def __init__(self):
  self.families={'main':main.Family(),**{n:SMALL[n].Family()for n in d.FRAMES if n!='main'}}
  self.inputs=source_inputs();self.depths={n:f.receipt['max_reply_remaining']for n,f in self.families.items()}
  assert all(type(k)is int and 0<=k<=55 for k in self.depths.values())
  self.max_initial_remaining=max(self.depths.values())+2
  for n,f in self.families.items():
   b,o,_=d.FRAMES[n]
   assert (main.BASE,main.BEFORE)==(b,o)if n=='main'else(f.BASE,f.BEFORE)==(b,o)
 def pin_check(self):
  for f in self.families.values():f.pin_check()
  assert self.inputs==source_inputs()
 def proof_inputs(self):self.pin_check();return self.inputs.copy()
 def start(self,raw):
  x=d.cells(raw,5);q=d.initial(x);o=BEFORE|{q}
  if d.won(o):return q,terminal('OWIN',q,x,o)
  return q,{'kind':'await_sixth','reply':q,'remaining':self.max_initial_remaining,'x':sorted(x),'o':sorted(o)}
 def adopt(self,label,m,child,q,x,o):
  assert label in self.families and m in(d.IDENTITY,d.XY)
  assert child['mode']in('pure','book','DRAW')and not d.won(x)
  assert d.image(child['x'],m)==x and d.image(child['o'],m)==o
  if q is None:
   assert child['mode']=='DRAW';return terminal('DRAW',None,x,o)
  assert child['mode']!='DRAW'and len(x)==len(o)
  if d.won(o):return terminal('OWIN',q,x,o)
  return{'kind':'source','reply':q,'remaining':child['remaining'],'frame':label,'motion':int(m==d.XY),
         'policy':deepcopy(child),'x':sorted(x),'o':sorted(o)}
 def step(self,state,xp):
  x,o=d.cells(state['x']),d.cells(state['o']);kind=state['kind']
  assert len(x)==len(o)and not x&o and not d.won(x)and not d.won(o)
  assert kind not in('OWIN','DRAW')and type(xp)is int and xp in BOARD-x-o
  xx=x|{xp};assert not d.won(xx)
  if kind=='await_sixth':
   assert state==self.start(x)[1]
   q,label,m=d.select(x,xp);oo=o|{q}
   if d.won(oo):return q,terminal('OWIN',q,xx,oo)
   return q,{'kind':'await_seventh','reply':q,'remaining':self.depths[label]+1,'frame':label,
            'motion':int(m==d.XY),'x':sorted(xx),'o':sorted(oo)}
  assert kind in('await_seventh','source')and state['frame']in self.families
  assert type(state['motion'])is int and state['motion']in(0,1)
  label=state['frame'];m=d.XY if state['motion']else d.IDENTITY;f=self.families[label]
  if kind=='await_seventh':
   assert set(state)=={'kind','reply','remaining','frame','motion','x','o'}and len(x)==6
   b,before,_=d.FRAMES[label]
   assert b<=d.image(x,m)and before==d.image(o,m)and state['remaining']==self.depths[label]+1
   q,child=f.reply(d.image(xx,m))
  else:
   assert set(state)=={'kind','reply','remaining','frame','motion','policy','x','o'}
   p=state['policy'];assert p['mode']in('pure','book')and p['remaining']==state['remaining']
   assert d.image(p['x'],m)==x and d.image(p['o'],m)==o
   q,child=f.step(p,m[xp])
  if q is None:
   assert child['mode']=='DRAW'and xx|o==BOARD
   return None,self.adopt(label,m,child,None,xx,o)
  assert type(q)is int and q in BOARD-d.image(xx,m)-d.image(o,m)
  actual=m[q];hs=d.holes(xx,o);assert len(hs)<=1 and(not hs or hs=={actual})
  return actual,self.adopt(label,m,child,actual,xx,o|{actual})
class Family(_SourceBoundFamily):
 def __init__(self):
  self.receipt=completed_receipt();self.receipt_pin=meta(HERE/'verified.json');super().__init__()
  assert self.receipt['max_initial_remaining']==self.max_initial_remaining
 def pin_check(self):
  super().pin_check()
  if hasattr(self,'receipt_pin'):assert meta(HERE/'verified.json')==self.receipt_pin
 def proof_inputs(self):
  self.pin_check();return{**self.inputs,str((HERE/'verified.json').relative_to(ROOT)):self.receipt_pin}
