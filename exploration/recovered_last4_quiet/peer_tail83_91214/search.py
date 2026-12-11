"""Isolated bounded actual-board search; UNKNOWN is never a negative proof."""
if not __debug__: raise RuntimeError('Assertions required')
from pathlib import Path
import argparse,hashlib,importlib.util,json,os,sys,time
HERE=Path(__file__).resolve().parent
ROOT=next(p for p in HERE.parents if (p/'ordinary-5x5x5/FiveCube/Board.lean').is_file())
ENGINE=ROOT/'exploration/recovered_last4_quiet/hall_engine/engine.py'
spec=importlib.util.spec_from_file_location('last4_tail_engine',ENGINE)
e=importlib.util.module_from_spec(spec);spec.loader.exec_module(e)
X=frozenset({0,1,4,31,81,83,91});BEFORE=frozenset({3,20,33,41,62,104})
def pin(p):
 raw=p.read_bytes();return {'bytes':len(raw),'sha256':hashlib.sha256(raw).hexdigest()}
def write(path,value):
 raw=(json.dumps(value,sort_keys=True,separators=(',',':'))+'\n').encode()
 with path.open('wb')as f:f.write(raw);f.flush();os.fsync(f.fileno())
def main():
 p=argparse.ArgumentParser();p.add_argument('--options',type=int,default=512);p.add_argument('--growth',type=int,default=0);p.add_argument('--seed',type=int,default=9121401);p.add_argument('--seconds',type=float,default=170);p.add_argument('--query-seconds',type=float,default=15);p.add_argument('--tag',default='pass01');p.add_argument('--replies',default='121,61,94,96,115,106,19,24,100,118,43,76,90,120,6,124');a=p.parse_args()
 assert 0<a.seconds<=180 and 0<a.query_seconds<=30 and a.options in(512,2048)
 out=HERE/a.tag;assert not out.exists();out.mkdir()
 masks_path=ROOT/'exploration/recovered_opening_global/last4/h7_pilot/rich_masks001.json'
 table_path=ROOT/'exploration/recovered_last4_quiet/finish83/snapshots/finish006/table.json'
 data=json.loads(masks_path.read_text());masks=set(data['masks']if isinstance(data,dict)else data)
 table=json.loads(table_path.read_text());assert table['ghost']==83
 masks|={m for row in table['supports'] for m in row[2]}
 pins={str(f.relative_to(ROOT)):pin(f)for f in(ENGINE,ENGINE.with_name('native_finder.cpp'),masks_path,table_path,Path(__file__))}
 write(out/'inputs.json',{'index':91214,'x':sorted(X),'before':sorted(BEFORE),'mask_count':len(masks),'pins':pins,'config':vars(a)})
 started=time.monotonic();attempts=[];positive=None
 with e.limits(),e.source_runtime(),e.Finder(masks,seed=a.seed,local_calls=500000,options=a.options)as finder:
  for q in map(int,a.replies.split(',')):
   if q in X|BEFORE:continue
   left=a.seconds-(time.monotonic()-started)
   if left<1:break
   cert=finder.fixed(X,BEFORE|{q},seconds=min(a.query_seconds,left),growth=a.growth,nodes=2000000,axes=(0,),check=True)
   record={'reply':q,'axes':[0],'status':'positive'if cert is not None else'UNKNOWN','statistics':dict(finder.statistics),'elapsed':time.monotonic()-started}
   attempts.append(record);print(json.dumps(record,sort_keys=True),flush=True);write(out/'attempts.json',attempts)
   if cert is not None:
    positive={'ghost':83,'index':91214,'x':sorted(X),'before_o6':sorted(BEFORE),'reply':q,'o':sorted(BEFORE|{q}),'certificate':cert,'row':[sorted(BEFORE|{q}),*cert],'public_checked':True,'complete_source':False,'candidate_only':True,'inputs':pins}
    write(out/'positive.json',positive);break
  for f,pin0 in pins.items():assert pin(ROOT/f)==pin0
 write(out/'report.json',{'complete_source':False,'found':positive is not None,'attempts':len(attempts),'seconds':time.monotonic()-started})
if __name__=='__main__':main()
