"""Bounded exact-board H8 candidate completion; every miss stays UNKNOWN."""
if not __debug__:
    raise RuntimeError('Assertions required')
from collections import Counter
from pathlib import Path
import argparse
import fcntl
import importlib.util
import json
import os
import sys
import time
import materialize as m

r,d,HERE=m.r,m.d,m.HERE
spec=importlib.util.spec_from_file_location('normal31_forced_finder',HERE.parent/'engine/engine.py')
engine=importlib.util.module_from_spec(spec);sys.modules[spec.name]=engine;spec.loader.exec_module(engine)


def support(cert):
    axis,masks=cert
    return frozenset(p for p in d.BOARD
        if masks[r.v.ORIENTED[axis][p]%5]>>(r.v.ORIENTED[axis][p]//5)&1)


def run(a):
    started=time.monotonic();raw=r.read(a.seed)
    assert raw['format']=='NORMAL31-FORCED-BOOK-CANDIDATES-V1'
    tasks={**raw['entries'],**raw['partial_entries']}
    assert not set(raw['entries'])&set(raw['partial_entries'])
    expected={};task_states={};initial=[];masks=set()
    for key,entry in sorted(tasks.items(),key=lambda p:int(p[0])):
        index=int(key);assert str(index)==key
        x=d.decode(index);h=entry['reply'];assert d.status(x)['holes']==[h]
        before=d.BEFORE|{h};node=entry['node']
        assert node['x']==sorted(x) and node['o']==sorted(before)
        allowed=d.BOARD-x-before;assert len(allowed)==111
        assert node['unknown']==sorted(set(node['unknown']))
        assert set(node['book'])|set(map(str,node['unknown']))==set(map(str,allowed))
        assert not set(node['book'])&set(map(str,node['unknown']))
        task_states[index]=(x,h,before,sorted(allowed))
        for xp in allowed:
            xx=x|{xp};assert d.status(xx,before)['kind']=='quiet'
            state=m.state_key(xx,before)
            if state in expected:assert expected[state]==(xx,before)
            else:expected[state]=(xx,before)
        for xp,pair in node['book'].items():
            assert isinstance(pair,list) and len(pair)==2
            q,cert=pair;assert r.flat(cert);masks.update(cert[1])
            initial.append((x|{int(xp)},before,q,cert,{'kind':'seed_leaf','parent':index,'X8':int(xp)}))
    pins=r.inputs()
    for path in [Path(__file__),Path(m.__file__),HERE.parent/'engine/engine.py',
                 HERE.parent/'engine/native_finder.cpp',a.seed,*a.masks]:
        pins[r.relative(path)]=r.meta(path)
    for path in a.masks:
        obj=r.read(path)
        for row in obj['supports']:
            assert len(row)==3 and r.flat(row[1:]);masks.update(row[2])
    identity={'format':'NORMAL31-FORCED-H8-FILL-INPUTS-V1','candidate_only':True,
              'inputs':pins,'parents':sorted(task_states),'mask_pool_sha256':r.digest(r.encoded(sorted(masks)))}
    r.atomic(a.output/'inputs.json',identity,immutable=True)
    accepted={};options={};option_keys=set();counts=Counter();attempts=Counter()
    journal=a.output/'positive.jsonl';attempt_path=a.output/'attempts.jsonl'
    stopped=False;queries=0

    def admit(xx,before,q,cert,origin,*,write=True):
        key=m.state_key(xx,before);assert key in expected and expected[key]==(xx,before)
        m.actual_check(xx,before,q,cert)
        if key not in accepted:
            record={'x8':sorted(xx),'before_o7':sorted(before),'reply':q,'certificate':cert,
                    'candidate_only':True,'public_checked':True,'provenance':origin}
            with r.commit_section():
                if write:r.append(journal,record)
                accepted[key]=record
                op=(tuple(sorted(before)),q,r.encoded(cert))
                if op not in option_keys:
                    option_keys.add(op)
                    options.setdefault(before,[]).append((q,cert,support(cert)))

    def save():
        complete,partial,missing={},{},{}
        for index,(x,h,before,children) in sorted(task_states.items()):
            book,unknown={},[]
            for xp in children:
                xx=x|{xp};key=m.state_key(xx,before)
                if key in accepted:
                    row=accepted[key];book[str(xp)]=[row['reply'],row['certificate']]
                else:
                    unknown.append(xp);missing[key]={'x8':sorted(xx),'before_o7':sorted(before)}
            node={'x':sorted(x),'o':sorted(before),'book':book,'unknown':unknown}
            (partial if unknown else complete)[str(index)]={'reply':h,'node':node}
        report={'candidate_only':True,'complete_source':False,'assigned_parents':len(task_states),
                'completed_parents':len(complete),'partial_parents':len(partial),
                'complete_assigned_catalog':not partial,'accepted_distinct_H8':len(accepted),
                'missing_distinct_H8':len(missing),'missing_ordered_bindings':sum(len(v['node']['unknown'])for v in partial.values()),
                'counts':dict(counts),'queries':queries,'budget_stopped':stopped,
                'seconds':time.monotonic()-started}
        r.atomic(a.output/'candidate.json',{'format':'NORMAL31-FORCED-BOOK-CANDIDATES-V1',
                 'entries':complete,'partial_entries':partial,'report':report,'inputs':pins})
        r.atomic(a.output/'late.json',{'format':'NORMAL31-FORCED-LATE-CANDIDATES-V1',
                 'candidate_only':True,'complete_source':False,'entries':complete})
        r.atomic(a.output/'missing.json',{'candidate_only':True,'targets':[missing[k]for k in sorted(missing)]})
        print(json.dumps(report,sort_keys=True),flush=True)

    def complete_lines(path):
        if not path.exists():return []
        raw=path.read_bytes();end=raw.rfind(b'\n')+1
        if end<len(raw):
            with path.open('r+b')as stream:stream.truncate(end);stream.flush();os.fsync(stream.fileno())
        return [json.loads(line,object_pairs_hook=r.v.unique_object)for line in raw[:end].splitlines()]

    engine.build();old=r.runtime.state()
    try:
        with r.runtime.bounded_runtime(),r.deadline(a.seconds):
            for row in complete_lines(journal):
                assert row['candidate_only'] is True and row['public_checked'] is True
                admit(frozenset(row['x8']),frozenset(row['before_o7']),row['reply'],
                      row['certificate'],row['provenance'],write=False)
                counts['restored_actual_checks']+=1
            for row in complete_lines(attempt_path):
                assert row['key'] in expected and row['result'] in ('UNKNOWN','POSITIVE')
                attempts[row['key']]+=1
            for xx,before,q,cert,origin in initial:
                if m.state_key(xx,before) not in accepted:
                    admit(xx,before,q,cert,origin);counts['fresh_seed_checks']+=1
            agenda=sorted(expected,key=lambda k:(attempts[k],tuple(sorted(expected[k][1])),k))
            with engine.Finder(sorted(masks),seed=a.random_seed,local_calls=200000,options=256)as finder:
                for key in agenda:
                    if key in accepted:continue
                    xx,before=expected[key]
                    found=False
                    for q,cert,reserved in sorted(options.get(before,()),key=lambda row:(len(row[2]),row[0],row[1])):
                        if q in xx or reserved&xx:continue
                        try:m.actual_check(xx,before,q,cert)
                        except AssertionError:continue
                        admit(xx,before,q,cert,{'kind':'fresh_same_O7_original_reuse'})
                        counts['fresh_original_reuse']+=1;found=True;break
                    if found:continue
                    if queries>=a.queries:continue
                    preferred=(104,24,81,41,83,43,4,32,94,121)
                    rank={q:i for i,q in enumerate(preferred)}
                    choices=sorted(d.BOARD-xx-before,key=lambda q:(rank.get(q,len(rank)),q))
                    q=choices[attempts[key]%min(len(choices),10)]
                    cert=finder.fixed(xx,before|{q},seconds=a.per_query,growth=a.growth,
                                      nodes=300000,axes=(0,1,2),check=False)
                    event={'key':key,'reply':q,'result':'UNKNOWN','statistics':dict(finder.statistics)}
                    if cert is not None:
                        with r.commit_section():
                            admit(xx,before,q,cert,{'kind':'native','query_reply':q})
                            event['result']='POSITIVE';counts['native_positives']+=1
                            r.append(attempt_path,event);attempts[key]+=1;queries+=1
                    else:
                        with r.commit_section():r.append(attempt_path,event);attempts[key]+=1;queries+=1
                    if queries%16==0:
                        with r.commit_section():save()
                        r.runtime.collect_and_check()
    except r.BudgetStop:stopped=True
    finally:
        assert r.runtime.state()==old
        assert all(r.meta(d.ROOT/name)==pin for name,pin in pins.items())
        save()


if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--seed',type=Path,required=True)
    p.add_argument('--masks',type=Path,action='append',default=[])
    p.add_argument('--output',type=Path,required=True)
    p.add_argument('--seconds',type=float,default=170);p.add_argument('--queries',type=int,default=256)
    p.add_argument('--per-query',type=float,default=1.5);p.add_argument('--growth',type=int,default=4)
    p.add_argument('--random-seed',type=int,default=31);a=p.parse_args()
    assert 0<a.seconds<=170 and 0<=a.queries<=1024 and 0<a.per_query<=12 and a.growth>=0
    a.seed=a.seed.resolve();a.masks=[x.resolve()for x in a.masks];a.output=a.output.resolve()
    assert a.output.is_relative_to(HERE);a.output.mkdir(parents=True,exist_ok=True)
    with (a.output/'writer.lock').open('a')as lock:
        fcntl.flock(lock,fcntl.LOCK_EX|fcntl.LOCK_NB);run(a)
