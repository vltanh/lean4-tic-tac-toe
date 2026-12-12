"""Bounded stronger search of the one remaining literal H7 root."""
if not __debug__:
    raise RuntimeError('Assertions required')
from pathlib import Path
import importlib.util
import json
import struct
import sys
import time
import geometry as d

HERE, ROOT = d.HERE, d.ROOT
HELPER = ROOT/'exploration/recovered_second_frontier001/b30/adversarial/early0_large_forced001/repair.py'
spec = importlib.util.spec_from_file_location('last_literal_repair_primitives', HELPER)
r = importlib.util.module_from_spec(spec)
sys.modules[spec.name] = r
spec.loader.exec_module(r)
from exploration.recovered_last4_early104.diagnosis import bounds
prior = HERE/'pass002/candidate.json'
candidate = r.read(prior)
assert candidate['candidate_only'] is True
assert candidate['unknown'] == {'main': [], 'intercept4': [81]}
x = dict(d.positions('intercept4'))[81]
before = d.FRAMES['intercept4'][1]
assert x == {1,3,4,33,63,89,93}
pool = HERE.parents[1]/'adversarial/generic_left_source001/complete/originals.bin'
raw = pool.read_bytes()
masks = {m for q,axis,*values in struct.Struct('<BB5I').iter_unpack(raw[16:]) for m in values}
del raw
for entries in candidate['direct'].values():
    for q,cert in entries.values():
        masks.update(cert[1])
pins = {**r.public_inputs(), **bounds.inputs()}
for p in (Path(__file__), Path(d.__file__), prior, pool, HELPER,
          HELPER.parent/'engine/engine.py', HELPER.parent/'engine/native_finder.cpp',
          bounds.HERE/'verified_bounds.json'):
    pins[r.rel(p)] = r.meta(p)
ranks = sorted((bounds.capacity(before | {q},axis,x),q,axis)
               for q in r.BOARD-x-before for axis in range(3))
ranks = [row for row in ranks if row[0] <= 111]
out = HERE/'pass003'
out.mkdir()
started, old, stopped = time.monotonic(), r.runtime.state(), False
positive = None
attempts = []
try:
    with r.runtime.bounded_runtime(), r.deadline(180), r.engine.limits():
        with r.engine.Finder(sorted(masks), seed=1236556, local_calls=2000000, options=2048) as finder:
            for growth in (64,256):
                for lower,q,axis in ranks:
                    cert = finder.fixed(x,before | {q},seconds=1.5,growth=growth,
                                        nodes=3000000,axes=(axis,),check=False)
                    attempts.append({'reply':q,'axis':axis,'lower':lower,'growth':growth,
                                     'result':'POSITIVE' if cert is not None else 'UNKNOWN'})
                    if cert is not None:
                        assert r.flat(cert)
                        r.v.check_cert(set(x),set(before | {q}),cert)
                        with r.commit():
                            positive = [q,cert]
                            r.append(out/'positive.jsonl',{'frame':'intercept4','index':81,
                                'x7':sorted(x),'before_o6':sorted(before),'reply':q,'certificate':cert})
                        break
                if positive is not None:
                    break
except r.BudgetStop:
    stopped = True
finally:
    assert r.runtime.state() == old
    assert all(r.meta(ROOT/n) == pin for n,pin in pins.items())
    if positive is not None:
        candidate['direct']['intercept4']['81'] = positive
        candidate['unknown']['intercept4'] = []
    report = {'candidate_only':True,'complete_source':False,'direct':candidate['direct'],
              'unknown':candidate['unknown'],'inputs':pins,'attempts':attempts,
              'seconds':time.monotonic()-started,'budget_stopped':stopped,
              'search_misses_are_UNKNOWN':True}
    r.atomic(out/'candidate.json',report)
    print(json.dumps({'positive':positive is not None,'unknown':report['unknown'],
                      'queries':len(attempts),'seconds':report['seconds']}),flush=True)
