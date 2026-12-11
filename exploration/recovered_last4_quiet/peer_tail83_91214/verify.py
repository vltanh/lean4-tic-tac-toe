"""Cold public proof of the single exact ghost83 H7 repair; no finder imports."""
if not __debug__:raise RuntimeError('Assertions required')
from pathlib import Path
from itertools import product
from math import comb
import hashlib,json,resource,sys,time
HERE=Path(__file__).resolve().parent
ROOT=next(p for p in HERE.parents if (p/'ordinary-5x5x5/FiveCube/Board.lean').is_file())
CASE=ROOT/'ordinary-5x5x5';sys.path[:0]=[str(CASE),str(CASE/'strategy_extensions')]
from early81_guard import proof

def meta(path):
 raw=path.read_bytes();return {'bytes':len(raw),'sha256':hashlib.sha256(raw).hexdigest()}
def main():
 started=time.monotonic();path=HERE/'pass01/positive.json';record=proof.read(path)
 x=frozenset(record['x']);before=frozenset(record['before_o6']);q=record['reply'];o=before|{q}
 assert x=={0,1,4,31,81,83,91} and before=={3,20,33,41,62,104} and q==96
 assert q not in x|before and record['o']==sorted(o) and record['row']==[sorted(o),*record['certificate']]
 cert=record['certificate'];assert isinstance(cert,list)and len(cert)==2
 assert type(cert[0])is int and cert[0]in range(3)and len(cert[1])==5
 assert all(type(m)is int and 0<=m<1<<25 for m in cert[1])
 lines=set()
 for step in product((-1,0,1),repeat=3):
  if not any(step)or next(v for v in step if v)!=1:continue
  for start in product(range(5),repeat=3):
   if all(0<=start[j]+4*step[j]<5 for j in range(3)):
    lines.add(frozenset(sum((start[j]+k*step[j])*(25,5,1)[j]for j in range(3))for k in range(5)))
 assert len(lines)==109 and lines==set(map(frozenset,proof.v.LINES))
 assert not any(line<=x for line in lines) and not any(len(line&x)==4 for line in lines if not line&before)
 base={0,1,4,83};variables=sorted(set(range(125))-base-before)
 a,b,c=sorted(variables.index(p)for p in x-base);index=a+comb(b,2)+comb(c,3)
 assert len(variables)==115 and index==record['index']==91214
 paths=[Path(__file__).resolve(),path,CASE/'early81_guard/proof.py']+[CASE/n for n in proof.SHARED]
 pins={str(p.relative_to(ROOT)):meta(p)for p in paths}
 old=(proof.v.defender,proof.v.local_setup,resource.getrlimit(resource.RLIMIT_AS))
 with proof.source_runtime():
  proof.v.local_setup.cache_clear()
  proof.v.check_cert(set(x),set(o),cert)
  local,cross=proof.v.local_setup(o,cert[0],tuple(cert[1]))
  assert not local&(x|o)
  assert proof.v.covers_twice(cross,proof.v.BOARD-set(x)-set(o)-local)
 assert (proof.v.defender,proof.v.local_setup,resource.getrlimit(resource.RLIMIT_AS))==old
 assert all(meta(ROOT/name)==pin for name,pin in pins.items())
 report={'format':'LAST4-SINGLE-H7-PURE-REPAIR-VERIFIED-V1','complete_exact_leaf':True,'complete_source':False,'ghost':83,'index':index,'x':sorted(x),'before_o6':sorted(before),'reply':q,'o':sorted(o),'certificate':cert,'five_local_games_fresh':True,'crossing_lines':len(cross),'matched_slots':2*len(cross),'local_reserved_cells':len(local),'native_discovery_imported':False,'no_prior_truth_cache':True,'runtime_restored':True,'proof_inputs':dict(sorted(pins.items()))}
 raw=(json.dumps(report,sort_keys=True,separators=(',',':'))+'\n').encode();output=HERE/'verified.json'
 assert not output.exists()or output.read_bytes()==raw;output.write_bytes(raw)
 print(json.dumps({'report':report,'sha256':hashlib.sha256(raw).hexdigest(),'seconds':time.monotonic()-started,'rss_kib':resource.getrusage(resource.RUSAGE_SELF).ru_maxrss},sort_keys=True),flush=True)
if __name__=='__main__':main()
