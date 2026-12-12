"""Bounded pure-H7 candidates for the exact72 generic-prefix guard boards."""
from pathlib import Path
import importlib.util
import json
import struct
import sys
import time

assert __debug__
HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
HELPER = ROOT/'exploration/recovered_second_frontier001/b30/adversarial/early0_large_forced001/repair.py'
spec = importlib.util.spec_from_file_location('generic_guard_repair_primitives', HELPER)
r = importlib.util.module_from_spec(spec)
sys.modules[spec.name] = r
spec.loader.exec_module(r)
sys.path.insert(0,str(ROOT))
from exploration.recovered_last4_early104.diagnosis import bounds

tasks = HERE.parent/'components/generic_prefix001/guards.json'
data = r.read(tasks)
assert data['geometry_only'] is True and data['ordinary_H7_guards'] == 72
entries = data['entries']
assert [entry['index'] for entry in entries] == list(range(72))
before = frozenset((0,31,33,62,91,124))
for entry in entries:
    x = frozenset(entry['x7'])
    assert len(x)==7 and {1,93}<=x and not x&before and not r.won(x)
    assert entry['before_o6']==sorted(before) and sorted(r.holes(x,before))==entry['current_holes']
pool = HERE.parent/'root_global_left001/compact_originals001.bin'
raw = pool.read_bytes()
assert raw[:8]==b'D5POOL1\0' and len(raw)==16+22*struct.unpack_from('<Q',raw,8)[0]
record = struct.Struct('<BB5I')
masks = sorted({mask for q,axis,*values in record.iter_unpack(raw[16:]) for mask in values})
del raw
pins = r.public_inputs()
pins.update(bounds.inputs())
for path in (Path(__file__),HELPER,tasks,pool,HELPER.parent/'engine/engine.py',
             HELPER.parent/'engine/native_finder.cpp',bounds.HERE/'verified_bounds.json'):
    pins[r.rel(path)] = r.meta(path)
out = HERE/'pass001'
out.mkdir()
direct, attempts, rows = {}, [], []
started = time.monotonic()
saved = r.runtime.state()
stopped = False
try:
    with r.runtime.bounded_runtime(),r.deadline(170),r.engine.limits():
        with r.engine.Finder(masks,seed=720071,local_calls=500000,options=512) as finder:
            for growth in (0,16):
                for entry in entries:
                    index=entry['index']
                    if str(index) in direct:
                        continue
                    x=frozenset(entry['x7'])
                    candidates=[]
                    for q in entry['pure_next_move_screen_O7']:
                        assert q in r.BOARD-x-before
                        for axis in range(3):
                            lower=bounds.capacity(before|{q},axis,x)
                            if lower<=111:
                                candidates.append((lower,q,axis))
                    for lower,q,axis in sorted(candidates):
                        certificate=finder.fixed(x,before|{q},seconds=1.0,growth=growth,
                                                 nodes=500000,axes=(axis,),check=False)
                        event={'index':index,'reply':q,'axis':axis,'growth':growth,
                               'capacity_lower':lower,'result':'UNKNOWN'}
                        if certificate is not None:
                            assert r.flat(certificate)
                            r.v.check_cert(set(x),set(before|{q}),certificate)
                            with r.commit():
                                direct[str(index)]=[q,certificate]
                                event['result']='POSITIVE'
                                r.append(out/'positive.jsonl',{'index':index,'x':sorted(x),
                                         'before_o6':sorted(before),'reply':q,'certificate':certificate})
                        attempts.append(event)
                        if str(index) in direct:
                            break
                    print(json.dumps({'index':index,'growth':growth,'positive':str(index) in direct,
                                      'direct_total':len(direct),'queries':len(attempts)}),flush=True)
except r.BudgetStop:
    stopped=True
finally:
    assert r.runtime.state()==saved
    assert all(r.meta(ROOT/name)==pin for name,pin in pins.items())
    report={'candidate_only':True,'complete_source':False,'exact_guard_domain':72,
            'before_o6':sorted(before),'direct':direct,'finite':{},
            'unknown':[entry['index'] for entry in entries if str(entry['index']) not in direct],
            'attempts':attempts,'budget_stopped':stopped,'seconds':time.monotonic()-started,
            'inputs':pins,'search_misses_are_UNKNOWN':True}
    r.atomic(out/'candidate.json',report)
    print(json.dumps({'candidate_only':True,'direct':len(direct),'unknown':len(report['unknown']),
                      'queries':len(attempts),'seconds':report['seconds']}),flush=True)
