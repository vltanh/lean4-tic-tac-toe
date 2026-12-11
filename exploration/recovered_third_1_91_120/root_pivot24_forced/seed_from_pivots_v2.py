"""Try erased allocation candidates, proving all changed local games afresh."""
if not __debug__:
    raise RuntimeError('Assertions required')
from pathlib import Path
import argparse
import ctypes as C
import json
import random
import subprocess
import time
import discover as d
e = d.engine


def plane(cells,axis,z):
    result = 0
    for p in cells:
        xyz = (p//25,p//5%5,p%5)
        if xyz[axis] == z:
            a,b = (xyz[i] for i in range(3) if i != axis)
            result |= 1 << (5*a+b)
    return result


def build():
    folder = d.HERE/'build';folder.mkdir(exist_ok=True);lib = folder/'neighbors.so';pin = folder/'neighbors.sha256'
    stamp = e.sha(d.HERE/'neighbor_api.cpp')+e.sha(d.HERE/'native_finder.cpp')
    if not lib.exists() or not pin.exists() or pin.read_text().strip() != stamp:
        temp = folder/'neighbors.next.so'
        subprocess.run(['g++','-std=c++20','-O3','-DNDEBUG','-fPIC','-shared',str(d.HERE/'neighbor_api.cpp'),'-o',str(temp)],check=True,timeout=60)
        temp.replace(lib);pin.write_text(stamp+'\n')
    result = C.CDLL(str(lib));result.recovered_new.argtypes = [C.POINTER(C.c_uint32),C.c_int,C.c_uint32,C.c_int,C.c_int]
    result.recovered_new.restype = C.c_void_p;result.recovered_delete.argtypes = [C.c_void_p]
    result.forced_local_valid.argtypes = [C.c_void_p,C.c_uint32,C.c_uint32,C.c_int];result.forced_local_valid.restype = C.c_int
    return result


def run(a):
    geometry = d.HERE/'counter_assessment001.json';frames = json.loads(geometry.read_text())['frames'];pool = {43:{},81:{},100:{}}
    paths = [Path(__file__),Path(d.__file__),d.HERE/'engine.py',d.HERE/'native_finder.cpp',d.HERE/'neighbor_api.cpp',geometry,*a.input,*a.sources]
    pins = {str(p.relative_to(d.ROOT)):e.meta(p) for p in paths}
    entries = {}
    for p in a.input:
        for key,row in json.loads(p.read_text())['entries'].items():
            entries.setdefault(key,{'base_x7':row['base_x7'],'o8':row['o8'],'entries':{}})['entries'].update(row['entries'])
    for p in a.sources:
        data = json.loads(p.read_text());marker = data.get('frame',{}).get('marker')
        if marker is None:
            marker = next((r for r in pool if 'ghost'+str(r) in str(p)),None)
        assert marker in pool,(str(p),marker)
        values = data.get('supports')
        if values is not None:
            certs = [[row[1],row[2]] for row in values]
        else:
            certs = [cert for cert in data['entries'].values() if isinstance(cert,list)]
        for cert in certs:
            assert len(cert) == 2 and type(cert[0]) is int and len(cert[1]) == 5
            pool[marker][json.dumps(cert)] = cert
    for name,rows in frames.items():
        for marker,frame in rows.items():
            key = name+':'+marker
            entries.setdefault(key,{'base_x7':frame['base_x7'],'o8':frame['o8'],'entries':{}})
            for cert in entries[key]['entries'].values():pool[int(marker)][json.dumps(cert)] = cert
    if a.branch:entries = {k:v for k,v in entries.items() if k.startswith(a.branch+'_')}
    if a.marker:entries = {k:v for k,v in entries.items() if int(k.split(':')[1]) in a.marker}
    lib = build();handle = lib.recovered_new((C.c_uint32*1)(0),1,a.seed,300000,128);assert handle
    started = time.monotonic();rng = random.Random(a.seed);proposals = 0;accepted = 0;local_cache = {}
    try:
        with e.limits(),e.source_runtime():
            for key,row in entries.items():
                base,o = frozenset(row['base_x7']),frozenset(row['o8'])
                for xp,cert in row['entries'].items():e.check_certificate(base|{int(xp)},o,cert)
            agendas = {key:list(pool[int(key.split(':')[1])].values()) for key in entries}
            for values in agendas.values():rng.shuffle(values)
            max_length = max(map(len,agendas.values()))
            for index in range(max_length):
                for key,row in entries.items():
                    if index >= len(agendas[key]) or len(row['entries']) == 110:continue
                    if time.monotonic()-started >= a.seconds:break
                    axis,masks = agendas[key][index];base,o = frozenset(row['base_x7']),frozenset(row['o8'])
                    changed = [h & ~plane(base|o,axis,z) for z,h in enumerate(masks)]
                    candidates = [changed]
                    if a.targeted:
                        for xp in d.BOARD-base-o-set(map(int,row['entries'])):
                            z = (xp//25,xp//5%5,xp%5)[axis];bit = plane({xp},axis,z)
                            if changed[z]&bit:
                                next_masks = list(changed);next_masks[z] &= ~bit;candidates.append(next_masks)
                    for candidate in candidates:
                        if time.monotonic()-started >= a.seconds:break
                        proposals += 1;valid = True
                        for z,h in enumerate(candidate):
                            po = plane(o,axis,z);stamp = (h,po)
                            if stamp not in local_cache:
                                value = lib.forced_local_valid(handle,h,po,a.milliseconds);assert value in (0,1,2)
                                if value != 2:local_cache[stamp] = value
                            else:value = local_cache[stamp]
                            if value != 1:valid = False;break
                        if not valid:continue
                        cert = [axis,candidate];local,cross = e.v.local_setup(o,axis,tuple(candidate));assert not local&(base|o)
                        gain = 0
                        for xp in sorted(d.BOARD-base-o-set(map(int,row['entries']))):
                            if xp in local:continue
                            if e.v.covers_twice(cross,d.BOARD-base-{xp}-o-local):
                                e.check_certificate(base|{xp},o,cert);row['entries'][str(xp)] = cert;gain += 1
                                d.append(a.output/'positives.jsonl',{'frame':key,'xp':xp,'certificate':cert,'fresh_actual_check':True})
                        if gain:
                            accepted += 1;print(json.dumps({'frame':key,'covered':len(row['entries']),'gain':gain}),flush=True)
                if time.monotonic()-started >= a.seconds or all(len(row['entries']) == 110 for row in entries.values()):break
    finally:
        lib.recovered_delete(handle)
    for row in entries.values():row['unknown'] = sorted(d.BOARD-frozenset(row['base_x7'])-frozenset(row['o8'])-set(map(int,row['entries'])))
    assert all(e.meta(d.ROOT/name) == pin for name,pin in pins.items())
    report = {'format':'PIVOT24-FORCED-COUNTER-CANDIDATES-V1','candidate_only':True,'complete_source':False,'bounded_misses_mean':'UNKNOWN','entries':entries,'proof_inputs':pins,'seconds':time.monotonic()-started,'proposals':proposals,'new_allocations':accepted,'erasure_theorem_assumed':False}
    e.atomic_json(a.output/'report.json',report);print(json.dumps({'coverage':{k:len(v['entries']) for k,v in entries.items()},'proposals':proposals,'new_allocations':accepted,'seconds':report['seconds']}),flush=True)


if __name__ == '__main__':
    p = argparse.ArgumentParser();p.add_argument('--input',type=Path,action='append',default=[])
    p.add_argument('--sources',type=Path,action='append',required=True);p.add_argument('--branch',choices=('owned124','early0'))
    p.add_argument('--marker',type=int,choices=(43,81,100),action='append');p.add_argument('--output',type=Path,required=True);p.add_argument('--seconds',type=float,default=165)
    p.add_argument('--milliseconds',type=int,default=8);p.add_argument('--seed',type=int,default=3301);p.add_argument('--targeted',action='store_true')
    a = p.parse_args();assert 0<a.seconds<=170 and 1<=a.milliseconds<=100
    a.input = [p.resolve() for p in a.input];a.sources = [p.resolve() for p in a.sources]
    a.output = a.output.resolve();a.output.relative_to(d.HERE);assert not a.output.exists();a.output.mkdir();run(a)
