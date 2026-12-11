"""Bounded original-only candidate fill with fresh actual staged admission."""
if not __debug__:raise RuntimeError('Assertions required')
from collections import Counter
from pathlib import Path
import argparse,importlib.util,json,os,random,time
from common import d,engine,encoded
import grouped as g
import marking_finite as marking
s=d.s

def main():
    p=argparse.ArgumentParser();p.add_argument('--out',type=Path,required=True)
    p.add_argument('--resume',type=Path,action='append',default=[])
    p.add_argument('--groups',default='');p.add_argument('--seconds',type=float,default=170)
    p.add_argument('--query-seconds',type=float,default=4);p.add_argument('--options',type=int,default=64)
    p.add_argument('--growth',type=int,default=2);p.add_argument('--local-calls',type=int,default=100000)
    p.add_argument('--replies',type=int,default=8);p.add_argument('--offset',type=int,default=0)
    p.add_argument('--nodes',type=int,default=150000);p.add_argument('--seed',type=int,default=1009001)
    a=p.parse_args();assert 0<a.seconds<=180 and 0<a.query_seconds<=12
    out=a.out.resolve();assert out.parent==d.HERE and not out.exists();out.mkdir()
    groups=g.groups();selected=a.groups.split(',')if a.groups else sorted(groups)
    assert len(set(selected))==len(selected)and set(selected)<=set(groups)
    pool_path=d.HERE.parents[1]/'peer_early0_special100/masks001.json'
    pool=set(d.read(pool_path)['masks']);global_rows={}
    for frame in groups.values():
        for row in frame['rows']:global_rows.setdefault(encoded(row),row);pool.update(row[2])
    resumed={}
    resume_paths=[]
    for folder in a.resume:
        for path in sorted(folder.glob('*/table.json')):
            raw=d.read(path);tag=raw['group'];assert tag in groups
            assert raw['candidate_only']is True and raw['complete_source']is False
            assert raw['base']==sorted(groups[tag]['base'])and raw['before']==sorted(groups[tag]['before'])
            assert raw['roots']==[sorted(x)for x in groups[tag]['roots']]
            resumed.setdefault(tag,[]).extend(raw['supports']);resume_paths.append(path)
            for row in raw['supports']:global_rows.setdefault(encoded(row),row);pool.update(row[2])
    bound_path=d.ROOT/'exploration/recovered_last4_early104/diagnosis/bounds.py'
    spec=importlib.util.spec_from_file_location('_actual100_h9_bounds',bound_path)
    bounds=importlib.util.module_from_spec(spec);spec.loader.exec_module(bounds)
    paths=[Path(__file__),d.HERE/'grouped.py',d.HERE/'domains.py',d.HERE/'common.py',
           d.HERE/'marking_finite.py',d.HERE/'engine/engine.py',d.HERE/'engine/native_finder.cpp',
           d.SEED,g.PLAN,pool_path,*resume_paths]
    inputs={str(path.resolve().relative_to(d.ROOT)):d.meta(path)for path in paths}
    inputs.update(s.code_inputs());inputs.update(marking.inputs());inputs.update(bounds.inputs())
    inputs[str((bound_path.parent/'verified_bounds.json').relative_to(d.ROOT))]=d.meta(bound_path.parent/'verified_bounds.json')
    marking.build();engine.build();started=time.monotonic();search_used=0.0;summary={}
    before_runtime=s.runtime.state()
    with s.runtime.bounded_runtime(),engine.Finder(pool,seed=a.seed,options=a.options,local_calls=a.local_calls)as finder:
        for tag in selected:
            frame=groups[tag];roots,before,base=frame['roots'],frame['before'],frame['base']
            folder=out/tag;folder.mkdir();stats=Counter();queries=[]
            with marking.Coverage(base,before,roots)as cover:
                def save():
                    cov,count=cover.copy()
                    table={'candidate_only':True,'complete_source':False,'group':tag,'base':sorted(base),
                           'before':sorted(before),'roots':[sorted(x)for x in roots],
                           'supports':list(cover.rows),'coverage':cov}
                    engine.atomic_json(folder/'table.json',table)
                    report={'candidate_only':True,'complete_source':False,'group':tag,'required':len(roots),
                            'covered':count,'originals':len(cover.rows),'remaining':[i for i,t in enumerate(cov)if not t],
                            'stats':dict(stats),'queries':queries,'inputs':inputs,'search_seconds':search_used,
                            'configuration':{k:str(v)if isinstance(v,Path)else[str(t)for t in v]if k=='resume'else v for k,v in vars(a).items()}}
                    engine.atomic_json(folder/'report.json',report);summary[tag]={k:report[k]for k in('required','covered','originals','remaining','stats')}
                    engine.atomic_json(out/'report.json',{'candidate_only':True,'complete_source':False,
                        'groups':summary,'inputs':inputs,'seconds':time.monotonic()-started,'search_seconds':search_used})
                    return report
                def admit(row,origin,extra=None):
                    ticket=cover.probe(row)
                    if not ticket['gain']:cover.discard(ticket);return False
                    try:cover.check(ticket,extra)
                    except AssertionError:
                        stats['actual_rejected']+=1;cover.discard(ticket);return False
                    except BaseException:cover.discard(ticket);raise
                    record={'candidate_only':True,'public_checked':True,'group':tag,'index':ticket['witness'],
                            'x':sorted(roots[ticket['witness']]),'row':ticket['row'],
                            'row_sha256':ticket['row_sha256'],'origin':origin}
                    with(folder/'positive.jsonl').open('ab')as stream:stream.write(encoded(record));stream.flush();os.fsync(stream.fileno())
                    cover.commit(ticket);global_rows.setdefault(encoded(ticket['row']),ticket['row']);stats['originals']+=1;return True
                rows=resumed.get(tag,[])+[row for row in global_rows.values()if before<set(row[0])and len(set(row[0])-before)==1 and not base&set(row[0])]
                seen=set()
                for row in rows:
                    stamp=encoded(row)
                    if stamp in seen:continue
                    seen.add(stamp);admit(row,{'kind':'fresh_original_reuse'})
                save();print(json.dumps({'group':tag,'phase':'seed','covered':cover.copy()[1],'total':len(roots)}),flush=True)
                caps={q:tuple(bounds.capacity(before|{q},axis,base)for axis in range(3))for q in d.BOARD-base-before}
                order=list(range(len(roots)));random.Random(a.seed).shuffle(order);order.sort(key=lambda i:0 if cover.flags[i]else 1)
                for index in order:
                    if cover.get(index):continue
                    x=roots[index];holes=d.status(x,before)['holes'];choices=[]
                    for q in holes or sorted(d.BOARD-x-before):
                        lower=caps[q];axes=tuple(sorted((axis for axis in range(3)if lower[axis]<=107),key=lambda axis:(lower[axis],axis)))
                        if axes:choices.append((min(lower),q,axes))
                    choices.sort();choices=choices if holes else choices[a.offset:a.offset+a.replies]
                    for _,q,axes in choices:
                        left=a.seconds-search_used
                        if left<.1:break
                        tick=time.monotonic()
                        cert=finder.fixed(x,before|{q},seconds=min(a.query_seconds,left),growth=a.growth,nodes=a.nodes,axes=axes)
                        search_used+=time.monotonic()-tick;stats['native_queries']+=1
                        queries.append({'index':index,'reply':q,'positive':cert is not None,'statistics':dict(finder.statistics)})
                        if cert is None:continue
                        assert admit([sorted(before|{q}),cert[0],cert[1]],{'kind':'native','index':index},index)
                        stats['native_positive']+=1;save()
                        print(json.dumps({'group':tag,'index':index,'reply':q,'covered':cover.copy()[1],'total':len(roots),'search_seconds':round(search_used,2)}),flush=True)
                        break
                    if search_used>=a.seconds:break
                report=save();print(json.dumps({'group':tag,'phase':'done','covered':report['covered'],'total':report['required'],'queries':stats['native_queries']}),flush=True)
            s.runtime.collect_and_check()
            if search_used>=a.seconds:break
    assert s.runtime.state()==before_runtime
    assert all(d.meta(d.ROOT/name)==pin for name,pin in inputs.items())
    print(json.dumps({'groups':summary,'seconds':time.monotonic()-started,'search_seconds':search_used}),flush=True)
if __name__=='__main__':main()
