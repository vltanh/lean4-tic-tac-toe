"""Bounded H8 leaves for the two remaining ordinary early100 response books."""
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
    q7=a.reply_o7;base=X5|{100,a.target};o=O4|{24,81,q7};targets=BOARD-base-o
    assert len(base)==len(o)==7 and len(targets)==111 and not base&o
    cp=HERE/'tails_expanded001/catalog.json';rp=HERE/'tail_repairs001/report.json';catalog=json.loads(cp.read_text());repairs=json.loads(rp.read_text())
    masks=json.loads(MASKS.read_text())['masks']
    for family in catalog.values():
        for row in family['entries'].values():masks.extend(row['certificate'][1])
    for row in repairs['entries']:masks.extend(row['certificate'][1])
    paths=[Path(__file__),HERE/'engine.py',HERE/'pilot.py',HERE/'native_finder.cpp',MASKS,cp,rp]
    pins={str(p.relative_to(engine.ROOT)):engine.meta(p) for p in paths};started=time.monotonic();entries=[];attempts=[]
    with engine.limits(),engine.source_runtime():
        with engine.Finder(masks,seed=a.seed,local_calls=2500000,options=768) as finder:
            for xp in sorted(targets):
                x=base|{xp};solved=False
                for q in choices(x,o)[:4]:
                    if time.monotonic()-started>=165:break
                    cert=finder.fixed(x,o|{q},seconds=.5,growth=32,nodes=750000,axes=(0,1,2),check=True)
                    row={'target':xp,'reply':q,'result':'POSITIVE' if cert else 'UNKNOWN','statistics':finder.statistics};attempts.append(row);append(a.output/'attempts.jsonl',row)
                    if cert is not None:
                        row={'target':xp,'x8':sorted(x),'before_o7':sorted(o),'reply':q,'certificate':cert,'fresh_public_actual_check':True};entries.append(row);append(a.output/'positives.jsonl',row);solved=True;break
                print(json.dumps({'early100_cell':a.target,'X8':xp,'positive':solved,'covered':len(entries),'total':111}),flush=True)
                if time.monotonic()-started>=165:break
    assert all(engine.meta(engine.ROOT/n)==pin for n,pin in pins.items())
    engine.atomic_json(a.output/'report.json',{'format':'OWN32-EARLY100-BOOK-CANDIDATES-V1','candidate_only':True,'complete_source':False,'early100_cell':a.target,'reply_o7':q7,'base_x7':sorted(base),'before_o7':sorted(o),'targets':sorted(targets),'remaining':sorted(targets-{r['target'] for r in entries}),'entries':entries,'attempts':attempts,'bounded_misses_mean':'UNKNOWN','seconds':time.monotonic()-started,'proof_inputs':pins})

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--target',type=int,choices=(17,121),required=True);p.add_argument('--output',type=Path,required=True);p.add_argument('--seed',type=int,default=1429);p.add_argument('--reply-o7',type=int,default=104)
    a=p.parse_args();a.output=a.output.resolve();a.output.relative_to(HERE);assert not a.output.exists();a.output.mkdir();run(a)
