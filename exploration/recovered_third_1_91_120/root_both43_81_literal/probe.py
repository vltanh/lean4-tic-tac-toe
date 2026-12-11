"""Disjoint bounded probe of one literal; positives need the complete source gate."""
if not __debug__:
    raise RuntimeError('Assertions required')
from pathlib import Path
import importlib.util
import json
import sys
import time

HERE = Path(__file__).resolve().parent
ROOT = next(p for p in HERE.parents if (p/'ordinary-5x5x5/FiveCube/Board.lean').is_file())
sys.path.insert(0,str(HERE.parent/'root_pivot24_forced'))
import engine as e

X = frozenset((1,43,51,81,91,120,124))
BEFORE = frozenset((0,24,31,33,62,100))
CHOICES = (104,52,78,101,103)

def main():
    output=HERE/'probe001.json'; assert not output.exists()
    folder=HERE.parent/'peer_pivot24_owned124/controller_proof/discovery'
    inputs=[folder/'both81/snapshots/pass005/catalog.json',
            folder/'both100/snapshots/pass002/catalog.json']
    masks=[]
    for p in inputs:
        raw=json.loads(p.read_text())
        assert raw['candidate_only'] is True and raw['complete_source'] is False
        for q,cert in raw['entries'].values():
            assert isinstance(cert,list)
            masks.extend(cert[1])
    paths=[Path(__file__),Path(e.__file__),Path(e.__file__).parent/'native_finder.cpp',*inputs]
    pins={str(p.relative_to(ROOT)):e.meta(p) for p in paths}
    started=time.monotonic(); attempts=[]; found=None
    with e.limits(),e.source_runtime(),e.Finder(masks,seed=38017,local_calls=3000000,options=1024) as finder:
        for q in CHOICES:
            assert q not in X|BEFORE
            cert=finder.fixed(X,BEFORE|{q},seconds=12,growth=96,nodes=3000000,axes=(0,1,2),check=True)
            attempts.append({'reply':q,'result':'POSITIVE' if cert else 'UNKNOWN','statistics':dict(finder.statistics)})
            print(json.dumps(attempts[-1]),flush=True)
            if cert is not None:
                found=[q,cert];break
    assert all(e.meta(ROOT/n)==pin for n,pin in pins.items())
    result={'candidate_only':True,'complete_source':False,'x':sorted(X),'before_o6':sorted(BEFORE),
            'entry':found,'attempts':attempts,'proof_inputs':pins,
            'bounded_misses_mean':'UNKNOWN','seconds':time.monotonic()-started}
    e.atomic_json(output,result)
    print(json.dumps({'entry':found,'seconds':result['seconds']}),flush=True)

if __name__=='__main__':main()
