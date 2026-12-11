"""Bounded direct O7=104 probes for the two final early100 arrivals."""
if not __debug__:
    raise RuntimeError('Assertions required')
from pathlib import Path
import json
import time
import engine
from pilot import X5,O4,MASKS,append
HERE=Path(__file__).resolve().parent

def main():
    out=HERE/'direct104_001';assert not out.exists();out.mkdir()
    rp=HERE/'early100_book121_alt104_001/report.json';r=json.loads(rp.read_text());masks=json.loads(MASKS.read_text())['masks']
    for row in r['entries']:masks.extend(row['certificate'][1])
    started=time.monotonic();entries=[];attempts=[]
    with engine.limits(),engine.source_runtime():
        with engine.Finder(masks,seed=1601,local_calls=6000000,options=1536) as finder:
            for target in (17,121):
                x=X5|{100,target};o=O4|{24,81,104}
                for axis in (0,1,2):
                    cert=finder.fixed(x,o,seconds=8,growth=64,nodes=1500000,axes=(axis,),check=True)
                    row={'target':target,'axis':axis,'reply':104,'result':'POSITIVE' if cert else 'UNKNOWN','statistics':finder.statistics};attempts.append(row);append(out/'attempts.jsonl',row);print(json.dumps({k:v for k,v in row.items() if k!='statistics'}),flush=True)
                    if cert is not None:
                        row={'target':target,'x7':sorted(x),'o7':sorted(o),'reply':104,'certificate':cert,'fresh_public_actual_check':True};entries.append(row);append(out/'positives.jsonl',row);break
    engine.atomic_json(out/'report.json',{'format':'OWN32-EARLY100-DIRECT104-CANDIDATES-V1','candidate_only':True,'complete_source':False,'entries':entries,'attempts':attempts,'bounded_misses_mean':'UNKNOWN','seconds':time.monotonic()-started})

if __name__=='__main__':main()
