"""Ordinary earlier forced guards, using completed acyclic child contracts.

Retiming changes only an outer response. Every adopted child remains opaque
and unchanged, at exactly the actual occupied sets after any stated motion.
"""
if not __debug__:
    raise RuntimeError('Assertions required')
from copy import deepcopy
from pathlib import Path
import gc,importlib,sys
if __package__:
    from . import domains as d
else:
    import domains as d
HERE,ROOT,CASE,BOARD=d.HERE,d.ROOT,d.CASE,d.BOARD
sys.dont_write_bytecode=True
sys.path[:0]=[str(ROOT),str(CASE),str(CASE/'strategy_extensions')]
from last4_early104_guards import runtime
proof,v=runtime.proof,runtime.proof.v
assert set(map(frozenset,v.LINES))==set(d.LINES)
FORMAT='EARLIER40-ORDINARY-CONTROLLER-VERIFIED-V1'
P='exploration.recovered_second_frontier001.'
MODULES={
 'normal':P+'components.generic_prefix001.controller_proof.controller',
 'early91':P+'adversarial.generic_early91_001.controller',
 'early33':P+'winning_attack.shared_early33_001.controller_proof.controller',
 'main':P+'winning_attack.shared_early33_001.main.source_proof.source',
 'intercept4':P+'winning_attack.shared_early33_001.intercepted4.source_proof.source',
 'midpoint':P+'winning_attack.shared_early33_001.midpoint.source_proof.source',
 'literal123':P+'root_earlier_fours001.literal123.controller_proof.source',
 'first30':P+'components.generic_prefix001.first30_forced_fifths.source',
}
CODE=('__init__.py','domains.py','source.py','geometry_check.cpp','verify.py','README.md')

class MissingSourceContract(RuntimeError):pass

def module(name):
    assert name in MODULES
    try:return importlib.import_module(MODULES[name])
    except ModuleNotFoundError as exc:
        raise MissingSourceContract('Missing completed earlier40 child: '+name)from exc

def merge(out,group):
    assert isinstance(group,dict)and group
    for name,pin in group.items():
        path=(ROOT/name).resolve()
        assert path.is_relative_to(ROOT)and str(path.relative_to(ROOT))==name
        assert name not in out or out[name]==pin
        assert d.meta(path)==pin;out[name]=pin

def code_inputs():
    r=d.retiming();paths={HERE/n for n in CODE}|{d.RETIMING}
    paths|={ROOT/n for n in r['proof_inputs']}
    paths|={Path(runtime.__file__),Path(runtime.d.__file__),Path(proof.__file__)}
    paths|={CASE/n for n in proof.SHARED}
    for p in tuple(paths):
        for parent in p.parents:
            if parent==ROOT:break
            init=parent/'__init__.py'
            if init.is_file():paths.add(init)
    return{str(p.relative_to(ROOT)):d.meta(p)for p in sorted(paths)}

def input_pins():
    pins=code_inputs()
    for name in MODULES:
        child=module(name).proof_inputs()
        assert not any((ROOT/path).resolve().is_relative_to(HERE)for path in child),'Cyclic child proof dependency'
        merge(pins,child)
    return dict(sorted(pins.items()))

def completed_receipt():
    path=HERE/'verified.json'
    if not path.is_file():raise MissingSourceContract('The complete earlier40 ordinary receipt is missing')
    r=d.read(path)
    assert r['format']==FORMAT and r['complete_ordinary_guard_family']is True
    assert r['fourth_roots']==8 and r['fifth_roots']==32
    assert r['fourth_X5_bindings']==936 and r['fourth_X6_bindings']==107640
    assert r['fifth_X6_bindings']==3680 and r['direct_frame_H7_bindings']==25990
    assert r['literal_H7_bindings']==12995
    for key in('all_child_contracts_complete','every_actual_prefix_binding_checked','opaque_payloads_preserved',
               'exact_reply_retimings_checked','actual_OWIN_only','full_board_DRAW_only',
               'quiet_early33_dependency_is_acyclic','runtime_restored','loaded_repository_python_inputs_bound'):
        assert r[key]is True
    assert r['source_archives_replayed_here']is False
    assert r['whole_first_opening_claimed']is False and r['empty_board_claimed']is False
    assert r['ordinary_fullplays']and any(row['terminal']=='DRAW'for row in r['ordinary_fullplays'])
    assert r['proof_inputs']==input_pins()
    return r

def proof_inputs():
    r=completed_receipt();return{**r['proof_inputs'],str((HERE/'verified.json').relative_to(ROOT)):d.meta(HERE/'verified.json')}

def waiting(kind,q,x,o,**extra):
    assert len(x)==len(o)and not x&o and not d.won(x)
    assert type(q)is int and q in o
    return{'kind':'OWIN'if d.won(o)else kind,'reply':q,'x':sorted(x),'o':sorted(o),**extra}

def shape(state):
    assert isinstance(state,dict)and isinstance(state.get('kind'),str)
    x,o=d.cells(state['x']),d.cells(state['o']);assert not x&o and not d.won(x)
    if state['kind']=='DRAW':
        assert state['reply']is None and len(x)==63 and len(o)==62 and x|o==BOARD and not d.won(o)
    else:
        assert len(x)==len(o)and type(state['reply'])is int and state['reply']in o
        assert(state['kind']=='OWIN')==d.won(o)
    return x,o

def delegate(name,q,payload,motion='identity',x=None,o=None):
    assert name in MODULES or name=='self'
    assert motion in d.MOTIONS and isinstance(payload,dict)
    xx,oo=d.image(payload['x'],motion),d.image(payload['o'],motion)
    if x is not None:assert xx==x
    if o is not None:assert oo==o
    terminal=payload.get('kind',payload.get('mode'))
    assert not d.won(xx)and not xx&oo
    if q is None:
        assert terminal=='DRAW'and xx|oo==BOARD and len(xx)==63 and len(oo)==62 and not d.won(oo)
        kind='DRAW'
    else:
        assert type(q)is int and q in oo and len(xx)==len(oo)
        if terminal=='OWIN':assert d.won(oo)
        assert terminal!='DRAW';kind='OWIN'if d.won(oo)else'delegate'
    result={'kind':kind,'reply':q,'x':sorted(xx),'o':sorted(oo),
            'provider':name,'motion':motion,'payload':deepcopy(payload)}
    shape(result);return result

class _SourceBoundFamily:
    """Gate constructor: every child completion remains mandatory."""
    def __init__(self):
        self.inputs=input_pins();self.providers={};self.closed=False
        self.pin_check()
    def _family(self,name):
        assert not self.closed and name in MODULES
        if name not in self.providers:
            self.providers[name]=module(name).Family()
        return self.providers[name]
    def pin_check(self):
        assert all(d.meta(ROOT/n)==pin for n,pin in self.inputs.items())
        for family in self.providers.values():family.pin_check()
        if hasattr(self,'receipt_pin'):assert d.meta(HERE/'verified.json')==self.receipt_pin
    def proof_inputs(self):
        self.pin_check();return{**self.inputs,**({str((HERE/'verified.json').relative_to(ROOT)):self.receipt_pin}if hasattr(self,'receipt_pin')else{})}
    def close(self):
        if not self.closed:
            self.pin_check()
            for family in self.providers.values():
                if hasattr(family,'close'):family.close()
            self.providers.clear();self.closed=True;gc.collect()
    def start(self,x,before):
        assert not self.closed;x,o,h,kind=d.entry(x,before)
        if kind=='fifth'and 33 in x and h==123:
            q,payload=self._family('literal123').start(x,o);assert q==h
            return h,delegate('literal123',h,payload,x=x,o=o|{h})
        return h,waiting(kind+'_wait',h,x,o|{h})
    def _fifth(self,state,xp):
        x,o=shape(state);h=d.FIFTH[x]
        assert state==waiting('fifth_wait',h,x,d.O4|{h})
        xx=x|{xp}
        if 33 in x:
            q,name,motion=d.owned33_route(x,xp)
            base,before=d.FRAMES[name]
            assert base<=d.image(xx,motion)and d.image(o|{q},motion)==before
            return q,waiting('frame_wait',q,xx,o|{q},frame=name,motion=motion)
        if h==33 or xp!=33:
            name='early91'if 91 in xx else'normal'
            q,payload=self._family(name).start(xx)
            actual=q if h==33 else 33
            if h!=33:assert q==h and d.holes(xx,d.O5)=={h}
            return actual,delegate(name,actual,payload,x=xx,o=o|{actual})
        erased=min(x-{1,93});shadow=xx-{erased}
        assert not d.holes(shadow,d.O4)and {1,33,93}<=shadow
        family=self._family('early33');q5,p5=family.start(shadow)
        assert q5==63 and d.cells(p5['x'])==shadow and d.cells(p5['o'])==d.O4|{63}
        q6,p6=family.step(deepcopy(p5),erased);assert q6==h
        return 63,delegate('early33',63,p6,x=xx,o=o|{63})
    def _fourth(self,state,xp):
        x,o=shape(state);h=d.FOURTH[x]
        assert state==waiting('fourth_wait',h,x,d.O3|{h})
        xx=x|{xp}
        if xp==124:
            q,payload=self._family('first30').start(d.image(xx,'m52'),d.O4)
            assert q==d.M52[h]
            return 93,delegate('first30',93,payload,'m52',xx,o|{93})
        if xp==93:
            q,payload=self.start(xx,d.O4);assert q==h
            return 124,delegate('self',124,payload,x=xx,o=o|{124})
        return 124,waiting('fourth_counter',124,xx,o|{124},root=sorted(x),delayed=xp)
    def step(self,state,xp):
        assert not self.closed;state=deepcopy(state);x,o=shape(state)
        assert state['kind']not in('DRAW','OWIN')and type(xp)is int and xp in BOARD-x-o
        xx=x|{xp};assert not d.won(xx)
        if state['kind']=='fourth_wait':q,child=self._fourth(state,xp)
        elif state['kind']=='fifth_wait':q,child=self._fifth(state,xp)
        elif state['kind']=='fourth_counter':
            assert set(state)=={'kind','reply','x','o','root','delayed'}
            root=d.cells(state['root']);delayed=state['delayed'];h=d.FOURTH[root]
            assert delayed not in(93,124)and x==root|{delayed}and o==d.O4|{h}
            if xp!=93:
                q=93;assert d.won(o|{q});child=waiting('OWIN',q,xx,o|{q})
            else:
                q5,p5=self.start(root|{93},d.O4);assert q5==h
                q,p6=self.step(p5,delayed);child=delegate('self',q,p6,x=xx,o=o|{q})
        elif state['kind']=='frame_wait':
            assert set(state)=={'kind','reply','x','o','frame','motion'}and len(x)==6
            name,motion=state['frame'],state['motion'];base,before=d.FRAMES[name]
            assert base<=d.image(x,motion)and d.image(o,motion)==before
            cq,payload=self._family(name).reply(d.image(xx,motion));q=d.MOTIONS[motion][cq]
            child=delegate(name,q,payload,motion,xx,o|{q})
        else:
            assert state['kind']=='delegate'and set(state)=={'kind','reply','x','o','provider','motion','payload'}
            name,motion,payload=state['provider'],state['motion'],state['payload']
            assert state==delegate(name,state['reply'],payload,motion)
            family=self if name=='self'else self._family(name)
            cq,child_payload=family.step(deepcopy(payload),d.MOTIONS[motion][xp])
            q=None if cq is None else d.MOTIONS[motion][cq]
            child=delegate(name,q,child_payload,motion,xx,o if q is None else o|{q})
        xxx,oo=shape(child);assert xxx==xx and child['reply']==q
        if q is None:assert child['kind']=='DRAW'and oo==o
        else:
            assert q in BOARD-xx-o and oo==o|{q}
            if child['kind']!='OWIN':
                hs=d.holes(xx,o);assert len(hs)<=1 and(not hs or hs=={q})
        return q,child

class Family(_SourceBoundFamily):
    def __init__(self):
        self.receipt=completed_receipt();super().__init__()
        assert self.inputs==self.receipt['proof_inputs'];self.receipt_pin=d.meta(HERE/'verified.json')
