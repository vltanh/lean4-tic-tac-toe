"""Exact ordinary continuation after early91; no earlier-second claim."""
if not __debug__: raise RuntimeError('Assertions required')
from pathlib import Path
from copy import deepcopy
import sys
HERE=Path(__file__).resolve().parent
sys.dont_write_bytecode=True
if __package__:
    from ..source_proof import source as s
else:
    ROOT=next(p for p in HERE.parents if (p/'ordinary-5x5x5/FiveCube/Board.lean').is_file())
    sys.path.insert(0,str(ROOT))
    from exploration.recovered_second_frontier001.b30.adversarial.early91.source_proof import source as s
d=s.d;ROOT,CASE,BOARD=d.ROOT,d.CASE,d.BOARD
BASE,BEFORE=d.B,d.O5
FORMAT='B30-EARLY91-ORDINARY-VERIFIED-V1'

def motion(p,flip=False):
    assert type(p)is int and p in BOARD
    return 25*(p//5%5)+5*(p//25)+p%5 if flip else p
def image(raw,flip=False):return frozenset(motion(p,flip) for p in raw)
assert image(BASE,True)==BASE and image(BEFORE,True)==BEFORE
assert image(d.H,True)==d.H and motion(24,True)==104
assert {image(e,True) for e in d.LINES}==set(d.LINES)

def initial(raw):
    x=d.cells(raw);assert len(x)==6 and BASE<=x and not x&BEFORE and not d.won(x)
    hs=d.holes(x,BEFORE);assert len(hs)<=1
    if hs:
        h,=hs;assert h in d.H and x==BASE|(d.H-{h})
        return h,'force_choice',False,'force'+str(h)
    if 24 not in x:return 24,'main',False,'main24'
    if 104 not in x:return 104,'main',True,'main24'
    assert x==BASE|{24,104}
    return 20,'corner',False,'corner'

def code_inputs():
    paths={HERE/n for n in ('__init__.py','controller.py','verify.py')}
    for p in tuple(paths):
        for parent in p.parents:
            if parent==ROOT:break
            if (parent/'__init__.py').is_file():paths.add(parent/'__init__.py')
    return {str(p.relative_to(ROOT)):s.meta(p) for p in sorted(paths)}

def input_pins():
    pins=code_inputs()
    for name in d.NAMES:
        for path,pin in s.proof_inputs(name).items():
            assert path not in pins or pins[path]==pin
            pins[path]=pin
    return dict(sorted(pins.items()))

def completed_receipt():
    path=HERE/'verified.json'
    if not path.is_file():raise s.MissingSourceContract('Complete early91 ordinary receipt missing.')
    r=s.read(path)
    assert r['format']==FORMAT and r['complete_ordinary_family'] is True
    assert r['base_x']==sorted(BASE) and r['before_o5']==sorted(BEFORE)
    assert r['initial_X6']==6670 and r['X7_histories']==753710
    assert r['actual_X7_calls']==753710 and r['distinct_pending_X7']==339 and r['actual_X8_calls']==37629
    assert r['all_source_handoffs_bound'] is True and r['all_forced_arrivals_blocked'] is True
    assert r['XY_preserves_all_lines'] is True and r['actual_only_OWIN'] is True
    assert r['full_board_DRAW_tested'] is True
    assert r['source_and_runtime_pins_restored'] is True
    assert r['loaded_repository_python_inputs_bound'] is True
    assert r['nested_exception_runtime_restored'] is True
    assert r['no_whole_second_claim'] is True and r['proof_inputs']==input_pins()
    return r

def proof_inputs():
    completed_receipt()
    return {**input_pins(),str((HERE/'verified.json').relative_to(ROOT)):s.meta(HERE/'verified.json')}

class _CheckingFamily:
    def __init__(self):
        self.families={name:s.Family(name) for name in d.NAMES}
        self.inputs=input_pins()
        self.max_remaining={name:f.max_reply_remaining for name,f in self.families.items()}
        self.maximum_handoff_round=max(7+self.max_remaining[n] for n in ('corner','main24'))
        self.maximum_handoff_round=max(self.maximum_handoff_round,*[8+self.max_remaining['force'+str(h)] for h in d.H])

    def pin_check(self):
        for f in self.families.values():f.pin_check()
        assert self.inputs==input_pins()

    def _pending(self,x,o,kind,name,flip):
        if kind=='main':remaining=max(1+self.max_remaining['main24'],2+max(self.max_remaining['force'+str(h)] for h in d.H))
        elif kind=='force_choice':remaining=2+self.max_remaining[name]
        else:remaining=1+self.max_remaining[name]
        return {'kind':kind,'frame':name,'flip':flip,'x':sorted(x),'o':sorted(o),'remaining':remaining}

    def _adopt(self,name,flip,policy):
        x,o=image(d.cells(policy['x']),flip),image(d.cells(policy['o']),flip)
        assert len(x)==len(o) and not x&o and not d.won(x)
        if d.won(o):return {'kind':'OWIN','remaining':0,'x':sorted(x),'o':sorted(o)}
        assert policy['mode'] in ('pure','book')
        return {'kind':'source','frame':name,'flip':flip,'policy':deepcopy(policy),
                'x':sorted(x),'o':sorted(o),'remaining':policy['remaining']}

    def start(self,raw):
        x=d.cells(raw);q,kind,flip,name=initial(x);o=BEFORE|{q}
        assert q in BOARD-x-BEFORE and not d.won(o)
        return q,self._pending(x,o,kind,name,flip)

    def step(self,state,xp):
        state=deepcopy(state);x,o=d.cells(state['x']),d.cells(state['o'])
        assert len(x)==len(o) and not x&o and not d.won(x) and not d.won(o)
        assert type(xp)is int and xp in BOARD-x-o
        xx=x|{xp};assert not d.won(xx)
        kind,name,flip=state['kind'],state['frame'],state['flip']
        assert type(flip)is bool
        if kind=='source':
            p=state['policy']
            assert image(d.cells(p['x']),flip)==x and image(d.cells(p['o']),flip)==o
            assert state['remaining']==p['remaining']
            q,child=self.families[name].step(p,motion(xp,flip))
            if q is None:
                assert child['mode']=='DRAW' and xx|o==BOARD
                return None,{'kind':'DRAW','remaining':0,'x':sorted(xx),'o':sorted(o)}
            q=motion(q,flip);result=self._adopt(name,flip,child)
        elif kind=='force_choice':
            h=int(name[5:]);assert name in self.families and x==BASE|(d.H-{h}) and o==BEFORE|{h}
            assert not d.holes(xx,o)
            q=24 if 24 not in xx else 104
            assert q in BOARD-xx-o
            result=self._pending(xx,o|{q},'force',name,q==104)
        elif kind=='main':
            cx=image(xx,flip);assert image(o,flip)==BEFORE|{24} and BASE<=cx
            if len(cx&d.H)==2:
                h,=d.H-cx;assert d.holes(cx,BEFORE|{24})=={h}
                q=motion(h,flip);result=self._pending(xx,o|{q},'force','force'+str(h),flip)
            else:
                assert len(cx&d.H)<2
                cq,child=self.families['main24'].reply(cx)
                q=motion(cq,flip);result=self._adopt('main24',flip,child)
        else:
            assert kind in ('corner','force')
            f=self.families[name];assert image(o,flip)==f.BEFORE
            cx=image(xx,flip);assert f.BASE<=cx
            cq,child=f.reply(cx);q=motion(cq,flip);result=self._adopt(name,flip,child)
        assert q in BOARD-xx-o and result['x']==sorted(xx) and result['o']==sorted(o|{q})
        holes=d.holes(xx,o);assert len(holes)<=1 and (not holes or holes=={q})
        if state['remaining']>0:assert result['remaining']<state['remaining']
        if d.won(o|{q}):assert result['kind']=='OWIN'
        return q,result

class Family(_CheckingFamily):
    def __init__(self):
        self.receipt=completed_receipt();super().__init__()
        assert self.receipt['maximum_pure_handoff_round']==self.maximum_handoff_round
        self.receipt_pin=s.meta(HERE/'verified.json')
    def pin_check(self):
        super().pin_check();assert self.receipt_pin==s.meta(HERE/'verified.json')
    def proof_inputs(self):
        self.pin_check()
        return {**self.inputs,str((HERE/'verified.json').relative_to(ROOT)):self.receipt_pin}
