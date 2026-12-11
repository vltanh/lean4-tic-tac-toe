"""Capacity-ranked bounded discovery with fresh actual-board shadow checks."""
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
    path = d.ROOT/'exploration/recovered_last4_early104/diagnosis/bounds.py'
    spec = importlib.util.spec_from_file_location('forced_capacity',path)
    bounds = importlib.util.module_from_spec(spec);spec.loader.exec_module(bounds)
    targets = {k:v for k,v in d.targets().items() if not a.branch or k.startswith(a.branch+'_')}
    targets = {name:(x|{100},before|{q6},81) for name,(x,before,q6) in targets.items()}
    if a.root:targets = {a.root:targets[a.root]}
    pins = {str(p.relative_to(d.ROOT)):e.meta(p) for p in (Path(__file__),Path(d.__file__),d.HERE/'engine.py',d.HERE/'native_finder.cpp',d.GEOMETRY,d.MASKS)}
    pins.update(bounds.inputs());receipt = path.parent/'verified_bounds.json';pins[str(receipt.relative_to(d.ROOT))] = e.meta(receipt)
    masks = json.loads(d.MASKS.read_text())['masks'];books = {};ranks = {};seeds = []
    for name,(x,before,q6) in targets.items():
        o = before|{q6};books[name] = {'x':sorted(x),'o':sorted(o),'book':{}}
        ranks[name] = [row for row in bounds.rank(x,o) if row['axes']]
    for p in a.input:
        pins[str(p.relative_to(d.ROOT))] = e.meta(p);data = json.loads(p.read_text())
        for name,node in data['entries'].items():
            if 'book' not in node:continue
            for key,(q,cert) in node['book'].items():
                if cert != 'OWIN':masks.extend(cert[1]);seeds.append((name,q,cert))
                if name in books:
                    assert node['x'] == books[name]['x'] and node['o'] == books[name]['o']
                    books[name]['book'][key] = [q,cert]
    started = time.monotonic();attempts = [];harvested = set()
    with e.limits(),e.source_runtime():
        def harvest(name,q,cert):
            node = books[name];x,o = frozenset(node['x']),frozenset(node['o'])
            stamp = (name,q,json.dumps(cert))
            if stamp in harvested:return
            harvested.add(stamp)
            for xp in sorted(d.BOARD-x-o):
                if str(xp) in node['book'] or q in x|o|{xp}:continue
                try:e.check_certificate(x|{xp},o|{q},cert)
                except AssertionError:continue
                node['book'][str(xp)] = [q,cert]
                d.append(a.output/'positives.jsonl',{'root':name,'xp':xp,'reply':q,'certificate':cert,'fresh_actual_check':True})
        for name,node in books.items():
            x,o = frozenset(node['x']),frozenset(node['o'])
            for key,(q,cert) in node['book'].items():
                xx = x|{int(key)};assert q in d.BOARD-xx-o
                if cert == 'OWIN':assert any(line <= o|{q} for line in d.LINES)
                else:e.check_certificate(xx,o|{q},cert)
        for name,q,cert in seeds:
            if name in books:harvest(name,q,cert)
        with e.Finder(masks,seed=a.seed,local_calls=3000000,options=1024) as finder:
            for xp in range(125):
                for name,(x,before,q6) in targets.items():
                    o = before|{q6};node = books[name]
                    if xp not in d.BOARD-x-o or str(xp) in node['book']:continue
                    if time.monotonic()-started >= a.seconds:break
                    xx = x|{xp};assert not any(line <= xx for line in d.LINES)
                    choices = [r for r in ranks[name] if r['reply'] != xp]
                    # Immediate ordinary wins are allowed for these actual guards.
                    wins = [q for q in d.BOARD-xx-o if any(line <= o|{q} for line in d.LINES)]
                    if wins:node['book'][str(xp)] = [min(wins),'OWIN'];continue
                    for row in choices[a.offset:a.offset+a.choices]:
                        if time.monotonic()-started >= a.seconds:break
                        q = row['reply'];axes = tuple(sorted(row['axes'],key=lambda axis:row['lower'][axis]))
                        cert = finder.fixed(xx,o|{q},seconds=a.per_query,growth=48,nodes=1200000,axes=axes,check=True)
                        attempt = {'root':name,'xp':xp,'reply':q,'axes':axes,'result':'POSITIVE' if cert else 'UNKNOWN','statistics':finder.statistics}
                        attempts.append(attempt);d.append(a.output/'attempts.jsonl',attempt)
                        if cert is not None:
                            harvest(name,q,cert)
                            print(json.dumps({'root':name,'new_certificate':True,'covered':len(node['book']),'xp':xp,'q':q}),flush=True)
                            break
                if time.monotonic()-started >= a.seconds:break
    for node in books.values():
        node['unknown'] = sorted(d.BOARD-frozenset(node['x'])-frozenset(node['o'])-set(map(int,node['book'])))
    assert all(e.meta(d.ROOT/n) == pin for n,pin in pins.items())
    report = {'format':'PIVOT24-FORCED-CANDIDATES-V1','candidate_only':True,'complete_source':False,'bounded_misses_mean':'UNKNOWN','entries':books,'attempts':attempts,'proof_inputs':pins,'seconds':time.monotonic()-started}
    e.atomic_json(a.output/'report.json',report)
    print(json.dumps({'coverage':{k:len(v['book']) for k,v in books.items()},'seconds':report['seconds']}),flush=True)


if __name__ == '__main__':
    p = argparse.ArgumentParser();p.add_argument('--branch',choices=('owned124','early0'));p.add_argument('--root')
    p.add_argument('--input',type=Path,action='append',default=[]);p.add_argument('--output',type=Path,required=True)
    p.add_argument('--seconds',type=float,default=165);p.add_argument('--per-query',type=float,default=2)
    p.add_argument('--choices',type=int,default=5);p.add_argument('--offset',type=int,default=0);p.add_argument('--seed',type=int,default=3001)
    a = p.parse_args();assert 0<a.seconds<=170 and 0<a.per_query<=8 and 0<a.choices<=20 and 0<=a.offset<100
    a.input = [p.resolve() for p in a.input];a.output = a.output.resolve();a.output.relative_to(d.HERE)
    assert not a.output.exists();a.output.mkdir();run(a)
