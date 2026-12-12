"""Test exact post-O4 retiming into the completed 52,749-fourth union."""
from collections import defaultdict
from pathlib import Path
import hashlib,json,sys,time
import post_o3_retiming001 as p
sys.path[:0]=[str(p.CASE),str(p.CASE/'strategy_extensions')]
import opening_known_sources as known
BOARD=p.BOARD;M=p.M;O3=frozenset((33,62,91))
def catalog():
 f=known.Family();rows={}
 for k in f.entries:
  row=f.serialized_entry(k);x=frozenset(row['x4']);rows.setdefault(x,[]).append({'source':'opening_known_sources','reply':row['reply'],'binding':row})
 assert len(rows)==45688
 front=p.read(p.CASE/'strategy_extensions/opening_frontier_union.json')
 for row in front['new_entries']:
  x=frozenset(row['x4']);rows.setdefault(x,[]).append({'source':'opening_frontier_union','reply':row['reply4'],'binding':row})
 assert len(rows)==45806
 rows[frozenset((0,1,4,120))]=[{'source':'endpoint0_120','reply':3}]
 for x in ((1,41,83,120),(1,43,81,120)):rows[frozenset(x)]=[{'source':'normal_double_fourth','reply':0}]
 import normal_fiber_openings as fiber,normal_pair24_openings as pair
 for name,module in [('normal_fiber_openings',fiber),('normal_pair24_openings',pair)]:
  entries,motions,_=module.entries()
  for x,(cx,mi)in entries.items():rows.setdefault(x,[]).append({'source':name,'reply':motions[mi][0],'binding':{'source_x4':sorted(cx),'motion':mi}})
 assert len(rows)==45827
 d=p.load_domain();old4,_=d.old_inventory();new4,_,_,_=d.census()
 assert set(rows)==old4
 for x,row in new4.items():rows.setdefault(x,[]).append({'source':'owned124_openings','reply':row['reply'],'binding':row})
 assert len(rows)==52749
 known.validate_pins(f.data)
 assert known.file_hash(f.path)==f.input_sha256
 return rows

def run():
 start=time.monotonic();rows=catalog();reports=[]
 for b in(30,34):
  x3=frozenset((0,1,b));before=frozenset((31,62));choices=defaultdict(dict)
  for mi,m in enumerate(M):
   inv=tuple(m.index(z)for z in BOARD)
   for xp in sorted(BOARD-x3-before):
    xx=x3|{xp};cx=p.image(xx,inv)
    for row in rows.get(cx,()):
     co=O3|{row['reply']};oo=p.image(co,m)
     if not before<=oo or xx&oo:continue
     for q3 in oo-before:
      q4,=oo-before-{q3}
      assert q3 not in x3|before and q4 not in xx|before|{q3}
      choices[q3].setdefault(xp,{'motion':mi,'canonical_X4':sorted(cx),'canonical_O4':sorted(co),'actual_O4':q4,'source':row})
  out=[]
  for q,bindings in sorted(choices.items()):
   legal=BOARD-x3-before-{q};assert set(bindings)<=legal and len(legal)==119
   out.append({'O3':q,'bound':len(bindings),'missing_X4':sorted(legal-bindings.keys()),'bindings':{str(k):v for k,v in sorted(bindings.items())}})
  out.sort(key=lambda r:(-r['bound'],r['O3']))
  reports.append({'b':b,'X3':sorted(x3),'before_O2':sorted(before),'choices':out})
 result={'format':'POST-O4-RETIMING-ASSESSMENT-V1','geometry_only':True,'new_completed_source_or_adapter_claim':False,'catalog_fourth_roots':52749,'motions':192,'reports':reports,'seconds_diagnostic':time.monotonic()-start}
 raw=(json.dumps(result,sort_keys=True,separators=(',',':'))+'\n').encode();outpath=p.HERE/'post_o4_retiming001.json';outpath.write_bytes(raw)
 print(json.dumps({'path':str(outpath.relative_to(p.ROOT)),'sha256':hashlib.sha256(raw).hexdigest(),'seconds':time.monotonic()-start,'best':[{'b':r['b'],'choices':[{k:v for k,v in c.items()if k!='bindings'}for c in r['choices'][:3]]}for r in reports]},sort_keys=True))
if __name__=='__main__':run()
