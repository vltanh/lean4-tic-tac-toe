"""Bounded exact replies for the early100 arrivals and the one virtual H8 book."""
if not __debug__:
    raise RuntimeError('Assertions required')
from pathlib import Path
import argparse
import json
import time
import engine
from pilot import X5,O4,BOARD,MASKS,choices,append
HERE=Path(__file__).resolve().parent

def run(a):
    report=json.loads((HERE/'expanded002/report.json').read_text());catalog=json.loads((HERE/'expanded002/catalog.json').read_text())
    if a.kind=='early100':
        base=X5|{100};o=O4|{24,81};targets={p:base|{p} for p in report['missing']['100']};assert len(targets)==18
    else:
        base=X5|{81,18};o=O4|{24,43,100};targets={p:base|{p} for p in BOARD-base-o};assert len(targets)==111
    masks=json.loads(MASKS.read_text())['masks']
    for family in catalog.values():
        for cert in family['entries'].values():masks.extend(cert[1])
    started=time.monotonic();entries=[];attempts=[]
    paths=[Path(__file__),HERE/'engine.py',HERE/'pilot.py',HERE/'native_finder.cpp',MASKS,HERE/'expanded002/report.json',HERE/'expanded002/catalog.json']
    pins={str(p.relative_to(engine.ROOT)):engine.meta(p) for p in paths}
    with engine.limits(),engine.source_runtime():
        with engine.Finder(masks,seed=a.seed,local_calls=2000000,options=768) as finder:
            for xp,x in sorted(targets.items()):
                solved=False
                for q in choices(x,o)[a.offset:a.offset+a.choices]:
                    if time.monotonic()-started>=a.seconds:break
                    cert=finder.fixed(x,o|{q},seconds=a.per_query,growth=24,nodes=600000,axes=(2,1,0),check=True)
                    row={'target':xp,'reply':q,'result':'POSITIVE' if cert else 'UNKNOWN','statistics':finder.statistics};attempts.append(row);append(a.output/'attempts.jsonl',row)
                    if cert is not None:
                        row={'target':xp,'x':sorted(x),'before_o':sorted(o),'reply':q,'certificate':cert,'fresh_public_actual_check':True};entries.append(row);append(a.output/'positives.jsonl',row);solved=True;break
                print(json.dumps({'kind':a.kind,'target':xp,'positive':solved,'covered':len(entries),'targets':len(targets)}),flush=True)
                if time.monotonic()-started>=a.seconds:break
    assert all(engine.meta(engine.ROOT/n)==pin for n,pin in pins.items())
    engine.atomic_json(a.output/'report.json',{'format':'OWN32-EXACT-TAIL-CANDIDATES-V1','candidate_only':True,'complete_source':False,'kind':a.kind,'base_x':sorted(base),'before_o':sorted(o),'targets':sorted(targets),'remaining':sorted(targets.keys()-{r['target'] for r in entries}),'entries':entries,'attempts':attempts,'bounded_misses_mean':'UNKNOWN','seconds':time.monotonic()-started,'proof_inputs':pins})

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--kind',choices=('early100','book81'),required=True);p.add_argument('--output',type=Path,required=True);p.add_argument('--seconds',type=float,default=165);p.add_argument('--per-query',type=float,default=1);p.add_argument('--choices',type=int,default=4);p.add_argument('--offset',type=int,default=0);p.add_argument('--seed',type=int,default=1301)
    a=p.parse_args();assert 0<a.seconds<=170 and 0<a.per_query<=8 and 0<a.choices<=20 and 0<=a.offset<100;a.output=a.output.resolve();a.output.relative_to(HERE);assert not a.output.exists();a.output.mkdir();run(a)
