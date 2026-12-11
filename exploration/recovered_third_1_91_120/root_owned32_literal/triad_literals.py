"""Bounded adaptive O7 candidates for the two exact triad interceptions."""
if not __debug__:
    raise RuntimeError('Assertions required')
from pathlib import Path
import json
import time
import engine
from pilot import X5,O4,MASKS,choices,append
HERE=Path(__file__).resolve().parent

def main():
    out=HERE/'literal_candidates001';assert not out.exists();out.mkdir()
    masks=json.loads(MASKS.read_text())['masks'];started=time.monotonic();entries=[];attempts=[]
    pins={str(p.relative_to(engine.ROOT)):engine.meta(p) for p in (Path(__file__),HERE/'pilot.py',HERE/'engine.py',HERE/'native_finder.cpp',MASKS)}
    with engine.limits(),engine.source_runtime():
        with engine.Finder(masks,seed=1237,local_calls=2500000,options=1024) as finder:
            for pair,q6 in [((43,81),100),((43,100),81)]:
                x=X5|set(pair);o=O4|{24,q6};assert len(x)==7 and len(o)==6 and not x&o
                for q in choices(x,o)[:18]:
                    if time.monotonic()-started>155:break
                    cert=finder.fixed(x,o|{q},seconds=4,growth=32,nodes=800000,axes=(0,1,2),check=True)
                    row={'pair':list(pair),'before_o6':sorted(o),'reply':q,'result':'POSITIVE' if cert else 'UNKNOWN','statistics':finder.statistics};attempts.append(row);append(out/'attempts.jsonl',row)
                    print(json.dumps({k:v for k,v in row.items() if k!='statistics'}),flush=True)
                    if cert is not None:
                        row={'pair':list(pair),'x7':sorted(x),'before_o6':sorted(o),'reply':q,'certificate':cert,'fresh_public_actual_check':True};entries.append(row);append(out/'positives.jsonl',row);break
    assert all(engine.meta(engine.ROOT/n)==pin for n,pin in pins.items())
    engine.atomic_json(out/'report.json',{'format':'OWN32-TRIAD-LITERAL-CANDIDATES-V1','candidate_only':True,'complete_source':False,'targets':2,'positives':len(entries),'entries':entries,'attempts':attempts,'bounded_misses_mean':'UNKNOWN','seconds':time.monotonic()-started,'proof_inputs':pins})

if __name__=='__main__':main()
