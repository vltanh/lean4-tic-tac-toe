"""Bounded, freshly admitted H8 candidates for the one fixed O7 book."""
if not __debug__:raise RuntimeError('Assertions required')
from collections import Counter
from pathlib import Path
import argparse,importlib.util,json,os,random,time
from common import d,engine,encoded
import marking_finite as marking
s=d.s

def main():
    p=argparse.ArgumentParser();p.add_argument('--out',type=Path,required=True)
    p.add_argument('--resume',type=Path,action='append',default=[]);p.add_argument('--seconds',type=float,default=170)
    p.add_argument('--query-seconds',type=float,default=4);p.add_argument('--growth',type=int,default=2)
    p.add_argument('--options',type=int,default=64);p.add_argument('--local-calls',type=int,default=100000)
    p.add_argument('--replies',type=int,default=10);p.add_argument('--offset',type=int,default=0)
    p.add_argument('--nodes',type=int,default=200000);p.add_argument('--seed',type=int,default=170801)
    a=p.parse_args();assert 0<a.seconds<=180 and 0<a.query_seconds<=12
    out=a.out.resolve();assert out.parent==d.HERE and not out.exists();out.mkdir()
    plan_path=d.HERE/'projection001/plan.json';plan=d.read(plan_path);q7=plan['reply'];before=d.BEFORE|{q7}
    assert plan['index']==d.INDEX and plan['node']['x']==sorted(d.X)and plan['node']['o']==sorted(before)
    variables=sorted(d.BOARD-d.X-before);assert len(variables)==111
    roots=tuple(d.X|{p}for p in variables);initial=[]
    for xp,(q,cert)in plan['node']['book'].items():
        assert int(xp)in variables;s.flat(cert);initial.append([sorted(before|{q}),cert[0],cert[1]])
    for path in a.resume:
        raw=d.read(path);assert raw['candidate_only']is True and raw['complete_source']is False
        assert raw['x7']==sorted(d.X)and raw['o7']==sorted(before)and raw['variables']==variables
        initial.extend(raw['supports'])
    pool_path=d.HERE.parents[1]/'peer_early0_special100/masks001.json'
    hint_path=d.HERE.parent/'actual100_tail_books/mask_exports/tail001.json'
    pool=set(d.read(pool_path)['masks'])|set(d.read(hint_path)['masks'])
    rows,_=d.seed()
    for row in rows+initial:pool.update(row[2])
    bound_path=d.ROOT/'exploration/recovered_last4_early104/diagnosis/bounds.py'
    spec=importlib.util.spec_from_file_location('_ordinary170_bounds',bound_path);bounds=importlib.util.module_from_spec(spec);spec.loader.exec_module(bounds)
    paths=[Path(__file__),d.HERE/'domains.py',d.HERE/'common.py',d.HERE/'marking_finite.py',
           d.HERE/'engine/engine.py',d.HERE/'engine/native_finder.cpp',plan_path,pool_path,hint_path,
           d.SNAPSHOT/'table.json',d.SNAPSHOT/'table.coverage',d.SNAPSHOT/'manifest.json',*a.resume]
    inputs={**s.code_inputs(),**{str(path.resolve().relative_to(d.ROOT)):d.meta(path)for path in paths},
            **marking.inputs(),**bounds.inputs(),str((bound_path.parent/'verified_bounds.json').relative_to(d.ROOT)):d.meta(bound_path.parent/'verified_bounds.json')}
    marking.build();engine.build();started=time.monotonic();search=0.0;stats=Counter();queries=[];old=s.runtime.state()
    with s.runtime.bounded_runtime(),marking.Coverage(d.X,before,roots)as cover:
        def save():
            cov,count=cover.copy()
            table={'candidate_only':True,'complete_source':False,'index':d.INDEX,'reply':q7,'x7':sorted(d.X),
                   'o7':sorted(before),'variables':variables,'supports':cover.rows,'coverage':cov}
            s.atomic(out/'table.json',table)
            report={'candidate_only':True,'complete_source':False,'covered':count,'total':111,'originals':len(cover.rows),
                    'unknown_X8':[variables[i]for i,t in enumerate(cov)if not t],'stats':dict(stats),'queries':queries,
                    'inputs':inputs,'seconds':time.monotonic()-started,'search_seconds':search,
                    'parameters':{k:str(v)if isinstance(v,Path)else[str(t)for t in v]if k=='resume'else v for k,v in vars(a).items()}}
            s.atomic(out/'report.json',report);return report
        def admit(row,origin,extra=None):
            ticket=cover.probe(row)
            if not ticket['gain']:cover.discard(ticket);return False
            try:cover.check(ticket,extra)
            except AssertionError:cover.discard(ticket);stats['actual_rejected']+=1;return False
            except BaseException:cover.discard(ticket);raise
            record={'candidate_only':True,'public_checked':True,'index':ticket['witness'],'x8':sorted(roots[ticket['witness']]),
                    'row':ticket['row'],'row_sha256':ticket['row_sha256'],'origin':origin}
            with(out/'positive.jsonl').open('ab')as f:f.write(encoded(record));f.flush();os.fsync(f.fileno())
            cover.commit(ticket);stats['originals']+=1;return True
        seen=set()
        for row in initial:
            stamp=encoded(row)
            if stamp in seen:continue
            seen.add(stamp);admit(row,{'kind':'fresh_original_reconstruction'})
        save();print(json.dumps({'phase':'seed','covered':cover.copy()[1],'total':111}),flush=True)
        capacities={q:tuple(bounds.capacity(before|{q},axis,d.X)for axis in range(3))for q in d.BOARD-d.X-before}
        with engine.Finder(pool,seed=a.seed,options=a.options,local_calls=a.local_calls)as finder:
            order=list(range(111));random.Random(a.seed).shuffle(order);order.sort(key=lambda i:0 if cover.flags[i]else 1)
            for i in order:
                if cover.get(i):continue
                x=roots[i];holes=d.status(x,before)['holes'];choices=[]
                for q in holes or sorted(d.BOARD-x-before):
                    lower=capacities[q];axes=tuple(sorted((a for a in range(3)if lower[a]<=109),key=lambda a:(lower[a],a)))
                    if axes:choices.append((min(lower),q,axes))
                choices.sort();choices=choices if holes else choices[a.offset:a.offset+a.replies]
                for _,q,axes in choices:
                    left=a.seconds-search
                    if left<.1:break
                    tick=time.monotonic();cert=finder.fixed(x,before|{q},seconds=min(a.query_seconds,left),growth=a.growth,nodes=a.nodes,axes=axes)
                    search+=time.monotonic()-tick;stats['native_queries']+=1
                    queries.append({'xp8':variables[i],'reply':q,'positive':cert is not None,'statistics':dict(finder.statistics)})
                    if cert is None:continue
                    assert admit([sorted(before|{q}),cert[0],cert[1]],{'kind':'native','xp8':variables[i]},i)
                    stats['native_positive']+=1;save();print(json.dumps({'xp8':variables[i],'reply':q,'covered':cover.copy()[1],'search_seconds':round(search,3)}),flush=True);break
                if search>=a.seconds:break
        report=save();s.runtime.collect_and_check()
    assert s.runtime.state()==old and all(d.meta(d.ROOT/key)==pin for key,pin in inputs.items())
    print(json.dumps({k:v for k,v in report.items()if k not in('inputs','queries','parameters')},sort_keys=True),flush=True)
if __name__=='__main__':main()
