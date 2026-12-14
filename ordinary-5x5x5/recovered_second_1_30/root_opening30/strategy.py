"""Ordinary second30 strategy from three completed child contracts."""
if not __debug__:
    raise RuntimeError('Assertions must remain enabled')
from copy import deepcopy
import gc
import importlib
from pathlib import Path
import sys
if __package__:from . import domains as d
else:import domains as d
sys.dont_write_bytecode=True
sys.path.insert(0,str(d.ROOT/'ordinary-5x5x5'))
HERE,ROOT,BOARD=d.HERE,d.ROOT,d.BOARD
FORMAT='SECOND30-ORDINARY-OPENING-COMPOSITION-VERIFIED-V1'
PREFIX='recovered_second_1_30.'
MODULES={'normal':PREFIX+'adversarial.normal_prefix.source',
         'collision':PREFIX+'components.collision.controller_proof.controller',
         'early0':PREFIX+'root_early0.controller_proof.source'}


class MissingSourceContract(RuntimeError):pass


def module(name):
    path=(ROOT/'ordinary-5x5x5')/(MODULES[name].replace('.','/')+'.py')
    if not path.is_file():raise MissingSourceContract('Missing ordinary source: '+name)
    loaded=importlib.import_module(MODULES[name])
    assert Path(loaded.__file__).resolve()==path
    return loaded


def checked(pins):
    assert isinstance(pins,dict) and pins
    for name,pin in pins.items():
        path=(ROOT/name).resolve()
        assert path.is_relative_to(ROOT) and str(path.relative_to(ROOT))==name
        assert d.meta(path)==pin,('Changed proof input',name)
    return pins


def merge(*maps):
    result={}
    for pins in maps:
        for name,pin in checked(pins).items():
            assert name not in result or result[name]==pin
            result[name]=pin
    return dict(sorted(result.items()))


def source_contracts():
    normal,collision,early0=(module(name) for name in ('normal','collision','early0'))
    assert normal.BASE==d.X2 and normal.BEFORE==d.NORMAL_O4
    assert collision.BASE==d.COLLISION and collision.BEFORE==d.O3
    assert early0.BASE==d.X2|{0} and early0.BEFORE==d.O2
    for child in (normal,collision,early0):
        assert set(child.d.LINES)==set(d.LINES)
    nr,cr,er=(child.completed_receipt() for child in (normal,collision,early0))
    assert nr['complete_normal_fourth_family'] is True and nr['fourth_roots']==7021
    assert cr['complete_fourth'] is True and cr['actual_O4']==24
    assert er['complete_third_position'] is True and er['actual_O3']==4
    return {'normal_fourth_roots':7021,'collision_fourth_roots':1,'early0_third_roots':1,
            'all_three_contracts_complete':True,'completed_child_theorems_are_explicit_premises':True}


def code_inputs():
    paths={HERE/name for name in ('__init__.py','domains.py','strategy.py','geometry_check.cpp','verify.py')}
    for path in tuple(paths):
        for parent in path.parents:
            if parent==ROOT:break
            init=parent/'__init__.py'
            if init.is_file():paths.add(init)
    return {str(p.relative_to(ROOT)):d.meta(p) for p in sorted(paths)}


def input_pins():
    source_contracts()
    return merge(code_inputs(),*(module(name).proof_inputs() for name in MODULES))


def completed_receipt():
    path=HERE/'verified.json'
    if not path.is_file():raise MissingSourceContract('The complete ordinary second30 receipt is missing.')
    r=d.read(path)
    assert r['format']==FORMAT and r['complete_second_position'] is True
    assert r['root_X2']==sorted(d.X2) and r['root_O2']==sorted(d.O2)
    assert r['third_entry_bindings']==121 and r['fourth_interface_bindings']==14399
    assert r['distinct_normal_fourths']==7021 and r['distinct_transported_fourths']==118
    assert r['distinct_collision_fourths']==1 and r['early0_fourth_bindings']==119
    assert r['all_source_contracts_complete'] is True and r['unresolved']==[]
    assert r['source_contracts']==source_contracts()
    assert r['opaque_inner_policies_preserved'] is True and r['actual_OWIN_only'] is True
    assert r['full_board_DRAW_only'] is True and r['full_board_DRAW_branch_tested'] is True
    assert r['loaded_repository_python_inputs_bound'] is True
    assert r['fresh_fixture_subprocesses']==10 and len(r['fullplays'])==10
    assert {p for play in r['fullplays'] for p in play['providers']}==set(MODULES)
    assert {m for play in r['fullplays'] for m in play['transports']}==set(d.TRANSPORTS)
    assert any(play['terminal']=='DRAW' for play in r['fullplays'])
    assert r['empty_board_claimed'] is False and r['complete_first_position_claimed'] is False
    assert r['uniform_early_handoff_round_claimed'] is False
    assert r['proof_inputs']==input_pins()
    return r


def proof_inputs():
    completed_receipt()
    return {**input_pins(),str((HERE/'verified.json').relative_to(ROOT)):d.meta(HERE/'verified.json')}


def shape(state):
    assert isinstance(state,dict)
    x,o=d.cells(state['x']),d.cells(state['o'])
    assert d.X2<=x and d.O2<=o and not x&o and not d.won(x)
    kind=state['kind'];extra={'second':set(),'fourth':set(),
        'delegate':{'source','transport','inner'},'OWIN':set(),'DRAW':set()}
    assert kind in extra and set(state)=={'kind','reply','x','o'}|extra[kind]
    if kind=='DRAW':
        assert state['reply'] is None and x|o==BOARD and len(x)==63 and len(o)==62 and not d.won(o)
    else:
        assert len(x)==len(o) and type(state['reply'])is int and state['reply'] in o
        assert (kind=='OWIN')==d.won(o)
    if kind=='second':assert x==d.X2 and o==d.O2 and state['reply']==31
    if kind=='fourth':assert len(x)==3 and o==d.O3 and state['reply']==0
    if kind=='delegate':
        assert state['source'] in MODULES and state['transport'] in d.TRANSPORTS
        assert state['transport']=='identity' or state['source']=='normal'
        assert d.image(state['inner']['x'],state['transport'])==x
        assert d.image(state['inner']['o'],state['transport'])==o
    return x,o


def wrap(name,motion,q,inner):
    assert name in MODULES and motion in d.TRANSPORTS
    assert motion=='identity' or name=='normal'
    kind=inner.get('kind',inner.get('mode'));assert isinstance(kind,str)
    if 'reply' in inner:assert inner['reply']==q
    x,o=d.image(inner['x'],motion),d.image(inner['o'],motion)
    actual=None if q is None else d.TRANSPORTS[motion][q]
    result={'kind':kind if kind in ('OWIN','DRAW') else 'delegate',
            'reply':actual,'x':sorted(x),'o':sorted(o)}
    if result['kind']=='delegate':result.update(source=name,transport=motion,inner=deepcopy(inner))
    shape(result)
    return result


class _SourceBoundFamily:
    """The complete composition verifier uses this with all children complete."""
    def __init__(self):
        self.inputs=input_pins();self.current_name=None;self.current=None
    def close(self):
        if self.current is not None and hasattr(self.current,'close'):self.current.close()
        self.current_name=self.current=None;gc.collect()
    def provider(self,name):
        assert name in MODULES
        if self.current_name!=name:
            self.close();self.current=module(name).Family();self.current_name=name
        return self.current
    def pin_check(self):
        checked(self.inputs)
        if self.current is not None:self.current.pin_check()
        if hasattr(self,'receipt_pin'):assert self.receipt_pin==d.meta(HERE/'verified.json')
    def proof_inputs(self):
        self.pin_check()
        return {**self.inputs,**({str((HERE/'verified.json').relative_to(ROOT)):self.receipt_pin}
                                if hasattr(self,'receipt_pin') else {})}
    def start(self):
        return {'kind':'second','reply':31,'x':sorted(d.X2),'o':sorted(d.O2)}
    def _advance(self,node,xp,x,o,xx):
        kind=node['kind']
        if kind=='second':
            assert node==self.start()
            if xp==0:
                q,child=self.provider('early0').start(xx)
                assert q==4
                return wrap('early0','identity',q,child)
            return {'kind':'fourth','reply':0,'x':sorted(xx),'o':sorted(d.O3)}
        if kind=='fourth':
            name,motion,q=d.fourth_route(xx)
            if name=='normal':
                child=self.provider(name).after_four(d.image(xx,motion))
                return wrap(name,motion,child['reply'],child)
            assert name=='collision' and q==24
            q,child=self.provider(name).start(xx)
            return wrap(name,motion,q,child)
        assert kind=='delegate'
        name,motion,inner=node['source'],node['transport'],node['inner']
        inner_q=None if node['reply'] is None else d.TRANSPORTS[motion][node['reply']]
        assert node==wrap(name,motion,inner_q,inner)
        q,child=self.provider(name).step(deepcopy(inner),d.TRANSPORTS[motion][xp])
        return wrap(name,motion,q,child)
    def advance(self,node,xp):
        node=deepcopy(node);x,o=shape(node)
        assert node['kind'] not in ('OWIN','DRAW') and not d.won(o)
        assert type(xp)is int and xp in BOARD-x-o
        xx=x|{xp};assert not d.won(xx)
        result=self._advance(node,xp,x,o,xx)
        xxx,oo=shape(result);assert xxx==xx
        q=result['reply']
        if q is None:assert result['kind']=='DRAW' and oo==o
        else:
            assert q in BOARD-xx-o and oo==o|{q}
            if result['kind']!='OWIN':assert not d.holes(xx,oo)
        return result


class Family(_SourceBoundFamily):
    def __init__(self):
        self.receipt=completed_receipt();super().__init__()
        assert self.receipt['proof_inputs']==self.inputs
        self.receipt_pin=d.meta(HERE/'verified.json')
