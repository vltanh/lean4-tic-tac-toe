"""Bounded literal H6 candidates; a miss means UNKNOWN, never a game loss."""
if not __debug__:
    raise RuntimeError('Assertions required')
from pathlib import Path
from collections import Counter
import argparse
import fcntl
import json
import time
import engine

HERE = Path(__file__).resolve().parent
BOARD = frozenset(range(125))
X5 = frozenset((1,32,91,120,124))
O4 = frozenset((0,31,33,62))
MASKS = engine.ROOT/'exploration/recovered_next_global/owned124_work/peer_early104/mask_pool002.json'

def lines():
    result=set()
    for a in BOARD:
        aa=(a//25,a//5%5,a%5)
        for b in range(a+1,125):
            bb=(b//25,b//5%5,b%5)
            delta=tuple(v-u for u,v in zip(aa,bb))
            if all(v in (-4,0,4) for v in delta):
                result.add(frozenset(sum((aa[j]+t*delta[j]//4)*w for j,w in enumerate((25,5,1))) for t in range(5)))
    assert len(result)==109
    return result

LINES=lines()

def choices(x,o):
    live=[line for line in LINES if not line&o]
    assert not any(line<=x for line in live)
    holes={next(iter(line-x)) for line in live if len(line&x)==4}
    if holes:
        assert len(holes)==1
        return sorted(holes)
    return sorted(BOARD-x-o,key=lambda q:(
        -sum((len(line&x)+1)**3 for line in live if q in line),
        q not in (10,50,122,20,100,24,4),q))

def append(path,row):
    with path.open('a') as stream:
        stream.write(json.dumps(row,sort_keys=True,separators=(',',':'))+'\n')
        stream.flush()

def run(a):
    assert a.reply in BOARD-X5-O4
    o=O4|{a.reply}
    masks=json.loads(MASKS.read_text())['masks']
    pins={str(p.relative_to(engine.ROOT)):engine.meta(p) for p in (Path(__file__),HERE/'engine.py',HERE/'native_finder.cpp',MASKS)}
    prior=[]
    if (a.output/'positives.jsonl').exists():
        prior=[json.loads(line) for line in (a.output/'positives.jsonl').read_text().splitlines() if line]
    found={row['xp']:row for row in prior}
    assert set(found)<=BOARD-X5-o and len(found)==len(prior)
    agenda=sorted(BOARD-X5-o-set(found),key=lambda p:(p not in (4,20,30,34,90,93,94,100,121,122,123),p))
    started=time.monotonic();queries=0;unknown=[]
    engine.build()
    with engine.limits(),engine.source_runtime():
        for row in prior:
            assert row['reply'] in BOARD-(X5|{row['xp']})-o
            engine.check_certificate(X5|{row['xp']},o|{row['reply']},row['certificate'])
        with engine.Finder(masks,seed=a.seed,local_calls=750000,options=384) as finder:
            for xp in agenda:
                if time.monotonic()-started>=a.seconds:break
                x=X5|{xp};ok=False
                ranked=choices(x,o)
                for q in ranked[a.offset:a.offset+a.choices]:
                    if time.monotonic()-started>=a.seconds:break
                    cert=finder.fixed(x,o|{q},seconds=a.per_query,growth=8,nodes=200000,axes=(0,1,2),check=True)
                    queries+=1
                    append(a.output/'attempts.jsonl',{'xp':xp,'reply':q,'result':'POSITIVE' if cert else 'UNKNOWN','statistics':finder.statistics})
                    if cert is not None:
                        row={'xp':xp,'x6':sorted(x),'before_o5':sorted(o),'reply':q,'certificate':cert,'fresh_public_actual_check':True}
                        append(a.output/'positives.jsonl',row);found[xp]=row;ok=True;break
                if not ok:unknown.append(xp)
                print(json.dumps({'O5':a.reply,'X6':xp,'positive':ok,'covered':len(found),'targets':115}),flush=True)
    assert all(engine.meta(engine.ROOT/n)==p for n,p in pins.items())
    report={'format':'THIRD-1-91-120-OWN32-LITERAL-CANDIDATES-V1','candidate_only':True,'complete_source':False,'x5':sorted(X5),'before_o4':sorted(O4),'O5':a.reply,'targets':115,'positive_H6':len(found),'remaining_H6':sorted(BOARD-X5-o-set(found)),'new_queries':queries,'bounded_misses_mean':'UNKNOWN','entries':[found[k] for k in sorted(found)],'proof_inputs':pins,'seconds':time.monotonic()-started}
    i=1
    while (a.output/f'report{i:03d}.json').exists():i+=1
    engine.atomic_json(a.output/f'report{i:03d}.json',report)
    print(json.dumps({k:v for k,v in report.items() if k not in ('entries','proof_inputs','remaining_H6')}),flush=True)

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--reply',type=int,required=True);p.add_argument('--output',type=Path,required=True)
    p.add_argument('--seconds',type=float,default=120);p.add_argument('--per-query',type=float,default=.5);p.add_argument('--choices',type=int,default=4);p.add_argument('--offset',type=int,default=0);p.add_argument('--seed',type=int,default=1031)
    a=p.parse_args();assert 0<a.seconds<=170 and 0<a.per_query<=5 and 0<a.choices<=20 and 0<=a.offset<100
    a.output=a.output.resolve();a.output.relative_to(HERE);a.output.mkdir(exist_ok=True)
    with (a.output/'writer.lock').open('a') as lock:
        fcntl.flock(lock,fcntl.LOCK_EX|fcntl.LOCK_NB);run(a)
