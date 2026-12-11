"""Bounded disjoint ghost41 tail search; only actual public checks admit rows."""
if not __debug__:raise RuntimeError('Assertions required')
from pathlib import Path
from array import array
from math import comb
import argparse,hashlib,importlib.util,json,os,sys,time
HERE=Path(__file__).resolve().parent
ROOT=next(p for p in HERE.parents if (p/'ordinary-5x5x5/FiveCube/Board.lean').is_file())
SEARCH=ROOT/'exploration/recovered_last4_quiet'
sys.path.insert(0,str(ROOT/'exploration/recovered_last4_early104/diagnosis'));import bounds
spec=importlib.util.spec_from_file_location('tail41_engine',HERE/'engine_diverse/engine.py');e=importlib.util.module_from_spec(spec);spec.loader.exec_module(e)
BASE=frozenset({0,1,4,41});BEFORE=frozenset({3,20,33,62,83,104});BOARD=frozenset(range(125));VARIABLES=tuple(sorted(BOARD-BASE-BEFORE))
TARGETS=(89202,89205,89216,89218,89974,90027,90081,90366,90874,99326,128937,207513)
def decode(index):
 k=2
 while comb(k+1,3)<=index:k+=1
 rest=index-comb(k,3);j=1
 while comb(j+1,2)<=rest:j+=1
 i=rest-comb(j,2);return BASE|{VARIABLES[i],VARIABLES[j],VARIABLES[k]}
def pin(path):
 raw=path.read_bytes();return {'bytes':len(raw),'sha256':hashlib.sha256(raw).hexdigest()}
def encoded(value):return (json.dumps(value,sort_keys=True,separators=(',',':'))+'\n').encode()
def write(path,value):
 with path.open('wb')as f:f.write(encoded(value));f.flush();os.fsync(f.fileno())
def current_cover():
 dirs=sorted(p.parent for p in (SEARCH/'finish41/snapshots').glob('*/manifest.json'))
 assert dirs;last=dirs[-1];raw=(last/'table.coverage').read_bytes();assert len(raw)==4*comb(115,3)
 a=array('I');a.frombytes(raw)
 if sys.byteorder!='little':a.byteswap()
 return last,{i for i in TARGETS if a[i]}
def main():
 p=argparse.ArgumentParser();p.add_argument('--tag',required=True);p.add_argument('--seconds',type=float,default=170);p.add_argument('--query-seconds',type=float,default=8);p.add_argument('--options',type=int,default=512);p.add_argument('--growth',type=int,default=0);p.add_argument('--seed',type=int,default=4191201);p.add_argument('--reply-list',default='118,96,121,61,94,106,25,100,19,99,49,24,120,81,31,6,67,90,76,124');p.add_argument('--axis-offset',type=int,default=0);p.add_argument('--force-axis',type=int,default=-1);a=p.parse_args()
 assert 0<a.seconds<=180 and 0<a.query_seconds<=30 and a.options in(512,2048)
 out=HERE/a.tag;assert not out.exists();out.mkdir()
 mask_path=ROOT/'exploration/recovered_opening_global/last4/h7_pilot/rich_masks001.json'
 table_paths=[SEARCH/'finish41/snapshots/finish001/table.json',SEARCH/'finish83/snapshots/finish006/table.json']
 raw=json.loads(mask_path.read_text());masks=set(raw['masks']if isinstance(raw,dict)else raw)
 for path in table_paths:masks|={m for row in json.loads(path.read_text())['supports']for m in row[2]}
 masks|=set(json.loads((SEARCH/'peer_tail83_91214/pass01/positive.json').read_text())['certificate'][1])
 pins={str(p.relative_to(ROOT)):pin(p)for p in [Path(__file__),HERE/'engine_diverse/engine.py',HERE/'engine_diverse/native_finder.cpp',mask_path,*table_paths]}
 xs={i:decode(i)for i in TARGETS};ranks={i:{r['reply']:r for r in bounds.rank(x,BEFORE)}for i,x in xs.items()}
 order=sorted(TARGETS,key=lambda i:(sum(len(line&xs[i])==3 for line in bounds.lines()if not line&BEFORE),i))
 write(out/'inputs.json',{'candidate_only':True,'targets':{str(i):sorted(x)for i,x in xs.items()},'before':sorted(BEFORE),'mask_count':len(masks),'pins':pins,'config':vars(a)})
 attempts=[];done={};skipped=set();started=time.monotonic();journal=HERE/'positive.jsonl'
 with e.limits(),e.source_runtime(),e.Finder(masks,seed=a.seed,local_calls=500000,options=a.options)as finder:
  if journal.exists():
   for line in journal.read_bytes().splitlines():
    rec=json.loads(line);i=rec['witness'];assert i in xs and rec['x']==sorted(xs[i]);e.check_certificate(xs[i],rec['row'][0],rec['row'][1:]);done[i]=rec
  def admit(i,row,origin):
   assert i not in done;e.check_certificate(xs[i],row[0],row[1:])
   rec={'ghost':41,'row':row,'witness':i,'x':sorted(xs[i]),'public_checked':True,'candidate_only':True,'origin':origin}
   with journal.open('ab',buffering=0)as f:f.write(encoded(rec));os.fsync(f.fileno())
   done[i]=rec;print(json.dumps({'positive':i,'reply':next(iter(set(row[0])-BEFORE)),'certificate':row[1:],'origin':origin,'done':len(done),'seconds':time.monotonic()-started}),flush=True)
  for q in map(int,a.reply_list.split(',')):
   for i in order:
    _,newly=current_cover();skipped|=newly-set(done)
    if i in done or i in skipped or q in xs[i]|BEFORE:continue
    left=a.seconds-(time.monotonic()-started)
    if left<1:break
    ranked=ranks[i][q];axes=sorted(ranked['axes'],key=lambda v:(ranked['lower'][v],v))
    if len(axes)<=a.axis_offset:continue
    axis=axes[a.axis_offset] if a.force_axis<0 else a.force_axis
    if axis not in axes:continue
    cert=finder.fixed(xs[i],BEFORE|{q},seconds=min(a.query_seconds,left),growth=a.growth,nodes=2000000,axes=(axis,),check=True)
    attempt={'index':i,'reply':q,'axis':axis,'status':'positive'if cert is not None else'UNKNOWN','stats':dict(finder.statistics)};attempts.append(attempt);write(out/'attempts.json',attempts)
    if cert is not None:
     row=[sorted(BEFORE|{q}),*cert];admit(i,row,{'kind':'native','tag':a.tag,'reply':q,'axis':axis})
     for j in order:
      if j in done or j in skipped or q in xs[j]|BEFORE:continue
      try:e.check_certificate(xs[j],BEFORE|{q},cert)
      except AssertionError:continue
      admit(j,row,{'kind':'fresh_actual_reuse','tag':a.tag,'from':i})
    else:print(json.dumps({'unknown':i,'reply':q,'axis':axis,'seconds':time.monotonic()-started,'packing_nodes':finder.statistics['packing_nodes']}),flush=True)
   if time.monotonic()-started>=a.seconds-1 or len(set(done)|skipped)==len(TARGETS):break
  assert all(pin(ROOT/name)==value for name,value in pins.items())
 write(out/'report.json',{'candidate_only':True,'complete_source':False,'supplied':sorted(done),'skipped_now_covered':sorted(skipped),'unresolved':sorted(set(TARGETS)-set(done)-skipped),'attempts':len(attempts),'seconds':time.monotonic()-started,'journal_pin':pin(journal)if journal.exists()else None})
 print((out/'report.json').read_text(),flush=True)
if __name__=='__main__':main()
