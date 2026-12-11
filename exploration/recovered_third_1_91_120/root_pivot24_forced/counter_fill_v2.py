"""Bounded pure-source discovery for the forced guards' O8 counter frames."""
if not __debug__:
    raise RuntimeError('Assertions required')
from pathlib import Path
import argparse
import importlib.util
import json
import time
import discover as d
e = d.engine


def run(a):
    geometry = d.HERE/'counter_assessment001.json';raw = json.loads(geometry.read_text())
    frames = [(name,int(marker),frame) for name,rows in raw['frames'].items()
              for marker,frame in rows.items() if (not a.branch or name.startswith(a.branch+'_'))
              and (a.marker is None or int(marker) == a.marker)]
    bpath = d.ROOT/'exploration/recovered_last4_early104/diagnosis/bounds.py'
    spec = importlib.util.spec_from_file_location('forced_counter_bounds',bpath)
    bounds = importlib.util.module_from_spec(spec);spec.loader.exec_module(bounds)
    masks = json.loads(d.MASKS.read_text())['masks'];entries = {};capacity = {}
    pins = {str(p.relative_to(d.ROOT)):e.meta(p) for p in (Path(__file__),Path(d.__file__),d.HERE/'engine.py',d.HERE/'native_finder.cpp',geometry,d.MASKS)}
    pins.update(bounds.inputs());receipt = bpath.parent/'verified_bounds.json';pins[str(receipt.relative_to(d.ROOT))] = e.meta(receipt)
    for name,marker,frame in frames:
        assert not frame['unsafe']
        key = name+':'+str(marker);entries[key] = {'base_x7':frame['base_x7'],'o8':frame['o8'],'entries':{}}
        x,o = frozenset(frame['base_x7']),frozenset(frame['o8'])
        lower = [bounds.capacity(o,axis,x) for axis in range(3)]
        axes = sorted((axis for axis in range(3) if lower[axis] <= 109),key=lambda axis:lower[axis])
        assert axes,(key,lower);capacity[key] = {'lower':lower,'axes':axes}
    for p in a.input:
        pins[str(p.relative_to(d.ROOT))] = e.meta(p);prior = json.loads(p.read_text())
        for key,row in prior['entries'].items():
            if key not in entries:continue
            assert entries[key]['base_x7'] == row['base_x7'] and entries[key]['o8'] == row['o8']
            entries[key]['entries'].update(row['entries'])
            for cert in row['entries'].values():masks.extend(cert[1])
    started = time.monotonic();attempts = [];seen = set()
    with e.limits(),e.source_runtime():
        def harvest(key,cert):
            stamp = key,json.dumps(cert)
            if stamp in seen:return
            seen.add(stamp);row = entries[key];x,o = frozenset(row['base_x7']),frozenset(row['o8'])
            for xp in sorted(d.BOARD-x-o):
                if str(xp) in row['entries']:continue
                try:e.check_certificate(x|{xp},o,cert)
                except AssertionError:continue
                row['entries'][str(xp)] = cert
                d.append(a.output/'positives.jsonl',{'frame':key,'xp':xp,'certificate':cert,'fresh_actual_check':True})
        for key,row in entries.items():
            for xp,cert in list(row['entries'].items()):
                e.check_certificate(frozenset(row['base_x7'])|{int(xp)},frozenset(row['o8']),cert)
                harvest(key,cert)
        with e.Finder(masks,seed=a.seed,local_calls=3000000,options=1024) as finder:
            for xp in list(range(a.start,125))+list(range(a.start)):
                for name,marker,frame in frames:
                    key = name+':'+str(marker);row = entries[key]
                    if xp not in frame['variables'] or str(xp) in row['entries']:continue
                    if time.monotonic()-started >= a.seconds:break
                    x,o = frozenset(row['base_x7'])|{xp},frozenset(row['o8'])
                    cert = finder.fixed(x,o,seconds=a.per_query,growth=48,nodes=1200000,axes=capacity[key]['axes'][a.rotate:]+capacity[key]['axes'][:a.rotate],check=True)
                    attempt = {'frame':key,'xp':xp,'result':'POSITIVE' if cert else 'UNKNOWN','statistics':finder.statistics}
                    attempts.append(attempt);d.append(a.output/'attempts.jsonl',attempt)
                    if cert is not None:
                        harvest(key,cert)
                        print(json.dumps({'frame':key,'covered':len(row['entries']),'xp':xp}),flush=True)
                if time.monotonic()-started >= a.seconds:break
    for name,marker,frame in frames:
        row = entries[name+':'+str(marker)];row['unknown'] = sorted(set(frame['variables'])-set(map(int,row['entries'])))
    assert all(e.meta(d.ROOT/n) == pin for n,pin in pins.items())
    report = {'format':'PIVOT24-FORCED-COUNTER-CANDIDATES-V1','candidate_only':True,'complete_source':False,'bounded_misses_mean':'UNKNOWN','entries':entries,'capacity':capacity,'attempts':attempts,'proof_inputs':pins,'seconds':time.monotonic()-started}
    e.atomic_json(a.output/'report.json',report)
    print(json.dumps({'coverage':{k:len(v['entries']) for k,v in entries.items()},'seconds':report['seconds']}),flush=True)


if __name__ == '__main__':
    p = argparse.ArgumentParser();p.add_argument('--branch',choices=('owned124','early0'));p.add_argument('--marker',type=int,choices=(43,81,100))
    p.add_argument('--input',type=Path,action='append',default=[]);p.add_argument('--output',type=Path,required=True)
    p.add_argument('--start',type=int,default=0);p.add_argument('--rotate',type=int,default=0);p.add_argument('--seconds',type=float,default=165);p.add_argument('--per-query',type=float,default=2);p.add_argument('--seed',type=int,default=3101)
    a = p.parse_args();assert 0<a.seconds<=170 and 0<a.per_query<=8 and 0<=a.start<125 and 0<=a.rotate<3
    a.input = [p.resolve() for p in a.input];a.output = a.output.resolve();a.output.relative_to(d.HERE)
    assert not a.output.exists();a.output.mkdir();run(a)
