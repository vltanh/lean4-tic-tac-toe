"""Bounded alternate-axis search on the exact residual triad domain."""
if not __debug__:
    raise RuntimeError('Assertions required')
from pathlib import Path
import argparse
import json
import time
import engine
from pilot import X5,O4,BOARD,MASKS,append
HERE=Path(__file__).resolve().parent
R=frozenset((43,81,100))

def run(a):
    report=json.loads((HERE/'expanded001/report.json').read_text());catalog=json.loads((HERE/'expanded001/catalog.json').read_text())
    targets=[(int(marker),xp) for marker,values in sorted(report['missing'].items()) for xp in values]
    agenda=[pair for i,pair in enumerate(targets) if i%a.shards==a.shard]
    masks=json.loads(MASKS.read_text())['masks']
    for family in catalog.values():
        for cert in family['entries'].values():masks.extend(cert[1])
    started=time.monotonic();entries=[];attempts=[]
    paths=[Path(__file__),HERE/'engine.py',HERE/'pilot.py',HERE/'native_finder.cpp',MASKS,HERE/'expanded001/report.json',HERE/'expanded001/catalog.json']
    pins={str(p.relative_to(engine.ROOT)):engine.meta(p) for p in paths}
    with engine.limits(),engine.source_runtime():
        with engine.Finder(masks,seed=a.seed,local_calls=4000000,options=1024) as finder:
            for marker,xp in agenda:
                x=X5|{marker,xp};o=O4|{24}|(R-{marker});solved=False
                for axis in (2,1):
                    if time.monotonic()-started>=a.seconds:break
                    cert=finder.fixed(x,o,seconds=3,growth=48,nodes=1000000,axes=(axis,),check=True)
                    row={'marker':marker,'xp':xp,'axis':axis,'result':'POSITIVE' if cert else 'UNKNOWN','statistics':finder.statistics};attempts.append(row);append(a.output/'attempts.jsonl',row)
                    if cert is not None:
                        row={'marker':marker,'xp':xp,'x7':sorted(x),'o7':sorted(o),'certificate':cert,'fresh_public_actual_check':True};entries.append(row);append(a.output/'positives.jsonl',row);solved=True;break
                print(json.dumps({'marker':marker,'xp':xp,'positive':solved,'positives':len(entries),'targets':len(agenda)}),flush=True)
                if time.monotonic()-started>=a.seconds:break
    assert all(engine.meta(engine.ROOT/n)==pin for n,pin in pins.items())
    engine.atomic_json(a.output/'report.json',{'format':'OWN32-TRIAD-REPAIR-CANDIDATES-V1','candidate_only':True,'complete_source':False,'targets':agenda,'entries':entries,'attempts':attempts,'bounded_misses_mean':'UNKNOWN','proof_inputs':pins,'seconds':time.monotonic()-started})

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--shard',type=int,required=True);p.add_argument('--shards',type=int,default=2);p.add_argument('--seconds',type=float,default=165);p.add_argument('--output',type=Path,required=True);p.add_argument('--seed',type=int,default=1277)
    a=p.parse_args();assert 0<=a.shard<a.shards and 0<a.seconds<=170;a.output=a.output.resolve();a.output.relative_to(HERE);assert not a.output.exists();a.output.mkdir();run(a)
