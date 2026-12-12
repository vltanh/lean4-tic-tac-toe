"""Bounded candidate propagation/search. An UNKNOWN is never a loss result.

Every newly admitted original is checked at its actual public witness before
the durable journal and native nonce commit. Resume reconstructs originals,
never saved selectors. A separate full source gate remains mandatory.
"""
if not __debug__:
    raise RuntimeError('Assertions required')

from collections import Counter
from pathlib import Path
import argparse
import fcntl
import gc
import importlib.util
import json
import os
import sys
import time
import common as r
from marking import Coverage,little_endian,native_inputs

d=r.d
HERE=Path(__file__).resolve().parent
spec=importlib.util.spec_from_file_location('recovered_early124_discovery_engine',HERE/'engine/engine.py')
engine=importlib.util.module_from_spec(spec);sys.modules[spec.name]=engine;spec.loader.exec_module(engine)


def journal(path):
    if not path.exists():return []
    raw=path.read_bytes()
    if raw and not raw.endswith(b'\n'):
        complete=raw.rfind(b'\n')+1
        raw=raw[:complete]
        with path.open('r+b') as stream:stream.truncate(complete);stream.flush();os.fsync(stream.fileno())
    return [json.loads(line,object_pairs_hook=r.v.unique_object) for line in raw.splitlines() if line]


def write_bytes(path,raw):
    with path.open('xb') as stream:
        assert stream.write(raw)==len(raw);stream.flush();os.fsync(stream.fileno())


def collect_masks(obj):
    found=set()
    def walk(value):
        if r.flat(value):found.update(value[1]);return
        if isinstance(value,list):
            if len(value)==3 and r.flat(value[1:]):found.update(value[2]);return
            for x in value:walk(x)
        elif isinstance(value,dict):
            if isinstance(value.get('masks'),list):
                found.update(h for h in value['masks'] if type(h)is int and 0<=h<1<<25)
            for name,x in value.items():
                if name not in ('proof_inputs','inputs','files','coverage','variables'):walk(x)
    if isinstance(obj,list) and all(type(h)is int and 0<=h<1<<25 for h in obj):
        found.update(obj)
    else:walk(obj)
    return found


def old_hints(f):
    import gzip
    path=d.CASE/'early33_121/main.json.gz'
    with gzip.open(path,'rt') as stream:
        obj=json.load(stream,object_pairs_hook=r.v.unique_object)
    assert isinstance(obj,dict) and isinstance(obj.get('supports'),list)
    rows=[];pool=collect_masks(obj);frequency=Counter()
    for original in obj['supports']:
        assert isinstance(original,list) and len(original)==3 and r.flat(original[1:])
        oo,axis,masks=original;o=frozenset(oo)
        assert all(type(p)is int and p in d.BOARD for p in oo)
        if len(o)!=f.nx or not f.before<o or o&f.base:continue
        q,=o-f.before;frequency[q]+=1
        image=list(masks)
        # Cropped allocations are proposals only: first actual local games
        # and crossing matching must pass before any admission.
        for p in f.base|o:
            v=r.v.ORIENTED[axis][p]
            image[v%5]&=~(1<<(v//5))
        pool.update(image)
        rows.append(r.normalize([sorted(o),axis,image],f))
    return path,rows,pool,[q for q,n in frequency.most_common()]


def replies(f,x,preferred):
    status=d.status(x,f.before);assert status['kind']!=1
    if status['holes']:
        assert len(status['holes'])==1
        return status['holes']
    priority={q:i for i,q in enumerate(dict.fromkeys(preferred))}
    live=[line for line in d.LINES if not line&f.before]
    return sorted(d.BOARD-x-f.before,key=lambda q:
                  (priority.get(q,len(priority)),
                   -sum((len(line&x)+1)**3 for line in live if q in line),q))


def run(a):
    started=time.monotonic();f=d.frame(a.frame);source,imports,masks,preferred=old_hints(f)
    preferred=a.preferred+preferred
    pins=r.inputs();pins.update(native_inputs())
    paths=[Path(__file__),HERE/'marking.py',
           HERE/'engine/engine.py',HERE/'engine/native_finder.cpp',source,*a.masks,*a.imports,*a.attempt_history]
    for p in paths:pins[r.relative(p)]=r.meta(p)
    for p in a.masks:masks.update(collect_masks(r.read(p)))
    for p in a.imports:
        obj=r.read(p);assert isinstance(obj,dict)
        for row in obj['supports']:
            row=r.normalize(row,f);imports.append(row);masks.update(row[2])
    unique={r.encoded(row):row for row in imports}
    imports=list(unique.values())
    imports.sort(key=lambda row:(sum(h.bit_count() for h in row[2]),row[0],row[1],row[2]))
    pool_hash=r.digest(r.encoded(imports));frame_hash=r.digest(r.encoded(f.spec()))
    identity={'format':'B30-EARLY0-H7-CANDIDATE-INPUTS-V1','frame':f.spec(),'inputs':pins,
              'import_pool_sha256':pool_hash,'mask_pool_sha256':r.digest(r.encoded(sorted(masks)))}
    lease=a.output/'inputs.json'
    if lease.exists():assert r.read(lease)==identity,'Changed discovery input lease'
    else:r.atomic(lease,identity,immutable=True)
    positive_path=a.output/'positive.jsonl';attempt_path=a.output/'attempts.jsonl'
    saved=journal(positive_path);history=[]
    for p in a.attempt_history:
        raw=p.read_bytes();assert not raw or raw.endswith(b'\n')
        history += [json.loads(line,object_pairs_hook=r.v.unique_object) for line in raw.splitlines() if line]
    history += journal(attempt_path)
    attempts=Counter()
    for item in history:
        assert item['frame_sha256']==frame_hash and item['x']==sorted(f.decode(item['index']))
        assert item['result'] in ('UNKNOWN','POSITIVE')
        attempts[item['index']]+=1
    oldrows=[];oldseen=set()
    for item in saved:
        assert item['frame_sha256']==frame_hash and item['public_checked'] is True
        assert item['candidate_only'] is True and item['witness_x']==sorted(f.decode(item['witness']))
        row=r.normalize(item['row'],f);key=r.encoded(row)
        if key not in oldseen:oldseen.add(key);oldrows.append(row)
    latest=a.output/'latest.json';cursor=0
    if latest.exists():
        ref=r.read(latest);folder=(d.ROOT/ref['snapshot']).resolve()
        assert folder.parent==a.output/'snapshots'
        manifest=r.read(folder/'manifest.json')
        assert r.meta(folder/'manifest.json')==ref['manifest']
        for name,pin in manifest['files'].items():assert r.meta(folder/name)==pin
        table=r.read(folder/'table.json')
        assert table['frame']==f.spec() and table['candidate_only'] is True
        assert table['import_pool_sha256']==pool_hash and table['inputs']==pins
        cursor=table['import_cursor'];assert 0<=cursor<=len(imports)
    engine.build()
    old_runtime=r.runtime.state();ready=False;stopped=False;new=queries=positive_queries=rejected=0
    with Coverage(f) as cover:
        supports=[];seen=set();initial=0
        def admit(row,origin):
            nonlocal new,rejected
            row=r.normalize(row,f);key=r.encoded(row)
            if key in seen:return False
            ticket=cover.probe(row)
            if not ticket['gain']:cover.discard(ticket);return False
            try:cover.check(ticket)
            except AssertionError:
                cover.discard(ticket);rejected+=1;return False
            item={'frame_sha256':frame_hash,'row':row,'witness':ticket['witness'],
                  'witness_x':sorted(f.decode(ticket['witness'])),'candidate_gain':ticket['gain'],
                  'public_checked':True,'candidate_only':True,'origin':origin}
            with r.commit_section():
                r.append(positive_path,item);token=cover.commit(ticket)
                supports.append(row);seen.add(key);assert token==len(supports);new+=1
            return True
        def snapshot():
            assert ready
            values,count=cover.copy();folder=a.output/'snapshots';folder.mkdir(exist_ok=True)
            i=1
            while (folder/f'pass{i:03d}').exists():i+=1
            folder=folder/f'pass{i:03d}';folder.mkdir()
            gaps=Counter(int(flag) for token,flag in zip(values,cover.flags) if not token)
            table={'format':'B30-EARLY0-H7-CANDIDATES-V1','candidate_only':True,
                   'complete_source':False,'frame':f.spec(),'supports':supports,
                   'covered':count,'import_cursor':cursor,'import_pool_sha256':pool_hash,
                   'saved_selectors_used':False,'inputs':pins}
            report={'candidate_only':True,'complete_source':False,'before':initial,'covered':count,
                    'remaining_by_flag':dict(gaps),'retained_originals':len(supports),
                    'new_originals':new,'queries':queries,'positive_queries':positive_queries,
                    'rejected_actual_candidates':rejected,'imports_done':cursor==len(imports),
                    'import_cursor':cursor,'import_rows':len(imports),'budget_stopped':stopped,
                    'seconds':time.monotonic()-started,'statistics':dict(cover.statistics),
                    'parameters':{'frame':a.frame,'preferred':a.preferred,'seed':a.seed,'per_query':a.per_query,'growth':a.growth,
                                  'options':a.options,'local_calls':a.local_calls,'axes':a.axes},
                    **r.runtime.collect_and_check()}
            r.atomic(folder/'table.json',table,immutable=True)
            write_bytes(folder/'table.coverage',little_endian(values))
            write_bytes(folder/'classification.bin',cover.flags)
            r.atomic(folder/'report.json',report,immutable=True)
            r.atomic(folder/'manifest.json',{'candidate_only':True,'complete_source':False,
                     'files':{name:r.meta(folder/name) for name in
                              ('table.json','table.coverage','classification.bin','report.json')}},immutable=True)
            r.atomic(latest,{'snapshot':r.relative(folder),'manifest':r.meta(folder/'manifest.json')})
            print(json.dumps({'phase':'snapshot','path':r.relative(folder),**report},sort_keys=True),flush=True)
        try:
            with r.runtime.bounded_runtime(),r.deadline(a.seconds):
                # Old immutable originals remain candidate hints. Their selectors
                # are not read and their prior local checks are not source proofs.
                supports=cover.reconstruct(oldrows,fresh=False)
                seen={r.encoded(row) for row in supports};_,initial=cover.copy();ready=True
                for pos in range(cursor,len(imports)):
                    admit(imports[pos],{'kind':'original_hint','index':pos})
                    cursor=pos+1  # Never advances past an interrupted candidate.
                if a.queries:
                    values,_=cover.copy();kinds={'all':{0,2,3},'quiet':{0,3},'four':{2}}[a.kind]
                    agenda=[i for i,t in enumerate(values) if not t and cover.flags[i] in kinds]
                    agenda.sort(key=lambda i:(attempts[i],0 if cover.flags[i]==2 else 1,
                                              (i*7919+a.seed*15259)%f.total))
                    allmasks=sorted(masks|{h for row in supports for h in row[2]})
                    with engine.Finder(allmasks,seed=a.seed+len(history)*17,
                                       local_calls=a.local_calls,options=a.options) as finder:
                        for idx in agenda:
                            if queries>=a.queries:break
                            if cover.get(idx):continue
                            x=f.decode(idx);status=d.status(x,f.before);choices=replies(f,x,preferred)
                            n=attempts[idx];q=choices[n%min(len(choices),6)]
                            growth=a.growth if n<6 else max(a.growth,16)
                            cert=finder.fixed(x,f.before|{q},seconds=a.per_query,
                                              growth=growth,nodes=a.nodes,axes=tuple(a.axes),check=False)
                            event={'frame_sha256':frame_hash,'index':idx,'x':sorted(x),
                                   'reply':q,'kind':status['kind'],'growth':growth,'result':'UNKNOWN',
                                   'statistics':dict(finder.statistics)}
                            if cert is not None:
                                r.check_certificate(x,f.before|{q},cert)
                                with r.commit_section():
                                    assert admit([sorted(f.before|{q}),*cert],{'kind':'native','index':idx})
                                    event['result']='POSITIVE';positive_queries+=1
                                    r.append(attempt_path,event);attempts[idx]+=1;queries+=1
                            else:
                                with r.commit_section():
                                    r.append(attempt_path,event);attempts[idx]+=1;queries+=1
                            if queries%16==0:r.runtime.collect_and_check()
                            if queries%32==0:
                                with r.commit_section():snapshot()
        except r.BudgetStop:stopped=True
        finally:
            assert r.runtime.state()==old_runtime
            assert all(r.meta(d.ROOT/n)==pin for n,pin in pins.items())
            if ready:snapshot()
            else:print(json.dumps({'phase':'interrupted_reconstruction','prior_latest_preserved':True}),flush=True)


if __name__=='__main__':
    p=argparse.ArgumentParser()
    p.add_argument('--frame',choices=sorted(set(d.SPECS)-{'early91_union'}),required=True)
    p.add_argument('--output',type=Path,required=True)
    p.add_argument('--preferred',type=int,nargs='*',default=[])
    p.add_argument('--imports',type=Path,action='append',default=[])
    p.add_argument('--masks',type=Path,action='append',default=[])
    p.add_argument('--attempt-history',type=Path,action='append',default=[])
    p.add_argument('--seconds',type=float,default=170)
    p.add_argument('--queries',type=int,default=128)
    p.add_argument('--per-query',type=float,default=2)
    p.add_argument('--local-calls',type=int,default=200000)
    p.add_argument('--options',type=int,default=128)
    p.add_argument('--growth',type=int,default=0)
    p.add_argument('--nodes',type=int,default=200000)
    p.add_argument('--seed',type=int,default=31)
    p.add_argument('--kind',choices=('all','quiet','four'),default='all')
    p.add_argument('--axes',type=int,nargs='+',default=[0,1,2])
    a=p.parse_args();assert all(q in d.BOARD for q in a.preferred);assert 0<a.seconds<=170 and 0<=a.queries<=1024 and 0<a.per_query<=12
    assert a.options>0 and a.local_calls>0 and a.growth>=0 and a.nodes>0
    assert a.axes and set(a.axes)<=set(range(3))
    a.output=a.output.resolve();a.output.relative_to(d.ROOT);a.output.mkdir(parents=True,exist_ok=True)
    a.imports=[x.resolve() for x in a.imports];a.masks=[x.resolve() for x in a.masks];a.attempt_history=[x.resolve() for x in a.attempt_history]
    with (a.output/'writer.lock').open('a') as lock:
        fcntl.flock(lock,fcntl.LOCK_EX|fcntl.LOCK_NB);run(a)
