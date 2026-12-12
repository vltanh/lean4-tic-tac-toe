"""Complete-provider composition for all117 early0 physical fifths."""
if not __debug__:raise RuntimeError('Assertions required')
from copy import deepcopy
from pathlib import Path
import sys
if __package__:from . import domains as d
else:import domains as d
HERE,ROOT,CASE,BOARD=d.HERE,d.ROOT,d.CASE,d.BOARD
sys.dont_write_bytecode=True;sys.path[:0]=[str(ROOT),str(CASE)]
from exploration.recovered_third_1_91_120.peer_pivot24_early0.source_proof import source as quiet
from exploration.recovered_third_1_91_120.peer_early0_special100 import source as special
from exploration.recovered_third_1_91_120.peer_pivot24_early0.actual_guards.source_proof import source as small
from exploration.recovered_third_1_91_120.peer_pivot24_early0.early100_ordinary.source_proof import source as early
from exploration.recovered_third_1_91_120.root_pivot24_forced.source_proof import source as initial
from last4_controller import counter
runtime,proof,v=quiet.runtime,quiet.proof,quiet.v
meta,read,atomic,encoded=quiet.meta,quiet.read,quiet.atomic,quiet.encoded
MissingSourceContract=quiet.MissingSourceContract
F,O4,D,R=d.F,d.O4,d.D,d.R
VERIFIED='PIVOT24-EARLY0-ORDINARY-VERIFIED-V1'
def folder(root=None):
    path=(Path(root) if root is not None else HERE/'complete001').resolve();path.relative_to(ROOT);return path
def code_inputs():
    paths={HERE/n for n in ('__init__.py','domains.py','source.py','verify.py')}|{Path(counter.__file__)}
    for p in tuple(paths):
        for parent in p.parents:
            if parent==ROOT:break
            init=parent/'__init__.py'
            if init.is_file():paths.add(init)
    return {str(p.relative_to(ROOT)):meta(p) for p in sorted(paths)}
def input_pins():
    pins={**code_inputs(),**initial.proof_inputs('early0'),**special.proof_inputs(),**small.proof_inputs(),**early.proof_inputs('early100')}
    for marker in (43,81):pins.update(quiet.proof_inputs(marker))
    return dict(sorted(pins.items()))
def completed_receipt(root=None):
    path=folder(root)/'verified.json'
    if not path.is_file():raise MissingSourceContract('The early0 ordinary composition receipt is missing.')
    r=read(path);assert r['format']==VERIFIED and r['complete_fourth'] is True
    assert r['fourth_x']==sorted(F) and r['before_o4']==sorted(O4)
    assert r['physical_fifths']==117 and r['physical_sixth_interfaces']==13455 and r['canonical_sixth_interfaces']==12995
    assert r['distinct_dual_entries']==6322 and r['distinct_initial_forced_entries']==6
    assert r['owned_endpoint_seventh_interfaces']==38307 and r['ordinary100_unique_entries']==6441
    assert r['forced_seventh_entries']==18 and r['retimed_initial_entries']==12 and r['postblock_entries']==6
    assert r['postblock_actual_eighth_interfaces']==1998 and r['mate_interception_entries']==6
    assert r['both_endpoint_seventh_entries']==113 and r['special100_entries']==6
    assert r['quiet_source_entries']=={'43':6319,'81':6319}
    assert r['geometry']==d.geometry() and r['unresolved']==[]
    assert r['generic_two_LocalBook_nonloss'] is True and r['ordinary_handoff_round_bound'] is None
    assert r['exact_opaque_children_preserved'] is True and r['actual_OWIN_only'] is True and r['full_board_DRAW_only'] is True
    assert r['runtime_restored'] is True and r['loaded_repository_python_inputs_bound'] is True
    assert r['third_or_second_claim'] is False and r['proof_inputs']==input_pins()
    return r
def proof_inputs(root=None):
    completed_receipt(root);p=folder(root)/'verified.json'
    return {**input_pins(),str(p.relative_to(ROOT)):meta(p)}
class _SourceBoundFamily:
    """Verifier adapter; every constituent provider still requires its receipt."""
    def __init__(self):
        self.quiet={r:quiet.Family(r) for r in (43,81)};self.special=special.Family()
        self.small=small.Family();self.early=early.Family('early100');self.initial=initial.Family('early0')
        self.inputs=input_pins();self.counter=counter.Counter(self._policy_step)
        assert all(f.max_remaining<=8 for f in self.quiet.values()) and self.special.max_remaining<=8
        self.forced=d.forced_sevenths()
    def pin_check(self):
        for f in [*self.quiet.values(),self.special,self.small,self.early,self.initial]:f.pin_check()
        assert self.inputs==input_pins()
    def _special_wrap(self,policy):
        if policy['mode'] in ('pure','DRAW'):return deepcopy(policy)
        assert policy['mode']=='book'
        return {'mode':'book','remaining':policy['remaining'],'x':list(policy['x']),'o':list(policy['o']),
                'special100_payload':deepcopy(policy)}
    def virtual(self,marker,x):
        assert marker in R
        p=self._special_wrap(self.special.policy(x)) if marker==100 else self.quiet[marker].policy(x)
        assert p['x']==sorted(x) and p['o']==sorted(D|(R-{marker}));return p
    def _policy_step(self,policy,xp):
        if policy['mode']=='pure':return quiet.pure_step(policy,xp)
        assert policy['mode']=='book'
        if 'special100_payload' in policy:
            assert policy==self._special_wrap(policy['special100_payload'])
            q,child=self.special.step(policy['special100_payload'],xp);return q,self._special_wrap(child)
        return self.quiet[policy['source_marker']].step(policy,xp)
    def _initial_wrap(self,q,node):
        x,o=d.cells(node['x']),d.cells(node['o'])
        assert node['kind'] in ('initial','intercept','counter','literal','OWIN','DRAW')
        if node['kind'] in ('OWIN','DRAW'):return {'kind':node['kind'],'reply':q,'x':sorted(x),'o':sorted(o)}
        return {'kind':'initial_guard','reply':q,'x':sorted(x),'o':sorted(o),'inner':deepcopy(node)}
    def _early_wrap(self,q,policy):
        x,o=d.cells(policy['x']),d.cells(policy['o'])
        if q is None:
            assert policy['mode']=='DRAW' and x|o==BOARD
            return {'kind':'DRAW','reply':None,'x':sorted(x),'o':sorted(o)}
        assert policy['mode'] in ('pure','book') and not d.won(x)
        if d.won(o):return {'kind':'OWIN','reply':q,'x':sorted(x),'o':sorted(o)}
        return {'kind':'early100_policy','reply':q,'x':sorted(x),'o':sorted(o),'inner':deepcopy(policy)}
    def _xy_wrap(self,inner):
        q=inner['reply'];q=None if q is None else d.xy(q)
        x,o=d.transform(d.cells(inner['x'])),d.transform(d.cells(inner['o']))
        if inner['kind'] in ('OWIN','DRAW'):return {'kind':inner['kind'],'reply':q,'x':sorted(x),'o':sorted(o)}
        return {'kind':'xy','reply':q,'x':sorted(x),'o':sorted(o),'inner':deepcopy(inner)}
    def _start_canonical(self,x):
        assert len(x)==5 and F<=x and not x&(D|R) and not d.won(x) and not d.won(D)
        return {'kind':'setup6','reply':24,'x':sorted(x),'o':sorted(D)}
    def start(self,raw):
        x=d.cells(raw);assert len(x)==5 and F<=x and not x&O4
        a=next(iter(x-F));assert a in d.physical_fifths()
        state=self._xy_wrap(self._start_canonical(d.transform(x))) if a in R|{24} else self._start_canonical(x)
        q=state['reply'];assert q in BOARD-x-O4 and state['x']==sorted(x) and state['o']==sorted(O4|{q})
        return q,state
    def after_sixth(self,raw):
        x=d.cells(raw);assert len(x)==6 and F<=x and not x&D and len(x&R)<=1 and not d.won(x)
        h=d.holes(x,D)
        if h:
            assert len(h)==1 and not x&R;q,node=self.initial.start(x);assert h=={q}
            return self._initial_wrap(q,node)
        if x&R:
            marker=next(iter(x&R));q=81 if marker==100 else 100
            return {'kind':'setup7','reply':q,'x':sorted(x),'o':sorted(D|{q}),'marker':marker}
        assert d.status(x,D)=='quiet'
        unsafe=[r for r in sorted(R) if d.status(x|{r},D|(R-{r}))!='quiet'];assert len(unsafe)<=1
        q=unsafe[0] if unsafe else 100;a,b=sorted(R-{q})
        return self.counter.dual(x,D|{q},a,b,self.virtual(a,x|{a}),self.virtual(b,x|{b}),q)
    def _postblock(self,x,marker,h):
        mate=81 if marker==43 else 43
        assert self.forced[d.key(x)]['route']=='endpoint_guard' and d.holes(x,D|{100})=={h}
        return {'kind':'postblock','reply':h,'x':sorted(x),'o':sorted(D|{100,h}),
                'marker':marker,'mate':mate,'hole':h}
    def _advance(self,state,xp):
        x,o=d.cells(state['x']),d.cells(state['o']);xx=x|{xp};kind=state['kind']
        if kind=='xy':
            assert state==self._xy_wrap(state['inner']);return self._xy_wrap(self.advance(state['inner'],d.xy(xp)))
        if kind=='setup6':
            assert state==self._start_canonical(x);return self.after_sixth(xx)
        if kind=='initial_guard':
            assert state['inner']['x']==state['x'] and state['inner']['o']==state['o']
            q,child=self.initial.step(state['inner'],xp);return self._initial_wrap(q,child)
        if kind=='early100_policy':
            assert state['inner']['x']==state['x'] and state['inner']['o']==state['o']
            q,child=self.early.step(state['inner'],xp);return self._early_wrap(q,child)
        if kind=='setup7':
            marker=state['marker'];q6=81 if marker==100 else 100
            assert marker in R and state['reply']==q6 and o==D|{q6}
            assert len(x)==6 and F|{marker}<=x and not x&(R-{marker})
            if marker==100:
                q,policy=self.early.reply(xx);return self._early_wrap(q,policy)
            mate=81 if marker==43 else 43
            if xp==mate:
                q,policy=self.small.reply_both(xx);return self.counter.adopt(q,policy)
            h=d.holes(xx,o)
            if h:
                assert len(h)==1;hole=next(iter(h));old=xx-{marker}
                if d.holes(old,D):
                    h0,node=self.initial.start(old);q,child=self.initial.step(node,marker)
                    assert h0==hole and q==q6 and child['x']==sorted(xx) and child['o']==sorted(o|{hole})
                    return self._initial_wrap(hole,child)
                return self._postblock(xx,marker,hole)
            return self.counter.adopt(mate,self.virtual(marker,xx))
        if kind=='postblock':
            marker,mate,h=state['marker'],state['mate'],state['hole']
            assert state==self._postblock(x,marker,h)
            if xp==mate:
                q,policy=self.small.reply_mate(xx);return self.counter.adopt(q,policy)
            virtual_o=D|(R-{marker});assert d.holes(xx,virtual_o)=={h}
            for erased in sorted(x-(F|{marker})):
                shadow=xx-{erased}
                if d.status(shadow,virtual_o)!='quiet':continue
                parent=self.virtual(marker,shadow);q,child=self._policy_step(parent,erased)
                assert q==h and child['x']==sorted(xx) and child['o']==sorted(o|{mate})
                return self.counter.adopt(mate,child)
            raise AssertionError('No quiet exact same-source deletion')
        return self.counter.advance(state,xp)
    def advance(self,state,xp):
        state=deepcopy(state);x,o=d.cells(state['x']),d.cells(state['o'])
        assert len(x)==len(o) and not x&o and not d.won(x) and not d.won(o)
        assert type(xp) is int and xp in BOARD-x-o and not d.won(x|{xp})
        child=self._advance(state,xp);q=child['reply'];assert child['x']==sorted(x|{xp})
        if q is None:assert child['kind']=='DRAW' and child['o']==sorted(o) and x|o|{xp}==BOARD
        else:
            assert type(q) is int and q in BOARD-x-o-{xp} and child['o']==sorted(o|{q})
            assert (child['kind']=='OWIN')==d.won(o|{q})
        return child
    def step(self,state,xp):
        child=self.advance(state,xp);return child['reply'],child
class Family(_SourceBoundFamily):
    def __init__(self,root=None):
        self.root=folder(root);self.receipt=completed_receipt(root);super().__init__()
        self.receipt_pin=meta(self.root/'verified.json')
    def pin_check(self):
        super().pin_check();assert self.receipt_pin==meta(self.root/'verified.json')
    def proof_inputs(self):
        self.pin_check();return {**self.inputs,str((self.root/'verified.json').relative_to(ROOT)):self.receipt_pin}
