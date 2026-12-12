"""Actual common prefix, with complete ordinary providers and opaque children."""
if not __debug__:raise RuntimeError('Assertions required')
from copy import deepcopy
from pathlib import Path
import gc,sys
if __package__:from . import domains as d
else:import domains as d
sys.dont_write_bytecode=True;sys.path.insert(0,str(d.ROOT))
from exploration.recovered_second_frontier001.b30.adversarial.normal.controller_proof import controller as normal
from exploration.recovered_second_frontier001.b30.adversarial.early91.controller_proof import controller as early91
from exploration.recovered_second_frontier001.b30.winning_attack.early33_controller import source as early33
MODULES={'normal':normal,'early91':early91,'early33':early33}
HERE,ROOT,BOARD,BASE,BEFORE=d.HERE,d.ROOT,d.BOARD,d.BASE,d.O4
runtime=normal.runtime
FORMAT='B30-NORMAL-PREFIX-VERIFIED-V1'
class MissingComposition(RuntimeError):pass

def code_inputs():
    paths={HERE/n for n in ('__init__.py','domains.py','source.py','verify.py')}
    for p in tuple(paths):
        for parent in p.parents:
            if parent==ROOT:break
            init=parent/'__init__.py'
            if init.is_file():paths.add(init)
    return {str(p.relative_to(ROOT)):d.meta(p)for p in sorted(paths)}

def input_pins():
    pins=code_inputs()
    for module in MODULES.values():
        for key,pin in module.proof_inputs().items():
            assert key not in pins or pins[key]==pin
            pins[key]=pin
    return dict(sorted(pins.items()))

def completed_receipt():
    path=HERE/'verified.json'
    if not path.is_file():raise MissingComposition('The complete normal-prefix receipt is required.')
    r=d.read(path)
    assert r['format']==FORMAT and r['complete_normal_fourth_family'] is True
    assert r['fourth_roots']==7021 and r['fifth_roots']==273819 and r['X4_X5_bindings']==821457
    assert r['fifth_partition']=={'OWIN':266916,'early33':117,'wait_sixth':6786}
    assert r['sixth_source_starts']=={'normal':253460,'early91':6670} and r['X5_X6_bindings']==780390
    assert r['all_provider_contracts_complete'] is True and r['opaque_payloads_preserved'] is True
    assert r['actual_only_OWIN'] is True and r['runtime_restored'] is True
    assert r['loaded_repository_python_inputs_bound'] is True and r['whole_second_claimed'] is False
    assert r['proof_inputs']==input_pins()
    return r

def proof_inputs():
    completed_receipt()
    return {**input_pins(),str((HERE/'verified.json').relative_to(ROOT)):d.meta(HERE/'verified.json')}

def tag(inner):
    value=inner.get('kind',inner.get('mode'));assert isinstance(value,str)
    return value

def adopt(name,q,inner):
    assert name in MODULES
    x,o=d.cells(inner['x']),d.cells(inner['o']);kind=tag(inner)
    assert not x&o and not d.won(x)
    if q is None:
        assert kind=='DRAW' and x|o==BOARD and len(x)==63 and len(o)==62 and not d.won(o)
        return {'kind':'DRAW','reply':None,'x':sorted(x),'o':sorted(o)}
    assert type(q)is int and q in o and len(x)==len(o)
    if 'reply'in inner:assert inner['reply']==q
    assert (kind=='OWIN')==d.won(o)
    if d.won(o):return {'kind':'OWIN','reply':q,'x':sorted(x),'o':sorted(o)}
    return {'kind':'delegate','reply':q,'provider':name,'payload':deepcopy(inner),'x':sorted(x),'o':sorted(o)}

class _SourceBoundFamily:
    def __init__(self):
        self.inputs=input_pins();self.name=None;self.family=None
        assert (normal.BASE,normal.BEFORE)==(d.NORMAL_BASE,d.O5)
        assert (early91.BASE,early91.BEFORE)==(d.EARLY91_BASE,d.O5)
        assert (early33.BASE,early33.BEFORE)==(d.EARLY33_BASE,d.O4)

    def close(self):
        if self.family is not None and hasattr(self.family,'close'):self.family.close()
        self.family=None;self.name=None;gc.collect()

    def provider(self,name):
        assert name in MODULES
        if self.name!=name:
            self.close();self.family=MODULES[name].Family();self.name=name
        return self.family

    def pin_check(self):
        if self.family is not None:self.family.pin_check()
        assert self.inputs==input_pins()
        if hasattr(self,'receipt_pin'):assert self.receipt_pin==d.meta(HERE/'verified.json')

    def proof_inputs(self):
        self.pin_check();out=dict(self.inputs)
        if hasattr(self,'receipt_pin'):out[str((HERE/'verified.json').relative_to(ROOT))]=self.receipt_pin
        return out

    def after_four(self,raw):
        x=d.fourth(raw)
        return {'kind':'after_four','reply':124,'x':sorted(x),'o':sorted(d.O4)}

    def start(self,raw):
        x=d.fifth(raw)
        if 93 not in x:
            assert 93 in BOARD-x-d.O4 and d.won(d.O4|{93})
            return 93,{'kind':'OWIN','reply':93,'x':sorted(x),'o':sorted(d.O4|{93})}
        if 33 in x:
            q,inner=self.provider('early33').start(x)
            result=adopt('early33',q,inner)
            assert result['x']==sorted(x) and result['o']==sorted(d.O4|{q})
            return q,result
        assert not d.holes(x,d.O4) and 33 not in x
        return 33,{'kind':'wait_sixth','reply':33,'x':sorted(x),'o':sorted(d.O5)}

    def sixth(self,raw):
        x=d.sixth(raw);name='early91'if 91 in x else'normal'
        q,inner=self.provider(name).start(x);result=adopt(name,q,inner)
        assert q in BOARD-x-d.O5 and result['x']==sorted(x) and result['o']==sorted(d.O5|{q})
        return q,result

    def step(self,state,xp):
        x,o=d.cells(state['x']),d.cells(state['o']);kind=state['kind']
        assert len(x)==len(o) and not x&o and not d.won(x) and not d.won(o)
        assert type(xp)is int and xp in BOARD-x-o
        xx=x|{xp};assert not d.won(xx)
        if kind=='after_four':
            assert state==self.after_four(x)
            q,result=self.start(xx)
        elif kind=='wait_sixth':
            assert len(x)==5 and state==self.start(x)[1]
            q,result=self.sixth(xx)
        else:
            assert kind=='delegate' and state==adopt(state['provider'],state['reply'],state['payload'])
            name=state['provider'];q,inner=self.provider(name).step(deepcopy(state['payload']),xp)
            result=adopt(name,q,inner)
        assert result['x']==sorted(xx)
        if q is None:assert result['kind']=='DRAW' and result['o']==sorted(o) and xx|o==BOARD
        else:
            assert q in BOARD-xx-o and result['o']==sorted(o|{q})
            assert (result['kind']=='OWIN')==d.won(o|{q})
            if result['kind']!='OWIN':
                forced=d.holes(xx,o);assert len(forced)<=1 and(not forced or forced=={q})
        return q,result

class Family(_SourceBoundFamily):
    def __init__(self):
        self.receipt=completed_receipt();super().__init__()
        assert self.receipt['proof_inputs']==self.inputs
        self.receipt_pin=d.meta(HERE/'verified.json')
