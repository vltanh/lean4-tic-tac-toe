"""Ordinary shared early91 X6 controller, including every forced initial reply."""
if not __debug__:
    raise RuntimeError('Assertions required')
from pathlib import Path
if __package__:
    from . import source as s
else:
    import source as s
d,p=s.d,s.p
HERE,ROOT,CASE,BOARD,BASE,BEFORE=s.HERE,s.ROOT,s.CASE,s.BOARD,s.BASE,s.BEFORE
FORMAT='SHARED-EARLY91-ORDINARY-X6-VERIFIED-V1'

class MissingOrdinaryContract(RuntimeError):pass

def code_inputs():
    # Used only by the conditional geometry gate; source completion is not inferred.
    pins=p.code_inputs();paths={HERE/n for n in('domains.py','source.py','verify.py','facade_geometry.cpp','controller.py','controller_verify.py')}
    for path in tuple(paths):
        for parent in path.parents:
            if parent==ROOT:break
            init=parent/'__init__.py'
            if init.is_file():paths.add(init)
    pins.update({str(path.relative_to(ROOT)):p.meta(path)for path in paths})
    return dict(sorted(pins.items()))

def input_pins():
    pins=s.proof_inputs()
    for name,value in p.proof_inputs('all_three_actual4').items():
        assert name not in pins or pins[name]==value;pins[name]=value
    for name,value in code_inputs().items():
        assert name not in pins or pins[name]==value;pins[name]=value
    return dict(sorted(pins.items()))

def completed_receipt():
    path=HERE/'controller_verified.json'
    if not path.is_file():raise MissingOrdinaryContract('The complete shared early91 ordinary X6 receipt is missing')
    r=p.read(path)
    assert r['format']==FORMAT and r['complete_ordinary_X6_family']is True
    assert r['base_X']==sorted(BASE)and r['before_O5']==sorted(BEFORE)
    assert r['actual_initial_calls']==260129 and r['actual_winning_X6_rejections']==1
    assert r['actual_forced_X7_calls']==43166 and r['actual_literal_X7_calls']==113
    assert r['native_ordered_X6_X7_bindings']==29394577
    assert r['all_normal_X7_calls_covered_by_completed_pure_selector']is True
    assert r['completed_pure_selector_H7_domain']==7413467
    assert r['all_forced_exchanges_have_identical_final_sets']is True
    assert r['ordinary_actual_OWIN_only']is True and r['full_board_DRAW_only']is True
    assert r['all_provider_payloads_preserved']is True and r['runtime_and_inputs_restored']is True
    assert r['loaded_repository_inputs_bound']is True and r['no_earlier_controller_dependency']is True
    assert r['source_archives_replayed_here']is False and r['whole_opening_claimed']is False
    assert r['ordinary_fixtures']and any(row['result']=='DRAW'for row in r['ordinary_fixtures'])
    assert type(r['max_start_remaining'])is int and 1<=r['max_start_remaining']<=56
    assert r['proof_inputs']==input_pins()
    return r

def proof_inputs():
    completed_receipt();return {**input_pins(),str((HERE/'controller_verified.json').relative_to(ROOT)):p.meta(HERE/'controller_verified.json')}

def wrap(provider,payload,reply):
    assert provider in('selector','literal')and payload['mode']in('pure','book','dispatch','DRAW')
    x,o=d.cells(payload['x']),d.cells(payload['o']);assert not x&o and not d.won(x)
    if payload['mode']=='DRAW':
        assert reply is None and len(x)==63 and len(o)==62 and x|o==BOARD
        mode,remaining='DRAW',0
    else:
        assert len(x)==len(o)and type(reply)is int and reply in o
        mode='OWIN'if d.won(o)else payload['mode'];remaining=0 if mode=='OWIN'else payload['remaining']
    return {'mode':mode,'remaining':remaining,'x':sorted(x),'o':sorted(o),'reply':reply,
            'phase':'source','provider':provider,'payload':payload}

class _SourceBoundFamily:
    """Gate constructor: both pure contracts must already be complete."""
    def __init__(self):
        self.selector=s.Family();self.literal=p.Family('all_three_actual4');self.inputs=input_pins();self.closed=False
        self.max_start_remaining=1+max(self.selector.max_reply_remaining,self.literal.max_reply_remaining)
        self.pin_check()
    def pin_check(self):
        self.selector.pin_check();self.literal.pin_check()
        assert all(p.meta(ROOT/name)==pin for name,pin in self.inputs.items())
    def proof_inputs(self):self.pin_check();return dict(self.inputs)
    def close(self):
        if not self.closed:
            self.pin_check();self.selector.close();self.literal=None;self.closed=True
    def start(self,raw):
        assert not self.closed;x=d.cells(raw);q,phase=d.initial_choice(x);o=BEFORE|{q}
        assert q in BOARD-x-BEFORE and not d.won(o)
        remaining=1+(self.literal.max_reply_remaining if phase=='literal_wait'else self.selector.max_reply_remaining)
        node={'mode':'dispatch','remaining':remaining,'x':sorted(x),'o':sorted(o),'reply':q,'phase':phase}
        assert 1<=remaining<=self.max_start_remaining
        return q,node
    def step(self,node,xp):
        assert not self.closed;x,o=d.cells(node['x']),d.cells(node['o'])
        assert len(x)==len(o)and not x&o and not d.won(x)and not d.won(o)
        assert node['mode']not in('OWIN','DRAW')and type(xp)is int and xp in BOARD-x-o
        xx=x|{xp};assert not d.won(xx)
        if node['phase']!='source':
            q6,phase=d.initial_choice(x)
            assert node==self.start(x)[1]and phase==node['phase']and o==BEFORE|{q6}
            if phase=='literal_wait':
                q,policy=self.literal.reply(xx);provider='literal'
            else:
                selected,q7,policy=self.selector.reply_after_selector(xx);provider='selector'
                if phase=='selector_wait':assert selected==q6;q=q7
                else:
                    assert phase=='forced_wait'and d.holes(x,BEFORE)=={q6}
                    if selected==q6:q=q7
                    else:assert q7==q6;q=selected
                assert policy['x']==sorted(xx)and policy['o']==sorted(o|{q})
        else:
            provider=node['provider'];policy=node['payload'];assert node==wrap(provider,policy,node['reply'])
            q,policy=(self.selector if provider=='selector'else self.literal).step(policy,xp)
        result=wrap(provider,policy,q);assert result['x']==sorted(xx)
        if q is None:assert result['mode']=='DRAW'and result['o']==sorted(o)
        else:
            assert q in BOARD-xx-o and result['o']==sorted(o|{q})
            assert result['mode']=='OWIN'or not d.holes(xx,o|{q})
        if node['remaining']:assert result['remaining']<node['remaining']
        else:assert result['remaining']==0
        return q,result

class Family(_SourceBoundFamily):
    def __init__(self):
        self.receipt=completed_receipt();super().__init__()
        assert self.max_start_remaining==self.receipt['max_start_remaining']
        self.inputs[str((HERE/'controller_verified.json').relative_to(ROOT))]=p.meta(HERE/'controller_verified.json');self.pin_check()
