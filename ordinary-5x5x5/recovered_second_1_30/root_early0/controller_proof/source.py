"""Ordinary early0 composition; no constructor accepts incomplete premises."""
if not __debug__:raise RuntimeError('Assertions required')
from copy import deepcopy
import gc
import importlib
import json
from pathlib import Path
import sys
if __package__:from . import domains as d
else:import domains as d
sys.path.insert(0,str(d.ROOT/'ordinary-5x5x5'))
PREFIX='recovered_second_1_30.root_early0.h7_preemptive.'
FORMAT='B30-EARLY0-ORDINARY-THIRD-VERIFIED-V1'
BASE,BEFORE,BOARD=d.BASE,d.BEFORE,d.BOARD


class MissingSourceContract(RuntimeError):pass


def read(path):
    def unique(items):
        value=dict(items);assert len(value)==len(items);return value
    def bad(value):raise ValueError('Nonfinite JSON: '+value)
    with Path(path).open('rb') as stream:raw=stream.read((64<<20)+1)
    assert len(raw)<=64<<20
    return json.loads(raw,object_pairs_hook=unique,parse_constant=bad)


def module(name):
    which='ordinary_union.source' if name=='early91_union' else 'source_proof.source'
    loaded=importlib.import_module(PREFIX+which)
    assert Path(loaded.__file__).resolve()==(d.ROOT/'ordinary-5x5x5')/((PREFIX+which).replace('.','/')+'.py')
    return loaded


def merge(*maps):
    result={}
    for pins in maps:
        for name,pin in pins.items():
            path=(d.ROOT/name).resolve()
            assert path.is_relative_to(d.ROOT) and str(path.relative_to(d.ROOT))==name
            assert d.meta(path)==pin
            assert name not in result or result[name]==pin
            result[name]=pin
    return dict(sorted(result.items()))


def code_inputs():
    paths={d.HERE/name for name in ('__init__.py','domains.py','source.py','verify.py','geometry_check.cpp')}
    for path in tuple(paths):
        for parent in path.parents:
            if parent==d.ROOT:break
            init=parent/'__init__.py'
            if init.is_file():paths.add(init)
    return {str(p.relative_to(d.ROOT)):d.meta(p) for p in sorted(paths)}


def source_contracts():
    pure=module('main60');ordinary=module('early91_union')
    assert set(pure.d.SPECS)==set(d.PURE_FRAMES)
    assert set(pure.d.LINES)==set(ordinary.d.LINES)==set(d.LINES)
    for name in d.PURE_FRAMES:assert pure.d.frame(name).spec()==d.Frame(name).spec()
    assert ordinary.BASE==d.H7['early91_union'][0] and ordinary.BEFORE==d.H7['early91_union'][1]
    receipts={name:pure.completed_receipt(name) for name in d.PURE_FRAMES}
    old=ordinary.completed_receipt()
    assert old['complete_ordinary_adapter'] is True
    return {'pure_frames':{name:{'positions':r['nonwinning_positions'],
            'max_reply_remaining':r['max_reply_remaining']} for name,r in receipts.items()},
            'ordinary_union':{'positions':246905,'remaining_after_O7_at_most':1,
            'source_contracts':old['source_contracts']},
            'all_14_source_contracts_complete':True,
            'large_published_source_theorems_are_explicit_premises':True}


def input_pins():
    source_contracts()
    return merge(module('main60').proof_inputs(),module('early91_union').proof_inputs(),code_inputs())


def completed_receipt():
    path=d.HERE/'verified.json'
    if not path.is_file():raise MissingSourceContract('The completed ordinary early0 third receipt is missing.')
    r=read(path)
    assert r['format']==FORMAT and r['complete_third_position'] is True
    assert r['root_X3']==[0,1,30] and r['before_O2']==[31,62] and r['actual_O3']==4
    assert r['all_source_contracts_complete'] is True and r['unresolved']==[]
    assert r['geometry']['prefix_counts']==d.EXPECTED_PREFIX
    assert r['actual_H6_interfaces']==20469 and r['actual_H7_source_roots']==773598
    assert r['all_H6_and_H7_domains_exactly_reached'] is True
    assert r['opaque_inner_policies_preserved'] is True and r['actual_OWIN_only'] is True
    assert r['full_board_DRAW_only'] is True and r['full_board_DRAW_branch_tested'] is True
    assert r['runtime_restored'] is True and r['loaded_repository_python_inputs_bound'] is True
    assert set(r['fullplay_source_frames'])==set(d.FRAMES) and r['full_ordinary_plays']>=len(d.FRAMES)
    assert r['source_contracts']==source_contracts()
    assert r['empty_board_claimed'] is False and r['complete_second_position_claimed'] is False
    assert r['proof_inputs']==input_pins()
    return r


def proof_inputs():
    completed_receipt()
    return {**input_pins(),str((d.HERE/'verified.json').relative_to(d.ROOT)):d.meta(d.HERE/'verified.json')}


def shape(state):
    assert isinstance(state,dict)
    x,o=d.cells(state['x']),d.cells(state['o'])
    assert BASE<=x and d.O3<=o and not x&o and not d.won(x)
    mode=state['mode'];common={'mode','x','o','reply'}
    extra={'fourth':set(),'fifth':set(),'sixth':{'route'},'seventh':{'source'},
           'delegate':{'source','payload','remaining'},'OWIN':set(),'DRAW':set()}
    assert mode in extra and set(state)==common|extra[mode]
    if mode=='DRAW':
        assert state['reply'] is None and x|o==BOARD and len(x)==63 and len(o)==62 and not d.won(o)
    else:
        assert len(x)==len(o) and type(state['reply'])is int and state['reply'] in o
        assert (mode=='OWIN')==d.won(o)
    if mode=='fourth':assert x==BASE and o==d.O3 and state['reply']==4
    if mode=='fifth':assert len(x)==4
    if mode=='sixth':assert len(x)==5 and state['route'] in set(d.H6)|{'counter120','counter91'}
    if mode=='seventh':assert len(x)==6 and state['source'] in d.FRAMES and o==d.H7[state['source']][1]
    if mode=='delegate':
        assert state['source'] in d.FRAMES and len(x)>=7
        assert state['payload']['mode'] in ('pure','book','dispatch')
        assert state['remaining']==state['payload']['remaining'] and type(state['remaining'])is int
        assert 0<=state['remaining']<=62-len(o)
        assert d.cells(state['payload']['x'])==x and d.cells(state['payload']['o'])==o
    return x,o


def _state(mode,x,o,q,**data):
    result={'mode':mode,'x':sorted(x),'o':sorted(o),'reply':q,**data};shape(result);return result


def _prefix_start(x3=BASE):
    assert d.cells(x3,3)==BASE
    return 4,_state('fourth',BASE,d.O3,4)


def _prefix_step(state,xp):
    """Literal rules only; no source constructor or incomplete policy is used."""
    x,o=shape(state);mode=state['mode']
    assert mode in ('fourth','fifth','sixth') and type(xp)is int and xp in BOARD-x-o
    xx=x|{xp};assert not d.won(xx)
    if mode=='fourth':
        q=91 if xp==33 else 33
        result=_state('fifth',xx,o|{q},q)
    elif mode=='fifth':
        q,route=d.fifth(xx,o)
        assert not d.holes(xx,o|{q})
        result=_state('sixth',xx,o|{q},q,route=route)
    else:
        name=d.sixth_frame(state['route'],xx)
        if name is None:
            q=120 if state['route']=='counter120' else 91
            assert d.won(o|{q})
            result=_state('OWIN',xx,o|{q},q)
        else:
            assert d.H6[name][1]==o
            q,route=d.sixth(name,xx)
            assert not d.holes(xx,o|{q})
            assert d.H7[route][0]<=xx and d.H7[route][1]==o|{q}
            result=_state('seventh',xx,o|{q},q,source=route)
    assert q in BOARD-xx-o and d.cells(result['x'])==xx and d.cells(result['o'])==o|{q}
    return q,result


class _SourceBoundFamily:
    def __init__(self):
        self.inputs=input_pins();self.current_name=None;self.current=None
    def close(self):
        if self.current is not None and hasattr(self.current,'close'):self.current.close()
        self.current_name=self.current=None;gc.collect()
    def pin_check(self):
        merge(self.inputs)
        if self.current is not None:self.current.pin_check()
        if hasattr(self,'receipt_pin'):assert self.receipt_pin==d.meta(d.HERE/'verified.json')
    def proof_inputs(self):
        self.pin_check()
        return {**self.inputs,**({str((d.HERE/'verified.json').relative_to(d.ROOT)):self.receipt_pin} if hasattr(self,'receipt_pin') else {})}
    def provider(self,name):
        assert name in d.FRAMES
        if name!=self.current_name:
            self.close();m=module(name)
            self.current=m.Family() if name=='early91_union' else m.Family(name)
            self.current_name=name
        return self.current
    def _state(self,mode,x,o,q,**data):return _state(mode,x,o,q,**data)
    def start(self,x3=BASE):return _prefix_start(x3)
    def _wrap(self,name,q,node):
        x,o=d.cells(node['x']),d.cells(node['o'])
        if q is None:
            assert node['mode']=='DRAW'
            return self._state('DRAW',x,o,None)
        if d.won(o):return self._state('OWIN',x,o,q)
        assert node['mode'] in ('pure','book','dispatch')
        return self._state('delegate',x,o,q,source=name,payload=deepcopy(node),remaining=node['remaining'])
    def step(self,state,xp):
        state=deepcopy(state);x,o=shape(state);mode=state['mode']
        assert mode not in ('DRAW','OWIN') and type(xp)is int and xp in BOARD-x-o
        xx=x|{xp};assert not d.won(xx)
        if mode in ('fourth','fifth','sixth'):
            return _prefix_step(state,xp)
        elif mode=='seventh':
            assert len(x)==6
            name=state['source'];source=module(name)
            before=source.BEFORE if name=='early91_union' else source.d.frame(name).before
            assert before==o
            q,node=self.provider(name).reply(xx)
            assert d.cells(node['x'])==xx and d.cells(node['o'])==o|{q}
            result=self._wrap(name,q,node)
        else:
            assert mode=='delegate'
            name=state['source'];payload=state['payload']
            assert d.cells(payload['x'])==x and d.cells(payload['o'])==o
            q,node=self.provider(name).step(payload,xp)
            assert d.cells(node['x'])==xx and d.cells(node['o'])==(o if q is None else o|{q})
            if payload['remaining']>0:assert node['remaining']<payload['remaining']
            result=self._wrap(name,q,node)
        if q is not None:assert q in BOARD-xx-o
        assert d.cells(result['x'])==xx
        return q,result


class Family(_SourceBoundFamily):
    def __init__(self):
        self.receipt=completed_receipt();super().__init__()
        self.receipt_pin=d.meta(d.HERE/'verified.json')
