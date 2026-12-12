"""Bounded, candidate-only repairs for an explicitly assigned H7 subset.

Snapshot selectors are hints. Every used shadow and every saved actual board
is checked by the public checker. No interrupted query proves a negative.
"""
if not __debug__:
    raise RuntimeError('Assertions are required')
from array import array
from collections import Counter
from contextlib import contextmanager
from itertools import product
from math import comb
from pathlib import Path
import argparse
import fcntl
import hashlib
import importlib.util
import json
import os
import signal
import sys
import time

HERE = Path(__file__).resolve().parent
ROOT = next(p for p in HERE.parents if (p/'ordinary-5x5x5/FiveCube/Board.lean').is_file())
CASE = ROOT/'ordinary-5x5x5'
sys.path[:0] = [str(CASE),str(CASE/'strategy_extensions')]
from last4_early104_guards import runtime
v,response,proof = runtime.proof.v,runtime.proof.response,runtime.proof
spec = importlib.util.spec_from_file_location('isolated_h7_repair_engine',HERE/'engine/engine.py')
engine = importlib.util.module_from_spec(spec)
sys.modules[spec.name] = engine
spec.loader.exec_module(engine)
BOARD = frozenset(range(125))
LINES = set()
for direction in product((-1,0,1),repeat=3):
    if not any(direction):
        continue
    starts = [range(5) if q == 0 else (0,) if q == 1 else (4,) for q in direction]
    for start in product(*starts):
        LINES.add(frozenset(sum((start[j]+i*direction[j])*(25,5,1)[j]
                               for j in range(3)) for i in range(5)))
assert len(LINES) == 109 and LINES == set(map(frozenset,v.LINES))


def won(x): return any(line <= x for line in LINES)
def holes(x,o): return {next(iter(line-x)) for line in LINES if not line&o and len(line&x)==4}
def encoded(x): return (json.dumps(x,sort_keys=True,separators=(',',':'),allow_nan=False)+'\n').encode()
def meta(p):
    raw = Path(p).read_bytes()
    return {'bytes':len(raw),'sha256':hashlib.sha256(raw).hexdigest()}
def read(p):
    def bad(x): raise ValueError(x)
    return json.loads(Path(p).read_text(),object_pairs_hook=v.unique_object,parse_constant=bad)
def rel(p): return str(Path(p).resolve().relative_to(ROOT))
def flat(c):
    return (isinstance(c,list) and len(c)==2 and type(c[0]) is int and c[0] in range(3)
            and isinstance(c[1],list) and len(c[1])==5
            and all(type(h) is int and 0<=h<1<<25 for h in c[1]))
def atomic(p,obj):
    p=Path(p);p.parent.mkdir(parents=True,exist_ok=True);temp=p.with_name(p.name+'.next')
    with temp.open('wb') as stream:
        stream.write(encoded(obj));stream.flush();os.fsync(stream.fileno())
    temp.replace(p)
def append(p,obj):
    with Path(p).open('ab',buffering=0) as stream:
        raw=encoded(obj);assert stream.write(raw)==len(raw);os.fsync(stream.fileno())


class BudgetStop(Exception): pass
@contextmanager
def deadline(seconds):
    old=signal.getsignal(signal.SIGALRM)
    assert signal.getitimer(signal.ITIMER_REAL)==(0.0,0.0)
    def stop(*args): raise BudgetStop()
    signal.signal(signal.SIGALRM,stop);signal.setitimer(signal.ITIMER_REAL,seconds)
    try: yield
    finally:
        signal.setitimer(signal.ITIMER_REAL,0);signal.signal(signal.SIGALRM,old)
@contextmanager
def commit():
    old=signal.pthread_sigmask(signal.SIG_BLOCK,{signal.SIGALRM})
    try: yield
    finally: signal.pthread_sigmask(signal.SIG_SETMASK,old)


def public_inputs():
    paths={Path(runtime.__file__),Path(proof.__file__),CASE/'last4_early104_guards/domains.py'}
    paths|={CASE/n for n in proof.SHARED}
    for p in tuple(paths):
        for parent in p.parents:
            if parent==ROOT: break
            q=parent/'__init__.py'
            if q.is_file(): paths.add(q)
    return {rel(p):meta(p) for p in sorted(paths)}


def run(a):
    started=time.monotonic();raw=read(a.tasks);frame=raw['frame']
    base,before=frozenset(frame['base_x']),frozenset(frame['before_o'])
    assert len(base)==4 and len(before)==6 and not base&before and frame['degree']==3
    variables=sorted(BOARD-base-before);offset={p:i for i,p in enumerate(variables)}
    total=comb(len(variables),3);assert total==246905
    def index(x):
        assert base<=x and len(x)==7 and not x&before
        z=sorted(offset[p] for p in x-base);assert len(z)==3
        return sum(comb(q,j+1) for j,q in enumerate(z))
    tasks={}
    for t in raw['tasks']:
        i=t['index'];x=frozenset(t['x']);h=t.get('forced_reply')
        assert type(i)is int and index(x)==i and t['before_o']==sorted(before) and not won(x)
        assert holes(x,before)==({h} if h is not None else set())
        if a.indices and i not in a.indices: continue
        assert i not in tasks;tasks[i]=(x,h)
    assert tasks and (not a.indices or set(tasks)==set(a.indices))
    manifest=read(a.snapshot/'manifest.json')
    assert manifest['candidate_only'] is True and manifest['complete_source'] is False
    for name,pin in manifest['files'].items(): assert meta(a.snapshot/name)==pin,name
    table=read(a.snapshot/'table.json');tf=table['frame']
    assert table['candidate_only'] is True and not table['complete_source']
    assert tf['base_x']==sorted(base) and tf['before_o']==sorted(before) and tf['degree']==3
    assert tf['variables']==variables
    rows=table['supports']
    for oo,axis,masks in rows:
        o=frozenset(oo);assert oo==sorted(o) and len(o)==7 and before<o and not o&base
        assert flat([axis,masks])
    tokens=array('I');tokens.frombytes((a.snapshot/'table.coverage').read_bytes())
    if sys.byteorder!='little': tokens.byteswap()
    assert tokens.itemsize==4 and len(tokens)==total and max(tokens)<=len(rows)
    pins=public_inputs()
    for p in [Path(__file__),a.tasks,a.snapshot/'table.json',a.snapshot/'table.coverage',
              a.snapshot/'manifest.json',HERE/'engine/engine.py',HERE/'engine/native_finder.cpp',*a.prior]:
        pins[rel(p)]=meta(p)
    identity={'candidate_only':True,'complete_source':False,'indices':sorted(tasks),
              'base_x':sorted(base),'before_o':sorted(before),'inputs':pins,'parameters':{
              k:getattr(a,k) for k in ('seed','queries','growth','per_query','direct_replies','direct_seconds')}}
    atomic(a.output/'inputs.json',identity)
    journal=a.output/'positive.jsonl';stats=Counter();direct={};books={i:{} for i in tasks}
    checked=set();invalid=set();masks={h for row in rows for h in row[2]};stopped=False
    frequency=Counter(next(iter(set(row[0])-before)) for row in rows)
    safe={}
    for i,(x,h) in tasks.items():
        qs=[h] if h is not None else sorted(BOARD-x-before)
        safe[i]=[q for q in qs if all(not won(x|{p}) and len(holes(x|{p},before|{q}))<=1
                                   for p in BOARD-x-before-{q})]
        assert safe[i],('No pure first-response candidate',i)
    def check(x,o,cert):
        assert len(x)==len(o) and not x&o and not won(x) and flat(cert)
        v.check_cert(set(x),set(o),cert)
    def admit(i,q,cert,origin,xp=None,q8=None,write=True):
        x,h=tasks[i];assert q in safe[i]
        if xp is None:
            check(x,before|{q},cert)
            if i in direct: return
            record={'kind':'direct','index':i,'reply':q,'certificate':cert,'origin':origin}
        else:
            assert type(xp)is int and xp in BOARD-x-before-{q}
            assert type(q8)is int and q8 in BOARD-x-before-{q,xp}
            xx=x|{xp};oo=before|{q,q8};hs=holes(xx,before|{q})
            assert not hs or hs=={q8}
            check(xx,oo,cert)
            if xp in books[i].get(q,{}): return
            record={'kind':'leaf','index':i,'reply':q,'xp':xp,'q8':q8,'certificate':cert,'origin':origin}
        record.update(public_checked=True,candidate_only=True)
        with commit():
            if write: append(journal,record)
            if xp is None: direct[i]=[q,cert]
            else: books[i].setdefault(q,{})[xp]=[q8,cert]
            masks.update(cert[1])
    def chosen(i):
        return min(safe[i],key=lambda q:(-len(books[i].get(q,{})),-frequency[q],q))
    def save():
        complete,partial,missing={}, {},[]
        for i,(x,h) in sorted(tasks.items()):
            if i in direct: continue
            q=chosen(i);book=books[i].get(q,{})
            allowed=BOARD-x-before-{q};assert len(allowed)==111 and set(book)<=allowed
            unknown=sorted(allowed-set(book))
            node={'x':sorted(x),'o':sorted(before|{q}),'book':{str(p):book[p] for p in sorted(book)},'unknown':unknown}
            (partial if unknown else complete)[str(i)]={'reply':q,'node':node}
            missing.extend({'index':i,'reply':q,'xp':p,'x8':sorted(x|{p}),'before_o7':sorted(before|{q})}for p in unknown)
        report={'candidate_only':True,'complete_source':False,'assigned_parents':len(tasks),
                'direct':len(direct),'complete_books':len(complete),'partial_books':len(partial),
                'missing_children':len(missing),'counts':dict(stats),'budget_stopped':stopped,
                'seconds':time.monotonic()-started}
        payload={'format':'EXACT-ASSIGNED-H7-REPAIR-CANDIDATES-V1','candidate_only':True,
                 'complete_source':False,'tasks_pin':meta(a.tasks),'inputs':pins,
                 'direct':{str(i):direct[i] for i in sorted(direct)},'entries':complete,
                 'partial_entries':partial,'report':report}
        with commit():
            atomic(a.output/'candidate.json',payload)
            atomic(a.output/'late.json',{'candidate_only':True,'entries':complete})
            atomic(a.output/'missing.json',{'candidate_only':True,'targets':missing})
        print(json.dumps(report,sort_keys=True),flush=True)
    engine.build();old=runtime.state()
    try:
        with runtime.bounded_runtime(),deadline(a.seconds):
            for p in a.prior:
                data=p.read_bytes();end=data.rfind(b'\n')+1
                for line in data[:end].splitlines():
                    row=json.loads(line,object_pairs_hook=v.unique_object)
                    if row['index'] not in tasks: continue
                    assert row['public_checked'] is True and row['candidate_only'] is True
                    admit(row['index'],row['reply'],row['certificate'],row['origin'],
                          row.get('xp'),row.get('q8'))
                    stats['prior_records_fresh_checked']+=1
            if a.direct_replies:
                with engine.Finder(sorted(masks),seed=a.seed,local_calls=200000,options=256) as finder:
                    for i,(x,h) in sorted(tasks.items()):
                        if i in direct or len(books[i].get(chosen(i),{}))==111: continue
                        qs=sorted(safe[i],key=lambda q:(-frequency[q],q))[:a.direct_replies]
                        for q in qs:
                            if stats['queries']>=a.queries: break
                            cert=finder.fixed(x,before|{q},seconds=a.direct_seconds,growth=0,nodes=500000,check=False)
                            stats['queries']+=1
                            if cert is None: stats['UNKNOWN']+=1;continue
                            admit(i,q,cert,{'kind':'fresh_native_direct'});stats['native_direct']+=1;break
                        save()
            for i,(x,h) in sorted(tasks.items()):
                if i in direct: continue
                for xp in sorted(BOARD-x-before):
                    if h is not None and xp==h: continue
                    if h is not None and xp in books[i].get(h,{}): continue
                    xx=x|{xp}
                    for erased in sorted(xx-base):
                        shadow=xx-{erased};si=index(shadow);token=tokens[si]
                        if not token or (si,token) in invalid: continue
                        final,axis,raw_masks=rows[token-1];vo=frozenset(final);q,=vo-before
                        if q in xx: continue
                        if h is not None and q!=h and holes(xx,vo)!={h}: continue
                        cert=[axis,list(raw_masks)]
                        key=(si,token)
                        if key not in checked:
                            try: check(shadow,vo,cert)
                            except AssertionError:
                                invalid.add(key);stats['rejected_shadow_candidates']+=1;continue
                            checked.add(key);stats['fresh_shadows']+=1
                        q2,child=response.defensive_response(xx,vo,erased,cert)
                        assert type(q2)is int and q2 in BOARD-xx-vo and flat(child)
                        for first,second in ((q,q2),(q2,q)):
                            if first not in safe[i] or xp==first or xp in books[i].get(first,{}): continue
                            assert before|{first,second}==vo|{q2}
                            admit(i,first,child,{'kind':'fresh_exact_shadow_exchange','index':si,
                                  'token':token,'erased':erased},xp,second)
                            stats['projected_bindings']+=1
                        if h is not None and xp in books[i].get(h,{}): break
                save();runtime.collect_and_check()
            with engine.Finder(sorted(masks),seed=a.seed+100,local_calls=300000,options=512) as finder:
                for i,(x,h) in sorted(tasks.items()):
                    if i in direct: continue
                    q=chosen(i);o=before|{q}
                    for xp in sorted(BOARD-x-o):
                        if xp in books[i].get(q,{}): continue
                        xx=x|{xp};hs=holes(xx,o);assert len(hs)<=1 and not won(xx)
                        qs=sorted(hs) if hs else sorted(BOARD-xx-o,key=lambda p:(-frequency[p],p))
                        for actual in qs[:a.replies]:
                            if stats['queries']>=a.queries: break
                            cert=finder.fixed(xx,o|{actual},seconds=a.per_query,growth=a.growth,nodes=1000000,check=False)
                            stats['queries']+=1
                            if cert is None: stats['UNKNOWN']+=1;continue
                            admit(i,q,cert,{'kind':'fresh_native_H8'},xp,actual)
                            stats['native_H8']+=1;break
                    save();runtime.collect_and_check()
    except BudgetStop:
        stopped=True
    finally:
        assert runtime.state()==old
        assert all(meta(ROOT/n)==pin for n,pin in pins.items())
        save()


if __name__=='__main__':
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--tasks',type=Path,required=True)
    parser.add_argument('--snapshot',type=Path,required=True)
    parser.add_argument('--output',type=Path,required=True)
    parser.add_argument('--prior',type=Path,nargs='*',default=[])
    parser.add_argument('--indices',type=int,nargs='*')
    parser.add_argument('--seconds',type=float,default=170)
    parser.add_argument('--queries',type=int,default=160)
    parser.add_argument('--per-query',type=float,default=3)
    parser.add_argument('--replies',type=int,default=6)
    parser.add_argument('--growth',type=int,default=8)
    parser.add_argument('--direct-replies',type=int,default=1)
    parser.add_argument('--direct-seconds',type=float,default=1)
    parser.add_argument('--seed',type=int,default=1)
    a=parser.parse_args();assert 0<a.seconds<=170 and 0<=a.queries<=512
    assert 0<a.per_query<=12 and 0<a.direct_seconds<=12 and 0<=a.direct_replies<=32
    for k in ('tasks','snapshot','output'):setattr(a,k,getattr(a,k).resolve())
    a.prior=[p.resolve()for p in a.prior]
    assert a.output.is_relative_to(ROOT) and not a.output.exists()
    a.output.mkdir(parents=True)
    with (a.output/'writer.lock').open('a')as lock:
        fcntl.flock(lock,fcntl.LOCK_EX|fcntl.LOCK_NB);run(a)
