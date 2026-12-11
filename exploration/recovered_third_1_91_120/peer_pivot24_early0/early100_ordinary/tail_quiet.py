"""Bounded quiet-tail search from immutable original allocations.

Old rows rebuild candidate matching coverage only. Every new row receives
actual public checks before its durable journal and staged native commit.
The independent complete source gate remains the only proof boundary.
"""
if not __debug__:raise RuntimeError('Assertions required')
from collections import Counter
from pathlib import Path
import argparse
import fcntl
import json
import time
import fill as w
r,d=w.r,w.d
f=d.Frame("early100")
HERE=Path(__file__).resolve().parent

def run(a):
    baseline=a.baseline.resolve();baseline.relative_to(d.ROOT)
    manifest=r.read(baseline/'manifest.json')
    assert manifest['candidate_only'] is True and manifest['complete_source'] is False
    for name,pin in manifest['files'].items():
        assert Path(name).name == name and r.meta(baseline/name) == pin
    table=r.read(baseline/'table.json')
    assert table['frame'] == f.record() and table['candidate_only'] is True and table['complete_source'] is False
    rows=[r.normalize(f,row) for row in table['supports']]
    paths=[Path(__file__),HERE/'fill.py',HERE/'coverage.py',HERE/'engine/engine.py',
           HERE/'engine/native_finder.cpp',baseline/'manifest.json',baseline/'table.json',*a.masks]
    pins={**r.inputs(),**w.native_inputs(),**{r.relative(p):r.meta(p) for p in paths}}
    identity={'frame':f.record(),'inputs':pins}
    a.output.mkdir(parents=True,exist_ok=True)
    lock=(a.output/'writer.lock').open('ab');fcntl.flock(lock,fcntl.LOCK_EX|fcntl.LOCK_NB)
    if (a.output/'inputs.json').exists():assert r.read(a.output/'inputs.json') == identity
    else:r.atomic(a.output/'inputs.json',identity,immutable=True)
    saved=r.journal(a.output/'positive.jsonl',truncate=True);history=r.journal(a.output/'attempts.jsonl',truncate=True)
    attempts=Counter()
    for item in history:
        assert item['x'] == sorted(f.decode(item['index'])) and item['result'] in ('POSITIVE','UNKNOWN')
        attempts[item['index']] += 1
    masks={h for row in rows for h in row[2]}
    for p in a.masks:masks.update(w.catalog.mask_values(r.read(p)))
    w.engine.build();started=time.monotonic();before=r.runtime.state();ready=stopped=False
    supports=[];queries=positive=0;stats=Counter()
    with w.Coverage(f) as cover:
        try:
            with r.runtime.bounded_runtime(),r.deadline(a.seconds):
                supports=cover.reconstruct(rows,fresh=False)
                _,initial=cover.copy();assert initial == table['covered']
                for record in saved:
                    assert record['candidate_only'] is True and record['public_checked'] is True
                    assert record['witness_x'] == sorted(f.decode(record['witness']))
                    row=r.normalize(f,record['row']);ticket=cover.probe(row)
                    if not ticket['gain']:cover.discard(ticket);continue
                    cover.check(ticket)
                    with r.commit_section():
                        token=cover.commit(ticket);supports.append(row);assert token == len(supports)
                ready=True
                tokens,_=cover.copy();agenda=[i for i,t in enumerate(tokens) if not t and cover.flags[i] == 0]
                agenda.sort(key=lambda i:(attempts[i],(i*7919+a.seed*15259)%f.total))
                masks|={h for row in supports for h in row[2]}
                with w.engine.Finder(sorted(masks),seed=a.seed,local_calls=a.local_calls,options=a.options) as finder:
                    for index in agenda:
                        if queries >= a.queries:break
                        if cover.get(index):continue
                        x=f.decode(index);choices=f.replies(x)
                        q=choices[(attempts[index]+a.reply_offset)%min(10,len(choices))]
                        cert=finder.fixed(x,f.before|{q},seconds=a.per_query,growth=a.growth,
                                          nodes=a.nodes,axes=tuple(a.axes),check=False)
                        event={'index':index,'x':sorted(x),'reply':q,'result':'UNKNOWN',
                               'statistics':dict(finder.statistics)}
                        if cert is not None:
                            r.check_certificate(x,f.before|{q},cert)
                            row=[sorted(f.before|{q}),*cert];ticket=cover.probe(row)
                            assert ticket['gain'] > 0
                            cover.check(ticket)
                            record={'candidate_only':True,'public_checked':True,'row':row,
                                    'query_index':index,'query_x':sorted(x),
                                    'witness':ticket['witness'],'witness_x':sorted(f.decode(ticket['witness']))}
                            with r.commit_section():
                                r.append(a.output/'positive.jsonl',record)
                                token=cover.commit(ticket);supports.append(row);assert token == len(supports)
                                stats['new_gain'] += ticket['gain'];positive += 1
                                event['result']='POSITIVE';r.append(a.output/'attempts.jsonl',event)
                                attempts[index] += 1;queries += 1
                        else:
                            with r.commit_section():
                                r.append(a.output/'attempts.jsonl',event);attempts[index] += 1;queries += 1
                        if queries%16 == 0:
                            _,count=cover.copy()
                            print(json.dumps({'phase':'native','covered':count,'queries':queries,
                                              'positive':positive,**r.runtime.collect_and_check()}),flush=True)
        except r.BudgetStop:stopped=True
        finally:
            assert r.runtime.state() == before
            assert all(r.meta(d.ROOT/name) == pin for name,pin in pins.items())
            if ready:
                tokens,count=cover.copy();parent=a.output/'snapshots';parent.mkdir(exist_ok=True);number=1
                while (parent/f'pass{number:03d}').exists():number += 1
                folder=parent/f'pass{number:03d}';folder.mkdir()
                r.atomic(folder/'table.json',{'candidate_only':True,'complete_source':False,'frame':f.record(),
                                             'covered':count,'supports':supports,'inputs':pins},immutable=True)
                w.write_bytes(folder/'table.coverage',w.little_endian(tokens));w.write_bytes(folder/'classification.bin',cover.flags)
                report={'candidate_only':True,'complete_source':False,'covered':count,'quiet_missing':sum(not t and f == 0 for t,f in zip(tokens,cover.flags)),
                        'forced_missing':sum(not t and f == 2 for t,f in zip(tokens,cover.flags)),
                        'retained_originals':len(supports),'queries':queries,'positive_queries':positive,
                        'budget_stopped':stopped,'old_originals_cold_replayed':False,'saved_selectors_used':False,
                        'new_originals_fresh_public_checked':True,'seconds':time.monotonic()-started,'inputs':pins,
                        'parameters':{k:getattr(a,k) for k in ('seed','growth','nodes','options','axes','reply_offset','per_query','local_calls')}}
                r.atomic(folder/'report.json',report,immutable=True)
                r.atomic(folder/'manifest.json',{'candidate_only':True,'complete_source':False,
                         'files':{n:r.meta(folder/n) for n in ('table.json','table.coverage','classification.bin','report.json')}},immutable=True)
                r.atomic(a.output/'latest.json',{'snapshot':r.relative(folder),'manifest':r.meta(folder/'manifest.json')})
                print(json.dumps({k:v for k,v in report.items() if k != 'inputs'},sort_keys=True),flush=True)
            else:print(json.dumps({'phase':'interrupted_reconstruction','previous_latest_preserved':True}),flush=True)

if __name__ == '__main__':
    p=argparse.ArgumentParser();p.add_argument('--baseline',type=Path,required=True);p.add_argument('--output',type=Path,required=True)
    p.add_argument('--masks',type=Path,action='append',default=[]);p.add_argument('--seconds',type=float,default=170)
    p.add_argument('--queries',type=int,default=256);p.add_argument('--per-query',type=float,default=4)
    p.add_argument('--growth',type=int,default=16);p.add_argument('--options',type=int,default=512)
    p.add_argument('--local-calls',type=int,default=200000);p.add_argument('--nodes',type=int,default=1000000)
    p.add_argument('--axes',type=int,nargs='+',default=[0,1,2]);p.add_argument('--reply-offset',type=int,default=0)
    p.add_argument('--seed',type=int,default=911);a=p.parse_args()
    assert 0<a.seconds<=170 and 0<a.per_query<=12 and 0<a.queries<=1024 and 0<=a.reply_offset<10
    assert a.axes and len(a.axes)==len(set(a.axes)) and set(a.axes)<={0,1,2}
    a.output=a.output.resolve();a.output.relative_to(d.ROOT);a.masks=[p.resolve() for p in a.masks];run(a)
