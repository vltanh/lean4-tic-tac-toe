"""Actual shared normal continuation with exact source/ordinary interfaces.

Completed source contracts are premises. The counter follows the generic
two-LocalBook theorem, and every finite payload remains opaque to this router.
This module makes no earlier-prefix or complete-first-opening claim.
"""
if not __debug__:
    raise RuntimeError('Assertions required')
from copy import deepcopy
from pathlib import Path
import gc,importlib,json,re,sys
if __package__:
    from . import domains as d,counter
else:
    import domains as d,counter

sys.path[:0]=[str(d.ROOT),str(d.CASE),str(d.CASE/'strategy_extensions')]
from exploration.recovered_second_frontier001.adversarial import large_sources as large
from exploration.recovered_second_frontier001.adversarial.generic_left_source001 import source as left
from exploration.recovered_second_frontier001.root_global_guards001.source_proof import source as guard72
from exploration.recovered_second_frontier001.root_generic_intercepts001.source_proof import source as intercepts
from exploration.recovered_second_frontier001.winning_attack.generic_double001.source_proof import source as double

HERE,ROOT,CASE,BOARD,BASE,BEFORE=d.HERE,d.ROOT,d.CASE,d.BOARD,d.BASE,d.BEFORE
runtime,v=large.runtime,large.v
EARLY91_MODULE='exploration.recovered_second_frontier001.adversarial.generic_early91_001.source'
FORMAT='GENERIC-FIRST1-NORMAL-CONTROLLER-VERIFIED-V1'
CODE=('__init__.py','domains.py','counter.py','controller.py','geometry_check.cpp','verify.py')
assert set(map(frozenset,v.LINES))==set(d.LINES)


class MissingSourceContract(RuntimeError):pass


def early91_module():
    try:return importlib.import_module(EARLY91_MODULE)
    except ModuleNotFoundError as exc:
        raise MissingSourceContract('The completed shared early91 source facade is missing')from exc


def read(path):
    raw=Path(path).read_bytes();assert len(raw)<=16<<20
    def bad(value):raise ValueError(value)
    return json.loads(raw,object_pairs_hook=v.unique_object,parse_constant=bad)


def merge(out,group):
    for name,pin in group.items():
        assert name not in out or out[name]==pin
        assert d.meta(ROOT/name)==pin
        out[name]=pin


def lean_inputs():
    todo=[CASE/'FiveCube/CounterDefenseGeneral.lean'];seen=set()
    while todo:
        p=todo.pop()
        if p in seen:continue
        seen.add(p)
        for line in p.read_text().splitlines():
            if not line.startswith('import '):continue
            for name in line[7:].split():
                rel=Path(*name.split('.')).with_suffix('.lean')
                found=next((q/rel for q in (CASE,ROOT)if (q/rel).is_file()),None)
                if found is not None:todo.append(found)
    return seen


def code_inputs():
    paths={HERE/name for name in CODE}|lean_inputs()
    paths|={HERE.parent/'guards.py',HERE.parent/'guards.json',HERE.parent/'normal_geometry.py',HERE.parent/'normal_guards270.json'}
    for p in tuple(paths):
        for parent in p.parents:
            if parent==ROOT:break
            if (parent/'__init__.py').is_file():paths.add(parent/'__init__.py')
    return {str(p.relative_to(ROOT)):d.meta(p)for p in sorted(paths)}


def input_pins():
    pins=code_inputs()
    for group in (large.proof_inputs(),left.proof_inputs(),double.proof_inputs(),intercepts.proof_inputs(),early91_module().proof_inputs()):
        merge(pins,group)
    # This frozen finite source exposes pins on its checked Family only.
    family=guard72.Family()
    try:merge(pins,family.proof_inputs())
    finally:family.close()
    return dict(sorted(pins.items()))


def completed_receipt():
    path=HERE/'verified.json'
    if not path.is_file():raise MissingSourceContract('The complete shared normal-controller receipt is missing')
    r=read(path)
    assert r['format']==FORMAT and r['complete_normal_controller']is True
    assert r['complete_second_opening']is False and r['complete_first_opening']is False
    assert r['input_X6_raw']==d.RAW_H6 and r['excluded_X6_wins']==6
    assert r['independent_H7_raw']==d.RAW_H7 and r['excluded_X7_wins']==740
    for name in ('all_source_inclusions_checked','all_finite_retimings_checked','actual_terminal_semantics_checked',
                 'runtime_restored','loaded_repository_python_inputs_bound'):
        assert r[name]is True
    assert r['proof_inputs']==input_pins()
    return r


def proof_inputs():
    completed_receipt();path=HERE/'verified.json'
    return {**input_pins(),str(path.relative_to(ROOT)):d.meta(path)}


def waiting(kind,q,x,o,**extras):
    assert len(x)==len(o)and not x&o and not d.won(x)
    if d.won(o):return {'kind':'OWIN','reply':q,'x':sorted(x),'o':sorted(o)}
    return {'kind':kind,'reply':q,'x':sorted(x),'o':sorted(o),**extras}


class _SourceBoundFamily:
    """Private composition-gate constructor: all child receipts remain mandatory."""
    def __init__(self):
        self.inputs=input_pins()
        self.families={'right':large.Family(),'left':left.Family(),'double':double.Family(),
                       'guard72':guard72.Family(),'intercepts':intercepts.Family(),
                       'early91':early91_module().Family()}
        assert left.BASE==BASE|{4}and left.BEFORE==d.O6|{120}
        assert double.BASE==d.DOUBLE and double.BEFORE==d.O6
        assert guard72.BASE==BASE and guard72.BEFORE==d.O6
        assert intercepts.BASE==d.DOUBLE and intercepts.BEFORE==d.O6
        self.counter=counter.Counter(self._step_policy)
        self.pin_check()
    def close(self):
        for f in self.families.values():
            if hasattr(f,'close'):f.close()
        self.families.clear();gc.collect()
    def pin_check(self):
        for f in self.families.values():f.pin_check()
        assert self.inputs==input_pins()
    def proof_inputs(self):self.pin_check();return dict(self.inputs)
    def _wrap(self,name,payload):
        assert name in self.families and payload['mode']!='OWIN'
        counter.policy_shape(payload)
        return {'mode':payload['mode'],'remaining':payload['remaining'],'x':list(payload['x']),
                'o':list(payload['o']),'provider':name,'payload':deepcopy(payload)}
    def _step_policy(self,policy,xp):
        assert set(policy)=={'mode','remaining','x','o','provider','payload'}
        name=policy['provider'];p=policy['payload']
        assert name in self.families
        assert all(policy[k]==p[k]for k in ('mode','remaining','x','o'))
        q,child=self.families[name].step(deepcopy(p),xp)
        return q,self._wrap(name,child)
    def _adopt(self,name,q,payload,x=None,o=None):
        if x is not None:assert d.cells(payload['x'])==x
        if o is not None:assert d.cells(payload['o'])==o
        return self.counter.adopt(q,self._wrap(name,payload))
    def _large(self,r,x8,required=None):
        x=d.cells(x8,8);assert BASE|{r}<=x and r in d.ENDPOINTS
        before=d.O6|(d.ENDPOINTS-{r})
        assert not x&before and not d.won(x)
        hs=d.holes(x,before);assert len(hs)<=1
        if required is not None:assert hs=={required}
        name='right'if r==120 else'left'
        if r==120:q,p=self.families[name].find_universal(x,required=required)
        else:q,p=self.families[name].reply(x)
        assert q in BOARD-x-before and (not hs or hs=={q})
        assert required is None or q==required
        assert d.cells(p['x'])==x and d.cells(p['o'])==before|{q}
        return q,self._wrap(name,p)
    def start(self,x6):
        x,q=d.entry(x6);o=BEFORE|{q}
        assert not d.holes(x,o)
        return q,waiting('seventh'if q==91 else'first_block',q,x,o,**({}if q==91 else{'hole':q}))
    def seven_reply(self,x7):
        x,kind,q,other=d.seven(x7)
        if kind in('guard72','double'):
            name=kind;q,p=self.families[name].reply(x)
            hs=d.holes(x,d.O6);assert not hs or hs=={q}
            return q,self._adopt(name,q,p,x,d.O6|{q})
        o=d.O6|{q}
        if kind=='one_endpoint':return q,waiting('await_large',q,x,o,owned_endpoint=other)
        if kind=='occupied_block':return q,waiting('occupied_block',q,x,o,hole=q,owned_endpoint=other)
        if kind=='immediate_counter':
            assert other in BOARD-x-o and d.won(o|{other})and not d.holes(x,o)
            return q,waiting('counter_to_large',q,x,o,forced_x=other)
        assert kind=='dual_after_block'
        a,left_policy=self._large(120,x|{120},required=q)
        b,right_policy=self._large(4,x|{4},required=q)
        assert a==b==q
        return q,self.counter.dual(x,o,120,4,left_policy,right_policy,q)
    def _first91(self,x,h):
        selected,q,p=self.families['early91'].reply_after_selector(x)
        assert selected==d.first91_selector(x)and selected in BOARD-x-BEFORE
        assert d.cells(p['x'])==x and d.cells(p['o'])==BEFORE|{selected,q}
        if selected==h:actual=q
        else:
            assert d.holes(x,BEFORE|{selected})=={h}and q==h
            actual=selected
        assert actual in BOARD-x-(BEFORE|{h})
        return actual,self._adopt('early91',actual,p,x,BEFORE|{h,actual})
    def _mate(self,x,h):
        before=d.O6|{h};erased=d.double_shadow(x,h)
        if erased is None:
            q,p=self.families['intercepts'].reply(x,before)
            return q,self._adopt('intercepts',q,p,x,before|{q})
        shadow=x-{erased};q7,p7=self.families['double'].reply(shadow)
        assert q7==h and d.cells(p7['x'])==shadow and d.cells(p7['o'])==before
        q,p=self.families['double'].step(p7,erased)
        assert q is not None and q in BOARD-x-before
        return q,self._adopt('double',q,p,x,before|{q})
    def _step(self,state,xp):
        x,o=d.cells(state['x']),d.cells(state['o']);xx=x|{xp};kind=state['kind']
        if kind in('policy','dual','pending'):
            child=self.counter.advance(state,xp);return child['reply'],child
        if kind=='seventh':
            assert len(x)==6 and o==d.O6
            return self.seven_reply(xx)
        if kind=='first_block':
            h=state['hole'];assert len(x)==6 and o==BEFORE|{h}and h!=91
            if xp==91:return self._first91(xx,h)
            assert d.holes(xx,d.O6)=={h}
            q,child=self.seven_reply(xx);assert q==h
            assert child['x']==sorted(xx)and child['o']==sorted(o|{91})
            child=deepcopy(child);child['reply']=91
            return 91,child
        if kind=='await_large':
            r=state['owned_endpoint'];assert o==d.O6|(d.ENDPOINTS-{r})
            q,p=self._large(r,xx);return q,self.counter.adopt(q,p)
        if kind=='counter_to_large':
            forced=state['forced_x'];assert forced in d.ENDPOINTS and forced in BOARD-x-o
            if xp!=forced:
                assert d.won(o|{forced})
                return forced,waiting('unused',forced,xx,o|{forced})
            q,p=self._large(forced,xx);return q,self.counter.adopt(q,p)
        assert kind=='occupied_block'
        h,r=state['hole'],state['owned_endpoint'];mate=next(iter(d.ENDPOINTS-{r}))
        assert o==d.O6|{h}and h not in d.ENDPOINTS and r in x and mate not in x|o
        if xp==mate:return self._mate(xx,h)
        assert d.holes(xx,d.O6|{mate})=={h}
        q,p=self._large(r,xx,required=h);assert q==h
        assert p['x']==sorted(xx)and p['o']==sorted(o|{mate})
        return mate,self.counter.adopt(mate,p)
    def step(self,state,xp):
        state=deepcopy(state);x,o=d.cells(state['x']),d.cells(state['o'])
        assert len(x)==len(o)and not x&o and not d.won(x)and not d.won(o)
        assert state['kind']not in('OWIN','DRAW')and type(xp)is int and xp in BOARD-x-o
        xx=x|{xp};assert not d.won(xx)
        q,child=self._step(state,xp)
        assert child['reply']==q and child['x']==sorted(xx)
        if q is None:assert child['kind']=='DRAW'and child['o']==sorted(o)and xx|o==BOARD
        else:
            assert q in BOARD-xx-o and child['o']==sorted(o|{q})
            assert (child['kind']=='OWIN')==d.won(o|{q})
        return q,child


class Family(_SourceBoundFamily):
    def __init__(self):
        self.receipt=completed_receipt();self.receipt_pin=d.meta(HERE/'verified.json')
        super().__init__()
    def pin_check(self):
        super().pin_check()
        if hasattr(self,'receipt_pin'):assert d.meta(HERE/'verified.json')==self.receipt_pin
    def proof_inputs(self):
        self.pin_check();return {**self.inputs,str((HERE/'verified.json').relative_to(ROOT)):self.receipt_pin}
