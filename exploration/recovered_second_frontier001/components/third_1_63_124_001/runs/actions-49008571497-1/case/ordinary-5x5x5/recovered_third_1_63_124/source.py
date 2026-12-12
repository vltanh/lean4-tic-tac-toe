"""Ordinary post-O3 transport; the completed source state stays opaque."""
if not __debug__:
    raise RuntimeError('Assertions required')
from copy import deepcopy
from pathlib import Path
import sys

HERE=Path(__file__).resolve().parent
ROOT=next(p for p in HERE.parents if (p/'ordinary-5x5x5/FiveCube/Board.lean').is_file())
sys.dont_write_bytecode=True
sys.path.insert(0,str(ROOT/'ordinary-5x5x5'))
from owned124_openings import source as parent
d=parent.d
BOARD=d.BOARD
BASE=frozenset((1,63,124))
BEFORE=frozenset((31,62))
SOURCE_X=frozenset((1,63,120))
SOURCE_BEFORE=frozenset((33,62))
REPLY=93
RANK=(4,1,2,3,0)
M=tuple(25*(4-RANK[p//25])+5*(4-RANK[p//5%5])+RANK[p%5] for p in range(125))
assert set(M)==BOARD and all(M[M[p]]==p for p in BOARD)

def image(raw):return frozenset(M[p] for p in d.cells(raw))
assert image(SOURCE_X)==BASE and image(SOURCE_BEFORE|{91})==BEFORE|{REPLY}
assert {image(line) for line in d.lines()}==set(d.lines())
FORMAT='THIRD163124-OWNED120-TRANSPORT-VERIFIED-V1'

class MissingPriorContract(RuntimeError):pass

def code_inputs():
    paths={HERE/n for n in ('__init__.py','source.py','verify.py')}
    for path in tuple(paths):
        for ancestor in path.parents:
            if ancestor==ROOT:break
            p=ancestor/'__init__.py'
            if p.is_file():paths.add(p)
    return {str(p.relative_to(ROOT)):d.meta(p) for p in sorted(paths)}

def input_pins():
    receipt=parent.completed_receipt()
    assert receipt['complete'] is True and receipt['unresolved']==[]
    pins=parent.proof_inputs()
    paths={**code_inputs(),str((parent.HERE/'verified.json').relative_to(ROOT)):d.meta(parent.HERE/'verified.json')}
    for name,pin in paths.items():
        assert name not in pins or pins[name]==pin
        pins[name]=pin
    return dict(sorted(pins.items()))

def completed_receipt():
    path=HERE/'verified.json'
    if not path.is_file():raise MissingPriorContract('The complete third163124 adapter receipt is required.')
    r=d.read(path)
    assert r['format']==FORMAT and r['complete_actual_third'] is True
    assert r['base_x']==sorted(BASE) and r['before_o2']==sorted(BEFORE) and r['actual_O3']==REPLY
    assert r['actual_X4_bindings']==119 and r['source_payloads_preserved'] is True
    assert r['full_ordinary_plays']==4 and r['actual_only_OWIN'] is True
    assert r['source_x3']==sorted(SOURCE_X) and r['source_before_o2']==sorted(SOURCE_BEFORE)
    assert r['source_O3']==91 and r['motion']==list(M)
    assert r['fourth_reply_counts']=={'0':1,'4':118}
    assert r['zero_fourth_reply_arrivals']==[4] and r['rejection_cases']==7
    assert r['loaded_repository_python_inputs_bound'] is True and r['runtime_restored'] is True
    assert r['whole_second_claimed'] is False and r['whole_first_claimed'] is False
    assert r['empty_board_claimed'] is False and r['lean_formalization_claimed'] is False
    assert r['prior_complete_ordinary_source_is_explicit_premise'] is True
    assert r['prior_source_replayed'] is False and r['proof_inputs']==input_pins()
    return r

def proof_inputs():
    completed_receipt()
    return {**input_pins(),str((HERE/'verified.json').relative_to(ROOT)):d.meta(HERE/'verified.json')}

def wrap(inner,initial=False):
    sx,so=parent.shape(inner)
    x,o=image(sx),image(so)
    assert not x&o and not d.won(x)
    if initial:
        assert inner['kind']=='third' and sx==SOURCE_X and so==SOURCE_BEFORE|{91}
        assert inner['reply']==91 and x==BASE and o==BEFORE|{REPLY}
        q=REPLY
    else:
        q=None if inner['reply'] is None else M[inner['reply']]
    if inner['kind']=='DRAW':
        assert not initial and q is None and x|o==BOARD and len(x)==63 and len(o)==62
        assert not d.won(o)
        kind='DRAW'
    else:
        assert type(q)is int and q in o and len(x)==len(o)
        assert (inner['kind']=='OWIN')==d.won(o)
        kind='OWIN' if d.won(o) else 'delegate'
    return {'kind':kind,'reply':q,'x':sorted(x),'o':sorted(o),
            'initial':initial,'payload':deepcopy(inner)}

class _SourceBoundFamily:
    def __init__(self):
        self.inputs=input_pins()
        self.family=parent.Family()
        assert SOURCE_X in self.family.thirds
        assert self.inputs==input_pins()

    def close(self):self.family.close()

    def pin_check(self):
        self.family.pin_check()
        assert self.inputs==input_pins()
        if hasattr(self,'receipt_pin'):assert self.receipt_pin==d.meta(HERE/'verified.json')

    def proof_inputs(self):
        self.pin_check();pins=dict(self.inputs)
        if hasattr(self,'receipt_pin'):pins[str((HERE/'verified.json').relative_to(ROOT))]=self.receipt_pin
        return pins

    def start(self,raw=BASE,before_o2=BEFORE):
        assert d.cells(raw)==BASE and d.cells(before_o2)==BEFORE
        inner=self.family.start(SOURCE_X)
        node=wrap(inner,True)
        assert node['reply']==REPLY and not d.won(d.cells(node['o']))
        return REPLY,node

    def step(self,node,xp):
        assert node['kind'] not in ('OWIN','DRAW') and type(node['initial'])is bool
        assert node==wrap(node['payload'],node['initial'])
        x,o=d.cells(node['x']),d.cells(node['o'])
        assert type(xp)is int and xp in BOARD-x-o
        xx=x|{xp};assert not d.won(xx)
        if node['initial']:
            assert node['payload']==self.family.start(SOURCE_X)
        child=self.family.advance(deepcopy(node['payload']),M[xp])
        result=wrap(child)
        assert result['payload']==child and d.cells(result['x'])==xx
        q=result['reply']
        if q is None:assert result['kind']=='DRAW' and d.cells(result['o'])==o
        else:
            assert q in BOARD-xx-o and d.cells(result['o'])==o|{q}
            assert (result['kind']=='OWIN')==d.won(o|{q})
            if result['kind']!='OWIN':
                forced=d.holes(xx,o);assert len(forced)<=1 and (not forced or forced=={q})
        return q,result

class Family(_SourceBoundFamily):
    def __init__(self):
        self.receipt=completed_receipt();super().__init__()
        assert self.receipt['proof_inputs']==self.inputs
        self.receipt_pin=d.meta(HERE/'verified.json')
