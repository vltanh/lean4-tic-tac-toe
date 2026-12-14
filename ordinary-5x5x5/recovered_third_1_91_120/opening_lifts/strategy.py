"""Ordinary third-position adapter requiring three completed fifth families."""
if not __debug__:
    raise RuntimeError('Assertions required')
from copy import deepcopy
import gc
from importlib import import_module
import json
from pathlib import Path
import sys
from . import domains as d

HERE,ROOT,CASE,BOARD=d.HERE,d.ROOT,d.CASE,d.BOARD
sys.path[:0]=[str(d.TASK),str(CASE)]
SOURCES={'normal':'normal_prefix.strategy',
         'owned124':'peer_pivot24_owned124.controller_proof.controller',
         'early0':'peer_pivot24_early0.controller_proof.source'}
CODE=('__init__.py','domains.py','strategy.py','verify.py','README.md')
FORMAT='THIRD31-OPENING-COMPOSITION-VERIFIED-V1'

class MissingComposition(RuntimeError):pass

def read(path):
    def unique(pairs):
        result=dict(pairs);assert len(result)==len(pairs);return result
    def bad(value):raise ValueError(value)
    raw=Path(path).read_bytes();assert len(raw)<=16<<20
    return json.loads(raw,object_pairs_hook=unique,parse_constant=bad)

def checked(pins):
    assert isinstance(pins,dict) and pins
    for name,pin in pins.items():
        path=(ROOT/name).resolve()
        assert path.is_relative_to(ROOT) and str(path.relative_to(ROOT))==name
        assert d.meta(path)==pin,('Changed proof input',name)
    return pins

def merge(*parts):
    result={}
    for part in parts:
        for name,pin in checked(part).items():
            assert name not in result or result[name]==pin
            result[name]=pin
    return dict(sorted(result.items()))

def modules():
    result={}
    for key,name in SOURCES.items():
        path=d.TASK/(name.replace('.','/')+'.py')
        if not path.is_file():raise MissingComposition('Missing fifth provider: '+name)
        module=import_module(name)
        assert Path(module.__file__).resolve()==path
        result[key]=module
    return result

def input_pins():
    parts=[]
    for name,module in modules().items():
        # Each provider's own completed_receipt validates its exact domain.
        module.completed_receipt()
        parts.append(module.proof_inputs())
    paths={HERE/name for name in CODE}|{HERE/'geometry.json'}
    for path in tuple(paths):
        for parent in path.parents:
            if parent==ROOT:break
            init=parent/'__init__.py'
            if init.is_file():paths.add(init)
    parts.append({str(p.relative_to(ROOT)):d.meta(p) for p in paths})
    return merge(*parts)

def completed_receipt():
    path=HERE/'verified.json'
    if not path.is_file():raise MissingComposition('Complete third composition receipt is absent.')
    r=read(path)
    assert r['format']==FORMAT and r['complete_third'] is True and r['unresolved']==[]
    assert r['root_x3']==sorted(d.P) and r['before_o2']==sorted(d.O2) and r['actual_O3']==31
    assert r['geometry']==d.geometry() and r['actual_fifth_entry_calls']==13923
    assert r['all_fifth_sources_complete'] is True and r['opaque_source_states_preserved'] is True
    assert r['actual_OWIN_only'] is True and r['runtime_restored'] is True
    assert r['loaded_repository_python_inputs_bound'] is True
    assert r['empty_board_claimed'] is False and r['uniform_early_handoff_round_claimed'] is False
    assert r['proof_inputs']==input_pins()
    return r

def proof_inputs():
    completed_receipt()
    return {**input_pins(),str((HERE/'verified.json').relative_to(ROOT)):d.meta(HERE/'verified.json')}

def shape(node):
    x,o=d.cells(node['x']),d.cells(node['o']);q=node['reply']
    assert not x&o and not d.won(x)
    if node['kind']=='DRAW':
        assert q is None and len(x)==63 and len(o)==62 and x|o==BOARD and not d.won(o)
    else:
        assert type(q) is int and q in o and len(x)==len(o)
        assert (node['kind']=='OWIN')==d.won(o)
    return x,o

class _Router:
    """Exact move-order binding. The supplied fifth policies are premises."""
    def __init__(self,provider_factory):
        self.provider_factory=provider_factory;self.active=None;self.family=None

    def close(self):
        if self.family is not None and hasattr(self.family,'close'):self.family.close()
        self.family=None;self.active=None;gc.collect()

    def provider(self,name):
        assert name in SOURCES
        if self.active!=name:
            self.close();self.family=self.provider_factory(name);self.active=name
        return self.family

    def start(self,raw=d.P):
        assert d.cells(raw,3)==d.P
        return {'kind':'third31','reply':31,'x':sorted(d.P),'o':sorted(d.O3)}

    def adopt(self,name,q,inner):
        assert name in SOURCES and isinstance(inner,dict)
        x,o=d.cells(inner['x']),d.cells(inner['o'])
        assert d.P<=x and d.O3<=o and not x&o and not d.won(x)
        kind=inner['kind']
        if q is None:
            assert kind=='DRAW' and x|o==BOARD and len(x)==63 and len(o)==62 and not d.won(o)
            result={'kind':'DRAW','reply':None,'x':sorted(x),'o':sorted(o)}
        else:
            assert type(q) is int and q in o and len(x)==len(o)
            assert (kind=='OWIN')==d.won(o)
            result={'kind':'OWIN' if d.won(o) else 'source','reply':q,
                    'x':sorted(x),'o':sorted(o),'provider':name,'inner':deepcopy(inner)}
        shape(result);return result

    def advance(self,node,xp):
        node=deepcopy(node);x,o=shape(node)
        assert node['kind'] in ('third31','fourth31','source') and not d.won(o)
        assert type(xp) is int and xp in BOARD-x-o
        xx=x|{xp};assert not d.won(xx)
        if node['kind']=='third31':
            assert node==self.start(x)
            q,oo=d.fourth(xx)
            result={'kind':'fourth31','reply':q,'x':sorted(xx),'o':sorted(oo)}
        elif node['kind']=='fourth31':
            q4,before=d.fourth(x)
            assert node=={'kind':'fourth31','reply':q4,'x':sorted(x),'o':sorted(before)}
            name,expected_x,expected_o=d.binding(x,xp)
            assert xx==expected_x and o==expected_o
            q,inner=self.provider(name).start(xx)
            assert d.cells(inner['x'])==xx and d.cells(inner['o'])==o|{q}
            result=self.adopt(name,q,inner)
        else:
            name,inner=node['provider'],node['inner']
            assert self.adopt(name,node['reply'],inner)==node
            q,child=self.provider(name).step(deepcopy(inner),xp)
            assert d.cells(child['x'])==xx and d.cells(child['o'])==(o if q is None else o|{q})
            result=self.adopt(name,q,child)
        xx2,oo=shape(result);q=result['reply'];assert xx2==xx
        if q is None:assert result['kind']=='DRAW' and oo==o
        else:assert q in BOARD-xx-o and oo==o|{q}
        return result

    def step(self,node,xp):
        result=self.advance(node,xp);return result['reply'],result

class _SourceBoundFamily(_Router):
    """Fresh composition gate entry; every source contract must be complete."""
    def __init__(self):
        self.inputs=input_pins();self.source_modules=modules()
        super().__init__(lambda name:self.source_modules[name].Family())

    def pin_check(self):
        assert self.inputs==input_pins()
        if hasattr(self,'receipt_pin'):assert d.meta(HERE/'verified.json')==self.receipt_pin

    def proof_inputs(self):
        self.pin_check();pins=dict(self.inputs)
        if hasattr(self,'receipt_pin'):pins[str((HERE/'verified.json').relative_to(ROOT))]=self.receipt_pin
        return pins

class Family(_SourceBoundFamily):
    def __init__(self):
        self.receipt=completed_receipt();super().__init__()
        self.receipt_pin=d.meta(HERE/'verified.json')
