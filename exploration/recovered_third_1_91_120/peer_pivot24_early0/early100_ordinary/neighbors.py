"""Candidate-only one-plane exchanges, with full actual acceptance before commit."""
if not __debug__:raise RuntimeError('Assertions required')
from collections import Counter
from pathlib import Path
import argparse
import ctypes as C
import fcntl
import json
import random
import subprocess
import time
import fill as w
r,d=w.r,w.d
HERE=Path(__file__).resolve().parent

def plane(cells,axis,z):
    result=0
    for p in cells:
        xyz=(p//25,p//5%5,p%5)
        if xyz[axis]==z:
            a,b=(xyz[j] for j in range(3) if j!=axis)
            result|=1<<(5*a+b)
    return result

def run(a):
    frame=d.Frame("early100")
    baseline=a.baseline.resolve();baseline.relative_to(d.ROOT)
    manifest=r.read(baseline/'manifest.json')
    assert manifest['candidate_only'] is True and manifest['complete_source'] is False
    for name,pin in manifest['files'].items():
        assert Path(name).name==name and r.meta(baseline/name)==pin
    table=r.read(baseline/'table.json')
    assert table['frame']==frame.record() and table['candidate_only'] is True
    rows=[r.normalize(frame,row) for row in table['supports']]
    pins=r.inputs();pins.update(w.native_inputs())
    paths=[Path(__file__),HERE/'neighbor_api.cpp',HERE/'fill.py',HERE/'coverage.py',HERE/'engine/engine.py',HERE/'engine/native_finder.cpp',baseline/'table.json',baseline/'manifest.json']
    for p in paths:pins[r.relative(p)]=r.meta(p)
    assert not a.output.exists();a.output.mkdir(parents=True)
    lease=(a.output/'writer.lock').open('a+b');fcntl.flock(lease,fcntl.LOCK_EX|fcntl.LOCK_NB)
    build=HERE/'build';build.mkdir(exist_ok=True);libpath=build/'neighbor_api.so'
    temporary=libpath.with_name(libpath.name+'.'+str(a.seed)+'.next')
    subprocess.run(['g++','-std=c++20','-O3','-DNDEBUG','-fPIC','-shared',str(HERE/'neighbor_api.cpp'),'-o',str(temporary)],check=True)
    temporary.replace(libpath)
    lib=C.CDLL(str(libpath));lib.recovered_new.argtypes=[C.POINTER(C.c_uint32),C.c_int,C.c_uint32,C.c_int,C.c_int]
    lib.recovered_new.restype=C.c_void_p;lib.recovered_delete.argtypes=[C.c_void_p]
    lib.local_valid.argtypes=[C.c_void_p,C.c_uint32,C.c_uint32,C.c_int];lib.local_valid.restype=C.c_int
    stats=Counter();started=time.monotonic();stopped=ready=False;old=r.runtime.state()
    with w.Coverage(frame) as cover:
        supports=[];initial=0
        handle=lib.recovered_new((C.c_uint32*1)(0),0,a.seed,100000,128);assert handle
        try:
            with r.runtime.bounded_runtime(),r.deadline(a.seconds):
                supports=cover.reconstruct(rows,fresh=False);_,initial=cover.copy();ready=True
                assert initial==table['covered']
                queue=list(supports);rng=random.Random(a.seed);rng.shuffle(queue)
                seen={r.digest(r.encoded(row)) for row in queue};position=0
                while position<len(queue):
                    row=queue[position];position+=1;oo,axis,masks=row;o=frozenset(oo);moves=[]
                    for z,h in enumerate(masks):
                        free=((1<<25)-1)&~plane(frame.base|o,axis,z)
                        reserved=[1<<k for k in range(25) if h>>k&1]
                        unused=[1<<k for k in range(25) if free>>k&1 and not h>>k&1]
                        moves.extend((z,h^p^q) for p in reserved for q in unused)
                    rng.shuffle(moves)
                    for z,h in moves:
                        proposed=[list(oo),axis,list(masks)];proposed[2][z]=h
                        key=r.digest(r.encoded(proposed))
                        if key in seen:continue
                        if len(seen)>=200000:
                            seen={r.digest(r.encoded(item)) for item in queue};stats['proposal_cache_resets']+=1
                        seen.add(key);stats['proposals']+=1
                        valid=lib.local_valid(handle,h,plane(o,axis,z),a.local_ms)
                        assert valid in (0,1,2)
                        if valid!=1:stats['local_UNKNOWN' if valid==2 else 'local_rejected']+=1;continue
                        ticket=cover.probe(proposed)
                        if not ticket['gain']:cover.discard(ticket);stats['no_new_witness']+=1;continue
                        try:cover.check(ticket)
                        except AssertionError:
                            cover.discard(ticket);stats['public_rejected']+=1;continue
                        record={'candidate_only':True,'public_checked':True,'row':proposed,
                                'witness':ticket['witness'],'witness_x':sorted(frame.decode(ticket['witness'])),
                                'origin':{'donor_sha256':r.digest(r.encoded(row)),'layer':z}}
                        with r.commit_section():
                            r.append(a.output/'positive.jsonl',record);token=cover.commit(ticket)
                            supports.append(proposed);assert token==len(supports);queue.append(proposed)
                            stats['new_originals']+=1;stats['gain']+=ticket['gain']
                        if stats['new_originals']%32==0:
                            print(json.dumps({'covered':initial+stats['gain'],'statistics':dict(stats)}),flush=True)
                        if stats['new_originals']%128==0:r.runtime.collect_and_check()
        except r.BudgetStop:stopped=True
        finally:lib.recovered_delete(handle)
        assert r.runtime.state()==old
        assert all(r.meta(d.ROOT/name)==pin for name,pin in pins.items())
        if ready:
            tokens,count=cover.copy();assert count==initial+stats['gain']
            r.atomic(a.output/'table.json',{'candidate_only':True,'complete_source':False,'frame':frame.record(),'supports':supports,'covered':count,'inputs':pins})
            w.write_bytes(a.output/'table.coverage',w.little_endian(tokens))
            w.write_bytes(a.output/'classification.bin',cover.flags)
        else:count=None
    report={'candidate_only':True,'complete_source':False,'reconstruction_finished':ready,'saved_selectors_used':False,
            'prior_original_local_games_replayed':False,'new_originals_fresh_public_checked':True,
            'initial':initial,'covered':count,'statistics':dict(stats),'budget_stopped':stopped,
            'seconds':time.monotonic()-started,'inputs':pins}
    r.atomic(a.output/'report.json',report)
    if ready:r.atomic(a.output/'manifest.json',{'candidate_only':True,'complete_source':False,'files':{name:r.meta(a.output/name) for name in ['table.json','table.coverage','classification.bin','report.json']}})
    print(json.dumps({k:v for k,v in report.items() if k!='inputs'}),flush=True)

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--baseline',type=Path,required=True);p.add_argument('--output',type=Path,required=True)
    p.add_argument('--seconds',type=float,default=170);p.add_argument('--local-ms',type=int,default=10);p.add_argument('--seed',type=int,default=1729)
    a=p.parse_args();assert 0<a.seconds<=170 and 0<a.local_ms<=100
    a.output=a.output.resolve();a.output.relative_to(d.ROOT);run(a)
