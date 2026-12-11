"""Bounded actual H7 candidates for the two 5/15-counter interceptions."""
if not __debug__:
    raise RuntimeError('Assertions required')
from pathlib import Path
import argparse
import fcntl
import json
import time
import engine
from pilot import X5,O4,BOARD,MASKS,choices,append
HERE=Path(__file__).resolve().parent

def run(a):
    if a.kind=='early10':
        base=X5|{10};o=O4|{20,122};targets={p:base|{p} for p in BOARD-base-o}
        assert len(targets)==113
    else:
        o=O4|{20,10};targets={-1:X5|{5,15}}
    assert len(o)==6 and all(len(x)==7 and not x&o for x in targets.values())
    found={}
    if (a.output/'positives.jsonl').exists():
        for line in (a.output/'positives.jsonl').read_text().splitlines():
            row=json.loads(line);assert row['target'] not in found;found[row['target']]=row
    assert set(found)<=targets.keys()
    masks=json.loads(MASKS.read_text())['masks'];started=time.monotonic();queries=0
    pins={str(p.relative_to(engine.ROOT)):engine.meta(p) for p in (Path(__file__),HERE/'pilot.py',HERE/'engine.py',HERE/'native_finder.cpp',MASKS)}
    with engine.limits(),engine.source_runtime():
        for xp,row in found.items():engine.check_certificate(targets[xp],o|{row['reply']},row['certificate'])
        with engine.Finder(masks,seed=a.seed,local_calls=1500000,options=512) as finder:
            for xp in sorted(targets.keys()-found.keys()):
                if time.monotonic()-started>=a.seconds:break
                x=targets[xp];solved=False
                for q in choices(x,o)[a.offset:a.offset+a.choices]:
                    if time.monotonic()-started>=a.seconds:break
                    cert=finder.fixed(x,o|{q},seconds=a.per_query,growth=16,nodes=400000,axes=(0,1,2),check=True);queries+=1
                    append(a.output/'attempts.jsonl',{'target':xp,'reply':q,'result':'POSITIVE' if cert else 'UNKNOWN','statistics':finder.statistics})
                    if cert is not None:
                        row={'target':xp,'x7':sorted(x),'before_o6':sorted(o),'reply':q,'certificate':cert,'fresh_public_actual_check':True};append(a.output/'positives.jsonl',row);found[xp]=row;solved=True;break
                print(json.dumps({'kind':a.kind,'target':xp,'positive':solved,'covered':len(found),'total':len(targets)}),flush=True)
    assert all(engine.meta(engine.ROOT/n)==pin for n,pin in pins.items())
    report={'format':'THIRD-1-91-120-OWN32-EXTRA-CANDIDATES-V1','candidate_only':True,'complete_source':False,'kind':a.kind,'before_o6':sorted(o),'targets':len(targets),'positive_H7':len(found),'remaining_H7':sorted(targets.keys()-found.keys()),'entries':[found[xp] for xp in sorted(found)],'bounded_misses_mean':'UNKNOWN','new_queries':queries,'seconds':time.monotonic()-started,'proof_inputs':pins}
    i=1
    while (a.output/f'report{i:03d}.json').exists():i+=1
    engine.atomic_json(a.output/f'report{i:03d}.json',report)
    print(json.dumps({k:v for k,v in report.items() if k not in ('entries','proof_inputs','remaining_H7')}),flush=True)

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--kind',choices=('early10','double'),required=True);p.add_argument('--output',type=Path,required=True);p.add_argument('--seconds',type=float,default=165);p.add_argument('--per-query',type=float,default=.7);p.add_argument('--choices',type=int,default=4);p.add_argument('--offset',type=int,default=0);p.add_argument('--seed',type=int,default=1061)
    a=p.parse_args();assert 0<a.seconds<=170 and 0<a.per_query<=8 and 0<a.choices<=25 and 0<=a.offset<100;a.output=a.output.resolve();a.output.relative_to(HERE);a.output.mkdir(exist_ok=True)
    with (a.output/'writer.lock').open('a') as lock:
        fcntl.flock(lock,fcntl.LOCK_EX|fcntl.LOCK_NB);run(a)
