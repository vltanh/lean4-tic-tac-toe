"""Bounded candidates for nine actual forced-sixth guards; misses are UNKNOWN."""
if not __debug__:
    raise RuntimeError('Assertions required')
from pathlib import Path
import argparse
import json
import time
import engine

HERE = Path(__file__).resolve().parent
ROOT = engine.ROOT
BOARD = frozenset(range(125))
LINES = tuple(map(frozenset,engine.v.LINES))
GEOMETRY = HERE.parent/'counter_frames/pivot24.json'
MASKS = ROOT/'exploration/recovered_next_global/owned124_work/peer_early104/mask_pool002.json'


def targets():
    data = json.loads(GEOMETRY.read_text());out = {}
    for branch in ('owned124','early0'):
        before = frozenset((0,24,31,33,62) if branch == 'owned124' else (24,31,33,62,124))
        for row in data['setup'][branch]['distinct_forced_or_fork_H6']:
            x = frozenset(row['x6']);holes = set(row['holes'])
            assert len(x) == 6 and row['kind'] == 'four' and len(holes) == 1
            actual = {next(iter(line-x)) for line in LINES if not line&before and len(line&x) == 4}
            assert actual == holes and not any(line <= x for line in LINES)
            q = next(iter(holes));assert q in BOARD-x-before
            out[branch+'_'+str(q)] = (x,before,q)
    assert len(out) == 9
    return out


def choices(x,o):
    live = [line for line in LINES if not line&o]
    assert not any(line <= x for line in live)
    holes = {next(iter(line-x)) for line in live if len(line&x) == 4}
    wins = {next(iter(line-o)) for line in LINES if not line&x and len(line&o) == 4}
    if wins:
        return sorted(wins)
    if holes:
        assert len(holes) == 1
        return sorted(holes)
    return sorted(BOARD-x-o,key=lambda q:(-sum((len(line&x)+1)**3 for line in live if q in line),q))


def append(path,row):
    with path.open('a') as stream:
        stream.write(json.dumps(row,sort_keys=True,separators=(',',':'))+'\n');stream.flush()


def run(a):
    all_targets = targets();selected = {name:row for name,row in all_targets.items() if not a.branch or name.startswith(a.branch+'_')}
    masks = json.loads(MASKS.read_text())['masks']
    files = [Path(__file__),HERE/'engine.py',HERE/'native_finder.cpp',GEOMETRY,MASKS]
    # New immutable inputs may supply candidate masks, never trusted results.
    literal = HERE.parent/'root_owned32_literal/source_proof/complete/source.json'
    files.append(literal)
    def collect(value):
        if isinstance(value,list):
            if len(value) == 2 and type(value[0]) is int and isinstance(value[1],list) and len(value[1]) == 5 and all(type(v) is int for v in value[1]):
                masks.extend(value[1])
            else:
                for child in value:collect(child)
        elif isinstance(value,dict):
            for child in value.values():collect(child)
    collect(json.loads(literal.read_text()))
    pins = {str(p.relative_to(ROOT)):engine.meta(p) for p in files}
    entries,attempts = {},[];started = time.monotonic()
    engine.build()
    with engine.limits(),engine.source_runtime():
        with engine.Finder(masks,seed=a.seed,local_calls=2000000,options=768) as finder:
            for name,(x,before,q6) in selected.items():
                if time.monotonic()-started >= a.seconds:break
                o = before|{q6}
                if a.mode == 'roots':
                    cert = finder.fixed(x,o,seconds=a.per_query,growth=32,nodes=1000000,axes=(1,0,2),check=True)
                    attempts.append({'root':name,'kind':'H6','result':'POSITIVE' if cert else 'UNKNOWN','statistics':finder.statistics})
                    if cert is not None:entries[name] = {'x':sorted(x),'o':sorted(o),'certificate':cert}
                    print(json.dumps({'root':name,'H6_positive':cert is not None}),flush=True)
                else:
                    child_entries = {};entries[name] = {'x':sorted(x),'o':sorted(o),'book':child_entries}
                    for xp in sorted(BOARD-x-o):
                        if time.monotonic()-started >= a.seconds:break
                        xx = x|{xp};assert not any(line <= xx for line in LINES)
                        for q in choices(xx,o)[a.offset:a.offset+a.choices]:
                            if time.monotonic()-started >= a.seconds:break
                            if any(line <= o|{q} for line in LINES):
                                child = 'OWIN'
                            else:
                                child = finder.fixed(xx,o|{q},seconds=a.per_query,growth=24,nodes=600000,axes=(1,0,2),check=True)
                            row = {'root':name,'xp':xp,'reply':q,'result':'POSITIVE' if child else 'UNKNOWN','statistics':finder.statistics}
                            attempts.append(row);append(a.output/'attempts.jsonl',row)
                            if child is not None:
                                child_entries[str(xp)] = [q,child];append(a.output/'positives.jsonl',{'root':name,'xp':xp,'reply':q,'certificate':child});break
                        if len(child_entries)%16 == 0 or xp == max(BOARD-x-o):
                            print(json.dumps({'root':name,'X7':xp,'positive':len(child_entries),'total':113}),flush=True)
                    entries[name]['unknown'] = sorted((BOARD-x-o)-set(map(int,child_entries)))
    assert all(engine.meta(ROOT/n) == pin for n,pin in pins.items())
    report = {'format':'PIVOT24-FORCED-CANDIDATES-V1','candidate_only':True,'complete_source':False,'bounded_misses_mean':'UNKNOWN','mode':a.mode,'entries':entries,'attempts':attempts,'proof_inputs':pins,'seconds':time.monotonic()-started}
    engine.atomic_json(a.output/'report.json',report)
    print(json.dumps({'mode':a.mode,'roots':len(entries),'seconds':report['seconds']}),flush=True)


if __name__ == '__main__':
    p = argparse.ArgumentParser();p.add_argument('--mode',choices=('roots','children'),required=True)
    p.add_argument('--branch',choices=('owned124','early0'));p.add_argument('--output',type=Path,required=True)
    p.add_argument('--seconds',type=float,default=165);p.add_argument('--per-query',type=float,default=1)
    p.add_argument('--choices',type=int,default=4);p.add_argument('--offset',type=int,default=0);p.add_argument('--seed',type=int,default=2901)
    a = p.parse_args();assert 0<a.seconds<=170 and 0<a.per_query<=8 and 0<a.choices<=20 and 0<=a.offset<100
    a.output = a.output.resolve();a.output.relative_to(HERE);assert not a.output.exists();a.output.mkdir();run(a)
