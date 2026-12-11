"""One-writer bounded native filling with fresh actual/public admission."""
if not __debug__:
    raise RuntimeError('Assertions required')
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
from coverage_v2 import Coverage,little_endian,native_inputs
from seed_v2 import unique,journal,write_bytes
from pilot import mask_hints
d=r.d
HERE=Path(__file__).resolve().parent
spec=importlib.util.spec_from_file_location('owned124_early104_fill_engine',HERE/'engine/engine.py')
engine=importlib.util.module_from_spec(spec);sys.modules[spec.name]=engine;spec.loader.exec_module(engine)


def run(a):
    started=time.monotonic();pins=r.inputs();pins.update(native_inputs())
    for p in (Path(__file__),HERE/'coverage_v2.py',HERE/'seed_v2.py',HERE/'pilot.py',
              HERE/'engine/engine.py',HERE/'engine/native_finder.cpp',
              a.baseline/'table.json',a.baseline/'manifest.json',*a.masks,*a.originals):
        pins[r.relative(p)]=r.meta(p)
    base=r.read(a.baseline/'table.json');manifest=r.read(a.baseline/'manifest.json')
    assert base['candidate_only']is True and base['frame']==d.frame()
    assert r.meta(a.baseline/'table.json')==manifest['files']['table.json']
    for name,pin in base['inputs'].items():
        if name in pins:assert pins[name]==pin,('Changed shared dependency',name)
    saved=list(base['supports']);extra=[]
    for p in a.originals:extra.extend(r.read(p)['supports'])
    lease=a.output/'inputs.json'
    if lease.exists():
        prior=r.read(lease)['inputs']
        for name,pin in prior.items():assert r.meta(d.ROOT/name)==pin,('Changed earlier input',name)
        pins={**prior,**pins}
    r.atomic(lease,{'inputs':pins})
    latest=a.output/'latest.json'
    if latest.exists():
        record=r.read(latest);folder=(d.ROOT/record['snapshot']).resolve()
        assert folder.parent==a.output/'snapshots'
        oldmanifest=r.read(folder/'manifest.json')
        assert r.meta(folder/'manifest.json')==record['manifest']
        for name,pin in oldmanifest['files'].items():assert r.meta(folder/name)==pin
        old=r.read(folder/'table.json')
        assert old['candidate_only']is True and old['frame']==d.frame()
        saved.extend(old['supports'])
    positive_path=a.output/'positive.jsonl';attempt_path=a.output/'attempts.jsonl'
    for row in journal(positive_path):
        assert row['candidate_only']is True and row['public_checked']is True
        assert row['witness_x']==sorted(d.decode(row['witness']))
        saved.append(row['row'])
    history=journal(attempt_path);attempt_counts=Counter()
    for row in history:
        assert row['result'] in ('UNKNOWN','POSITIVE')
        assert row['x']==sorted(d.decode(row['index']))
        attempt_counts[row['index']]+=1
    saved=unique(saved);extra=unique(extra)
    masks=mask_hints(a.masks)
    masks=sorted(set(masks)|{h for row in saved+extra for h in row[2]})
    masks_hash=r.digest(r.encoded(masks));engine.build();gc.collect()
    new=queries=positives=imported=0;stopped=False;ready=False;last_snapshot=None
    before_runtime=r.runtime.state()
    with Coverage() as cover:
        supports=[];seen=set();initial=0
        def checkpoint():
            nonlocal last_snapshot
            assert ready
            values,count=cover.copy();root=a.output/'snapshots';root.mkdir(exist_ok=True)
            number=1
            while (root/f'pass{number:03d}').exists():number+=1
            folder=root/f'pass{number:03d}';folder.mkdir()
            gaps=Counter(int(flag) for token,flag in zip(values,cover.flags) if not token and flag!=1)
            table={'format':'OWNED124-EARLY104-PURE-CANDIDATES-V1','candidate_only':True,
                'complete_source':False,'frame':d.frame(),'supports':supports,
                'covered_nonwinning':count,'covered_required':count-int(bool(values[d.OPTIONAL_KNOWN])),
                'saved_selectors_used':False,'old_originals_replayed_this_pass':False,'inputs':pins}
            report={'candidate_only':True,'complete_source':False,'before':initial,
                'covered_nonwinning':count,'covered_required':table['covered_required'],
                'remaining_by_flag':dict(gaps),'new_originals':new,'retained_originals':len(supports),
                'queries':queries,'positive_queries':positives,'imported_originals':imported,
                'budget_stopped':stopped,'seconds':time.monotonic()-started,
                'native_parameters':{'local_calls':a.local_calls,'options':a.options,
                    'per_query':a.per_query,'growth':a.growth,'kind':a.kind,
                    'seed':a.seed,'mask_count':len(masks),'masks_sha256':masks_hash},
                'statistics':cover.statistics,**r.runtime.collect_and_check()}
            r.atomic(folder/'table.json',table,immutable=True)
            write_bytes(folder/'table.coverage',little_endian(values));write_bytes(folder/'classification.bin',cover.flags)
            r.atomic(folder/'report.json',report,immutable=True)
            files={name:r.meta(folder/name) for name in ('table.json','table.coverage','classification.bin','report.json')}
            r.atomic(folder/'manifest.json',{'candidate_only':True,'complete_source':False,'files':files},immutable=True)
            last_snapshot={'snapshot':r.relative(folder),'manifest':r.meta(folder/'manifest.json')}
            r.atomic(latest,last_snapshot)
            return report
        def admit(row,query=None):
            nonlocal new
            row=r.normalize(row);key=r.encoded(row)
            if key in seen:return False
            ticket=cover.probe(row)
            if not ticket['gain']:cover.discard(ticket);return False
            cover.check(ticket)
            record={'row':row,'witness':ticket['witness'],'witness_x':sorted(d.decode(ticket['witness'])),
                'candidate_gain':ticket['gain'],'public_checked':True,'candidate_only':True,
                'query':query}
            # The checked original is durable before any candidate token changes.
            with r.commit_section():
                r.append(positive_path,record);token=cover.commit(ticket)
                supports.append(row);assert token==len(supports)
                seen.add(key);new+=1
            return True
        try:
            with r.runtime.bounded_runtime(),r.deadline(a.seconds):
                supports=cover.reconstruct(saved,fresh=False)
                seen={r.encoded(row) for row in supports};_,initial=cover.copy();ready=True
                print(json.dumps({'phase':'reconstructed','covered':initial,'retained':len(supports)}),flush=True)
                for row in extra:
                    try:imported+=int(admit(row))
                    except AssertionError:raise AssertionError('Explicit extra original failed fresh actual admission')
                values,_=cover.copy()
                allowed={'quiet':{0},'four':{2},'fork':{3},'all':{0,2,3}}[a.kind]
                agenda=[i for i,t in enumerate(values) if not t and cover.flags[i] in allowed]
                agenda.sort(key=lambda i:(attempt_counts[i],(i*7919+a.seed*15259)%d.TOTAL))
                with engine.Finder(masks,seed=a.seed+len(history)*17,local_calls=a.local_calls,options=a.options) as finder:
                    for idx in agenda:
                        if queries>=a.queries:break
                        if cover.get(idx):continue
                        x=d.decode(idx);geometry=d.status(x)
                        assert geometry['kind']!='X_win'
                        choices=d.replies(x,(101,103,41,83,109,119,44,84,112,24,31,93))
                        if geometry['kind']=='fork':choices=sorted(choices,key=lambda q:(q!=112,choices.index(q)))
                        count=attempt_counts[idx]
                        length=1 if geometry['holes'] else min(3,len(choices))
                        q=choices[count%length]
                        growth=a.growth if count<length else max(16,a.growth)
                        cert=finder.fixed(x,d.BEFORE|{q},seconds=a.per_query,growth=growth,
                                          nodes=60000,axes=(0,1,2),check=False)
                        attempt={'index':idx,'x':sorted(x),'kind':geometry['kind'],'reply':q,
                                 'growth':growth,'result':'UNKNOWN','statistics':finder.statistics.copy()}
                        if cert is not None:
                            assert not geometry['holes'] or geometry['holes']==[q]
                            r.check_certificate(x,d.BEFORE|{q},cert)
                            # Protect both the positive record and its attempt label.
                            with r.commit_section():
                                assert admit([sorted(d.BEFORE|{q}),*cert],query=idx)
                                attempt['result']='POSITIVE';positives+=1
                                r.append(attempt_path,attempt);queries+=1;attempt_counts[idx]+=1
                        else:
                            with r.commit_section():
                                r.append(attempt_path,attempt);queries+=1;attempt_counts[idx]+=1
                        if queries%16==0:r.runtime.collect_and_check()
                        if new and new%32==0:
                            with r.commit_section():report=checkpoint()
                            print(json.dumps({'phase':'native_progress',**report}),flush=True)
        except r.BudgetStop:stopped=True
        finally:
            assert r.runtime.state()==before_runtime
            assert all(r.meta(d.ROOT/name)==pin for name,pin in pins.items())
            if ready:
                report=checkpoint()
                print(json.dumps({'phase':'bounded_fill_done','snapshot':last_snapshot,**report},sort_keys=True),flush=True)
            else:
                print(json.dumps({'phase':'interrupted_reconstruction','previous_latest_preserved':True,
                                  'candidate_only':True,'complete_source':False}),flush=True)


if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--baseline',type=Path,required=True)
    p.add_argument('--output',type=Path,required=True);p.add_argument('--masks',type=Path,action='append',default=[])
    p.add_argument('--originals',type=Path,action='append',default=[])
    p.add_argument('--seconds',type=float,default=170);p.add_argument('--queries',type=int,default=256)
    p.add_argument('--per-query',type=float,default=1.2);p.add_argument('--local-calls',type=int,default=200000)
    p.add_argument('--options',type=int,default=128);p.add_argument('--growth',type=int,default=0)
    p.add_argument('--seed',type=int,default=61);p.add_argument('--kind',choices=('all','quiet','four','fork'),default='all')
    a=p.parse_args();assert 0<a.seconds<=170 and 0<a.queries<=1024 and 0<a.per_query<=8
    a.baseline=a.baseline.resolve();a.output=a.output.resolve();a.output.relative_to(d.ROOT)
    a.masks=[p.resolve() for p in a.masks];a.originals=[p.resolve() for p in a.originals]
    a.output.mkdir(parents=True,exist_ok=True)
    with (a.output/'writer.lock').open('a') as lock:
        fcntl.flock(lock,fcntl.LOCK_EX|fcntl.LOCK_NB);run(a)
