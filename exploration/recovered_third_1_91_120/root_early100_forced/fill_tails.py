"""Capacity-ranked bounded pure H8 searches for the seven shadow gaps."""
if not __debug__:
    raise RuntimeError('Assertions required')
from pathlib import Path
import argparse
import importlib.util
import json
import time
from shadow_books import HERE,ROOT,SOURCE,d,e,TARGETS

def run(a):
    source=HERE/'shadows001/report.json'
    raw=json.loads(source.read_text());entries=raw['entries']
    tasks_path=SOURCE/'root_forced_tasks.json';tasks=json.loads(tasks_path.read_text())
    assert tasks['indices']==list(TARGETS)
    frame=d.Frame('early100')
    for task in tasks['tasks']:
        h,node=entries[str(task['index'])]
        assert node['x']==task['x7'] and node['o']==task['o7'] and h==task['reply']
        assert sorted(set(range(125))-set(node['x'])-set(node['o']))==task['next_X']
    path=ROOT/'exploration/recovered_last4_early104/diagnosis/bounds.py'
    spec=importlib.util.spec_from_file_location('_root_forced100_bounds',path)
    bounds=importlib.util.module_from_spec(spec);spec.loader.exec_module(bounds)
    snapshot=SOURCE/'neighbors002/table.json';table=json.loads(snapshot.read_text())
    masks=[h for row in table['supports'] for h in row[2]]
    masks += [h for q,node in entries.values() for reply,cert in node['book'].values() for h in cert[1]]
    paths=[Path(__file__),HERE/'shadow_books.py',Path(e.__file__),Path(e.__file__).parent/'native_finder.cpp',
           source,tasks_path,snapshot,path]
    pins={str(p.relative_to(ROOT)):e.meta(p) for p in paths};pins.update(bounds.inputs())
    pin_path=path.parent/'verified_bounds.json';pins[str(pin_path.relative_to(ROOT))]=e.meta(pin_path)
    attempts=[];started=time.monotonic()
    with e.limits(),e.source_runtime(),e.Finder(masks,seed=a.seed,local_calls=3000000,options=1024) as finder:
        for index in TARGETS:
            h,node=entries[str(index)];x7,o7=frozenset(node['x']),frozenset(node['o'])
            for xp in list(node['unknown']):
                xx=x7|{xp};forced=d.status(xx,o7)['holes'];assert len(forced)<=1
                choices=[r for r in bounds.rank(xx,o7) if r['axes'] and (not forced or r['reply'] in forced)]
                for row in choices[a.offset:a.offset+a.choices]:
                    if time.monotonic()-started>=a.seconds:break
                    q=row['reply'];axes=tuple(sorted(row['axes'],key=lambda axis:row['lower'][axis]))
                    cert=finder.fixed(xx,o7|{q},seconds=a.per_query,growth=64,nodes=1500000,axes=axes,check=True)
                    attempt={'parent':index,'xp':xp,'reply':q,'axes':axes,'result':'POSITIVE' if cert else 'UNKNOWN','statistics':dict(finder.statistics)}
                    attempts.append(attempt)
                    with (a.output/'attempts.jsonl').open('a') as f:f.write(json.dumps(attempt,sort_keys=True)+'\n')
                    if cert is not None:
                        node['book'][str(xp)]=[q,cert];node['unknown'].remove(xp)
                        e.atomic_json(a.output/f'parent{index}.json',{'candidate_only':True,'complete_source':False,'entry':[h,node]})
                        print(json.dumps({'parent':index,'xp':xp,'reply':q,'remaining':node['unknown']}),flush=True)
                        break
                if time.monotonic()-started>=a.seconds:break
            if time.monotonic()-started>=a.seconds:break
    assert all(e.meta(ROOT/n)==pin for n,pin in pins.items())
    report={'candidate_only':True,'complete_source':False,'frame':frame.record(),'entries':entries,
            'unknown':{i:r[1]['unknown'] for i,r in entries.items() if r[1]['unknown']},
            'attempts':attempts,'bounded_misses_mean':'UNKNOWN','proof_inputs':pins,'seconds':time.monotonic()-started}
    e.atomic_json(a.output/'report.json',report)
    print(json.dumps({'unknown':report['unknown'],'seconds':report['seconds']}),flush=True)

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--output',type=Path,required=True)
    p.add_argument('--seconds',type=float,default=165);p.add_argument('--per-query',type=float,default=2)
    p.add_argument('--choices',type=int,default=12);p.add_argument('--offset',type=int,default=0);p.add_argument('--seed',type=int,default=5017)
    a=p.parse_args();assert 0<a.seconds<=170 and 0<a.per_query<=10 and 0<a.choices<=30
    a.output=a.output.resolve();assert a.output.parent==HERE and not a.output.exists();a.output.mkdir();run(a)
