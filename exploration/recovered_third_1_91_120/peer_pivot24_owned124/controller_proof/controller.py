"""Ordinary nonloss for all physical fifths after the owned124 fourth."""
if not __debug__:
    raise RuntimeError('Assertions required')
from copy import deepcopy
from pathlib import Path
import sys
if __package__:
    from . import guards as s
else:
    import guards as s
d=s.d
sys.path.insert(0,str(d.ROOT))
from exploration.recovered_third_1_91_120.root_pivot24_forced.source_proof import source as initial
from last4_controller import counter
HERE,ROOT,CASE,BOARD=d.HERE,d.ROOT,d.CASE,d.BOARD
F,O4,D,R=d.F,d.O4,d.D,d.R
VERIFIED='PIVOT24-OWNED124-ORDINARY-VERIFIED-V1'


def code_inputs():
    paths={HERE/'controller.py',HERE/'verify.py',Path(counter.__file__)}
    for path in tuple(paths):
        for parent in path.parents:
            if parent==ROOT:break
            init=parent/'__init__.py'
            if init.is_file():paths.add(init)
    return {str(p.relative_to(ROOT)):s.meta(p) for p in sorted(paths)}


def input_pins(root=None):
    pins={**code_inputs(),**s.proof_inputs(root),**initial.proof_inputs('owned124')}
    for marker in sorted(R):pins.update(s.qsource.proof_inputs(marker))
    return dict(sorted(pins.items()))


def completed_receipt(root=None):
    path=s.folder(root)/'verified.json'
    if not path.is_file():raise s.MissingSourceContract('The completed owned124 fourth composition is missing.')
    report=s.read(path)
    assert report['format']==VERIFIED and report['complete_fourth'] is True
    assert report['fourth_x']==sorted(F) and report['before_o4']==sorted(O4)
    assert report['physical_fifths']==117 and report['physical_sixth_interfaces']==13455
    assert report['canonical_sixth_interfaces']==12995 and report['owned_endpoint_seventh_interfaces']==38307
    assert report['distinct_dual_entries']==6325 and report['distinct_initial_forced_entries']==3
    assert report['distinct_forced_seventh_entries']==21 and report['retimed_initial_guard_entries']==9
    assert report['endpoint_created_forced_guards']==12 and report['postblock_actual_eighth_interfaces']==2331
    assert report['both_endpoint_distinct_sevenths']==226
    assert report['bound_quiet_source_entries']=={'43':6322,'81':6322,'100':6319}
    assert report['geometry']==d.geometry() and report['unresolved']==[]
    assert report['generic_two_LocalBook_nonloss'] is True and report['ordinary_handoff_round_bound'] is None
    assert report['exact_opaque_initial_guard_states_preserved'] is True
    assert report['actual_OWIN_only'] is True and report['full_board_DRAW_only'] is True
    assert report['runtime_restored_after_normal_and_nested_exception'] is True
    assert report['loaded_repository_python_inputs_bound'] is True
    assert report['third_or_second_claim'] is False and report['proof_inputs']==input_pins(root)
    return report


def proof_inputs(root=None):
    completed_receipt(root);path=s.folder(root)/'verified.json'
    return {**input_pins(root),str(path.relative_to(ROOT)):s.meta(path)}


class _SourceBoundFamily:
    """Composition gate adapter; all source providers still require receipts."""
    def __init__(self,root=None):
        self.root=s.folder(root)
        self.quiet={r:s.qsource.Family(r) for r in sorted(R)}
        self.guards=s.Family(self.root)
        self.initial=initial.Family('owned124')
        self.inputs=input_pins(self.root)
        assert all(f.max_remaining<=8 for f in self.quiet.values()) and self.guards.max_remaining<=8
        self.counter=counter.Counter(self._policy_step)
    def pin_check(self):
        for f in self.quiet.values():f.pin_check()
        self.guards.pin_check();self.initial.pin_check()
        assert self.inputs==input_pins(self.root)
    def _policy_step(self,policy,xp):
        if policy.get('mode')=='pure':return s.pure_step(policy,xp)
        assert policy.get('mode')=='book'
        if 'actual_guard_origin' in policy:return self.guards.step(policy,xp)
        marker=policy['source_marker'];assert marker in self.quiet
        return self.quiet[marker].step(policy,xp)
    def _initial_wrap(self,q,node):
        x,o=d.cells(node['x']),d.cells(node['o'])
        assert node['kind'] in ('initial','intercept','counter','literal','OWIN','DRAW')
        if node['kind'] in ('OWIN','DRAW'):
            return {'kind':node['kind'],'reply':q,'x':sorted(x),'o':sorted(o)}
        return {'kind':'initial_guard','reply':q,'x':sorted(x),'o':sorted(o),'inner':deepcopy(node)}
    def _xy_wrap(self,inner):
        q=inner['reply'];q=None if q is None else d.xy(q)
        x,o=d.transform(d.cells(inner['x'])),d.transform(d.cells(inner['o']))
        if inner['kind'] in ('OWIN','DRAW'):
            return {'kind':inner['kind'],'reply':q,'x':sorted(x),'o':sorted(o)}
        return {'kind':'xy','reply':q,'x':sorted(x),'o':sorted(o),'inner':deepcopy(inner)}
    def _start_canonical(self,x):
        assert len(x)==5 and F<=x and not x&D and not x&R
        assert not d.won(x) and not d.won(D)
        return {'kind':'setup6','reply':24,'x':sorted(x),'o':sorted(D)}
    def start(self,raw):
        x=d.cells(raw);assert len(x)==5 and F<=x and not x&O4
        a=next(iter(x-F));assert a in d.physical_fifths()
        result=self._xy_wrap(self._start_canonical(d.transform(x))) if a in R|{24} else self._start_canonical(x)
        q=result['reply'];assert q in BOARD-x-O4 and result['x']==sorted(x) and result['o']==sorted(O4|{q})
        return q,result
    def after_sixth(self,raw):
        """Canonical-coordinate interface; physical callers normally use step."""
        x=d.cells(raw);assert len(x)==6 and F<=x and not x&D
        assert len(x&R)<=1 and not d.won(x)
        h=d.holes(x,D)
        if h:
            assert len(h)==1 and not x&R
            q,node=self.initial.start(x);assert {q}==h
            return self._initial_wrap(q,node)
        if x&R:
            marker=next(iter(x&R));q=max(R-{marker});mate=next(iter(R-{marker,q}))
            assert d.status(x,D)=='quiet'
            return {'kind':'setup7','reply':q,'x':sorted(x),'o':sorted(D|{q}),
                    'source_marker':marker,'mate':mate}
        assert d.status(x,D)=='quiet'
        unsafe=[r for r in sorted(R) if d.status(x|{r},D|(R-{r}))!='quiet']
        assert len(unsafe)<=1
        q=unsafe[0] if unsafe else 100;a,b=sorted(R-{q})
        left,right=self.quiet[a].policy(x|{a}),self.quiet[b].policy(x|{b})
        return self.counter.dual(x,D|{q},a,b,left,right,q)
    def _advance(self,state,xp):
        x,o=d.cells(state['x']),d.cells(state['o']);xx=x|{xp};kind=state['kind']
        if kind=='xy':
            assert state==self._xy_wrap(state['inner'])
            return self._xy_wrap(self.advance(state['inner'],d.xy(xp)))
        if kind=='setup6':
            assert state==self._start_canonical(x)
            return self.after_sixth(xx)
        if kind=='initial_guard':
            node=state['inner']
            assert d.cells(node['x'])==x and d.cells(node['o'])==o
            q,result=self.initial.step(node,xp)
            return self._initial_wrap(q,result)
        if kind=='setup7':
            marker,mate=state['source_marker'],state['mate'];q6=max(R-{marker})
            assert marker in R and mate==next(iter(R-{marker,q6}))
            assert len(x)==6 and F|{marker}<=x and not x&(R-{marker})
            assert o==D|{q6} and state['reply']==q6
            if xp==mate:
                bm=81 if marker in (43,81) else 100
                q,policy=self.guards.reply_both(bm,xx)
                return self.counter.adopt(q,policy)
            h=d.holes(xx,o)
            if h:
                assert len(h)==1
                old=xx-{marker}
                if d.holes(old,D):
                    h0,node=self.initial.start(old);q,child=self.initial.step(node,marker)
                    assert h=={h0} and q==q6 and child['x']==sorted(xx) and child['o']==sorted(o|{h0})
                    # Keep the original returned ordinary state unchanged. Only
                    # the exposed actual last reply changes from q6 to h0.
                    return self._initial_wrap(h0,child)
                q,policy=self.guards.forced(xx);assert h=={q}
                return self.counter.adopt(q,policy)
            policy=self.quiet[marker].policy(xx)
            assert policy['o']==sorted(o|{mate})
            return self.counter.adopt(mate,policy)
        return self.counter.advance(state,xp)
    def advance(self,state,xp):
        state=deepcopy(state);x,o=d.cells(state['x']),d.cells(state['o'])
        assert len(x)==len(o) and not x&o and not d.won(x) and not d.won(o)
        assert type(xp) is int and xp in BOARD-x-o
        xx=x|{xp};assert not d.won(xx)
        result=self._advance(state,xp);q=result['reply']
        assert d.cells(result['x'])==xx
        if q is None:
            assert result['kind']=='DRAW' and d.cells(result['o'])==o and xx|o==BOARD
        else:
            assert type(q) is int and q in BOARD-xx-o and d.cells(result['o'])==o|{q}
            assert (result['kind']=='OWIN')==d.won(o|{q})
        return result
    def step(self,state,xp):
        child=self.advance(state,xp)
        return child['reply'],child


class Family(_SourceBoundFamily):
    def __init__(self,root=None):
        self.receipt=completed_receipt(root);super().__init__(root)
        self.receipt_pin=s.meta(self.root/'verified.json')
    def pin_check(self):
        super().pin_check();assert self.receipt_pin==s.meta(self.root/'verified.json')
    def proof_inputs(self):
        self.pin_check()
        return {**self.inputs,str((self.root/'verified.json').relative_to(ROOT)):self.receipt_pin}
