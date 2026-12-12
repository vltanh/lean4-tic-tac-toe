"""Bounded actual-certified discovery for the two literal forced123 frames."""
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
spec = importlib.util.spec_from_file_location('literal123_repair_primitives', HELPER)
r = importlib.util.module_from_spec(spec)
sys.modules[spec.name] = r
spec.loader.exec_module(r)
from exploration.recovered_last4_early104.diagnosis import bounds

geometry = r.read(HERE/'geometry001.json')
assert geometry == d.build()
pool = HERE.parents[1]/'adversarial/generic_left_source001/complete/originals.bin'
raw = pool.read_bytes()
assert raw[:8] == b'D5POOL1\0' and len(raw) == 16+22*struct.unpack_from('<Q', raw, 8)[0]
masks = sorted({m for q,axis,*values in struct.Struct('<BB5I').iter_unpack(raw[16:]) for m in values})
del raw
pins = {**r.public_inputs(), **bounds.inputs(), **geometry['proof_inputs']}
for p in (Path(__file__), HELPER, HERE/'geometry001.json', pool,
          HELPER.parent/'engine/engine.py', HELPER.parent/'engine/native_finder.cpp',
          bounds.HERE/'verified_bounds.json'):
    pins[r.rel(p)] = r.meta(p)
out = HERE/'pass002'
out.mkdir()
prior = HERE/'pass001/candidate.json'
prior_data = r.read(prior)
assert prior_data['candidate_only'] is True and prior_data['complete_source'] is False
pins[r.rel(prior)] = r.meta(prior)
direct = prior_data['direct']
supports = {name:[] for name in d.FRAMES}
attempts = []
started, old, stopped = time.monotonic(), r.runtime.state(), False
try:
    with r.runtime.bounded_runtime(), r.deadline(240), r.engine.limits():
        for name, entries in direct.items():
            before = d.FRAMES[name][1]
            seen = set()
            for q,cert in entries.values():
                key = (q,cert[0],*cert[1])
                if key in seen: continue
                seen.add(key)
                local,cross = r.v.local_setup(before | {q}, cert[0], tuple(cert[1]))
                assert not local & (d.FRAMES[name][0] | before | {q})
                supports[name].append((q,cert,local,cross))
        with r.engine.Finder(masks, seed=1236555, local_calls=500000, options=512) as finder:
            for growth in (16,32):
                for name, (base,before,degree,total) in d.FRAMES.items():
                    ranks = sorted((bounds.capacity(before | {q},axis,base),q,axis)
                                   for q in r.BOARD-base-before for axis in range(3))
                    ranks = [row for row in ranks if row[0] <= 111]
                    for index, x in d.positions(name):
                        key = str(index)
                        if key in direct[name]:
                            continue
                        choice = None
                        for q,cert,local,cross in reversed(supports[name]):
                            if q in x or local & x:
                                continue
                            if r.v.covers_twice(cross, r.BOARD-x-before-{q}-local):
                                choice = q,cert,'reuse'
                                break
                        if choice is None:
                            actual_ranks = sorted((bounds.capacity(before | {q},axis,x),q,axis) for q in r.BOARD-x-before for axis in range(3))
                            for lower,q,axis in actual_ranks:
                                if lower > 111: continue
                                if q in x:
                                    continue
                                cert = finder.fixed(x, before | {q}, seconds=1.0, growth=growth,
                                                    nodes=1000000, axes=(axis,), check=False)
                                attempts.append({'frame':name,'index':index,'reply':q,'axis':axis,
                                                 'growth':growth,'positive':cert is not None})
                                if cert is not None:
                                    choice = q,cert,'query'
                                    break
                        if choice is not None:
                            q,cert,origin = choice
                            assert r.flat(cert)
                            r.v.check_cert(set(x), set(before | {q}), cert)
                            if origin == 'query':
                                local,cross = r.v.local_setup(before | {q}, cert[0], tuple(cert[1]))
                                supports[name].append((q,cert,local,cross))
                            with r.commit():
                                direct[name][key] = [q,cert]
                                r.append(out/'positive.jsonl', {'frame':name,'index':index,'x7':sorted(x),
                                         'before_o6':sorted(before),'reply':q,'certificate':cert,'origin':origin})
                        if True:
                            print(json.dumps({'frame':name,'index':index,'direct':len(direct[name]),
                                              'total':total,'queries':len(attempts),'originals':len(supports[name])}),flush=True)
                            r.runtime.collect_and_check()
                        if len(attempts) >= 3000:
                            raise r.BudgetStop()
except r.BudgetStop:
    stopped = True
finally:
    assert r.runtime.state() == old
    assert all(r.meta(ROOT/n) == pin for n,pin in pins.items())
    unknown = {name:[i for i,x in d.positions(name) if str(i) not in direct[name]] for name in d.FRAMES}
    report = {'candidate_only':True,'complete_source':False,'frames':geometry['frames'],
              'direct':direct,'unknown':unknown,'attempts':attempts,'budget_stopped':stopped,
              'seconds':time.monotonic()-started,'inputs':pins,'search_misses_are_UNKNOWN':True}
    r.atomic(out/'candidate.json', report)
    print(json.dumps({'candidate_only':True,'direct':{n:len(v) for n,v in direct.items()},
                      'unknown':{n:len(v) for n,v in unknown.items()},'queries':len(attempts),
                      'seconds':report['seconds']}),flush=True)
