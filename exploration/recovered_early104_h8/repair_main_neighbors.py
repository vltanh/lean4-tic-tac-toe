"""Bounded discovery from checked originals; no saved coverage is a proof premise.

One-plane exchanges are only proposals. Each useful resulting original is
admitted by a fresh actual public certificate check before journal/commit.
"""
if not __debug__:
    raise RuntimeError('Assertions required')
import argparse
from collections import Counter
import ctypes as C
import fcntl
import hashlib
import json
from pathlib import Path
import random
import signal
import subprocess
import time
import run_v3 as w

d,c,engine=w.d,w.c,w.engine
NEIGHBORS=d.ROOT/'exploration/recovered_opening_global/last4/components_controller/early104_guards/worker_v3'


def plane(cells,axis,z):
    mask=0
    for p in cells:
        xyz=(p//25,p//5%5,p%5)
        if xyz[axis]==z:
            a,b=(xyz[t] for t in range(3) if t!=axis)
            mask|=1<<(5*a+b)
    return mask


def key(row):
    return hashlib.sha256(w.raw_json(row)).digest()


def main(a):
    assert 0<a.seconds<=170 and 1<=a.local_milliseconds<=100
    baseline=a.baseline.resolve();baseline.relative_to(d.ROOT)
    destination=baseline.parent.parent
    state=json.loads((baseline/'state.json').read_text())
    manifest=json.loads((baseline/'manifest.json').read_text())
    assert manifest['candidate_only'] is True and manifest['complete_source'] is False
    for name,pin in manifest['files'].items():assert c.meta(baseline/name)==pin
    assert state['ghost']==a.ghost and state['proof_pins']==w.proof_pins()
    assert state['reconstruction_finished'] and state['imports_done']
    assert c.meta(d.HERE/f'catalog{a.ghost}.json')==state['catalog_pin']
    mask_path=d.ROOT/'exploration/recovered_opening_global/last4/h7_pilot/rich_masks001.json'
    assert c.meta(mask_path)==state['mask_pin']
    for path,pin in state['import_pins'].items():assert c.meta(d.ROOT/path)==pin
    journal_path=destination/'positive.jsonl';journal_raw=journal_path.read_bytes()
    assert state['checked_journal_bytes']==len(journal_raw)
    assert hashlib.sha256(journal_raw).hexdigest()==state['checked_journal_sha256']
    checked=set()
    for line in journal_raw.splitlines():
        r=json.loads(line,object_pairs_hook=c.proof.v.unique_object)
        assert r['ghost']==a.ghost and r['public_checked'] is True
        assert d.index_of(a.ghost,r['x'])==r['witness']
        checked.add(key(r['row']))
    table=json.loads((baseline/'table.json').read_text())
    assert table['ghost']==a.ghost and table['base_x']==sorted(d.frame(a.ghost)[0])
    assert table['before_o7']==sorted(d.frame(a.ghost)[1])
    assert all(key(row) in checked for row in table['supports'])
    del checked,journal_raw
    pins=w.proof_pins()
    paths=[Path(__file__).resolve(),NEIGHBORS/'neighbor_api.cpp',NEIGHBORS/'engine/native_finder.cpp',
           baseline/'table.json',baseline/'manifest.json',baseline/'state.json',journal_path,mask_path,
           d.HERE/f'catalog{a.ghost}.json']+[d.ROOT/p for p in state['import_pins']]
    pins.update({str(p.relative_to(d.ROOT)):c.meta(p) for p in paths})
    out=a.output.resolve();out.relative_to(d.ROOT);out.mkdir(parents=True,exist_ok=True)
    lease=(out/'writer.lock').open('a+b');fcntl.flock(lease,fcntl.LOCK_EX|fcntl.LOCK_NB)
    assert not(out/'positive.jsonl').exists() and not(out/'report.json').exists()
    libpath=d.HERE/'build/main_neighbor_api.so';pinpath=libpath.with_suffix('.sha256')
    libpath.parent.mkdir(parents=True,exist_ok=True)
    fingerprint=c.meta(NEIGHBORS/'neighbor_api.cpp')['sha256']+c.meta(NEIGHBORS/'engine/native_finder.cpp')['sha256']
    if not libpath.exists() or not pinpath.exists() or pinpath.read_text().strip()!=fingerprint:
        tmp=libpath.with_suffix('.next.so')
        subprocess.run(['g++','-std=c++20','-O3','-DNDEBUG','-fPIC','-shared',str(NEIGHBORS/'neighbor_api.cpp'),'-o',str(tmp)],check=True,timeout=60)
        tmp.replace(libpath);pinpath.write_text(fingerprint+'\n')
    c.build();lib=C.CDLL(str(libpath))
    lib.recovered_new.argtypes=[C.POINTER(C.c_uint32),C.c_int,C.c_uint32,C.c_int,C.c_int];lib.recovered_new.restype=C.c_void_p
    lib.recovered_delete.argtypes=[C.c_void_p]
    lib.guard_local_valid.argtypes=[C.c_void_p,C.c_uint32,C.c_uint32,C.c_int];lib.guard_local_valid.restype=C.c_int
    started=time.monotonic();end=started+a.seconds;stats=Counter();initial=None;count=0
    rows=[];reason='all neighbors visited';rng=random.Random(a.seed)
    old_handler=signal.getsignal(signal.SIGALRM)
    with engine.limits(),c.proof.source_runtime(),c.Cover(a.ghost) as cover:
        handle=lib.recovered_new((C.c_uint32*1)(0),1,a.seed,100000,128);assert handle
        journal=(out/'positive.jsonl').open('ab',buffering=0)
        signal.signal(signal.SIGALRM,w.alarm);signal.setitimer(signal.ITIMER_REAL,a.seconds)
        try:
            # This is exactly the hash-bound, fully checked V3 journal prefix.
            # Reconstruct only originals; no coverage tokens are imported.
            for row in table['supports']:cover.add(row,check=False)
            initial=cover.copy()[1]
            assert initial==json.loads((baseline/'report.json').read_text())['candidate_covered']
            queue=list(cover.rows);rng.shuffle(queue);seen={key(row) for row in queue};at=0
            def admit(row,index,gain,donor,z):
                record={'ghost':a.ghost,'row':row,'witness':index,'x':sorted(d.decode(a.ghost,index)),
                        'public_checked':True,'candidate_only':True,
                        'origin':{'kind':'single_plane_one_cell_exchange','layer':z,'donor_sha256':key(donor).hex()}}
                journal.write(w.raw_json(record));journal.flush()
                import os
                os.fsync(journal.fileno())
            while at<len(queue):
                row=queue[at];at+=1;o,axis,masks=row;o=frozenset(o);moves=[]
                for z,h in enumerate(masks):
                    free=((1<<25)-1)&~plane(cover.base|o,axis,z)
                    occupied=[1<<b for b in range(25) if h>>b&1]
                    vacant=[1<<b for b in range(25) if free>>b&1 and not h>>b&1]
                    moves += [(z,h^x^y) for x in occupied for y in vacant]
                rng.shuffle(moves)
                for z,h in moves:
                    if time.monotonic()>=end or w.rss()>240*1024:raise w.Budget('resource budget')
                    changed=[list(row[0]),axis,list(masks)];changed[2][z]=h;k=key(changed)
                    if k in seen:continue
                    seen.add(k);stats['proposals']+=1
                    valid=lib.guard_local_valid(handle,h,plane(o,axis,z),a.local_milliseconds)
                    assert valid in (0,1,2)
                    if valid!=1:stats['local_UNKNOWN' if valid==2 else 'local_rejected']+=1;continue
                    stats['native_local_positive']+=1
                    try:
                        gain,_=cover.add(changed,on_checked=lambda r,i,g:admit(r,i,g,row,z))
                    except c.CandidateRejected:
                        stats['public_rejected']+=1;continue
                    if not gain:stats['no_new_witness']+=1;continue
                    queue.append(changed);stats['new_originals']+=1;stats['gained_positions']+=gain
                    if stats['new_originals']%20==0:
                        print({'ghost':a.ghost,'covered':initial+stats['gained_positions'],'stats':dict(stats)},flush=True)
        except w.Budget as exc:reason=str(exc)
        finally:
            signal.setitimer(signal.ITIMER_REAL,0);signal.signal(signal.SIGALRM,old_handler)
            journal.close();lib.recovered_delete(handle)
            if initial is not None:_,count=cover.copy();rows=list(cover.rows)
    assert all(c.meta(d.ROOT/p)==pin for p,pin in pins.items())
    report={'candidate_only':True,'complete_source':False,'ghost':a.ghost,'initial':initial,'candidate_covered':count,
            'reconstruction_finished':initial is not None,'prior_checked_journal_reconstruction':True,
            'new_originals_public_checked':True,'stats':dict(stats),'inputs':pins,
            'seconds':time.monotonic()-started,'stop':reason}
    if initial is not None:w.atomic(out/'table.json',{'candidate_only':True,'complete_source':False,'supports':rows})
    w.atomic(out/'report.json',report)
    print({k:report[k] for k in ('ghost','initial','candidate_covered','stats','seconds','stop')},flush=True)


if __name__=='__main__':
    parser=argparse.ArgumentParser()
    parser.add_argument('--ghost',type=int,choices=(63,123),required=True)
    parser.add_argument('--baseline',type=Path,required=True);parser.add_argument('--output',type=Path,required=True)
    parser.add_argument('--seconds',type=float,default=170);parser.add_argument('--local-milliseconds',type=int,default=20)
    parser.add_argument('--seed',type=int,default=635712);main(parser.parse_args())
