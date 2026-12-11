"""Bounded, journaled candidate search for three exact quiet pivot24 domains."""
if not __debug__:
    raise RuntimeError('Assertions required')
from array import array
from collections import Counter
from pathlib import Path
import argparse
import fcntl
import importlib.util
import json
import os
import sys
import time
if __package__:
    from . import common as r, domains as d, catalog
    from .coverage import Coverage,little_endian,native_inputs
else:
    import common as r
    import domains as d
    import catalog
    from coverage import Coverage,little_endian,native_inputs

HERE=Path(__file__).resolve().parent
spec=importlib.util.spec_from_file_location('third_pivot24_candidate_engine',HERE/'engine/engine.py')
engine=importlib.util.module_from_spec(spec);sys.modules[spec.name]=engine;spec.loader.exec_module(engine)


def write_bytes(path,raw):
    temp=path.with_name(path.name+'.next')
    with temp.open('wb') as stream:
        assert stream.write(raw)==len(raw);stream.flush();os.fsync(stream.fileno())
    temp.replace(path)


def run(a):
    frame=d.Frame(a.marker);started=time.monotonic();pins=r.inputs();pins.update(native_inputs())
    proposals,source_pins=catalog.rows(frame);pins.update(source_pins)
    paths=[Path(__file__),HERE/'coverage.py',HERE/'catalog.py',HERE/'engine/engine.py',HERE/'engine/native_finder.cpp',*a.masks,*a.originals]
    for p in paths:pins[r.relative(p)]=r.meta(p)
    for path in a.originals:
        data=r.read(path)
        assert data['frame']==frame.record()
        proposals.extend(r.crop(frame,row) for row in data['supports'])
    masks=set()
    for p in a.masks:masks|=catalog.mask_values(r.read(p))
    for row in proposals:masks.update(row[2])
    lease=a.output/'inputs.json'
    if lease.exists():assert r.read(lease)=={'frame':frame.record(),'inputs':pins},'Changed input lease'
    else:r.atomic(lease,{'frame':frame.record(),'inputs':pins},immutable=True)
    saved=[];latest=a.output/'latest.json'
    if latest.exists():
        record=r.read(latest);folder=d.ROOT/record['snapshot']
        assert folder.parent==a.output/'snapshots'
        manifest=r.read(folder/'manifest.json');assert r.meta(folder/'manifest.json')==record['manifest']
        for name,pin in manifest['files'].items():assert r.meta(folder/name)==pin
        table=r.read(folder/'table.json');assert table['frame']==frame.record() and table['candidate_only']is True
        saved.extend(table['supports'])
    positive=a.output/'positive.jsonl';attempts=a.output/'attempts.jsonl'
    for row in r.journal(positive,truncate=True):
        assert row['candidate_only']is True and row['public_checked']is True
        assert row['witness_x']==sorted(frame.decode(row['witness']))
        saved.append(row['row'])
    unique={r.encoded(r.normalize(frame,row)):r.normalize(frame,row) for row in saved}
    saved=list(unique.values())
    for row in saved:masks.update(row[2])
    history=r.journal(attempts,truncate=True);attempt_counts=Counter(row['index'] for row in history)
    for row in history:
        assert row['x']==sorted(frame.decode(row['index'])) and row['result'] in ('POSITIVE','UNKNOWN')
    engine.build()
    new=queries=positive_queries=rejected=seeded=0;stopped=ready=False;last=None
    old_runtime=r.runtime.state()
    with Coverage(frame) as cover:
        supports=[];seen=set();initial=0
        def checkpoint():
            nonlocal last
            assert ready
            values,count=cover.copy();parent=a.output/'snapshots';parent.mkdir(exist_ok=True)
            number=1
            while (parent/f'pass{number:03d}').exists():number+=1
            folder=parent/f'pass{number:03d}';folder.mkdir()
            table={'format':'THIRD-PIVOT24-PURE-CANDIDATES-V1','candidate_only':True,'complete_source':False,
                   'frame':frame.record(),'supports':supports,'covered':count,'inputs':pins,
                   'saved_selectors_used':False,'prior_originals_replayed_this_pass':False}
            report={'candidate_only':True,'complete_source':False,'frame':frame.name,'covered':count,
                    'raw_positions':frame.total,'total':frame.target,'missing':[i for i,t in enumerate(values) if not t and cover.flags[i]==0],
                    'unsafe_current_four_indices':[i for i,flag in enumerate(cover.flags) if flag!=0],
                    'initial':initial,'new_originals':new,'retained_originals':len(supports),
                    'queries':queries,'positive_queries':positive_queries,'rejected_seed_rows':rejected,
                    'seeded_originals':seeded,'budget_stopped':stopped,'seconds':time.monotonic()-started,
                    'parameters':{'seed':a.seed,'options':a.options,'local_calls':a.local_calls,
                                  'growth':a.growth,'query_seconds':a.per_query,'mask_count':len(masks)},
                    'statistics':cover.statistics,**r.runtime.collect_and_check()}
            r.atomic(folder/'table.json',table,immutable=True)
            write_bytes(folder/'table.coverage',little_endian(values));write_bytes(folder/'classification.bin',cover.flags)
            r.atomic(folder/'report.json',report,immutable=True)
            entries={n:r.meta(folder/n) for n in ('table.json','table.coverage','classification.bin','report.json')}
            r.atomic(folder/'manifest.json',{'candidate_only':True,'complete_source':False,'files':entries},immutable=True)
            last={'snapshot':r.relative(folder),'manifest':r.meta(folder/'manifest.json')};r.atomic(latest,last)
            return report
        def admit(row,query=None,allow_invalid=False):
            nonlocal new,rejected
            row=r.normalize(frame,row);key=r.encoded(row)
            if key in seen:return False
            ticket=cover.probe(row)
            if not ticket['gain']:cover.discard(ticket);return False
            try:cover.check(ticket)
            except AssertionError:
                cover.discard(ticket)
                if not allow_invalid:raise
                rejected+=1;return False
            record={'candidate_only':True,'public_checked':True,'row':row,'query':query,
                    'witness':ticket['witness'],'witness_x':sorted(frame.decode(ticket['witness'])),
                    'candidate_gain':ticket['gain']}
            with r.commit_section():
                r.append(positive,record);token=cover.commit(ticket)
                supports.append(row);assert token==len(supports);seen.add(key);new+=1
            return True
        try:
            with r.runtime.bounded_runtime(),r.deadline(a.seconds):
                supports=cover.reconstruct(saved,fresh=False);seen={r.encoded(row) for row in supports}
                _,initial=cover.copy();ready=True
                for row in proposals:seeded+=int(admit(row,allow_invalid=True))
                with r.commit_section():report=checkpoint()
                print(json.dumps({'phase':'seeded',**report},sort_keys=True),flush=True)
                values,_=cover.copy()
                agenda=[i for i,t in enumerate(values) if not t and cover.flags[i]==0]
                agenda.sort(key=lambda i:(attempt_counts[i],(i*7919+a.seed*15259)%frame.total))
                with engine.Finder(sorted(masks),seed=a.seed+len(history)*17,local_calls=a.local_calls,options=a.options) as finder:
                    for index in agenda:
                        if queries>=a.queries:break
                        if cover.get(index):continue
                        x=frame.decode(index);count=attempt_counts[index]
                        growth=a.growth if count<3 else max(a.growth,16)
                        cert=finder.fixed(x,frame.before,seconds=a.per_query,growth=growth,
                                          nodes=60000,axes=((1,0,2) if frame.marker==43 else (0,1,2)),check=False)
                        attempt={'index':index,'x':sorted(x),'growth':growth,'result':'UNKNOWN',
                                 'statistics':finder.statistics.copy()}
                        if cert is not None:
                            r.check_certificate(x,frame.before,cert)
                            with r.commit_section():
                                assert admit([sorted(frame.before),*cert],query=index)
                                attempt['result']='POSITIVE';positive_queries+=1
                                r.append(attempts,attempt);queries+=1;attempt_counts[index]+=1
                        else:
                            with r.commit_section():r.append(attempts,attempt);queries+=1;attempt_counts[index]+=1
                        if queries%16==0:r.runtime.collect_and_check()
                        if queries%32==0:
                            with r.commit_section():report=checkpoint()
                            print(json.dumps({'phase':'native_progress','covered':report['covered'],'queries':queries,'new_originals':new}),flush=True)
        except r.BudgetStop:stopped=True
        finally:
            assert r.runtime.state()==old_runtime
            assert all(r.meta(d.ROOT/name)==pin for name,pin in pins.items())
            if ready:
                report=checkpoint();print(json.dumps({'phase':'bounded_done','snapshot':last,**report},sort_keys=True),flush=True)
            else:print(json.dumps({'phase':'interrupted_reconstruction','previous_latest_preserved':True}),flush=True)


if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--marker',type=int,choices=(43,81,100),required=True)
    p.add_argument('--output',type=Path,required=True);p.add_argument('--masks',type=Path,action='append',default=[])
    p.add_argument('--originals',type=Path,action='append',default=[])
    p.add_argument('--seconds',type=float,default=170);p.add_argument('--queries',type=int,default=256)
    p.add_argument('--per-query',type=float,default=1.2);p.add_argument('--local-calls',type=int,default=200000)
    p.add_argument('--options',type=int,default=128);p.add_argument('--growth',type=int,default=0);p.add_argument('--seed',type=int,default=61)
    a=p.parse_args();assert 0<a.seconds<=170 and 0<=a.queries<=1024 and 0<a.per_query<=8
    a.output=a.output.resolve();a.output.relative_to(d.ROOT);a.output.mkdir(parents=True,exist_ok=True)
    a.masks=[x.resolve() for x in a.masks]
    a.originals=[x.resolve() for x in a.originals]
    with (a.output/'writer.lock').open('a') as lock:
        fcntl.flock(lock,fcntl.LOCK_EX|fcntl.LOCK_NB);run(a)
