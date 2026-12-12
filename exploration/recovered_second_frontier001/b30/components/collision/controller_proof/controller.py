"""Ordinary collision guard over five completed response-source contracts."""
if not __debug__:
    raise RuntimeError('Assertions required')
from copy import deepcopy
from pathlib import Path
import re,sys
HERE=Path(__file__).resolve().parent
ROOT=next(p for p in HERE.parents if (p/'ordinary-5x5x5/FiveCube/Board.lean').is_file())
if __package__:
    from ..source_proof import source as s
    from . import counter
else:
    sys.path.insert(0,str(ROOT))
    from exploration.recovered_second_frontier001.b30.components.collision.source_proof import source as s
    import counter
d=s.d
CASE,BOARD=d.CASE,d.BOARD
BASE,BEFORE=d.BASE,d.BEFORE
O4,R=d.O4,d.R
FORMAT='B30-COLLISION-ORDINARY-CONTROLLER-VERIFIED-V1'

def code_inputs():
    paths={HERE/n for n in ('__init__.py','controller.py','counter.py','verify.py')}
    todo=[CASE/'FiveCube/CounterDefenseGeneral.lean'];seen=set()
    while todo:
        path=todo.pop()
        if path in seen:continue
        seen.add(path)
        for line in path.read_text().splitlines():
            if not line.startswith('import '):continue
            for name in line[7:].split():
                rel=Path(*name.split('.')).with_suffix('.lean')
                found=next((p/rel for p in (CASE,ROOT)if(p/rel).is_file()),None)
                if found is not None:todo.append(found)
    paths|=seen|{CASE/'lean-toolchain'}
    for path in tuple(paths):
        for parent in path.parents:
            if parent==ROOT:break
            initializer=parent/'__init__.py'
            if initializer.is_file():paths.add(initializer)
    return {str(p.relative_to(ROOT)):s.meta(p)for p in sorted(paths)}

def input_pins():
    result=code_inputs()
    for name in d.SPECS:
        for path,pin in s.proof_inputs(name).items():
            assert path not in result or result[path]==pin
            result[path]=pin
    return dict(sorted(result.items()))

def source_contracts():
    return {name:{'positions':r['positions'],'max_reply_remaining':r['max_reply_remaining']}
            for name in d.SPECS for r in (s.completed_receipt(name),)}

def completed_receipt():
    path=HERE/'verified.json'
    if not path.is_file():raise s.MissingSourceContract('Complete b30 fourth-collision receipt missing.')
    report=s.read(path)
    assert report['format']==FORMAT and report['complete_fourth']is True
    assert report['root_x4']==sorted(BASE)and report['before_o3']==sorted(BEFORE)and report['actual_O4']==24
    assert report['actual_fifth_interfaces']==117 and report['actual_sixth_interfaces']==13455
    assert report['H6_dispatch_to_H7_bindings']==38872
    assert report['source_contracts']==source_contracts()
    assert report['all_completed_source_entries_bound']is True
    assert report['generic_two_LocalBook_nonloss']is True and report['ordinary_handoff_round_bound']is None
    assert report['actual_OWIN_only']is True and report['full_board_DRAW_only']is True
    assert report['runtime_restored']is True and report['unresolved']==[]
    assert report['complete_second_claimed']is False and report['earlier_third_claimed']is False
    assert report['proof_inputs']==input_pins()
    return report

def proof_inputs():
    completed_receipt()
    return {**input_pins(),str((HERE/'verified.json').relative_to(ROOT)):s.meta(HERE/'verified.json')}

class _SourceBoundFamily:
    """The full composition gate may construct this with completed sources only."""
    def __init__(self):
        self.sources={name:s.Family(name)for name in d.SPECS}
        self.inputs=input_pins();self.counter=counter.Counter(self._policy_step)
    def close(self):self.sources.clear()
    def pin_check(self):
        for family in self.sources.values():family.pin_check()
        assert self.inputs==input_pins()
    def proof_inputs(self):self.pin_check();return self.inputs.copy()
    def _dispatch(self,name,raw):
        family=self.sources[name];f=family.frame;x=d.cells(raw,6)
        assert f.base<=x and not x&f.before and not d.won(x)and not d.holes(x,f.before)
        assert len(x-f.base)==(1 if name.startswith('ghost')else 0)
        return {'mode':'dispatch','remaining':1+family.max_reply_remaining,'source_frame':name,
                'x':sorted(x),'o':sorted(f.before)}
    def _wrap(self,name,child):
        assert child['mode']in('pure','book','DRAW')
        if child['mode']in('pure','DRAW'):return deepcopy(child)
        return {'mode':'book','remaining':child['remaining'],'source_frame':name,
                'x':list(child['x']),'o':list(child['o']),'payload':deepcopy(child)}
    def _policy_step(self,policy,xp):
        policy=deepcopy(policy);mode=policy.get('mode')
        if mode=='pure':return s.pure_step(policy,xp)
        name=policy['source_frame'];family=self.sources[name]
        if mode=='dispatch':
            x,o=d.cells(policy['x']),d.cells(policy['o'])
            assert policy==self._dispatch(name,x)and type(xp)is int and xp in BOARD-x-o
            q,child=family.reply(x|{xp})
        else:
            assert mode=='book'and policy==self._wrap(name,policy['payload'])
            q,child=family.step(policy['payload'],xp)
        answer=self._wrap(name,child)
        assert answer['remaining']<policy['remaining']
        return q,answer
    def start(self,raw=None):
        x=BASE if raw is None else d.cells(raw,4)
        assert x==BASE and not d.won(x)and not d.holes(x,BEFORE)
        return 24,{'kind':'setup5','reply':24,'x':sorted(x),'o':sorted(O4)}
    def after_fifth(self,raw):
        x=d.cells(raw,5);assert BASE<=x and not x&O4 and not d.won(x)
        p,=x-BASE
        if p not in R:
            left=self._dispatch('ghost43',x|{43});right=self._dispatch('ghost81',x|{81})
            result=self.counter.dual(x,O4|{100},43,81,left,right,100)
            return 100,result
        q=81 if p==100 else 100
        last=next(iter(R-{p,q}))
        return q,{'kind':'single','reply':q,'x':sorted(x),'o':sorted(O4|{q}),
                  'marker':p,'last_endpoint':last}
    def step(self,state,xp):
        state=deepcopy(state);x,o=d.cells(state['x']),d.cells(state['o'])
        assert len(x)==len(o)and not x&o and not d.won(x)and not d.won(o)
        assert state['kind']not in('OWIN','DRAW')and type(xp)is int and xp in BOARD-x-o
        xx=x|{xp};assert not d.won(xx)
        if state['kind']=='setup5':
            assert state==self.start(x)[1]
            q,result=self.after_fifth(xx)
        elif state['kind']=='single':
            r,last=state['marker'],state['last_endpoint']
            expected=81 if r==100 else 100
            assert r in R and x==BASE|{r}and o==O4|{expected}
            assert state['reply']==expected and last==next(iter(R-{r,expected}))
            assert not d.holes(xx,o)
            if xp==last:
                q=33;name='both43_100'if r==100 else'both43_81'
            else:q=last;name='ghost'+str(r)
            policy=self._dispatch(name,xx)
            assert policy['o']==sorted(o|{q})
            result=self.counter.adopt(q,policy)
        else:
            result=self.counter.advance(state,xp);q=result['reply']
        assert result['x']==sorted(xx)and result['reply']==q
        if q is None:
            assert result['kind']=='DRAW'and result['o']==sorted(o)and xx|o==BOARD
        else:
            assert type(q)is int and q in BOARD-xx-o and result['o']==sorted(o|{q})
            assert (result['kind']=='OWIN')==d.won(o|{q})
        return q,result

class Family(_SourceBoundFamily):
    def __init__(self):
        self.receipt=completed_receipt();super().__init__();self.receipt_pin=s.meta(HERE/'verified.json')
    def pin_check(self):
        super().pin_check();assert self.receipt_pin==s.meta(HERE/'verified.json')
    def proof_inputs(self):
        self.pin_check()
        return {**self.inputs,str((HERE/'verified.json').relative_to(ROOT)):self.receipt_pin}
