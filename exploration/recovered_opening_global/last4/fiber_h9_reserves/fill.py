"""Bounded flat H9 recovery, using freshly checked H8 shadow exchanges first."""
if not __debug__:
    raise RuntimeError('Assertions required')
import argparse,fcntl,hashlib,json,os,random,resource,signal,time
from collections import Counter
from contextlib import contextmanager
from pathlib import Path
import domains as d

class Budget(Exception):pass
class Rejected(Exception):pass
def alarm(*_):raise Budget('wall budget')
def rss():
    return next(int(s.split()[1])for s in Path('/proc/self/status').read_text().splitlines()
                if s.startswith('VmRSS:'))
@contextmanager
def protected():
    old=signal.pthread_sigmask(signal.SIG_BLOCK,{signal.SIGALRM})
    try:yield
    finally:signal.pthread_sigmask(signal.SIG_SETMASK,old)
@contextmanager
def limited():
    old=resource.getrlimit(resource.RLIMIT_AS)
    cap=min([512<<20]+[v for v in old if v!=resource.RLIM_INFINITY])
    resource.setrlimit(resource.RLIMIT_AS,(cap,old[1]))
    try:yield
    finally:resource.setrlimit(resource.RLIMIT_AS,old)
def append(path,value):
    raw=d.encoded(value)
    with path.open('ab',buffering=0)as f:
        assert f.write(raw)==len(raw);os.fsync(f.fileno())
def read_journal(path):
    raw=path.read_bytes()if path.exists()else b''
    if raw and not raw.endswith(b'\n'):
        end=raw.rfind(b'\n')+1
        with protected(),path.open('r+b')as f:
            f.truncate(end);f.flush();os.fsync(f.fileno())
        raw=raw[:end]
    return [json.loads(s,object_pairs_hook=d.unique,parse_constant=d.bad_constant)for s in raw.splitlines()]
def snapshot(folder):
    pointer=d.read(folder/'latest.json');snap=(folder/pointer['snapshot']).resolve()
    snap.relative_to(folder.resolve());assert d.meta(snap/'manifest.json')==pointer['manifest']
    manifest=d.read(snap/'manifest.json')
    for name,pin in manifest['files'].items():
        p=(snap/name).resolve();p.relative_to(snap);assert d.meta(p)==pin
    return snap,manifest
def crop(row,x):
    oo,axis,masks=row;out=list(masks);other=[j for j in range(3)if j!=axis]
    for p in set(oo)|set(x):
        c=(p//25,p//5%5,p%5);out[c[axis]]&=~(1<<(5*c[other[0]]+c[other[1]]))
    return [list(oo),axis,out]

def registry(frame,work):
    late={}
    for index in d.FRAMES[frame][2]:
        folder=work/frame/str(index)
        if not(folder/'latest.json').exists():return None
        snap,_=snapshot(folder);node=d.read(snap/'book.json');t=d.tasks()[frame,index]
        if node['unknown']:return None
        assert node['x']==sorted(t['x']) and node['o']==sorted(t['o'])
        assert set(node['book'])==set(map(str,t['children']))
        late[str(index)]={'reply':t['reply'],'node':node}
    return {'format':'LAST4-FIBER-H9-LATE-CANDIDATES-V1','frame':frame,'late':late}

def main(a):
    assert 0<a.seconds<=180 and 0<a.query_seconds<=8 and 0<=a.queries<=5000
    assert 0<=a.growth<=32 and 1<=a.options<=2048 and 1<=a.nodes<=4000000
    assert 1<=a.local_calls<=4000000 and 1<=a.replies<=8
    assert a.snapshot and '/'not in a.snapshot and '\\'not in a.snapshot
    work=a.output.resolve();work.relative_to(d.ROOT);job=work/a.frame;job.mkdir(parents=True,exist_ok=True)
    started=time.monotonic();end=started+a.seconds;stats=Counter();stop='visited all parents';finder=None;pins={}
    with(job/'writer.lock').open('a+b')as lease:
        fcntl.flock(lease,fcntl.LOCK_EX|fcntl.LOCK_NB)
        old_handler=signal.signal(signal.SIGALRM,alarm);old_timer=signal.getitimer(signal.ITIMER_REAL)
        signal.setitimer(signal.ITIMER_REAL,min(a.seconds,old_timer[0])if old_timer[0]>0 else a.seconds)
        try:
            with limited():
                if a.engine:
                    d.ENGINE_HOME=a.engine.resolve();d.ENGINE_HOME.relative_to(d.ROOT)
                from common import engine,proof,engine_paths,proof_paths
                import marking
                def alive():
                    if time.monotonic()>=end:raise Budget('wall budget')
                    if rss()>240*1024:raise Budget('RSS soft ceiling')
                tasks=d.tasks();indices=d.FRAMES[a.frame][2]
                if a.indices:
                    requested=[int(v)for v in a.indices.split(',')]
                    assert len(set(requested))==len(requested)and set(requested)<=set(indices)
                    indices=sorted(requested)
                hint_root=(a.hints or d.HERE/'h8_hints'/a.frame).resolve()
                hint_root.relative_to(d.ROOT);hs,hm=snapshot(hint_root)
                table=d.read(hs/'table.json');tokens=d.read(hs/'coverage.json');rows=table['supports']
                assert table['frame']==a.frame and table['base_x']==d.FRAMES[a.frame][0]
                assert table['before_o7']==d.FRAMES[a.frame][1]
                assert len(tokens)==6216 and all(type(t)is int and 0<=t<=len(rows)for t in tokens)
                mask_data=d.read(a.masks);pool=set(mask_data['masks']if isinstance(mask_data,dict)else mask_data)
                pool|={m for row in rows for m in row[2]};pool|={0,(1<<25)-1}
                assert all(type(m)is int and 0<=m<1<<25 for m in pool)
                paths=[Path(__file__).resolve(),d.HERE/'domains.py',d.HERE/'common.py',d.HERE/'marking.py',
                       d.TASK_FILE,d.CONTROLLER/'fiber_domains.py',hs/'manifest.json',hs/'table.json',
                       hs/'coverage.json',a.masks.resolve()]+engine_paths()+proof_paths()
                pins={str(p.relative_to(d.ROOT)):d.meta(p)for p in sorted(set(paths))};pins.update(marking.inputs())
                marking.build();alive()
                with proof.response_runtime():
                    for index in indices:
                        alive();t=tasks[a.frame,index];base,before,children=t['x'],t['o'],t['children']
                        roots=tuple(base|{p}for p in children);folder=job/str(index);folder.mkdir(exist_ok=True)
                        snap=folder/'snapshots'/a.snapshot;assert not snap.exists()
                        records=read_journal(folder/'positive.jsonl');replayed=False;local=Counter()
                        with marking.Coverage(base,before,roots)as cover:
                            try:
                                for record in records:
                                    alive();i=record['child_index'];row=record['row']
                                    assert record['frame']==a.frame and record['index']==index
                                    assert type(i)is int and 0<=i<109 and record['x']==sorted(roots[i])
                                    assert record['public_checked']is True
                                    assert hashlib.sha256(d.encoded(row)).hexdigest()==record['row_sha256']
                                    ticket=cover.probe(row)
                                    if ticket['gain']:cover.check(ticket,i);cover.commit(ticket)
                                    else:cover.discard(ticket);engine.check_certificate(roots[i],row[0],row[1:])
                                    pool.update(row[2])
                                replayed=True
                                def admit(row,origin,actual=None):
                                    alive();ticket=cover.probe(row)
                                    if not ticket['gain']:cover.discard(ticket);return False
                                    try:cover.check(ticket,actual)
                                    except AssertionError as exc:
                                        cover.discard(ticket);raise Rejected('actual certificate rejected')from exc
                                    except BaseException:cover.discard(ticket);raise
                                    i=ticket['witness']if actual is None else actual
                                    rec={'frame':a.frame,'index':index,'child_index':i,'x':sorted(roots[i]),
                                         'row':ticket['row'],'row_sha256':ticket['row_sha256'],
                                         'candidate_only':True,'public_checked':True,'origin':origin}
                                    with protected():append(folder/'positive.jsonl',rec);cover.commit(ticket)
                                    pool.update(row[2]);local['originals']+=1;stats['originals']+=1
                                    if actual is not None:assert cover.get(actual)
                                    if a.log_positives:print('FIBER_H9_ORIGINAL '+json.dumps(rec,sort_keys=True),flush=True)
                                    return True
                                # Insert the erased real mark into a checked pure H8
                                # shadow; accept only exact equality of final O sets.
                                for i,x9 in enumerate(roots):
                                    alive()
                                    if cover.get(i):continue
                                    for erased in sorted(x9-set(d.FRAMES[a.frame][0])):
                                        y=x9-{erased};j=d.index_of(a.frame,y);token=tokens[j]
                                        if not token:continue
                                        old_o,axis,masks=rows[token-1];oo=frozenset(old_o)
                                        if x9&oo:continue
                                        cert=[axis,list(masks)]
                                        try:engine.check_certificate(y,oo,cert)
                                        except AssertionError:local['shadow_rejected']+=1;continue
                                        q,child=proof.response.defensive_response(x9,oo,erased,cert)
                                        if q is None or not d.flat(child):continue
                                        final=oo|{q}
                                        if len(final)!=9 or not before<final:continue
                                        actual,=final-before
                                        if actual in x9:continue
                                        admit([sorted(final),child[0],list(child[1])],
                                              {'kind':'checked_H8_shadow_then_pure_response','shadow_index':j,
                                               'erased':erased,'old_o':sorted(oo),'virtual_response':q},i)
                                        local['shadow_hits']+=1
                                        if cover.get(i):break
                                # Changed-O crops are proposals only; exact actual
                                # local games and matching remain mandatory.
                                if cover.copy()[1]<109:
                                    for row in rows:
                                        alive();final=frozenset(row[0])|before
                                        if len(final)!=9 or final&base:continue
                                        candidate=crop([sorted(final),row[1],list(row[2])],base)
                                        try:admit(candidate,{'kind':'H8_original_add_block_crop'})
                                        except Rejected:local['crop_rejected']+=1
                                        if cover.copy()[1]==109:break
                                bounds={q:[d.capacity(before|{q},axis)for axis in range(3)]
                                        for q in d.BOARD-base-before}
                                preference={q:i for i,q in enumerate((43,91,31,81,61,24,100,124,120,6,67,76))}
                                pending=[i for i in range(109)if not cover.get(i)]
                                random.Random(a.seed+index).shuffle(pending)
                                for i in pending:
                                    alive()
                                    if cover.get(i):continue
                                    x9=roots[i];choices=sorted(d.BOARD-x9-before,
                                        key=lambda q:(preference.get(q,99),min(bounds[q]),q))
                                    choices=[q for q in choices if min(bounds[q])<=107]
                                    solved=False
                                    for q in choices[:a.replies]:
                                        alive()
                                        if stats['native_queries']>=a.queries:raise Budget('query budget')
                                        if finder is None:
                                            finder=engine.Finder(pool,seed=a.seed,local_calls=a.local_calls,options=a.options)
                                        axes=tuple(sorted(range(3),key=lambda axis:(bounds[q][axis],axis)))
                                        cert=finder.fixed(x9,before|{q},seconds=min(a.query_seconds,max(.001,end-time.monotonic())),
                                                          growth=a.growth,nodes=a.nodes,axes=axes,check=False)
                                        stats['native_queries']+=1
                                        if cert is None:continue
                                        admit([sorted(before|{q}),cert[0],list(cert[1])],
                                              {'kind':'native_then_public_actual','statistics':finder.statistics,
                                               'growth':a.growth,'options':a.options,'seed':a.seed},i)
                                        solved=True;break
                                    local['UNKNOWN']+=not solved
                            finally:
                                with protected():
                                    if replayed:
                                        values,count=cover.copy();book={}
                                        for i,token in enumerate(values):
                                            if not token:continue
                                            oo,axis,masks=cover.rows[token-1];q,=frozenset(oo)-before
                                            assert q not in roots[i] and frozenset(oo)==before|{q}
                                            book[str(children[i])]=[q,[axis,list(masks)]]
                                        node={'x':sorted(base),'o':sorted(before),'book':book,
                                              'unknown':[children[i]for i,tok in enumerate(values)if not tok]}
                                        for name,pin in pins.items():assert d.meta(d.ROOT/name)==pin
                                        snap.mkdir(parents=True)
                                        d.atomic(snap/'table.json',{'frame':a.frame,'index':index,'supports':cover.rows,
                                                                 'candidate_only':True,'complete_source':False},immutable=True)
                                        d.atomic(snap/'coverage.json',values,immutable=True)
                                        d.atomic(snap/'book.json',node,immutable=True)
                                        d.atomic(snap/'progress.json',{'candidate_only':True,'covered':count,'required':109,
                                                                     'stats':dict(local)},immutable=True)
                                        manifest={'candidate_only':True,'complete_source':False,'inputs':pins,
                                                  'files':{n:d.meta(snap/n)for n in ('table.json','coverage.json','book.json','progress.json')},
                                                  'journal':d.meta(folder/'positive.jsonl')if(folder/'positive.jsonl').exists()else None}
                                        d.atomic(snap/'manifest.json',manifest,immutable=True)
                                        d.atomic(folder/'latest.json',{'snapshot':str(snap.relative_to(folder)),
                                                                     'manifest':d.meta(snap/'manifest.json')})
                                        print(json.dumps({'frame':a.frame,'index':index,'covered':count,'required':109,
                                                          'stats':dict(local)}),flush=True)
                        if finder is not None:finder.close();finder=None
                    out=registry(a.frame,work)
                    if out is not None:d.atomic(job/'registry.json',out)
        except Budget as exc:stop=str(exc)
        finally:
            signal.setitimer(signal.ITIMER_REAL,0);signal.signal(signal.SIGALRM,old_handler)
            if old_timer[0]>0:signal.setitimer(signal.ITIMER_REAL,max(.001,old_timer[0]-(time.monotonic()-started)),old_timer[1])
            if finder is not None:finder.close()
            report={'candidate_only':True,'complete_source':False,'frame':a.frame,'snapshot':a.snapshot,
                    'stop':stop,'stats':dict(stats),'seconds':time.monotonic()-started,
                    'peak_rss_kib':resource.getrusage(resource.RUSAGE_SELF).ru_maxrss,'inputs':pins}
            d.atomic(job/'runs'/(a.snapshot+'.json'),report,immutable=True)
            print(json.dumps(report,sort_keys=True),flush=True)

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--frame',choices=sorted(d.FRAMES),required=True)
    p.add_argument('--output',type=Path,default=d.HERE/'work');p.add_argument('--hints',type=Path)
    p.add_argument('--engine',type=Path);p.add_argument('--masks',type=Path,required=True)
    p.add_argument('--snapshot',required=True);p.add_argument('--indices')
    p.add_argument('--seconds',type=float,default=170);p.add_argument('--query-seconds',type=float,default=6)
    p.add_argument('--queries',type=int,default=64);p.add_argument('--replies',type=int,default=3)
    p.add_argument('--growth',type=int,default=0);p.add_argument('--nodes',type=int,default=500000)
    p.add_argument('--options',type=int,default=128);p.add_argument('--local-calls',type=int,default=200000)
    p.add_argument('--seed',type=int,default=981243);p.add_argument('--log-positives',action='store_true')
    main(p.parse_args())
