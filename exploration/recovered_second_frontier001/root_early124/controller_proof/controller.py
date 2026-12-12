"""Actual early124 controller over completed source contracts only."""
if not __debug__:raise RuntimeError('Assertions required')
from copy import deepcopy
from pathlib import Path
import gc,json,sys
if __package__:from . import domains as d
else:import domains as d
HERE,ROOT,CASE,BOARD=d.HERE,d.ROOT,d.CASE,d.BOARD
BASE,BEFORE=d.B,d.O4
sys.path.insert(0,str(ROOT))
from exploration.recovered_second_frontier001.root_early124.source_proof import source as tables
from exploration.recovered_second_frontier001.root_early124.guards import source as guards
from exploration.recovered_second_frontier001.adversarial.early124_inner_reuse import source as inner
from exploration.recovered_second_frontier001.adversarial import large_sources as large
runtime,v=large.runtime,large.v
FORMAT='SECOND123-EARLY124-CONTROLLER-VERIFIED-V1'

class MissingSourceContract(RuntimeError):pass

def code_inputs():
    paths={HERE/n for n in ('__init__.py','domains.py','controller.py','routing.cpp','verify.py')}
    for path in tuple(paths):
        for parent in path.parents:
            if parent==ROOT:break
            q=parent/'__init__.py'
            if q.is_file():paths.add(q)
    return {str(p.relative_to(ROOT)):d.meta(p)for p in sorted(paths)}

def source_contracts():
    reports={name:tables.completed_receipt(name)for name in tables.d.SPECS}
    guard=guards.completed_receipt();old=inner.completed_receipt();large_contract=large.source_contracts()
    return {'frames':{name:{'raw':r['raw_positions'],'nonwinning':r['nonwinning_positions'],
                           'max_reply_remaining':r['max_reply_remaining']}for name,r in reports.items()},
            'late_guards':guard['positions'],'ordinary_inner_domain':old['geometry']['source_domain_bindings'],
            'legacy_large_sources':large_contract,
            'no_legacy_source_archives_replayed_here':True}

def input_pins():
    source_contracts();pins=code_inputs()
    for more in (tables.proof_inputs(),guards.proof_inputs(),inner.proof_inputs(),large.proof_inputs()):
        for key,pin in more.items():assert key not in pins or pins[key]==pin;pins[key]=pin
    return dict(sorted(pins.items()))

def completed_receipt(root=None):
    path=(Path(root)if root is not None else HERE)/'verified.json'
    if not path.is_file():raise MissingSourceContract('Complete early124 ordinary-controller receipt missing.')
    report=tables.read(path)
    assert report['format']==FORMAT and report['complete_ordinary_family']is True
    assert report['initial_x4_roots']==118 and report['unordered_x5_roots']==6903
    assert report['x5_x6_histories']==793845 and report['ordered_x4_x5_histories']==13806
    assert report['independent_native_geometry_matches']is True and report['all_source_bindings_checked']is True
    assert report['runtime_restored']is True and report['loaded_repository_python_inputs_bound']is True
    assert report['actual_terminal_only']is True and report['source_contracts']==source_contracts()
    assert report['proof_inputs']==input_pins() and report['second_opening_claim']is False
    return report

def proof_inputs(root=None):
    root=Path(root)if root is not None else HERE;completed_receipt(root)
    return {**input_pins(),str((root/'verified.json').relative_to(ROOT)):d.meta(root/'verified.json')}

def wait(mode,x,o,**extra):
    x,o=d.cells(x),d.cells(o)
    assert len(x)==len(o)and not x&o and not d.won(x)and not d.won(o)
    return {'mode':mode,'x':sorted(x),'o':sorted(o),**extra}

def win(x,o,q):
    assert q in BOARD-x-o and not d.won(x)and d.won(o|{q})
    return q,{'mode':'OWIN','x':sorted(x),'o':sorted(o|{q})}

class _SourceBoundFamily:
    def __init__(self):
        self.inputs=input_pins();self.frames={};self._large=None;self._inner=None;self._guards=None
        self.first=d.first_blocks();self.late=d.late_blocks()
    def pin_check(self):
        assert self.inputs==input_pins()
        for family in self.frames.values():family.pin_check()
        for family in (self._large,self._inner,self._guards):
            if family is not None:family.pin_check()
    def proof_inputs(self):self.pin_check();return self.inputs.copy()
    def close(self):
        self.frames.clear()
        if self._large is not None:self._large.close();self._large=None
        if self._inner is not None:self._inner.close();self._inner=None
        self._guards=None;gc.collect()
    def provider(self,kind,name=None):
        if kind=='frame':
            if name not in self.frames:self.frames[name]=tables.Family(name)
            return self.frames[name]
        if kind=='inner':
            if self._inner is None:self._inner=inner.Family()
            return self._inner
        if kind=='large':
            if self._large is None:self._large=large.Family()
            return self._large
        assert kind=='guard'
        if self._guards is None:self._guards=guards.Family()
        return self._guards
    def adopt(self,x,before,q,payload,kind,frame=None,corner=False):
        motion=d.CORNER_MOTION if corner else d.IDENTITY
        px,po=d.image(d.cells(payload['x']),motion),d.image(d.cells(payload['o']),motion)
        assert px==x and not d.won(x)
        if q is None:
            assert payload['mode']=='DRAW'and po==before and x|po==BOARD and len(x)==63 and len(po)==62
            return None,{'mode':'DRAW','x':sorted(x),'o':sorted(po)}
        assert type(q)is int and q in BOARD-x-before and po==before|{q}
        if d.won(po):return q,{'mode':'OWIN','x':sorted(x),'o':sorted(po)}
        assert payload['mode']in('pure','book','dispatch')
        state=wait('source',x,po,provider=kind,payload=deepcopy(payload),corner=corner)
        if frame is not None:state['frame']=frame
        return q,state
    def table_answer(self,name,x,before,corner=False,required=None,actual=None):
        motion=d.CORNER_MOTION if corner else d.IDENTITY
        cx,co=d.image(x,motion),d.image(before,motion)
        family=self.provider('inner'if name=='early91_main'else'frame',name)
        expected=inner.BEFORE if name=='early91_main'else family.frame.before
        # A retimed source sees its own before-O set, not the actual order.
        source_before=expected
        assert not cx&source_before
        if required is not None:assert d.holes(cx,source_before)=={motion[required]}
        if actual is None:assert co==source_before
        q,payload=family.reply(cx,required=None if required is None else motion[required])if name=='early91_main'else family.reply(cx)
        if required is not None:assert q==motion[required]
        answer=motion[q]if actual is None else actual
        return self.adopt(x,before,answer,payload,'inner'if name=='early91_main'else'frame',None if name=='early91_main'else name,corner)
    def normal_answer(self,x,before,required=None,actual=None):
        family=self.provider('large');q,payload=family.find_transported('universal',x,d.Q,d.NORMAL_MOTION,required)
        return self.adopt(x,before,q if actual is None else actual,payload,'large')
    def guard_answer(self,x,before):
        q,payload=self.provider('guard').reply(x,before)
        return self.adopt(x,before,q,payload,'guard')
    def after_four(self,x4):
        x=d.cells(x4,4);assert d.B<=x and not x&d.O4
        return wait('await_five',x,d.O4)
    def start(self,x5):
        x=d.cells(x5,5);assert d.B<=x and not x&d.O4 and not d.won(x)
        q=(34 if 64 in x else 64)if 4 in x else 4
        assert q in BOARD-x-d.O4
        return q,wait('await_six',x,d.O4|{q})
    def normal_seven(self,x):
        assert len(x)==7 and d.A<=x and not x&d.N6 and not d.won(x)
        hs=d.holes(x,d.N6);assert len(hs)<=1
        if 93 in x:return self.table_answer('late93',x,d.N6)
        if not hs or hs=={93}:
            assert not d.holes(x,d.Q)
            return 93,wait('normal_wait',x,d.Q)
        h,=hs;assert self.late[tuple(sorted(x))]==h
        return h,wait('late_wait',x,d.N6|{h},hole=h)
    def step(self,node,xp):
        x,o=d.cells(node['x']),d.cells(node['o'])
        assert len(x)==len(o)and not x&o and not d.won(x)and not d.won(o)
        assert type(xp)is int and xp in BOARD-x-o
        xx=x|{xp};assert not d.won(xx);mode=node['mode']
        if mode=='source':
            motion=d.CORNER_MOTION if node['corner']else d.IDENTITY
            payload=node['payload'];assert d.image(d.cells(payload['x']),motion)==x and d.image(d.cells(payload['o']),motion)==o
            q,child=self.provider(node['provider'],node.get('frame')).step(deepcopy(payload),motion[xp])
            return self.adopt(xx,o,None if q is None else motion[q],child,node['provider'],node.get('frame'),node['corner'])
        if mode=='await_five':assert o==d.O4 and d.B<=x;return self.start(xx)
        if mode=='await_six':
            assert len(x)==5 and d.B<=x
            if o==d.O5:
                hs=d.holes(xx,o);assert len(hs)<=1
                if hs:
                    h,=hs;assert self.first[tuple(sorted(xx))]==h
                    return h,wait('first_block',xx,o|{h},hole=h)
                if 91 not in xx:return 91,wait('normal_counter',xx,d.N6)
                if 93 not in xx:return 93,wait('table',xx,o|{93},frame='early91_main')
                q=33 if 63 in xx else 63
                return q,wait('carrier63'if q==33 else'carrier_main',xx,o|{q})
            if o==d.O4|{64}:
                if 91 not in xx:return 91,wait('table',xx,o|{91},frame='early4_main')
                if 93 not in xx:return 93,wait('table',xx,o|{93},frame='early4_91')
                assert xx==d.D|{91,93};return 63,wait('carrier4',xx,o|{63})
            assert o==d.O4|{34}and d.D|{64}<=x
            if 93 not in xx:return 93,wait('table',xx,o|{93},frame='early4_64')
            assert xx==d.D|{64,93};return 91,wait('corner4',xx,o|{91})
        if mode=='table':return self.table_answer(node['frame'],xx,o,node.get('corner',False))
        if mode=='normal_counter':
            assert o==d.N6
            return self.normal_seven(xx)if 33 in xx else win(xx,o,33)
        if mode=='normal_wait':assert o==d.Q;return self.normal_answer(xx,o)
        if mode=='late_wait':
            h=node['hole'];assert self.late[tuple(sorted(x))]==h and o==d.N6|{h}
            return self.guard_answer(xx,o)if xp==93 else self.normal_answer(xx,o,h,93)
        if mode=='first_block':
            h=node['hole'];assert self.first[tuple(sorted(x))]==h and o==d.O5|{h}
            if h in(3,33,63,93):
                if xp!=91:
                    if h==33:return win(xx,o,91)
                    if h==93:return 91,wait('normal_wait',xx,d.Q)
                    return self.table_answer('late93',xx,o,required=h,actual=91)
                if h==93:return self.table_answer('early91_main',xx,o)
                if h==3:return self.table_answer('first_h3_collision',xx,o)
                label='early91_axis_main'if h==63 else'early91_axis63'
                return 92,wait('table',xx,o|{92},frame=label)
            if xp==91:return self.table_answer('early91_main',xx,o,required=h,actual=93)
            return 91,wait('late_wait'if xp==33 else'first_counter',xx,o|{91},hole=h)
        if mode=='first_counter':
            h=node['hole'];assert o==d.N6|{h}and 33 not in x
            if xp!=33:return win(xx,o,33)
            if 93 in x:return self.guard_answer(xx,o)
            return self.normal_answer(xx,o,h,93)
        if mode=='carrier_main':
            assert o==d.O5|{63}and d.C<=xx
            q=next(p for p in(92,90,94)if p not in xx|o);label={92:'early91_axis_main',90:'early91_axis92',94:'early91_axis9290'}[q]
            return q,wait('table',xx,o|{q},frame=label)
        if mode in('carrier63','carrier4'):
            if mode=='carrier63':assert o==d.O5|{33}and d.C|{63}<=xx;labels=('early91_axis63','early91_axis6392')
            else:assert x==d.D|{91,93}and o==d.O4|{64,63};labels=('early4_9193_axis','early4_9193_axis92')
            q=92 if 92 not in xx else 90
            return q,wait('table',xx,o|{q},frame=labels[q==90])
        assert mode=='corner4'and x==d.D|{64,93}and o==d.O4|{34,91}
        q=104 if 104 not in xx else 24
        return q,wait('table',xx,o|{q},frame='early4_64_93_h8',corner=q==24)

class Family(_SourceBoundFamily):
    def __init__(self,root=None):
        self.root=Path(root)if root is not None else HERE;self.receipt=completed_receipt(self.root)
        self.receipt_pin=d.meta(self.root/'verified.json');super().__init__()
    def pin_check(self):super().pin_check();assert self.receipt_pin==d.meta(self.root/'verified.json')
    def proof_inputs(self):self.pin_check();return {**self.inputs,str((self.root/'verified.json').relative_to(ROOT)):self.receipt_pin}
