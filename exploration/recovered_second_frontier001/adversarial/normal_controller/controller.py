"""Actual normal route, using completed pure sources and the general counter.

This module does not replay the two old degree-five source archives. Their
completed theorems are explicit external premises of the composition gate.
Every concrete lookup checks its returned actual certificate afresh.
"""
if not __debug__:
    raise RuntimeError('Assertions required')
from copy import deepcopy
from pathlib import Path
import gc,json,os,re,sys
if __package__:
    from . import domains as d
    from .. import large_sources as large
    from ..normal_guards import source as guards
else:
    import domains as d
    sys.path.insert(0,str(d.ROOT))
    from exploration.recovered_second_frontier001.adversarial import large_sources as large
    from exploration.recovered_second_frontier001.adversarial.normal_guards import source as guards
sys.path[:0]=[str(d.ROOT),str(d.CASE),str(d.CASE/'strategy_extensions')]
from exploration.recovered_second_frontier001.winning_attack.source_proof import source as double
from last4_controller import counter

HERE,ROOT,CASE,BOARD=d.HERE,d.ROOT,d.CASE,d.BOARD
BASE,BEFORE=d.BASE,d.BEFORE
runtime,proof,v=large.runtime,large.proof,large.v
FORMAT='SECOND123-NORMAL-CONTROLLER-VERIFIED-V1'

class MissingSourceContract(RuntimeError):pass

def lean_inputs():
    todo=[CASE/'FiveCube/CounterDefenseGeneral.lean'];seen=set()
    while todo:
        p=todo.pop()
        if p in seen:continue
        seen.add(p)
        for line in p.read_text().splitlines():
            if not line.startswith('import '):continue
            for name in line[7:].split():
                relative=Path(*name.split('.')).with_suffix('.lean')
                found=next((base/relative for base in (CASE,ROOT) if (base/relative).is_file()),None)
                if found is not None:todo.append(found)
    return seen

def input_pins():
    paths={HERE/n for n in ('__init__.py','domains.py','controller.py','geometry_check.cpp','verify.py')}
    paths.add(Path(counter.__file__));paths|=lean_inputs()
    pins={**large.proof_inputs(),**guards.proof_inputs(),**double.proof_inputs()}
    for path in tuple(paths):
        for parent in path.parents:
            if parent==ROOT:break
            init=parent/'__init__.py'
            if init.is_file():paths.add(init)
    pins.update({str(p.relative_to(ROOT)):d.meta(p) for p in paths})
    return dict(sorted(pins.items()))

def read(path):
    def pairs(items):
        value=dict(items);assert len(value)==len(items);return value
    return json.loads(Path(path).read_text(),object_pairs_hook=pairs)

def completed_receipt():
    p=HERE/'verified.json'
    if not p.is_file():raise MissingSourceContract('The complete normal-controller receipt is missing.')
    report=read(p)
    assert report['format']==FORMAT and report['complete_normal_controller']is True
    assert report['complete_second_opening']is False
    assert report['entry_X6_positions']==253460
    assert report['independent_H7_positions']==7160245
    assert report['source_domain_inclusions_checked']is True
    assert report['all_finite_exception_bindings_checked']is True
    assert report['actual_terminal_semantics_checked']is True
    assert report['runtime_restored']is True
    assert report['loaded_repository_python_inputs_bound']is True
    assert report['proof_inputs']==input_pins()
    return report

def proof_inputs():
    completed_receipt();p=HERE/'verified.json'
    return {**input_pins(),str(p.relative_to(ROOT)):d.meta(p)}

def terminal(q,x,o):
    assert not d.won(x)
    return {'kind':'OWIN','reply':q,'x':sorted(x),'o':sorted(o)} if d.won(o) else None

def waiting(kind,q,x,o,**extra):
    assert len(x)==len(o) and not x&o and not d.won(x)
    result=terminal(q,x,o)
    return result if result else {'kind':kind,'reply':q,'x':sorted(x),'o':sorted(o),**extra}

class _SourceBoundFamily:
    """Completed providers only; the independent composition gate uses this class."""
    def __init__(self):
        self.inputs=input_pins();self.large=large.Family();self.guards=guards.Family();self.double=double.Family()
        assert self.double.receipt['max_reply_remaining']==0
        self.counter=counter.Counter(large.step)
    def close(self):
        self.large.close();self.guards=None;self.double=None;gc.collect()
    def pin_check(self):
        self.large.pin_check();self.guards.pin_check();self.double.pin_check()
        assert self.inputs==input_pins()
    def proof_inputs(self):self.pin_check();return self.inputs.copy()
    def _adopt(self,q,policy):
        assert policy['mode']=='pure' and policy['remaining']==0
        return self.counter.adopt(q,policy)
    def _large(self,r,x8,required=None):
        x=d.cells(x8,8);assert d.BASE|{r}<=x and r in d.ENDPOINTS
        if r==120:return self.large.find_universal(x,required=required)
        return self.large.find_transported('companion',x,d.O6|{120},d.RHO,required=required)
    def start(self,x6):
        x,q=d.entry(x6);o=BEFORE|{q}
        result=waiting('seventh' if q==91 else 'first_block',q,x,o)
        assert not d.holes(x,o)
        if q!=91:result['hole']=q
        return q,result
    def seven_reply(self,x7):
        x,kind,q,other=d.seven(x7)
        if kind=='double':
            q,policy=self.double.reply(x)
            assert policy['x']==sorted(x) and policy['o']==sorted(d.O6|{q})
            return q,self._adopt(q,policy)
        o=d.O6|{q}
        if kind=='one_endpoint':
            return q,waiting('await_large',q,x,o,owned_endpoint=other)
        if kind=='occupied_block':
            return q,waiting('occupied_block',q,x,o,hole=q,owned_endpoint=other)
        if kind=='immediate_counter':
            assert other not in x|o and d.won(o|{other}) and not d.holes(x,o)
            return q,waiting('counter_to_large',q,x,o,forced_x=other)
        assert kind=='dual_after_block' and q not in d.ENDPOINTS
        a,left=self._large(120,x|{120},required=q)
        b,right=self._large(4,x|{4},required=q)
        assert a==b==q
        state=self.counter.dual(x,o,120,4,left,right,q)
        return q,state
    def _step(self,state,xp):
        x,o=d.cells(state['x']),d.cells(state['o']);xx=x|{xp};kind=state['kind']
        if kind in ('dual','pending','policy'):
            child=self.counter.advance(state,xp);return child['reply'],child
        if kind=='seventh':
            assert o==d.O6 and len(x)==6
            return self.seven_reply(xx)
        if kind=='first_block':
            h=state['hole'];assert o==BEFORE|{h} and len(x)==6 and h!=91
            if xp==91:
                q,policy=self.guards.reply(xx,o);return q,self._adopt(q,policy)
            # Virtual O6=91 is before its uniquely forced reply h. The actual
            # history played h first, so the two actual O moves commute.
            assert d.holes(xx,d.O6)=={h}
            q,child=self.seven_reply(xx);assert q==h
            assert child['x']==sorted(xx) and child['o']==sorted(o|{91})
            child=deepcopy(child);child['reply']=91
            return 91,child
        if kind=='await_large':
            r=state['owned_endpoint'];assert o==d.O6|(d.ENDPOINTS-{r})
            q,policy=self._large(r,xx);return q,self._adopt(q,policy)
        if kind=='counter_to_large':
            forced=state['forced_x'];assert forced in d.ENDPOINTS and forced not in x|o
            if xp!=forced:
                assert d.won(o|{forced})
                return forced,waiting('unused',forced,xx,o|{forced})
            q,policy=self._large(forced,xx);return q,self._adopt(q,policy)
        assert kind=='occupied_block'
        h,r=state['hole'],state['owned_endpoint'];mate=next(iter(d.ENDPOINTS-{r}))
        assert o==d.O6|{h} and h not in d.ENDPOINTS and r in x and mate not in x|o
        if xp==mate:
            q,policy=self.guards.reply(xx,o);return q,self._adopt(q,policy)
        assert d.holes(xx,d.O6|{mate})=={h}
        q,policy=self._large(r,xx,required=h);assert q==h
        assert policy['x']==sorted(xx) and policy['o']==sorted(o|{mate})
        return mate,self._adopt(mate,policy)
    def step(self,state,xp):
        state=deepcopy(state);x,o=d.cells(state['x']),d.cells(state['o'])
        assert len(x)==len(o) and not x&o and not d.won(x) and not d.won(o)
        assert state['kind']not in('OWIN','DRAW') and type(xp)is int and xp in BOARD-x-o
        xx=x|{xp};assert not d.won(xx)
        q,child=self._step(state,xp)
        assert child['x']==sorted(xx) and child['reply']==q
        if q is None:
            assert child['kind']=='DRAW' and child['o']==sorted(o) and xx|o==BOARD
            assert len(xx)==63 and len(o)==62
        else:
            assert type(q)is int and q in BOARD-xx-o and child['o']==sorted(o|{q})
            assert (child['kind']=='OWIN')==d.won(o|{q})
        return q,child

class Family(_SourceBoundFamily):
    def __init__(self):
        self.receipt=completed_receipt();self.receipt_pin=d.meta(HERE/'verified.json')
        super().__init__()
    def pin_check(self):
        super().pin_check();assert self.receipt_pin==d.meta(HERE/'verified.json')
    def proof_inputs(self):
        self.pin_check();return {**self.inputs,str((HERE/'verified.json').relative_to(ROOT)):self.receipt_pin}
