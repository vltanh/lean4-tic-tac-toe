"""Finite candidate search for the 5/15 counter after O5=20 and O6=10."""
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

def run(a):
    other=20-a.ghost
    base=X5|{other};o=O4|{20,10,a.ghost}
    assert len(base)==6 and len(o)==7 and not base&o
    targets=BOARD-base-o
    assert len(targets)==112
    assert all(max(len(line&(base|{xp})) for line in LINES if not line&o)<=3 for xp in targets)
    found={}
    if (a.output/'positives.jsonl').is_file():
        for line in (a.output/'positives.jsonl').read_text().splitlines():
            row=json.loads(line);assert row['xp'] not in found;found[row['xp']]=row
    assert set(found)<=targets
    masks=json.loads(MASKS.read_text())['masks'];started=time.monotonic();queries=0
    pins={str(p.relative_to(engine.ROOT)):engine.meta(p) for p in (Path(__file__),HERE/'pilot.py',HERE/'engine.py',HERE/'native_finder.cpp',MASKS)}
    with engine.limits(),engine.source_runtime():
        for xp,row in found.items():engine.check_certificate(base|{xp},o,row['certificate'])
        with engine.Finder(masks,seed=a.seed,local_calls=1500000,options=512) as finder:
            for xp in sorted(targets-set(found)):
                if time.monotonic()-started>=a.seconds:break
                cert=finder.fixed(base|{xp},o,seconds=a.per_query,growth=16,nodes=400000,axes=(0,1,2),check=True);queries+=1
                append(a.output/'attempts.jsonl',{'xp':xp,'result':'POSITIVE' if cert else 'UNKNOWN','statistics':finder.statistics})
                if cert is not None:
                    row={'xp':xp,'x7':sorted(base|{xp}),'o7':sorted(o),'certificate':cert,'fresh_public_actual_check':True};append(a.output/'positives.jsonl',row);found[xp]=row
                print(json.dumps({'ghost':a.ghost,'xp':xp,'positive':cert is not None,'covered':len(found),'targets':112}),flush=True)
    assert all(engine.meta(engine.ROOT/n)==pin for n,pin in pins.items())
    report={'format':'THIRD-1-91-120-OWN32-COUNTER-CANDIDATES-V1','candidate_only':True,'complete_source':False,'ghost':a.ghost,'base_x6':sorted(base),'o7':sorted(o),'targets':112,'positive_H7':len(found),'remaining_H7':sorted(targets-set(found)),'entries':[found[xp] for xp in sorted(found)],'bounded_misses_mean':'UNKNOWN','new_queries':queries,'seconds':time.monotonic()-started,'proof_inputs':pins}
    i=1
    while (a.output/f'report{i:03d}.json').exists():i+=1
    engine.atomic_json(a.output/f'report{i:03d}.json',report)
    print(json.dumps({k:v for k,v in report.items() if k not in ('entries','proof_inputs','remaining_H7')}),flush=True)

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--ghost',type=int,choices=(5,15),required=True);p.add_argument('--output',type=Path,required=True);p.add_argument('--seconds',type=float,default=165);p.add_argument('--per-query',type=float,default=1.4);p.add_argument('--seed',type=int,default=1051)
    a=p.parse_args();assert 0<a.seconds<=170 and 0<a.per_query<=8;a.output=a.output.resolve();a.output.relative_to(HERE);a.output.mkdir(exist_ok=True)
    with (a.output/'writer.lock').open('a') as lock:
        fcntl.flock(lock,fcntl.LOCK_EX|fcntl.LOCK_NB);run(a)
