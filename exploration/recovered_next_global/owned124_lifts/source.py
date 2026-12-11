"""Actual O3/O4 lifts from complete owned/free124 fifth interfaces."""
if not __debug__:
    raise RuntimeError('Assertions required')
import gc
import importlib
from pathlib import Path
import sys
try:
    from . import domains as d, legacy
except ImportError:
    import domains as d
    import legacy

HERE,ROOT,CASE,BOARD=d.HERE,d.ROOT,d.CASE,d.BOARD
sys.path[:0]=[str(CASE),str(d.EXT)]
FORMAT='OWNED124-OPENING-LIFTS-VERIFIED-V1'
CODE=('__init__.py','domains.py','source.py','legacy.py','verify.py','README.md')
DATA=('prior_fourths.json','geometry.json','legacy_entries.json','legacy_premises.json')
# The canonical copy changes only this provider import and its receipt path.
OWNED_PATH=ROOT/'exploration/recovered_next_global/owned124_work'
OWNED_IMPORT='strategy'
OWNED_RECEIPT=OWNED_PATH/'composition_gate001/verified.json'

class MissingComposition(RuntimeError):
    pass

def checked(pins):
    assert isinstance(pins,dict) and pins
    for name,pin in pins.items():
        path=(ROOT/name).resolve()
        assert path.is_relative_to(ROOT) and str(path.relative_to(ROOT))==name
        assert d.meta(path)==pin,('Changed input',name)
    return pins

def merge(*parts):
    result={}
    for part in parts:
        for name,pin in checked(part).items():
            assert name not in result or result[name]==pin,name
            result[name]=pin
    return dict(sorted(result.items()))

def path_pins(paths):
    paths=set(Path(p).resolve() for p in paths)
    for path in tuple(paths):
        for parent in path.parents:
            if parent==ROOT:break
            init=parent/'__init__.py'
            if init.is_file():paths.add(init)
    return {str(p.relative_to(ROOT)):d.meta(p) for p in sorted(paths)}

def owned_module():
    sys.path.insert(0,str(OWNED_PATH))
    module=importlib.import_module(OWNED_IMPORT)
    assert Path(module.__file__).resolve()==OWNED_PATH/'strategy.py'
    return module

def source_inputs():
    if not OWNED_RECEIPT.is_file():
        raise MissingComposition('The complete owned124 fifth receipt is required')
    own=d.read(OWNED_RECEIPT)
    assert own['format']=='OWNED124-WHOLE-FIFTH-VERIFIED-V1'
    assert own['complete_fifth_roots']==6903 and own['unresolved']==[]
    owned=checked(own['proof_inputs'])
    import normal_fifth_complete as free
    path=d.EXT/'normal_fifth_complete_replay.json'; record=d.read(path)
    assert record['format']=='five-cube-normal-fifth-complete-v1'
    assert record['complete_ordinary_composition'] is True and record['geometry']['fifth_roots']==266916
    assert record['proof_inputs']==free.proof_inputs()
    free_pins={str((CASE/name).relative_to(ROOT)):d.meta(CASE/name) for name in record['proof_inputs']}
    old=d.read(HERE/'legacy_premises.json')
    assert old['format']=='OWNED124-LIFT-LEGACY-PREMISES-V1'
    assert old['complete_old_source_theorems_are_explicit_premises'] is True
    oldpins={str((CASE/name).relative_to(ROOT)):pin for name,pin in old['proof_inputs'].items()}
    from second0_openings import strategy as second
    second.completed_receipt()
    return merge(owned,free_pins,oldpins,second.proof_inputs(),
                 path_pins([OWNED_RECEIPT,path,CASE/'second0_openings/verified.json',
                            CASE/'second0_openings/inventory_verified.json']))

def proof_inputs():
    runtime=[CASE/'last4_early104_guards/runtime.py',CASE/'last4_early104_guards/domains.py']
    return merge(source_inputs(),path_pins([HERE/n for n in CODE+DATA]+d.input_paths()+runtime))

def completed_receipt():
    path=HERE/'verified.json'
    if not path.is_file():raise MissingComposition('The complete opening-lift receipt is required')
    r=d.read(path)
    assert r['format']==FORMAT and r['complete'] is True and r['unresolved']==[]
    assert r['physical_fourth_interface_roots']==7712 and r['new_fourths']==6922
    assert r['new_thirds']==135 and r['total_fourths']==52749 and r['total_thirds']==544
    assert r['new_second_first_or_empty_board_claimed'] is False
    assert r['proof_inputs']==proof_inputs()
    return r

def shape(node):
    x,o=legacy.shape(node)
    assert node['kind'] in ('third','fourth','delegate','legacy_fourth','legacy','OWIN','DRAW')
    return x,o

class _SourceBoundFamily:
    """Composition gate only; every underlying ordinary source is complete."""
    def __init__(self):
        self.inputs=proof_inputs()
        self.fourths,self.thirds,self.old_needed,_=d.census()
        self.legacy=legacy.Legacy()
        assert set(self.legacy.fourths)==self.old_needed
        self.active=None;self.family=None
        self.inverses=self.legacy.inverses
        self.calls={}

    def count(self,key):self.calls[key]=self.calls.get(key,0)+1

    def close(self):
        if self.family is not None and hasattr(self.family,'close'):self.family.close()
        self.family=None;self.active=None;self.legacy.close();gc.collect()

    def provider(self,name):
        assert name in ('free','owned')
        if self.active!=name:
            self.close()
            module=owned_module() if name=='owned' else importlib.import_module('normal_fifth_complete')
            self.family=module.Family();self.active=name
        return self.family

    def pin_check(self):
        checked(self.inputs)
        if hasattr(self,'receipt_pin'):assert d.meta(HERE/'verified.json')==self.receipt_pin

    def proof_inputs(self):
        self.pin_check(); answer=dict(self.inputs)
        if hasattr(self,'receipt_pin'):answer[str((HERE/'verified.json').relative_to(ROOT))]=self.receipt_pin
        return answer

    def start(self,raw):
        x=d.cells(raw)
        if len(x)==3:
            assert x in self.thirds and not x&d.O2 and 91 not in x
            result={'kind':'third','reply':91,'x':sorted(x),'o':sorted(d.O3)}
        elif len(x)==4:
            assert not x&d.O3
            if x in self.fourths:
                row=self.fourths[x]; q=row['reply']
                result={'kind':'fourth','reply':q,'x':sorted(x),'o':sorted(d.O3|{q}),
                        'motion':row['motion'],'source_x4':row['source_x4']}
            else:
                assert x in self.old_needed
                result=self.legacy.start_fourth(x)
        else:raise ValueError('Expected an exactly covered third or fourth position')
        shape(result);self.count('start_'+str(len(x)))
        return result

    def wrap(self,name,mi,inner):
        x,o=d.cells(inner['x']),d.cells(inner['o']); q=inner['reply']
        assert not x&o and not d.won(x)
        m=d.motions()[mi];xx,oo=d.image(x,m),d.image(o,m)
        if q is None:
            assert inner['kind']=='DRAW' and x|o==BOARD and len(x)==63 and not d.won(o)
            result={'kind':'DRAW','reply':None,'x':sorted(xx),'o':sorted(oo)}
        else:
            assert type(q) is int and q in o and len(x)==len(o)
            assert (inner['kind']=='OWIN')==d.won(o)
            result={'kind':'OWIN' if d.won(o) else 'delegate','reply':m[q],
                    'x':sorted(xx),'o':sorted(oo),'provider':name,'motion':mi,'inner':inner}
        shape(result)
        return result

    def fourth_binding(self,node,xp):
        """Exact source-entry key, used by runtime and the exhaustive binding gate."""
        x,o=shape(node)
        assert node['kind']=='fourth' and node==self.start(x)
        assert type(xp) is int and xp in BOARD-x-o
        mi=node['motion']; sx=d.cells(node['source_x4']);m=d.motions()[mi]
        assert d.image(sx,m)==x and d.image(d.A,m)==o
        cx=sx|{self.inverses[mi][xp]}
        assert d.C<=cx and len(cx)==5 and not cx&d.A
        return ('owned' if 124 in cx else 'free'),cx,mi

    def advance(self,node,xp):
        x,o=shape(node); assert node['kind'] not in ('OWIN','DRAW')
        assert type(xp) is int and xp in BOARD-x-o
        xx=x|{xp};assert not d.won(xx)
        kind=node['kind']
        if kind=='third':
            assert node==self.start(x)
            result=self.start(xx)
        elif kind=='fourth':
            name,cx,mi=self.fourth_binding(node,xp)
            inner=self.provider(name).start(cx)
            assert d.cells(inner['x'])==cx and d.cells(inner['o'])==d.A|{inner['reply']}
            result=self.wrap(name,mi,inner)
            self.count('fifth_'+name)
        elif kind in ('legacy','legacy_fourth'):
            if self.family is not None:
                self.family=None;self.active=None;gc.collect()
            result=self.legacy.advance(node,xp)
        else:
            assert kind=='delegate'
            name,mi,inner=node['provider'],node['motion'],node['inner']
            assert self.wrap(name,mi,inner)==node
            child=self.provider(name).advance(inner,self.inverses[mi][xp])
            result=self.wrap(name,mi,child)
        assert d.cells(result['x'])==xx
        q=result['reply']
        if q is None:assert result['kind']=='DRAW' and d.cells(result['o'])==o
        else:assert q in BOARD-xx-o and d.cells(result['o'])==o|{q}
        self.count('advance_'+kind)
        return result

class Family(_SourceBoundFamily):
    def __init__(self):
        self.receipt=completed_receipt()
        super().__init__()
        assert self.receipt['proof_inputs']==self.inputs
        self.receipt_pin=d.meta(HERE/'verified.json')
