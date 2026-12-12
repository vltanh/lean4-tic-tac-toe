"""Bounded tail-sample repairs; every exported actual board is freshly checked."""
if not __debug__: raise RuntimeError('Assertions required')
from collections import Counter
from contextlib import contextmanager
from pathlib import Path
import argparse,fcntl,hashlib,importlib.util,json,os,signal,struct,sys,time
import domains as d

HERE=Path(__file__).resolve().parent
ROOT=next(p for p in HERE.parents if (p/'ordinary-5x5x5/FiveCube/Board.lean').is_file())
CASE=ROOT/'ordinary-5x5x5'
sys.path[:0]=[str(CASE),str(CASE/'strategy_extensions')]
from last4_early104_guards import runtime
v=runtime.proof.v
spec=importlib.util.spec_from_file_location('global_left_private_engine',HERE/'engine/engine.py')
engine=importlib.util.module_from_spec(spec);sys.modules[spec.name]=engine;spec.loader.exec_module(engine)
RECORD=struct.Struct('<BB5I')

def encoded(v):return (json.dumps(v,sort_keys=True,separators=(',',':'),allow_nan=False)+'\n').encode()
def read(p):return json.loads(Path(p).read_bytes(),object_pairs_hook=v.unique_object)
def meta(p):
    h=hashlib.sha256();n=0
    with Path(p).open('rb')as f:
        for b in iter(lambda:f.read(1<<20),b''):n+=len(b);h.update(b)
    return {'bytes':n,'sha256':h.hexdigest()}
def rel(p):return str(Path(p).resolve().relative_to(ROOT))
def atomic(p,data):
    tmp=Path(p).with_name(Path(p).name+'.next')
    with tmp.open('wb')as f:f.write(encoded(data));f.flush();os.fsync(f.fileno())
    tmp.replace(p)
class Budget(Exception):pass
@contextmanager
def deadline(seconds):
    old=signal.getsignal(signal.SIGALRM);assert signal.getitimer(signal.ITIMER_REAL)==(0.0,0.0)
    def stop(*args):raise Budget()
    signal.signal(signal.SIGALRM,stop);signal.setitimer(signal.ITIMER_REAL,seconds)
    try:yield
    finally:signal.setitimer(signal.ITIMER_REAL,0);signal.signal(signal.SIGALRM,old)
@contextmanager
def protected():
    old=signal.pthread_sigmask(signal.SIG_BLOCK,{signal.SIGALRM})
    try:yield
    finally:signal.pthread_sigmask(signal.SIG_SETMASK,old)

def public_pins():
    paths={Path(__file__),Path(d.__file__),Path(engine.__file__),HERE/'engine/native_finder.cpp',Path(runtime.__file__),Path(runtime.proof.__file__),CASE/'last4_early104_guards/domains.py'}
    paths|={CASE/n for n in runtime.proof.SHARED}
    for p in tuple(paths):
        for parent in p.parents:
            if parent==ROOT:break
            if (parent/'__init__.py').is_file():paths.add(parent/'__init__.py')
    return {rel(p):meta(p)for p in sorted(paths)}

def run(a):
    started=time.monotonic();report=read(a.report);poolmeta=read(a.pool.with_suffix('.json'))
    assert report['candidate_only']is True and report['complete_source']is False
    assert report['base_x']==sorted(d.BASE) and report['base_o']==sorted(d.BEFORE)
    assert report['total']==d.TOTAL and report['target']==153474966
    assert report['winning_exclusions']==1164 and report['double_four_exclusions']==18
    assert meta(a.pool)==poolmeta['pool'] and report['rows']==poolmeta['rows']
    wins,doubles=d.exclusions();indices=report['sample_uncovered'][:a.count]
    assert indices==sorted(set(indices)) and len(indices)<=1000 and not (set(indices)&(wins|doubles))
    tasks={i:d.decode(i)for i in indices}
    task_holes={i:d.holes(x)for i,x in tasks.items()}
    task_bits={i:sum(1<<p for p in x)for i,x in tasks.items()}
    assert all(not d.won(x) and len(d.holes(x))<=1 for x in tasks.values())
    assert set(map(frozenset,v.LINES))==set(d.LINES)
    pins=public_pins()
    for p in [a.report,a.pool,a.pool.with_suffix('.json'),*a.prior]:pins[rel(p)]=meta(p)
    masks=set();frequency=Counter();axis_frequency=Counter()
    with a.pool.open('rb')as f:
        header=f.read(16);assert header[:8]==b'D5POOL1\0'
        count=struct.unpack('<Q',header[8:])[0];assert count==report['rows']
        for _ in range(count):
            raw=f.read(RECORD.size);assert len(raw)==RECORD.size
            q,axis,*hs=RECORD.unpack(raw);assert q in d.BOARD-d.BASE-d.BEFORE and axis in range(3)
            assert all(h<1<<25 for h in hs);masks.update(hs);frequency[q]+=1;axis_frequency[q,axis]+=1
        assert not f.read(1)
    identity={'candidate_only':True,'complete_source':False,'base_x':sorted(d.BASE),'before_o7':sorted(d.BEFORE),
              'sample_indices':indices,'inputs':pins,'mask_count':len(masks),'pool_rows':count,
              'parameters':{k:getattr(a,k)for k in ('seed','seconds','queries','per_query','growth','options','replies')}}
    atomic(a.output/'inputs.json',identity);accepted={};stats=Counter();stopped=False
    def check(i,q,cert):
        x=tasks[i];assert type(q)is int and q in d.BOARD-x-d.BEFORE
        assert not task_holes[i] or task_holes[i]=={q}
        v.check_cert(set(x),set(d.BEFORE|{q}),cert)
    def commit(i,q,cert,origin):
        check(i,q,cert)
        if i in accepted:return
        row={'index':i,'x':sorted(tasks[i]),'o':sorted(d.BEFORE|{q}),'reply':q,'certificate':cert,
             'public_checked':True,'candidate_only':True,'origin':origin}
        with protected():
            with (a.output/'positive.jsonl').open('ab',buffering=0)as f:
                raw=encoded(row);assert f.write(raw)==len(raw);os.fsync(f.fileno())
            accepted[i]=row;stats['actual_acceptances']+=1
    def save():
        unique={}
        for row in accepted.values():
            q=row['reply'];axis,hs=row['certificate'];key=(q,axis,*hs)
            unique.setdefault(key,{'row':[q,axis,hs],'witness_index':row['index'],'witness_x':row['x'],'accepted_sample_indices':[]})['accepted_sample_indices'].append(row['index'])
        originals=[unique[k]for k in sorted(unique)]
        out={'format':'GLOBAL-LEFT-DEGREE5-REPAIR-CANDIDATES-V1','candidate_only':True,'complete_source':False,
             'sample_indices':indices,'accepted_positions':len(accepted),'unknown_indices':[i for i in indices if i not in accepted],
             'originals':originals,'entries':{str(i):[r['reply'],r['certificate']]for i,r in sorted(accepted.items())},
             'all_exported_actual_positions_freshly_checked':True,'saved_coverage_used_as_proof':False,
             'counts':dict(stats),'budget_stopped':stopped,'seconds':time.monotonic()-started,'inputs':pins}
        with protected():
            atomic(a.output/'candidate.json',out)
            if originals:
                raw=b'D5POOL1\0'+struct.pack('<Q',len(originals))+b''.join(RECORD.pack(q,axis,*hs)for q,axis,hs in (r['row']for r in originals))
                tmp=a.output/'originals.bin.next'
                with tmp.open('wb')as f:f.write(raw);f.flush();os.fsync(f.fileno())
                tmp.replace(a.output/'originals.bin')
        print(json.dumps({'accepted':len(accepted),'sample':len(indices),'originals':len(originals),'UNKNOWN':len(indices)-len(accepted),'counts':dict(stats),'seconds':out['seconds']},sort_keys=True),flush=True)
    engine.build();old=runtime.state()
    try:
        with runtime.bounded_runtime(),deadline(a.seconds):
            for path in a.prior:
                raw=path.read_bytes();end=raw.rfind(b'\n')+1
                for line in raw[:end].splitlines():
                    row=json.loads(line,object_pairs_hook=v.unique_object);i=row['index']
                    if i not in tasks:continue
                    assert row['x']==sorted(tasks[i]) and row['o']==sorted(d.BEFORE|{row['reply']})
                    commit(i,row['reply'],row['certificate'],{'kind':'fresh_prior_replay','input':rel(path)})
                    stats['prior_records_processed']+=1
            with engine.Finder(sorted(masks),seed=a.seed,local_calls=250000,options=a.options)as finder:
                for i,x in tasks.items():
                    if i in accepted:continue
                    allowed=d.legal_replies(x)
                    qs=sorted(allowed,key=lambda q:(-frequency[q],q))[:a.replies]
                    stats['attempted_roots']+=1
                    for q in qs:
                        if stats['queries']>=a.queries:break
                        axes=tuple(sorted(range(3),key=lambda axis:(-axis_frequency[q,axis],axis)))
                        cert=finder.fixed(x,d.BEFORE|{q},seconds=a.per_query,growth=a.growth,nodes=1000000,axes=axes,check=False)
                        stats['queries']+=1
                        if cert is None:stats['bounded_UNKNOWN']+=1;continue
                        commit(i,q,cert,{'kind':'fresh_native_actual','native':finder.statistics})
                        stats['new_native_originals']+=1
                        # The occupied-support filter only skips impossible proposals.
                        axis,hs=cert
                        support=0
                        for p in d.BOARD:
                            xyz=(p//25,p//5%5,p%5);local=0
                            for a2 in range(3):
                                if a2!=axis:local=5*local+xyz[a2]
                            if hs[xyz[axis]]&(1<<local):support|=1<<p
                        # Every retained sample board still gets its full actual public check.
                        for j,y in tasks.items():
                            if j in accepted or q in y or support&task_bits[j]:continue
                            try:check(j,q,cert)
                            except AssertionError:continue
                            commit(j,q,cert,{'kind':'fresh_actual_row_reuse','witness_index':i})
                            stats['new_row_reuse_acceptances']+=1
                        if stats['new_native_originals']%25==0:save()
                        break
                    if stats['queries']>=a.queries:break
                    runtime.collect_and_check()
    except Budget:stopped=True
    finally:
        assert runtime.state()==old
        assert all(meta(ROOT/n)==pin for n,pin in pins.items())
        save()

if __name__=='__main__':
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument('--report',type=Path,required=True);p.add_argument('--pool',type=Path,required=True)
    p.add_argument('--output',type=Path,required=True);p.add_argument('--prior',type=Path,nargs='*',default=[])
    p.add_argument('--count',type=int,default=100);p.add_argument('--seconds',type=float,default=170)
    p.add_argument('--queries',type=int,default=100);p.add_argument('--per-query',type=float,default=2)
    p.add_argument('--growth',type=int,default=0);p.add_argument('--options',type=int,default=128)
    p.add_argument('--replies',type=int,default=3);p.add_argument('--seed',type=int,default=1)
    a=p.parse_args();assert 1<=a.count<=1000 and 0<a.seconds<=170 and 0<=a.queries<=2000 and 0<a.per_query<=12
    assert 0<=a.growth<=128 and 1<=a.replies<=115 and 1<=a.options<=1024
    for n in ('report','pool','output'):setattr(a,n,getattr(a,n).resolve())
    a.prior=[q.resolve()for q in a.prior];assert a.output.is_relative_to(HERE) and not a.output.exists()
    a.output.mkdir(parents=True)
    with (a.output/'writer.lock').open('a')as f:
        fcntl.flock(f,fcntl.LOCK_EX|fcntl.LOCK_NB);run(a)
