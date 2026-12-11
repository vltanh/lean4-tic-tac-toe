"""Bounded geometric counter probes, never completeness or impossibility claims."""
if not __debug__:
    raise RuntimeError('Assertions required')
from pathlib import Path
from itertools import combinations
import argparse
import json
import time
import engine
from pilot import X5,O4,BOARD,LINES,MASKS,append
HERE=Path(__file__).resolve().parent

def run(a):
    frames=[]
    degree={p:sum(p in line for line in LINES) for p in BOARD}
    for line in LINES:
        if line&X5 or len(line&O4)!=1:continue
        for ends in combinations(sorted(line-O4),2):
            added=line-O4-set(ends)
            assert len(added)==2
            setup=sorted(added,key=lambda q:(-degree[q],q))
            frames.append({'line':sorted(line),'O5':setup[0],'O6':setup[1],'endpoints':list(ends)})
    frames.sort(key=lambda z:(62 not in z['line'],-sum(degree[q] for q in (z['O5'],z['O6'])),z['line'],z['endpoints']))
    selected=[(i,z) for i,z in enumerate(frames) if i%a.shards==a.shard]
    assert len(frames)==len({(tuple(z['line']),tuple(z['endpoints'])) for z in frames})
    masks=json.loads(MASKS.read_text())['masks'];started=time.monotonic();results=[];success=[]
    with engine.limits(),engine.source_runtime():
        with engine.Finder(masks,seed=a.seed,local_calls=1500000,options=512) as finder:
            for i,frame in selected:
                if time.monotonic()-started>=a.seconds:break
                o6=O4|{frame['O5'],frame['O6']};ends=frame['endpoints'];xp=min(BOARD-X5-o6-set(ends));certs=[]
                for ghost,other in (ends,ends[::-1]):
                    x=X5|{xp,other};o=o6|{ghost}
                    cert=finder.fixed(x,o,seconds=a.per_query,growth=16,nodes=400000,axes=(0,1,2),check=True)
                    append(a.output/'attempts.jsonl',{'frame':i,**frame,'xp':xp,'ghost':ghost,'result':'POSITIVE' if cert else 'UNKNOWN','statistics':finder.statistics})
                    if cert is None:break
                    certs.append({'x7':sorted(x),'o7':sorted(o),'certificate':cert})
                row={'frame':i,**frame,'sample_X6':xp,'positive_sources':len(certs),'sample_certificates':certs,'whole_source_complete':False}
                results.append(row)
                if len(certs)==2:success.append(row);append(a.output/'paired_samples.jsonl',row)
                print(json.dumps({k:v for k,v in row.items() if k!='sample_certificates'}),flush=True)
                if success and a.stop_on_pair:break
    report={'format':'OWN32-COUNTER-SCAN-V1','candidate_only':True,'complete_source':False,'x5':sorted(X5),'before_o4':sorted(O4),'frames':len(frames),'sampled_frames':len(results),'paired_positive_frames':success,'results':results,'bounded_misses_mean':'UNKNOWN','seconds':time.monotonic()-started}
    assert not (a.output/'report.json').exists();engine.atomic_json(a.output/'report.json',report)

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--output',type=Path,required=True);p.add_argument('--seconds',type=float,default=165);p.add_argument('--per-query',type=float,default=1.5);p.add_argument('--shards',type=int,default=2);p.add_argument('--shard',type=int,required=True);p.add_argument('--seed',type=int,default=1087);p.add_argument('--stop-on-pair',action='store_true')
    a=p.parse_args();assert 0<=a.shard<a.shards and 0<a.seconds<=170 and 0<a.per_query<=8;a.output=a.output.resolve();a.output.relative_to(HERE);assert not a.output.exists();a.output.mkdir();run(a)
