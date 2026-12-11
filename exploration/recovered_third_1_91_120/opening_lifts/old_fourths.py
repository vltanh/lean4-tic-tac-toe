"""Executable fourth interfaces for all120 earlier {1,t,120} thirds."""
if not __debug__:
    raise RuntimeError('Assertions required')
from copy import deepcopy
from functools import lru_cache
from itertools import combinations
from pathlib import Path
import gc
import importlib
import json
import sys
from . import domains as d

sys.path[:0]=[str(d.ROOT/'exploration/recovered_next_global'),str(d.CASE)]
from owned124_lifts import source as prior
from endpoint0_120 import strategy as endpoint

HERE,ROOT,BOARD=d.HERE,d.ROOT,d.BOARD
C=frozenset((1,120))
O3=frozenset((33,62,91))
K=O3|{4}
SPECIAL=frozenset((0,1,4,120))
BASELINES={frozenset((0,1,120,p)) for p in (20,37,57,100,124)}
FORMAT='SECOND120-PRIOR-FOURTH-INTERFACES-VERIFIED-V1'
CODE=('__init__.py','domains.py','old_fourths.py','old_fourths_verify.py','old_fourths.md')

class MissingComposition(RuntimeError):pass

def read(path):
    return prior.d.read(path)

def input_pins():
    prior.completed_receipt()
    record_path=d.CASE/'strategy_extensions/endpoint0_120_reuse.json'
    record=read(record_path)
    assert record['format']=='endpoint-zero-120-source-reuse-v1'
    assert record['expected']['new_fourth_roots']==[sorted(SPECIAL)]
    endpoint_pins={str((d.CASE/name).relative_to(ROOT)):pin for name,pin in record['source_pins'].items()}
    paths={HERE/n for n in CODE}|{HERE/'old_fourths_geometry.json',record_path,prior.HERE/'verified.json'}
    for path in tuple(paths):
        for parent in path.parents:
            if parent==ROOT:break
            init=parent/'__init__.py'
            if init.is_file():paths.add(init)
    return prior.merge(prior.proof_inputs(),endpoint_pins,
                       {str(p.relative_to(ROOT)):d.meta(p) for p in paths})

@lru_cache(maxsize=1)
def routes():
    fourths,_,needed,_=prior.d.census()
    required={C|frozenset(pair) for pair in combinations(sorted(BOARD-C-O3),2)}
    assert len(required)==7140
    modern=set(fourths)&required;legacy=needed&required-modern
    extra=required-modern-legacy
    assert len(modern)==7025 and len(legacy)==109 and extra==BASELINES|{SPECIAL}
    assert set(d.LINES)==set(prior.d.lines())
    result={x:'prior' for x in modern|legacy}
    result.update({x:'baseline' for x in BASELINES});result[SPECIAL]='endpoint0'
    for x in BASELINES:
        assert C|{0}<=x and not x&K and not d.won(x) and not d.holes(x,O3)
        for p in BOARD-x-K:
            xx=x|{p};assert not d.won(xx) and not d.holes(xx,K)
    return result

def geometry():
    table=routes();thirds={C|{p} for p in BOARD-C-frozenset((33,62))- {91}}
    assert len(thirds)==120
    count=0
    for x in thirds:
        children={x|{p} for p in BOARD-x-O3}
        assert len(children)==119 and children<=set(table);count+=len(children)
    assert count==14280
    return {'format':'SECOND120-PRIOR-FOURTH-GEOMETRY-V1','conditional_geometry_only':True,
            'complete_second_claimed':False,'required_fourths':7140,'prior_adapter_fourths':7134,
            'extra_baseline_fourths':[sorted(x) for x in sorted(BASELINES,key=lambda x:tuple(sorted(x)))],
            'endpoint0_fourth':sorted(SPECIAL),'extra_fifth_histories':702,
            'prior_third_roots':120,'third_fourth_bindings':count,'fixed_O3':91}

def completed_receipt():
    path=HERE/'old_fourths_verified.json'
    if not path.is_file():raise MissingComposition('Prior-fourth interface receipt is missing.')
    r=read(path)
    assert r['format']==FORMAT and r['complete_fourth_interfaces'] is True and r['unresolved']==[]
    assert r['geometry']==geometry() and r['actual_fourth_starts']==7140
    assert r['extra_fifth_calls']==702 and r['source_archives_replayed_here'] is False
    assert r['complete_existing_source_theorems_are_explicit_premises'] is True
    assert r['runtime_restored'] is True and r['loaded_repository_python_inputs_bound'] is True
    assert r['complete_second_claimed'] is False and r['empty_board_claimed'] is False
    assert r['proof_inputs']==input_pins()
    return r

def proof_inputs():
    completed_receipt()
    return {**input_pins(),str((HERE/'old_fourths_verified.json').relative_to(ROOT)):d.meta(HERE/'old_fourths_verified.json')}

def shape(node):
    x,o=d.cells(node['x']),d.cells(node['o']);q=node['reply']
    assert C<=x and O3<=o and not x&o and not d.won(x)
    if node['kind']=='DRAW':
        assert q is None and len(x)==63 and len(o)==62 and x|o==BOARD and not d.won(o)
    else:
        assert type(q) is int and q in o and len(x)==len(o)
        assert (node['kind']=='OWIN')==d.won(o)
    return x,o

class _SourceBoundFamily:
    def __init__(self):
        self.inputs=input_pins();self.prior=prior.Family();self.endpoint_family=None

    def close(self):
        self.prior.close();self.endpoint_family=None;gc.collect()

    def pin_check(self):
        self.prior.pin_check();assert self.inputs==input_pins()
        if hasattr(self,'receipt_pin'):assert d.meta(HERE/'old_fourths_verified.json')==self.receipt_pin

    def proof_inputs(self):
        self.pin_check();result=dict(self.inputs)
        if hasattr(self,'receipt_pin'):result[str((HERE/'old_fourths_verified.json').relative_to(ROOT))]=self.receipt_pin
        return result

    def wrap(self,name,inner):
        assert name in ('prior','endpoint0')
        x,o=d.cells(inner['x']),d.cells(inner['o']);q=inner['reply'];kind=inner['kind']
        if q is None:
            assert kind=='DRAW';result={'kind':'DRAW','reply':None,'x':sorted(x),'o':sorted(o)}
        else:
            assert type(q) is int and q in o and len(x)==len(o)
            assert (kind=='OWIN')==d.won(o)
            result={'kind':'OWIN' if d.won(o) else 'old_source','reply':q,
                    'x':sorted(x),'o':sorted(o),'source':name,'inner':deepcopy(inner)}
        shape(result);return result

    def start(self,raw):
        x=d.cells(raw,4);route=routes()[x]
        if route=='prior':result=self.wrap('prior',self.prior.start(x))
        elif route=='endpoint0':
            assert x==SPECIAL;result=self.wrap('endpoint0',endpoint.start())
        else:
            assert route=='baseline' and x in BASELINES
            result={'kind':'old_baseline','reply':4,'x':sorted(x),'o':sorted(K)}
        xx,o=shape(result);assert xx==x and o==O3|{result['reply']}
        return result

    def advance(self,node,xp):
        node=deepcopy(node);x,o=shape(node)
        assert node['kind'] in ('old_source','old_baseline') and not d.won(o)
        assert type(xp) is int and xp in BOARD-x-o
        xx=x|{xp};assert not d.won(xx)
        if node['kind']=='old_baseline':
            assert node==self.start(x) and not d.holes(xx,K)
            name='both_corners' if 124 in xx else 'initial0_prefix'
            module=self.prior.legacy.module(name)
            q,child=module.start(xx,None)
            assert d.cells(child['x'])==xx and d.cells(child['o'])==o|{q}
            inner=self.prior.legacy.wrap(name,0,q,child)
            result=self.wrap('prior',inner)
        else:
            name,inner=node['source'],node['inner']
            assert self.wrap(name,inner)==node
            if name=='prior':child=self.prior.advance(deepcopy(inner),xp)
            else:
                if self.endpoint_family is None:self.endpoint_family=endpoint.Family()
                child=endpoint.advance(deepcopy(inner),xp,self.endpoint_family)
            result=self.wrap(name,child)
        xx2,oo=shape(result);q=result['reply'];assert xx2==xx
        if q is None:assert result['kind']=='DRAW' and oo==o
        else:assert q in BOARD-xx-o and oo==o|{q}
        return result

class Family(_SourceBoundFamily):
    def __init__(self):
        self.receipt=completed_receipt();super().__init__()
        self.receipt_pin=d.meta(HERE/'old_fourths_verified.json')
