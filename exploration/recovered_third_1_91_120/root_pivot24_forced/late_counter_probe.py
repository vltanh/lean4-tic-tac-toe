"""Candidate pure O9 premises for a later actual 6/106 counter."""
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
    paths = [Path(__file__),Path(d.__file__),d.HERE/'engine.py',d.HERE/'native_finder.cpp',d.MASKS,*a.input]
    path = d.ROOT/'exploration/recovered_last4_early104/diagnosis/bounds.py'
    spec = importlib.util.spec_from_file_location('late_counter_bounds',path);bounds = importlib.util.module_from_spec(spec);spec.loader.exec_module(bounds)
    pins = {str(p.relative_to(d.ROOT)):e.meta(p) for p in paths};pins.update(bounds.inputs());pins[str((path.parent/'verified_bounds.json').relative_to(d.ROOT))] = e.meta(path.parent/'verified_bounds.json')
    books = {};masks = json.loads(d.MASKS.read_text())['masks']
    for p in a.input:
        for name,row in json.loads(p.read_text())['entries'].items():
            books.setdefault(name,{'x':row['x'],'o':row['o'],'book':{}})['book'].update(row['book'])
            for q,cert in row['book'].values():
                if cert != 'OWIN':masks.extend(cert[1])
    entries = {};started = time.monotonic()
    with e.limits(),e.source_runtime():
        with e.Finder(masks,seed=a.seed,local_calls=4000000,options=1024) as finder:
            for name,row in sorted(books.items()):
                base,o = frozenset(row['x']),frozenset(row['o']);targets = sorted(d.BOARD-base-o-set(map(int,row['book'])))
                assert not set(targets)&{6,56,106}
                for marker in (6,106):
                    bx = base|{marker};oo = o|{56,112-marker};lower = [bounds.capacity(oo,axis,bx) for axis in range(3)]
                    axes = tuple(sorted((axis for axis in range(3) if lower[axis]<=107),key=lambda axis:lower[axis]));assert axes
                    key = name+':'+str(marker);out = {'base_x8':sorted(bx),'o9':sorted(oo),'targets':targets,'entries':{}};entries[key] = out
                    for xp in targets:
                        if time.monotonic()-started>=a.seconds:break
                        if str(xp) in out['entries']:continue
                        cert = finder.fixed(bx|{xp},oo,seconds=a.per_query,growth=64,nodes=1800000,axes=axes,check=True)
                        if cert is None:continue
                        for other in targets:
                            if str(other) in out['entries']:continue
                            try:e.check_certificate(bx|{other},oo,cert)
                            except AssertionError:continue
                            out['entries'][str(other)] = cert
                    out['unknown'] = sorted(set(targets)-set(map(int,out['entries'])))
                    print(json.dumps({'frame':key,'positive':len(out['entries']),'targets':len(targets)}),flush=True)
    assert all(e.meta(d.ROOT/name)==pin for name,pin in pins.items())
    report = {'format':'FORCED-ACTUAL100-LATE-COUNTER-CANDIDATES-V1','candidate_only':True,'complete_source':False,'no_actual_controller_claim':True,'entries':entries,'proof_inputs':pins,'seconds':time.monotonic()-started}
    e.atomic_json(a.output/'report.json',report)


if __name__ == '__main__':
    p = argparse.ArgumentParser();p.add_argument('--input',type=Path,action='append',required=True);p.add_argument('--output',type=Path,required=True)
    p.add_argument('--seconds',type=float,default=165);p.add_argument('--per-query',type=float,default=1.5);p.add_argument('--seed',type=int,default=3601)
    a = p.parse_args();assert 0<a.seconds<=170 and 0<a.per_query<=8;a.input=[p.resolve() for p in a.input]
    a.output=a.output.resolve();a.output.relative_to(d.HERE);assert not a.output.exists();a.output.mkdir();run(a)
