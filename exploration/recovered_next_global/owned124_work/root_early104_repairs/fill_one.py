"""Bounded isolated early104 repair; only fresh certificates are positive."""
if not __debug__:
    raise RuntimeError('Assertions required')
from pathlib import Path
import argparse
import json
import sys
import time

HERE = Path(__file__).resolve().parent
PEER = HERE.parent/'peer_early104'
sys.path.insert(0,str(PEER))
import common_v2 as r
sys.path.insert(0,str(HERE))
import engine
d = r.d

def run(a):
    assert not a.output.exists()
    a.output.mkdir(parents=True)
    x = d.decode(a.index)
    status = d.status(x)
    assert status['kind'] != 'X_win' and len(status['holes']) == 1
    q, = status['holes']
    o = d.BEFORE|{q}
    paths = [Path(__file__),HERE/'engine.py',HERE/'native_finder.cpp',*a.masks]
    pins = r.inputs()
    pins.update({r.relative(p):r.meta(p) for p in paths})
    masks = set()
    for p in a.masks:
        for row in r.read(p)['supports']:
            assert r.flat(row[1:])
            masks.update(row[2])
    engine.build()
    attempts = []
    supports = []
    started = time.monotonic()
    before = r.runtime.state()
    with r.runtime.bounded_runtime():
        for number,(growth,axes) in enumerate(((0,(1,2,0)),(16,(2,1,0)),(32,(0,1,2)),(48,(1,0,2)))):
            with engine.Finder(sorted(masks),seed=179+number*29,local_calls=1500000,options=384) as finder:
                certificate = finder.fixed(x,o,seconds=8,growth=growth,nodes=300000,axes=axes,check=False)
                row = {'growth':growth,'axes':list(axes),'result':'UNKNOWN','statistics':finder.statistics.copy()}
                if certificate is not None:
                    r.check_certificate(x,o,certificate)
                    supports.append([sorted(o),*certificate])
                    row['result'] = 'POSITIVE'
                attempts.append(row)
                r.append(a.output/'attempts.jsonl',row)
                print(json.dumps({'index':a.index,'attempt':number,**row},sort_keys=True),flush=True)
                if supports:
                    break
        memory = r.runtime.collect_and_check()
    assert r.runtime.state() == before
    assert all(r.meta(d.ROOT/n)==pin for n,pin in pins.items())
    report = {'format':'OWNED124-EARLY104-ISOLATED-REPAIR-V1','candidate_only':True,
              'whole_source_complete':False,'index':a.index,'x':sorted(x),
              'before_o':sorted(d.BEFORE),'reply':q,'supports':supports,
              'fresh_public_actual_certificates':len(supports),'attempts':attempts,
              'unresolved':not bool(supports),'bounded_misses_mean':'UNKNOWN',
              'runtime_restored':True,'proof_inputs':pins,'seconds':time.monotonic()-started,
              **memory}
    r.atomic(a.output/'report.json',report,immutable=True)
    print(json.dumps({k:v for k,v in report.items() if k not in ('supports','attempts','proof_inputs')},sort_keys=True),flush=True)

if __name__ == '__main__':
    p = argparse.ArgumentParser()
    p.add_argument('--index',type=int,required=True)
    p.add_argument('--output',type=Path,required=True)
    p.add_argument('--masks',type=Path,action='append',required=True)
    a = p.parse_args()
    a.output = a.output.resolve()
    a.output.relative_to(HERE)
    a.masks = [p.resolve() for p in a.masks]
    run(a)
