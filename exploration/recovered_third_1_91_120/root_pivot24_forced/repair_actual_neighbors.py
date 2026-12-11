"""Bounded allocation neighbors for actual early100 reply books."""
if not __debug__:
    raise RuntimeError('Assertions required')
from pathlib import Path
import argparse
import ctypes as C
import json
import random
import time
import seed_from_pivots as n
d,e = n.d,n.e


def run(a):
    paths = [Path(__file__),Path(n.__file__),Path(d.__file__),d.HERE/'engine.py',d.HERE/'neighbor_api.cpp',d.HERE/'native_finder.cpp',*a.input]
    pins = {str(p.relative_to(d.ROOT)):e.meta(p) for p in paths};entries = {};queue = [];seen = set();rng = random.Random(a.seed)
    for path in a.input:
        for name,row in json.loads(path.read_text())['entries'].items():
            if name not in entries:entries[name] = {'x':row['x'],'o':row['o'],'book':{}}
            assert entries[name]['x'] == row['x'] and entries[name]['o'] == row['o']
            entries[name]['book'].update(row['book'])
    for name,row in entries.items():
        for q,cert in row['book'].values():
            if cert == 'OWIN':continue
            key = (name,q,json.dumps(cert))
            if key not in seen:seen.add(key);queue.append((name,q,cert))
    rng.shuffle(queue);lib = n.build();handle = lib.recovered_new((C.c_uint32*1)(0),1,a.seed,300000,128);assert handle
    started = time.monotonic();proposals = 0;new_allocations = 0;at = 0;local_cache = {}
    try:
        with e.limits(),e.source_runtime():
            for name,row in entries.items():
                base,o = frozenset(row['x']),frozenset(row['o'])
                assert len(base) == len(o) == 7
                for xp,(q,cert) in row['book'].items():
                    x = base|{int(xp)};assert q in d.BOARD-x-o
                    if cert == 'OWIN':assert any(line <= o|{q} for line in d.LINES)
                    else:e.check_certificate(x,o|{q},cert)
            while at < len(queue) and time.monotonic()-started < a.seconds and len(seen) < 250000:
                name,q,cert = queue[at];at += 1;row = entries[name]
                if len(row['book']) == a.target:continue
                base,o = frozenset(row['x']),frozenset(row['o'])|{q};axis,masks = cert
                moves = []
                for z,h in enumerate(masks):
                    free = ((1<<25)-1) & ~n.plane(base|o,axis,z)
                    occupied = [1<<bit for bit in range(25) if h>>bit&1]
                    vacant = [1<<bit for bit in range(25) if free>>bit&1 and not h>>bit&1]
                    moves.extend((z,h^b) for b in occupied)
                    moves.extend((z,h^b^c) for b in occupied for c in vacant)
                rng.shuffle(moves)
                for z,h in moves:
                    if time.monotonic()-started >= a.seconds or len(seen) >= 250000:break
                    changed = list(masks);changed[z] = h;next_cert = [axis,changed];key = (name,q,json.dumps(next_cert))
                    if key in seen:continue
                    seen.add(key);proposals += 1;po = n.plane(o,axis,z);stamp = (h,po)
                    if stamp in local_cache:value = local_cache[stamp]
                    else:
                        value = lib.forced_local_valid(handle,h,po,a.milliseconds);assert value in (0,1,2)
                        if value != 2:local_cache[stamp] = value
                    if value != 1:continue
                    local,cross = e.v.local_setup(o,axis,tuple(changed));assert not local&(base|o)
                    gain = 0
                    for xp in sorted(d.BOARD-base-frozenset(row['o'])-set(map(int,row['book']))):
                        if xp == q or xp in local:continue
                        if e.v.covers_twice(cross,d.BOARD-base-{xp}-o-local):
                            e.check_certificate(base|{xp},o,next_cert);row['book'][str(xp)] = [q,next_cert];gain += 1
                            d.append(a.output/'positives.jsonl',{'root':name,'xp':xp,'reply':q,'certificate':next_cert,'fresh_actual_check':True})
                    if gain:
                        new_allocations += 1;queue.append((name,q,next_cert))
                        print(json.dumps({'root':name,'covered':len(row['book']),'gain':gain}),flush=True)
                    if len(row['book']) == a.target:break
    finally:lib.recovered_delete(handle)
    for row in entries.values():row['unknown'] = sorted(d.BOARD-frozenset(row['x'])-frozenset(row['o'])-set(map(int,row['book'])))
    assert all(e.meta(d.ROOT/name) == pin for name,pin in pins.items())
    report = {'format':'PIVOT24-FORCED-ACTUAL100-CANDIDATES-V1','candidate_only':True,'complete_source':False,'bounded_misses_mean':'UNKNOWN','entries':entries,'proof_inputs':pins,'seconds':time.monotonic()-started,'proposals':proposals,'new_allocations':new_allocations}
    e.atomic_json(a.output/'report.json',report);print(json.dumps({'coverage':{k:len(v['book']) for k,v in entries.items()},'seconds':report['seconds'],'new_allocations':new_allocations}),flush=True)


if __name__ == '__main__':
    p = argparse.ArgumentParser();p.add_argument('--input',type=Path,action='append',required=True);p.add_argument('--output',type=Path,required=True)
    p.add_argument('--target',type=int,choices=(110,111),default=111);p.add_argument('--seconds',type=float,default=165);p.add_argument('--milliseconds',type=int,default=8);p.add_argument('--seed',type=int,default=3501)
    a = p.parse_args();assert 0<a.seconds<=170 and 1<=a.milliseconds<=100
    a.input = [p.resolve() for p in a.input];a.output = a.output.resolve();a.output.relative_to(d.HERE);assert not a.output.exists();a.output.mkdir();run(a)
