"""Bounded actual O8 replies for all two-endpoint interceptions."""
if not __debug__:
    raise RuntimeError('Assertions required')
from itertools import combinations
from pathlib import Path
import argparse
import importlib.util
import json
import time
import discover as d
e = d.engine


def run(a):
    path = d.ROOT/'exploration/recovered_last4_early104/diagnosis/bounds.py'
    spec = importlib.util.spec_from_file_location('forced_pair_bounds',path)
    bounds = importlib.util.module_from_spec(spec);spec.loader.exec_module(bounds)
    targets = {name:row for name,row in d.targets().items() if not a.branch or name.startswith(a.branch+'_')}
    masks = json.loads(d.MASKS.read_text())['masks'];pins = {str(p.relative_to(d.ROOT)):e.meta(p) for p in (Path(__file__),Path(d.__file__),d.HERE/'engine.py',d.HERE/'native_finder.cpp',d.GEOMETRY,d.MASKS)}
    pins.update(bounds.inputs());receipt = path.parent/'verified_bounds.json';pins[str(receipt.relative_to(d.ROOT))] = e.meta(receipt)
    for directory in ('owned_counter001','early_counter001'):
        p = d.HERE/directory/'report.json';pins[str(p.relative_to(d.ROOT))] = e.meta(p)
        for row in json.loads(p.read_text())['entries'].values():
            for cert in row['entries'].values():masks.extend(cert[1])
    entries,attempts,unknown = {},[],[];started = time.monotonic()
    with e.limits(),e.source_runtime():
        with e.Finder(masks,seed=a.seed,local_calls=3000000,options=1024) as finder:
            for name,(base,before,q6) in targets.items():
                for pair in combinations((43,81,100),2):
                    key = name+':'+','.join(map(str,pair));x = base|set(pair);o = before|{q6}|({43,81,100}-set(pair))
                    assert len(x) == 8 and len(o) == 7 and not x&o and not any(line <= x for line in d.LINES)
                    if time.monotonic()-started >= a.seconds:unknown.append(key);continue
                    wins = [q for q in d.BOARD-x-o if any(line <= o|{q} for line in d.LINES)]
                    ranks = bounds.rank(x,o)
                    holes = {next(iter(line-x)) for line in d.LINES if not line&o and len(line&x) == 4}
                    if holes:
                        assert len(holes) == 1
                        ranks = [row for row in ranks if row['reply'] in holes]
                    ranks = [row for row in ranks if row['axes']]
                    found = None
                    if wins:found = (min(wins),'OWIN')
                    else:
                        for row in ranks[a.offset:a.offset+a.choices]:
                            if time.monotonic()-started >= a.seconds:break
                            q = row['reply'];axes = sorted(row['axes'],key=lambda axis:row['lower'][axis])
                            cert = finder.fixed(x,o|{q},seconds=a.per_query,growth=48,nodes=1200000,axes=axes,check=True)
                            attempt = {'key':key,'reply':q,'result':'POSITIVE' if cert else 'UNKNOWN','statistics':finder.statistics}
                            attempts.append(attempt);d.append(a.output/'attempts.jsonl',attempt)
                            if cert is not None:found = (q,cert);break
                    if found:
                        entries[key] = {'x8':sorted(x),'before_o7':sorted(o),'reply':found[0],'certificate':found[1]}
                    else:unknown.append(key)
                    print(json.dumps({'key':key,'positive':bool(found),'total_positive':len(entries)}),flush=True)
    assert all(e.meta(d.ROOT/n) == pin for n,pin in pins.items())
    report = {'format':'PIVOT24-FORCED-PAIR-CANDIDATES-V1','candidate_only':True,'complete_source':False,'bounded_misses_mean':'UNKNOWN','entries':entries,'unknown':unknown,'attempts':attempts,'proof_inputs':pins,'seconds':time.monotonic()-started}
    e.atomic_json(a.output/'report.json',report)


if __name__ == '__main__':
    p = argparse.ArgumentParser();p.add_argument('--branch',choices=('owned124','early0'));p.add_argument('--output',type=Path,required=True)
    p.add_argument('--seconds',type=float,default=165);p.add_argument('--per-query',type=float,default=1)
    p.add_argument('--choices',type=int,default=8);p.add_argument('--offset',type=int,default=0);p.add_argument('--seed',type=int,default=3201)
    a = p.parse_args();assert 0<a.seconds<=170 and 0<a.per_query<=8 and 0<a.choices<=20 and 0<=a.offset<100
    a.output = a.output.resolve();a.output.relative_to(d.HERE);assert not a.output.exists();a.output.mkdir();run(a)
