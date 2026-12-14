"""Actual normal fifth controller consuming three completed source contracts."""
if not __debug__:
    raise RuntimeError('Assertions required')
from copy import deepcopy
import hashlib
import json
import os
from pathlib import Path
import sys
if __package__:
    from . import domains as d
else:
    import domains as d

HERE,ROOT,CASE,BOARD = d.HERE,d.ROOT,d.CASE,d.BOARD
sys.dont_write_bytecode = True
sys.path.insert(0,str(HERE.parent))
from normal31_main.source_proof import source as main
from peer_early90.source_proof import source as small
runtime,v = main.runtime,main.v
FORMAT = 'THIRD31-NORMAL-PREFIX-VERIFIED-V1'
CODE = ('__init__.py','domains.py','strategy.py','verify.py','README.md')

class MissingComposition(RuntimeError):
    pass

def meta(path):
    h,size = hashlib.sha256(),0
    with Path(path).open('rb') as stream:
        for block in iter(lambda:stream.read(1<<20),b''):
            h.update(block);size += len(block)
    return {'bytes':size,'sha256':h.hexdigest()}

def read(path):
    def bad(_):raise ValueError('Nonfinite JSON')
    with Path(path).open('rb') as stream:raw = stream.read((16<<20)+1)
    assert len(raw) <= 16<<20
    return json.loads(raw,object_pairs_hook=v.unique_object,parse_constant=bad)

def atomic(path,value):
    path=Path(path);path.parent.mkdir(parents=True,exist_ok=True)
    raw=d.encoded(value);temp=path.with_name(path.name+'.next')
    with temp.open('wb') as stream:
        assert stream.write(raw) == len(raw);stream.flush();os.fsync(stream.fileno())
    temp.replace(path)

def input_pins():
    pins = main.proof_inputs()
    for name in ('early90','owned94'):
        for key,value in small.proof_inputs(name).items():
            assert key not in pins or pins[key] == value
            pins[key] = value
    paths = {HERE/name for name in CODE}
    for path in tuple(paths):
        for parent in path.parents:
            if parent == ROOT:break
            init=parent/'__init__.py'
            if init.is_file():paths.add(init)
    pins.update({str(path.relative_to(ROOT)):meta(path) for path in paths})
    return dict(sorted(pins.items()))

def completed_receipt():
    path = HERE/'verified.json'
    if not path.is_file():raise MissingComposition('Complete normal-prefix receipt is absent.')
    r = read(path)
    assert r['format'] == FORMAT and r['complete_normal_fifth_family'] is True
    assert r['fifth_roots'] == 6786 and r['actual_X6_calls'] == 780390
    assert r['distinct_continuing_X6'] == 6670 and r['actual_X7_bindings'] == 753710
    assert r['source_counts'] == {'main':246905,'early90':6441,'owned94':113}
    assert r['all_source_contracts_complete'] is True and r['actual_OWIN_only'] is True
    assert r['opaque_finite_children_preserved'] is True and r['runtime_restored'] is True
    assert r['whole_third_claim'] is False and r['proof_inputs'] == input_pins()
    return r

def proof_inputs():
    completed_receipt()
    return {**input_pins(),str((HERE/'verified.json').relative_to(ROOT)):meta(HERE/'verified.json')}

class SourceBoundFamily:
    """Verifier entry: all three default completed source families are mandatory."""
    def __init__(self):
        self.providers={'main':main.Family(),'early90':small.Family('early90'),
                        'owned94':small.Family('owned94')}
        self.inputs=input_pins()
        for name,provider in self.providers.items():
            base,before = d.frame(name)
            actual = (main.BASE,main.BEFORE) if name == 'main' else (provider.BASE,provider.BEFORE)
            assert actual == (base,before)
        self.max_handoff_round=7+max(p.receipt['max_reply_remaining'] for p in self.providers.values())

    def pin_check(self):
        for provider in self.providers.values():provider.pin_check()
        assert self.inputs == input_pins()

    def proof_inputs(self):
        self.pin_check();return dict(self.inputs)

    def start(self,raw):
        x=d.validate_fifth(raw)
        return 124,{'kind':'after5','reply':124,'x':sorted(x),'o':sorted(d.O5)}

    def sixth(self,raw):
        x=d.cells(raw);q,name=d.sixth(x);o=d.O5|{q}
        if name is None:return q,{'kind':'OWIN','reply':q,'x':sorted(x),'o':sorted(o)}
        return q,{'kind':'after6','reply':q,'provider':name,'x':sorted(x),'o':sorted(o)}

    def _adopt(self,name,q,policy):
        x,o=d.cells(policy['x']),d.cells(policy['o'])
        assert not x&o and not d.won(x)
        if q is None:
            assert policy['mode'] == 'DRAW' and policy['remaining'] == 0
            assert x|o == BOARD and len(x) == 63 and len(o) == 62 and not d.won(o)
            return {'kind':'DRAW','reply':None,'x':sorted(x),'o':sorted(o)}
        assert type(q) is int and q in o and len(x) == len(o)
        assert type(policy['remaining']) is int and 0 <= policy['remaining'] <= 62-len(o)
        assert policy['mode'] in ('pure','book')
        if d.won(o):return {'kind':'OWIN','reply':q,'x':sorted(x),'o':sorted(o)}
        return {'kind':'policy','reply':q,'provider':name,'remaining':policy['remaining'],
                'x':sorted(x),'o':sorted(o),'policy':deepcopy(policy)}

    def step(self,state,xp):
        state=deepcopy(state);x,o=d.cells(state['x']),d.cells(state['o'])
        assert len(x) == len(o) and not x&o and not d.won(x) and not d.won(o)
        assert type(xp) is int and xp in BOARD-x-o
        xx=x|{xp};assert not d.won(xx)
        if state['kind'] == 'after5':
            assert state == self.start(x)[1]
            q,result=self.sixth(xx)
        elif state['kind'] == 'after6':
            assert state == self.sixth(x)[1]
            name=state['provider'];q,policy=self.providers[name].reply(xx)
            assert policy['x'] == sorted(xx) and policy['o'] == sorted(o|{q})
            result=self._adopt(name,q,policy)
        else:
            assert state['kind'] == 'policy'
            name=state['provider'];policy=state['policy']
            assert name in self.providers and policy['x'] == sorted(x) and policy['o'] == sorted(o)
            assert state['remaining'] == policy['remaining']
            q,child=self.providers[name].step(policy,xp)
            assert child['x'] == sorted(xx) and child['o'] == sorted(o if q is None else o|{q})
            result=self._adopt(name,q,child)
        assert result['x'] == sorted(xx)
        if q is None:
            assert result['kind'] == 'DRAW' and result['o'] == sorted(o) and xx|o == BOARD
        else:
            assert type(q) is int and q in BOARD-xx-o and result['o'] == sorted(o|{q})
            assert (result['kind'] == 'OWIN') == d.won(o|{q})
        return q,result

    def advance(self,state,xp):
        return self.step(state,xp)[1]

class Family(SourceBoundFamily):
    def __init__(self):
        self.receipt=completed_receipt()
        super().__init__()
        self.receipt_pin=meta(HERE/'verified.json')
        assert self.receipt['max_handoff_round'] == self.max_handoff_round

    def pin_check(self):
        super().pin_check()
        if hasattr(self,'receipt_pin'):assert self.receipt_pin == meta(HERE/'verified.json')

    def proof_inputs(self):
        self.pin_check()
        return {**self.inputs,str((HERE/'verified.json').relative_to(ROOT)):self.receipt_pin}
