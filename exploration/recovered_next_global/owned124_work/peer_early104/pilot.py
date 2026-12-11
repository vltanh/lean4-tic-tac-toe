"""Bounded actual-board residual probes; UNKNOWN is not a loss result."""
if not __debug__:
    raise RuntimeError('Assertions required')
from array import array
from collections import Counter
from pathlib import Path
import argparse
import fcntl
import gc
import importlib.util
import json
import sys
import time
import common_v2 as r
d=r.d
HERE=Path(__file__).resolve().parent
spec=importlib.util.spec_from_file_location('owned124_early104_candidate_engine',HERE/'engine/engine.py')
engine=importlib.util.module_from_spec(spec);sys.modules[spec.name]=engine;spec.loader.exec_module(engine)


def mask_hints(paths):
    masks=set()
    for path in paths:
        table=r.read(path)
        if isinstance(table.get('masks'),list):
            masks.update(m for m in table['masks'] if type(m)is int and 0<=m<1<<25)
        for row in table.get('supports',[]):
            assert r.flat(row[1:])
            masks.update(row[2])
    return sorted(masks)


def main(a):
    started=time.monotonic();assert not a.output.exists();a.output.mkdir(parents=True)
    table=r.read(a.snapshot/'table.json');manifest=r.read(a.snapshot/'manifest.json')
    assert table['frame']==d.frame() and table['candidate_only']is True
    for name,pin in manifest['files'].items():assert r.meta(a.snapshot/name)==pin
    tokens=array('I');tokens.frombytes((a.snapshot/'table.coverage').read_bytes())
    if sys.byteorder!='little':tokens.byteswap()
    assert len(tokens)==d.TOTAL and max(tokens)<=len(table['supports'])
    geometry=r.read(HERE/'geometry_assessment.json')
    forced=[e for e in geometry['forced_roots'] if not tokens[e['index']]]
    fork=[e['index'] for e in geometry['quiet_forks'] if not tokens[e['index']]]
    forced_choices=[];used_holes=set()
    for row in forced:
        if row['reply'] not in used_holes:
            used_holes.add(row['reply']);forced_choices.append(row['index'])
    if len(forced_choices)>8:
        forced_choices=[forced_choices[i*(len(forced_choices)-1)//7] for i in range(8)]
    quiet=[i for i,t in enumerate(tokens) if not t and i not in d.EXCLUDED_WINS
           and d.status(d.decode(i))['kind']=='quiet']
    selected_quiet=[quiet[i*(len(quiet)-1)//9] for i in range(10)] if len(quiet)>=10 else quiet
    targets=list(dict.fromkeys(fork+forced_choices+selected_quiet))
    paths=[Path(__file__),HERE/'engine/engine.py',HERE/'engine/native_finder.cpp',
           HERE/'geometry_assessment.json',a.snapshot/'table.json',a.snapshot/'table.coverage',
           a.snapshot/'manifest.json']+a.masks
    pins=r.inputs();pins.update({r.relative(p):r.meta(p) for p in paths})
    masks=mask_hints([a.snapshot/'table.json']+a.masks);gc.collect()
    r.atomic(a.output/'task.json',{'format':'OWNED124-EARLY104-RESIDUAL-PILOT-V1',
        'candidate_only':True,'complete_source':False,'frame':d.frame(),'indices':targets,
        'saved_selectors_used_only_to_schedule':True,'inputs':pins,
        'parameters':{'seconds':a.seconds,'queries':a.queries,'per_query':a.per_query,
                      'local_calls':200000,'options':128,'mask_count':len(masks)}},immutable=True)
    engine.build();attempts=[];positives=[];unknown=[];stopped=False
    before_runtime=r.runtime.state()
    try:
        with r.runtime.bounded_runtime(),r.deadline(a.seconds),engine.Finder(masks,seed=61,local_calls=200000,options=128) as finder:
            for idx in targets:
                x=d.decode(idx);kind=d.status(x)
                assert kind['kind']!='X_win' and not tokens[idx]
                choices=d.replies(x,(101,103,41,83,109,119,44,84,112,24,31,93))
                if kind['kind']=='fork':
                    choices=sorted(choices,key=lambda q:(q!=112,choices.index(q)))
                choices=choices[:1] if kind['holes'] else choices[:2]
                found=False
                for growth in (0,16):
                    for q in choices:
                        if len(attempts)>=a.queries:raise r.BudgetStop()
                        assert q in d.BOARD-x-d.BEFORE
                        assert not kind['holes'] or kind['holes']==[q]
                        cert=finder.fixed(x,d.BEFORE|{q},seconds=a.per_query,growth=growth,nodes=60000,
                                          axes=(0,1,2),check=False)
                        attempt={'index':idx,'kind':kind['kind'],'reply':q,'growth':growth,
                                 'result':'UNKNOWN','statistics':finder.statistics.copy()}
                        record=None
                        if cert is not None:
                            r.check_certificate(x,d.BEFORE|{q},cert)
                            record={'index':idx,'x':sorted(x),'row':[sorted(d.BEFORE|{q}),*cert],
                                    'public_checked':True,'candidate_only':True}
                            attempt['result']='POSITIVE'
                        with r.commit_section():
                            if record is not None:
                                r.append(a.output/'positive.jsonl',record)
                                positives.append(record);found=True
                            r.append(a.output/'attempts.jsonl',attempt)
                            attempts.append(attempt)
                        if found:break
                    if found:break
                if not found:unknown.append(idx)
                r.runtime.collect_and_check()
                print(json.dumps({'index':idx,'kind':kind['kind'],'result':'POSITIVE' if found else 'UNKNOWN',
                                  'queries':len(attempts),'positives':len(positives)}),flush=True)
    except r.BudgetStop:stopped=True
    finally:
        assert r.runtime.state()==before_runtime
        assert all(r.meta(d.ROOT/name)==pin for name,pin in pins.items())
        result={'candidate_only':True,'complete_source':False,'frame':d.frame(),
            'targets':len(targets),'positive_targets':len(positives),'unknown_targets':unknown,
            'unattempted_targets':sorted(set(targets)-{r['index'] for r in attempts}),
            'unresolved_targets':sorted(set(targets)-{r['index'] for r in positives}),
            'queries':len(attempts),'positive_queries':sum(r['result']=='POSITIVE' for r in attempts),
            'budget_stopped':stopped,'supports':[r['row'] for r in positives],
            'actual_certificate_checks':len(positives),'seconds':time.monotonic()-started,
            **r.runtime.collect_and_check(),'inputs':pins}
        r.atomic(a.output/'report.json',result,immutable=True)
        print(json.dumps({k:v for k,v in result.items() if k not in ('supports','inputs','frame')},sort_keys=True),flush=True)


if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--snapshot',type=Path,required=True)
    p.add_argument('--output',type=Path,required=True);p.add_argument('--masks',type=Path,action='append',default=[])
    p.add_argument('--seconds',type=float,default=120);p.add_argument('--queries',type=int,default=32)
    p.add_argument('--per-query',type=float,default=2);a=p.parse_args()
    assert 0<a.seconds<=170 and 0<a.queries<=64 and 0<a.per_query<=8
    a.snapshot=a.snapshot.resolve();a.output=a.output.resolve();a.output.relative_to(d.ROOT)
    a.masks=[p.resolve() for p in a.masks];main(a)
