"""Bounded H7 candidates for the exact 43/81/100 counter-source triad."""
if not __debug__:
    raise RuntimeError('Assertions required')
from pathlib import Path
import argparse
import fcntl
import json
import time
import engine
from pilot import X5,O4,BOARD,LINES,MASKS,append
HERE=Path(__file__).resolve().parent
R=frozenset((43,81,100))

def run(a):
    base=X5|{a.marker};o=O4|{24}|(R-{a.marker});targets=BOARD-base-o
    assert len(base)==6 and len(o)==7 and len(targets)==112 and not base&o
    assert all(max(len(line&(base|{xp})) for line in LINES if not line&o)<=3 for xp in targets)
    found={}
    if (a.output/'positives.jsonl').is_file():
        for line in (a.output/'positives.jsonl').read_text().splitlines():
            row=json.loads(line);assert row['xp'] not in found;found[row['xp']]=row
    assert set(found)<=targets
    masks=json.loads(MASKS.read_text())['masks'];started=time.monotonic();queries=0
    for row in found.values():masks.extend(row['certificate'][1])
    pins={str(p.relative_to(engine.ROOT)):engine.meta(p) for p in (Path(__file__),HERE/'pilot.py',HERE/'engine.py',HERE/'native_finder.cpp',MASKS)}
    with engine.limits(),engine.source_runtime():
        for xp,row in found.items():engine.check_certificate(base|{xp},o,row['certificate'])
        with engine.Finder(masks,seed=a.seed,local_calls=2000000,options=768) as finder:
            for xp in sorted(targets-set(found)):
                if time.monotonic()-started>=a.seconds:break
                cert=finder.fixed(base|{xp},o,seconds=a.per_query,growth=24,nodes=600000,axes=(0,1,2),check=True);queries+=1
                append(a.output/'attempts.jsonl',{'xp':xp,'result':'POSITIVE' if cert else 'UNKNOWN','statistics':finder.statistics})
                if cert is not None:
                    row={'xp':xp,'x7':sorted(base|{xp}),'o7':sorted(o),'certificate':cert,'fresh_public_actual_check':True};append(a.output/'positives.jsonl',row);found[xp]=row
                print(json.dumps({'marker':a.marker,'xp':xp,'positive':cert is not None,'covered':len(found),'total':112}),flush=True)
    assert all(engine.meta(engine.ROOT/n)==pin for n,pin in pins.items())
    report={'format':'OWN32-TRIAD-SOURCE-CANDIDATES-V1','candidate_only':True,'complete_source':False,'marker':a.marker,'base_x6':sorted(base),'o7':sorted(o),'targets':112,'positive_H7':len(found),'remaining_H7':sorted(targets-set(found)),'entries':[found[xp] for xp in sorted(found)],'bounded_misses_mean':'UNKNOWN','new_queries':queries,'seconds':time.monotonic()-started,'proof_inputs':pins}
    i=1
    while (a.output/f'report{i:03d}.json').exists():i+=1
    engine.atomic_json(a.output/f'report{i:03d}.json',report)
    print(json.dumps({k:v for k,v in report.items() if k not in ('entries','proof_inputs','remaining_H7')}),flush=True)

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--marker',type=int,choices=(43,81,100),required=True);p.add_argument('--output',type=Path,required=True);p.add_argument('--seconds',type=float,default=165);p.add_argument('--per-query',type=float,default=1.4);p.add_argument('--seed',type=int,default=1103)
    a=p.parse_args();assert 0<a.seconds<=170 and 0<a.per_query<=8;a.output=a.output.resolve();a.output.relative_to(HERE);a.output.mkdir(exist_ok=True)
    with (a.output/'writer.lock').open('a') as lock:
        fcntl.flock(lock,fcntl.LOCK_EX|fcntl.LOCK_NB);run(a)
