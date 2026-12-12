"""Exact b30 nonzero-third routing census; no early0 source claim."""
from collections import Counter
from itertools import product
from pathlib import Path
import hashlib,json
ROOT=next(p for p in Path(__file__).resolve().parents if(p/'ordinary-5x5x5/FiveCube/Board.lean').is_file())
BASE=frozenset((1,30));BOARD=frozenset(range(125));O2=frozenset((31,62));O3=O2|{0}
R=(1,0,2,4,3);M=tuple(25*R[p//5%5]+5*R[p//25]+R[p%5]for p in range(125))
def image(x):return frozenset(M[p]for p in x)
def lines():
 out=set()
 for delta in product((-1,0,1),repeat=3):
  if not any(delta):continue
  starts=[range(5)if v==0 else(0,)if v==1 else(4,)for v in delta]
  for start in product(*starts):out.add(frozenset(sum((start[j]+t*delta[j])*(25,5,1)[j]for j in range(3))for t in range(5)))
 return out
L=lines();assert len(L)==109 and {image(e)for e in L}==L
assert all(M[M[p]]==p for p in BOARD)and image(BASE)==BASE and image(O3)==O3
assert M[124]==93 and M[93]==124
counts=Counter();states={};digest=hashlib.sha256()
for a in sorted(BOARD-BASE-O2-{0}):
 x3=BASE|{a};assert 0 not in x3
 for b in sorted(BOARD-x3-O3):
  x=x3|{b}
  if 124 not in x:
   q=124;kind='normal';canonical=x
  elif 93 not in x:
   q=93;kind='normal_transported';canonical=image(x)
   assert image(O3|{q})==O3|{124}
  else:
   assert x==BASE|{93,124};q=24;kind='collision';canonical=x
  assert q in BOARD-x-O3
  if kind!='collision':assert len(canonical)==4 and BASE<=canonical and not canonical&(O3|{124})
  key=tuple(sorted(x));record=(kind,q,tuple(sorted(canonical)))
  assert key not in states or states[key][0]==record
  states[key]=(record,states.get(key,(None,0))[1]+1)
  counts[kind]+=1;digest.update(json.dumps([a,b,kind,q,sorted(canonical)],separators=(',',':')).encode())
assert sum(counts.values())==14280 and len(states)==7140 and {v[1]for v in states.values()}=={2}
distinct=Counter(v[0][0]for v in states.values());assert dict(distinct)=={'normal':7021,'normal_transported':118,'collision':1}
assert dict(counts)=={'normal':14042,'normal_transported':236,'collision':2}
def meta(p):return {'bytes':p.stat().st_size,'sha256':hashlib.sha256(p.read_bytes()).hexdigest()}
prefix=ROOT/'exploration/recovered_second_frontier001/b30/adversarial/normal_prefix'
collision=ROOT/'exploration/recovered_second_frontier001/b30/components/collision/controller_proof'
paths=[Path(__file__),prefix/'domains.py',prefix/'source.py',prefix/'verified.json',collision/'controller.py',collision/'verified.json']
report={'format':'B30-UNIFORM-NONZERO-THIRD-GEOMETRY-V1','passed':True,'geometry_only':True,'new_whole_second_claim':False,'nonzero_thirds':120,'ordered_X3_X4_bindings':14280,'distinct_X4':7140,'history_counts':dict(counts),'distinct_counts':dict(distinct),'all_arrival_multiplicities':2,'motion':list(M),'binding_sha256':digest.hexdigest(),'includes_X3_124':True,'prior124_not_required':True,'early0_is_separate':True,'proof_inputs':{str(p.relative_to(ROOT)):meta(p)for p in paths}}
p=Path(__file__).with_name('uniform_router_readonly001.json');raw=(json.dumps(report,sort_keys=True,indent=2)+'\n').encode()
if p.exists():assert p.read_bytes()==raw
else:p.write_bytes(raw)
print(json.dumps({'path':str(p.relative_to(ROOT)),**meta(p)},sort_keys=True))
