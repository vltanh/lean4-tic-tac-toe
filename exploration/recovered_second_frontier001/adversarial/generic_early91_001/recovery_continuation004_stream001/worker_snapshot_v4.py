"""Bounded candidate propagation/search. An UNKNOWN is never a loss result.

Every newly admitted original is checked at its actual public witness before
the durable journal and native nonce commit. Resume reconstructs originals,
never saved selectors. A separate full source gate remains mandatory.
"""
if not __debug__:
    raise RuntimeError('Assertions required')

from collections import Counter
from contextlib import contextmanager
import signal
from pathlib import Path
import argparse
import fcntl
import gc
import importlib.util
import json
import os
from math import gcd
import sys
import time
import common as r
from marking import Coverage,little_endian,native_inputs
from snapshot_stream001 import write_selector

d=r.d
HERE=Path(__file__).resolve().parent
spec=importlib.util.spec_from_file_location('shared_early91_recovery_discovery_engine',HERE/'engine/engine.py')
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


def old_hints():
    baseline=d.ROOT/"exploration/recovered_second_frontier001/root_shared91_fours001/discovery001/snapshots/pass048"
    manifest=r.read(baseline/"manifest.json")
    assert r.meta(baseline/"manifest.json")=={"bytes":496,"sha256":"eed5e41650f17866d1970ab7e663d409ba44ed649b1d88c14fb0c66559a3615f"}
    assert manifest["candidate_only"] is True and manifest["complete_source"] is False
    assert set(manifest["files"])=={"table.json","table.coverage","classification.bin","report.json"}
    for name,pin in manifest["files"].items():
        assert r.meta(baseline/name)==pin
    path=baseline/"table.json"
    obj=r.read(path)
    assert obj["frame"]==d.frame() and obj["candidate_only"] is True
    assert obj["complete_source"] is False and obj["covered"]==6555318
    rows=[r.normalize(row) for row in obj["supports"]]
    assert len(rows)==17283 and len({r.encoded(row) for row in rows})==17283
    # Only original rows are rebuilt. Old selectors are hash-bound provenance,
    # not coverage, source, or local-minimax premises.
    return path,rows,{h for row in rows for h in row[2]}

def actual_hint(raw):
    """A donor row is only a proposal; recoloring is not a transport theorem."""
    assert isinstance(raw,list) and len(raw)==3 and r.flat(raw[1:])
    oo,axis,original=raw
    assert isinstance(oo,list) and oo==sorted(set(oo))
    assert all(type(p)is int and p in d.BOARD for p in oo)
    o=frozenset(oo)
    if len(o)!=7 or not d.BEFORE<o or o&d.BASE:return None
    masks=list(original)
    for p in d.BASE|o:
        u=r.v.ORIENTED[axis][p];masks[u%5]&=~(1<<(u//5))
    return r.normalize([sorted(o),axis,masks])


def bounded_agenda(values,flags,attempts,queries,seed,kinds):
    """Search priority only; bounded memory, no coverage or completeness inference."""
    total=len(values);assert total==len(flags) and total>0
    limit=max(256,8*queries)
    stride=7919
    while gcd(stride,total)!=1:stride+=1
    index=(seed*15259)%total;agenda=[]
    for _ in range(total):
        if not values[index] and flags[index] in kinds:
            agenda.append(index)
            if len(agenda)>=limit:break
        index=(index+stride)%total
    agenda.sort(key=lambda i:(attempts[i],0 if flags[i]==2 else 1 if flags[i]==3 else 2,
                             (i*7919+seed*15259)%total))
    assert len(agenda)<=limit and len(set(agenda))==len(agenda)
    return agenda


@contextmanager
def reconstruction_deadline(seconds):
    assert 0<seconds<=600
    old=signal.getsignal(signal.SIGALRM)
    assert signal.getitimer(signal.ITIMER_REAL)==(0.0,0.0)
    def stop(*_):raise r.BudgetStop()
    signal.signal(signal.SIGALRM,stop)
    try:
        signal.setitimer(signal.ITIMER_REAL,seconds)
        yield
    finally:
        signal.setitimer(signal.ITIMER_REAL,0)
        signal.signal(signal.SIGALRM,old)


def run(a):
    started=time.monotonic();source,baseline_rows,masks=old_hints();imports=[]
    pins=r.inputs();pins.update(native_inputs())
    paths=[Path(__file__),HERE/'snapshot_stream001.py',HERE/'marking.py',HERE/'copied_inputs.json',
           source.parent/'manifest.json',source.parent/'table.coverage',source.parent/'classification.bin',source.parent/'report.json',
           HERE/'engine/engine.py',HERE/'engine/native_finder.cpp',source,*a.masks,*a.imports]
    for p in paths:pins[r.relative(p)]=r.meta(p)
    for p in a.masks:masks.update(collect_masks(r.read(p)))
    for p in a.imports:
        obj=r.read(p);assert isinstance(obj,dict)
        masks.update(collect_masks(obj))
        for raw in obj['supports']:
            row=actual_hint(raw)
            if row is not None:imports.append(row);masks.update(row[2])
    unique={r.encoded(row):row for row in imports}
    imports=list(unique.values())
    imports.sort(key=lambda row:(sum(h.bit_count() for h in row[2]),row[0],row[1],row[2]))
    frequency=tuple(q for q,_ in Counter(next(iter(set(row[0])-d.BEFORE)) for row in baseline_rows+imports).most_common())
    preferred=tuple(dict.fromkeys((*a.preferred,*frequency)))
    pool_hash=r.digest(r.encoded(imports));frame_hash=r.digest(r.encoded(d.frame()))
    identity={'format':'SHARED-EARLY91-RECOVERY-DISCOVERY-INPUTS-V1','frame':d.frame(),'inputs':pins,
              'import_pool_sha256':pool_hash,'mask_pool_sha256':r.digest(r.encoded(sorted(masks)))}
    lease=a.output/'inputs.json'
    if lease.exists():assert r.read(lease)==identity,'Changed discovery input lease'
    else:r.atomic(lease,identity,immutable=True)
    positive_path=a.output/'positive.jsonl';attempt_path=a.output/'attempts.jsonl'
    saved=journal(positive_path);history=journal(attempt_path)
    attempts=Counter()
    for item in history:
        assert item['frame_sha256']==frame_hash and item['x']==sorted(d.decode(item['index']))
        assert item['result'] in ('UNKNOWN','POSITIVE')
        attempts[item['index']]+=1
    oldrows=baseline_rows;oldseen={r.encoded(row) for row in oldrows};baseline_rows=[]
    for item in saved:
        assert item['frame_sha256']==frame_hash and item['public_checked'] is True
        assert item['candidate_only'] is True and item['witness_x']==sorted(d.decode(item['witness']))
        row=r.normalize(item['row']);key=r.encoded(row)
        if key not in oldseen:oldseen.add(key);oldrows.append(row)
    saved.clear();history_count=len(history);history.clear()
    latest=a.output/'latest.json';cursor=0;table=None
    if latest.exists():
        ref=r.read(latest);folder=(d.ROOT/ref['snapshot']).resolve()
        assert folder.parent==a.output/'snapshots'
        manifest=r.read(folder/'manifest.json')
        assert r.meta(folder/'manifest.json')==ref['manifest']
        for name,pin in manifest['files'].items():assert r.meta(folder/name)==pin
        table=r.read(folder/'table.json')
        assert table['frame']==d.frame() and table['candidate_only'] is True
        assert table['import_pool_sha256']==pool_hash and table['inputs']==pins
        cursor=table['import_cursor'];assert 0<=cursor<=len(imports)
    table=None;gc.collect()
    engine.build()
    old_runtime=r.runtime.state();ready=False;stopped=False;new=queries=positive_queries=rejected=0
    with Coverage() as cover:
        supports=[];seen=set();initial=0;committed_gain=0
        def admit(row,origin):
            nonlocal new,rejected,committed_gain
            row=r.normalize(row);key=r.encoded(row)
            if key in seen:return False
            ticket=cover.probe(row)
            if not ticket['gain']:cover.discard(ticket);return False
            try:cover.check(ticket)
            except AssertionError:
                cover.discard(ticket);rejected+=1;return False
            item={'frame_sha256':frame_hash,'row':row,'witness':ticket['witness'],
                  'witness_x':sorted(d.decode(ticket['witness'])),'candidate_gain':ticket['gain'],
                  'public_checked':True,'candidate_only':True,'origin':origin}
            with r.commit_section():
                r.append(positive_path,item);token=cover.commit(ticket)
                supports.append(row);seen.add(key);assert token==len(supports);new+=1
                committed_gain+=ticket['gain']
            return True
        def snapshot():
            assert ready
            folder=a.output/'snapshots';folder.mkdir(exist_ok=True)
            i=1
            while (folder/f'pass{i:03d}').exists():i+=1
            folder=folder/f'pass{i:03d}';folder.mkdir()
            count,gaps,_=write_selector(folder/'table.coverage',cover,initial+committed_gain,
                                        r.runtime.collect_and_check,excluded_flags=(1,4))
            table={'format':'SHARED-EARLY91-RECOVERY-NORMAL-H7-CANDIDATES-V1','candidate_only':True,
                   'complete_source':False,'frame':d.frame(),'supports':supports,
                   'covered':count,'import_cursor':cursor,'import_pool_sha256':pool_hash,
                   'saved_selectors_used':False,'inputs':pins}
            report={'candidate_only':True,'complete_source':False,'before':initial,'covered':count,
                    'remaining_by_flag':dict(gaps),'retained_originals':len(supports),
                    'new_originals':new,'queries':queries,'positive_queries':positive_queries,
                    'rejected_actual_candidates':rejected,'imports_done':cursor==len(imports),
                    'import_cursor':cursor,'import_rows':len(imports),'budget_stopped':stopped,
                    'seconds':time.monotonic()-started,'statistics':dict(cover.statistics),
                    'parameters':{'seed':a.seed,'per_query':a.per_query,'growth':a.growth,
                                  'reconstruction_budget_seconds':a.reconstruct_seconds,'search_budget_seconds':a.seconds,
                                  'options':a.options,'local_calls':a.local_calls,'axes':a.axes},
                    **r.runtime.collect_and_check()}
            r.atomic(folder/'table.json',table,immutable=True)
            write_bytes(folder/'classification.bin',cover.flags)
            r.atomic(folder/'report.json',report,immutable=True)
            r.atomic(folder/'manifest.json',{'candidate_only':True,'complete_source':False,
                     'files':{name:r.meta(folder/name) for name in
                              ('table.json','table.coverage','classification.bin','report.json')}},immutable=True)
            r.atomic(latest,{'snapshot':r.relative(folder),'manifest':r.meta(folder/'manifest.json')})
            print(json.dumps({'phase':'snapshot','path':r.relative(folder),**report},sort_keys=True),flush=True)
        try:
            with r.runtime.bounded_runtime():
                # Independent finite reconstruction allowance prevents a large
                # original-only restart from consuming every search budget.
                # No selector/cache/bitmap is admitted as a theorem premise.
                with reconstruction_deadline(a.reconstruct_seconds):
                    supports=cover.reconstruct(oldrows,fresh=False)
                    oldrows.clear();oldseen.clear()
                    seen={r.encoded(row) for row in supports}
                    initial_values,initial=cover.copy();del initial_values
                    assert initial>=6555318,'Original-only baseline reconstruction lost candidates'
                    ready=True
                with r.deadline(a.seconds):
                    for pos in range(cursor,len(imports)):
                        admit(imports[pos],{'kind':'original_hint','index':pos})
                        cursor=pos+1  # Never advances past an interrupted candidate.
                    if a.queries:
                        values,_=cover.copy();kinds={'all':{0,2,3},'quiet':{0},'four':{2},'fork':{3}}[a.kind]
                        agenda=bounded_agenda(values,cover.flags,attempts,a.queries,a.seed,kinds)
                        del values
                        allmasks=sorted(masks|{h for row in supports for h in row[2]})
                        with engine.Finder(allmasks,seed=a.seed+history_count*17,
                                           local_calls=a.local_calls,options=a.options) as finder:
                            for idx in agenda:
                                if queries>=a.queries:break
                                if cover.get(idx):continue
                                x=d.decode(idx);status=d.status(x);choices=d.replies(x,preferred=preferred)
                                n=attempts[idx];q=choices[n%min(len(choices),6)]
                                growth=a.growth if n<6 else max(a.growth,16)
                                cert=finder.fixed(x,d.BEFORE|{q},seconds=a.per_query,
                                                  growth=growth,nodes=a.nodes,axes=tuple(a.axes),check=False)
                                event={'frame_sha256':frame_hash,'index':idx,'x':sorted(x),
                                       'reply':q,'kind':status['kind'],'growth':growth,'result':'UNKNOWN',
                                       'statistics':dict(finder.statistics)}
                                if cert is not None:
                                    r.check_certificate(x,d.BEFORE|{q},cert)
                                    with r.commit_section():
                                        assert admit([sorted(d.BEFORE|{q}),*cert],{'kind':'native','index':idx})
                                        event['result']='POSITIVE';positive_queries+=1
                                        r.append(attempt_path,event);attempts[idx]+=1;queries+=1
                                else:
                                    with r.commit_section():
                                        r.append(attempt_path,event);attempts[idx]+=1;queries+=1
                                if queries%16==0:r.runtime.collect_and_check()
                                if queries%512==0:
                                    with r.commit_section():snapshot()
        except r.BudgetStop:stopped=True
        finally:
            assert r.runtime.state()==old_runtime
            assert all(r.meta(d.ROOT/n)==pin for n,pin in pins.items())
            if ready:snapshot()
            else:print(json.dumps({'phase':'interrupted_reconstruction','prior_latest_preserved':True}),flush=True)


if __name__=='__main__':
    p=argparse.ArgumentParser()
    p.add_argument('--output',type=Path,required=True)
    p.add_argument('--imports',type=Path,action='append',default=[])
    p.add_argument('--masks',type=Path,action='append',default=[])
    p.add_argument('--seconds',type=float,default=170)
    p.add_argument('--reconstruct-seconds',type=float,default=600)
    p.add_argument('--queries',type=int,default=128)
    p.add_argument('--per-query',type=float,default=2)
    p.add_argument('--local-calls',type=int,default=200000)
    p.add_argument('--options',type=int,default=128)
    p.add_argument('--growth',type=int,default=0)
    p.add_argument('--nodes',type=int,default=200000)
    p.add_argument('--seed',type=int,default=31)
    p.add_argument('--kind',choices=('all','quiet','four','fork'),default='all')
    p.add_argument('--axes',type=int,nargs='+',default=[0,1,2])
    p.add_argument('--preferred',type=int,nargs='*',default=[])
    a=p.parse_args();assert 0<a.seconds<=170 and 0<=a.queries<=1024 and 0<a.per_query<=12
    assert 0<a.reconstruct_seconds<=600
    assert a.options>0 and a.local_calls>0 and a.growth>=0 and a.nodes>0
    assert a.axes and set(a.axes)<=set(range(3))
    assert len(a.preferred)==len(set(a.preferred)) and set(a.preferred)<=d.BOARD
    a.output=a.output.resolve();a.output.relative_to(d.ROOT);a.output.mkdir(parents=True,exist_ok=True)
    a.imports=[x.resolve() for x in a.imports];a.masks=[x.resolve() for x in a.masks]
    with (a.output/'writer.lock').open('a') as lock:
        fcntl.flock(lock,fcntl.LOCK_EX|fcntl.LOCK_NB);run(a)
