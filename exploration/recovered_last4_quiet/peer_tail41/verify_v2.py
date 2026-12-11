"""Cold public replay of an immutable exact ghost41 repair journal."""
if not __debug__:raise RuntimeError('Assertions required')
from pathlib import Path
from math import comb
import argparse,hashlib,json,resource,sys,time
HERE=Path(__file__).resolve().parent
ROOT=next(p for p in HERE.parents if(p/'ordinary-5x5x5/FiveCube/Board.lean').is_file());CASE=ROOT/'ordinary-5x5x5'
sys.path[:0]=[str(CASE),str(CASE/'strategy_extensions')]
from early81_guard import proof
BASE=frozenset({0,1,4,41});BEFORE=frozenset({3,20,33,62,83,104});VARS=tuple(sorted(proof.BOARD-BASE-BEFORE))
TARGETS={89202,89205,89216,89218,89974,90027,90071,90081,90307,90366,90874,99326,127013,128937,207513}
def pin(p):
 raw=p.read_bytes();return{'bytes':len(raw),'sha256':hashlib.sha256(raw).hexdigest()}
def main():
 p=argparse.ArgumentParser();p.add_argument('--journal',type=Path,required=True);p.add_argument('--report',type=Path,required=True);a=p.parse_args();started=time.monotonic()
 source=a.journal.resolve();raw=source.read_bytes();assert raw.endswith(b'\n');records=[json.loads(line,object_pairs_hook=proof.v.unique_object)for line in raw.splitlines()]
 seen=set();out=[];old=(proof.v.defender,proof.v.local_setup,resource.getrlimit(resource.RLIMIT_AS))
 paths=[Path(__file__).resolve(),source,CASE/'early81_guard/proof.py']+[CASE/n for n in proof.SHARED];pins={str(f.relative_to(ROOT)):pin(f)for f in paths}
 with proof.source_runtime():
  for r in records:
   i=r['witness'];assert i in TARGETS and i not in seen;seen.add(i)
   x=frozenset(r['x']);assert all(type(p)is int for p in r['x'])and r['x']==sorted(x)
   assert len(x)==7 and BASE<=x and not x&BEFORE
   u,v,w=sorted(VARS.index(p)for p in x-BASE);assert i==u+comb(v,2)+comb(w,3)
   row=r['row'];o=frozenset(row[0]);q,=o-BEFORE
   assert r['ghost']==41 and row[0]==sorted(o)and len(o)==7 and BEFORE<o and q not in x|BEFORE
   cert=row[1:];assert isinstance(cert,list)and len(cert)==2
   assert not proof.v.won(set(x));proof.v.local_setup.cache_clear();proof.v.check_cert(set(x),set(o),cert)
   local,cross=proof.v.local_setup(o,cert[0],tuple(cert[1]));assert not local&(x|o)
   out.append({'index':i,'x':sorted(x),'reply':q,'row':row,'local_games':5,'crossing_lines':len(cross),'matched_slots':2*len(cross)})
 assert (proof.v.defender,proof.v.local_setup,resource.getrlimit(resource.RLIMIT_AS))==old
 assert all(pin(ROOT/name)==value for name,value in pins.items())
 report={'format':'LAST4-PRIMARY41-EXACT-REPAIRS-VERIFIED-V1','complete_exact_leaves':True,'complete_source':False,'all_records_fresh_actual_public_checks':True,'native_discovery_imported':False,'verified_indices':sorted(seen),'records':out,'proof_inputs':pins}
 encoded=(json.dumps(report,sort_keys=True,separators=(',',':'))+'\n').encode();assert not a.report.exists()or a.report.read_bytes()==encoded;a.report.write_bytes(encoded)
 print(json.dumps({'verified':sorted(seen),'seconds':time.monotonic()-started,'sha256':hashlib.sha256(encoded).hexdigest(),'report':str(a.report)},sort_keys=True),flush=True)
if __name__=='__main__':main()
