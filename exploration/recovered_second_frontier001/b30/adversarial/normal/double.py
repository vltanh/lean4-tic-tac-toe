"""Pure b30 double-endpoint subset, freshly checked on all6,441 actual roots.

The old table is a candidate selector. The local completed receipt requires a
fresh actual certificate at every root, independently of its old source claim.
"""
if not __debug__:
    raise RuntimeError('Assertions required')
from pathlib import Path
import gc,sys
if __package__:
    from . import domains as d
else:
    import domains as d
sys.path[:0]=[str(d.ROOT),str(d.CASE),str(d.CASE/'strategy_extensions')]
from exploration.recovered_second_frontier001.adversarial import large_sources as large
from both_inner import strategy as old,domains as old_d
HERE,ROOT,CASE,BOARD=d.HERE,d.ROOT,d.CASE,d.BOARD
BASE,BEFORE=d.DOUBLE,d.O6
runtime,v=large.runtime,large.v
FORMAT='B30-DOUBLE-ENDPOINT-PURE-VERIFIED-V1'

class MissingSourceContract(RuntimeError):pass

def input_pins():
    pins=large.proof_inputs()
    paths={HERE/n for n in ('domains.py','double.py','verify_double.py')}
    paths|={CASE/'both_inner'/n for n in ('strategy.py','domains.py','manifest.json','table.json.gz','table.coverage.gz')}
    for path in tuple(paths):
        for parent in path.parents:
            if parent==ROOT:break
            init=parent/'__init__.py'
            if init.is_file():paths.add(init)
    for path in paths:
        key=str(path.relative_to(ROOT));meta=d.meta(path)
        assert key not in pins or pins[key]==meta;pins[key]=meta
    return dict(sorted(pins.items()))

def completed_receipt():
    path=HERE/'double_verified.json'
    if not path.is_file():raise MissingSourceContract('The complete b30 double-endpoint subset receipt is missing')
    r=d.read(path)
    assert r['format']==FORMAT and r['complete_source'] is True
    assert r['positions']==6441 and r['fresh_actual_root_checks']==6441
    assert r['full_board_DRAWs']==2 and r['max_reply_remaining']==0
    assert r['runtime_restored'] is True and r['no_virtual_OWIN'] is True
    assert r['loaded_repository_python_inputs_bound'] is True
    assert r['proof_inputs']==input_pins()
    return r

def proof_inputs():
    completed_receipt();path=HERE/'double_verified.json'
    return {**input_pins(),str(path.relative_to(ROOT)):d.meta(path)}

class _CandidateFamily:
    def __init__(self):
        self.inputs=input_pins();self.old=old.Family()
        assert d.image(old_d.B,d.DOUBLE_MOTION)<=BASE and d.image(old_d.O,d.DOUBLE_MOTION)==BEFORE
    def pin_check(self):
        assert self.inputs==input_pins()
        if hasattr(self,'receipt_pin'):assert self.receipt_pin==d.meta(HERE/'double_verified.json')
    def proof_inputs(self):
        self.pin_check();pins=dict(self.inputs)
        if hasattr(self,'receipt_pin'):pins[str((HERE/'double_verified.json').relative_to(ROOT))]=self.receipt_pin
        return pins
    def close(self):self.old=None;gc.collect()
    def reply(self,raw):
        x=d.double_position(raw);cx=d.image(x,d.DOUBLE_INVERSE)
        assert old_d.B<=cx and not cx&old_d.O and not old_d.won(cx)
        cq,cert=self.old.find(cx);q=d.DOUBLE_MOTION[cq]
        assert type(q) is int and q in BOARD-x-BEFORE
        actual=large.transport_certificate(cert,d.DOUBLE_MOTION)
        v.check_cert(set(x),set(BEFORE|{q}),actual)
        return q,large.pure(x,BEFORE|{q},actual)
    def step(self,policy,xp):return large.step(policy,xp)

class Family(_CandidateFamily):
    def __init__(self):
        self.receipt=completed_receipt();super().__init__()
        self.receipt_pin=d.meta(HERE/'double_verified.json')
