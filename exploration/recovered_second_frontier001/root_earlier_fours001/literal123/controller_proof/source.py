"""Exact ordinary fifth controller with opaque completed pure continuations."""
if not __debug__:
    raise RuntimeError('Assertions required')
from copy import deepcopy
from pathlib import Path
import sys

HERE = Path(__file__).resolve().parent
ROOT = next(p for p in HERE.parents if (p/'ordinary-5x5x5/FiveCube/Board.lean').is_file())
sys.path.insert(0,str(ROOT))
from exploration.recovered_second_frontier001.root_earlier_fours001.literal123.source_proof import source as s

d, BOARD, BASE, BEFORE = s.d, s.BOARD, s.d.BASE, s.d.BEFORE_O4
runtime, v = s.runtime, s.v
meta, read, encoded, cells = s.meta, s.read, s.encoded, s.cells
FORMAT = 'LITERAL-FORCED123-ORDINARY-FIFTH-COMPLETE-V1'


class MissingComposition(RuntimeError):
    pass


def input_pins():
    pins = s.proof_inputs()
    paths = {HERE/n for n in ('__init__.py','source.py','verify.py')}
    for p in tuple(paths):
        for parent in p.parents:
            if parent == ROOT:
                break
            if (parent/'__init__.py').is_file():
                paths.add(parent/'__init__.py')
    for p in paths:
        name,pin = str(p.relative_to(ROOT)),meta(p)
        assert name not in pins or pins[name] == pin
        pins[name] = pin
    return dict(sorted(pins.items()))


def completed_receipt():
    path = HERE/'verified.json'
    if not path.is_file():
        raise MissingComposition('The complete literal ordinary fifth receipt is missing')
    report = read(path)
    assert report['format']==FORMAT and report['complete_ordinary_fifth'] is True
    assert report['root_X5']==sorted(BASE) and report['before_O4']==sorted(BEFORE) and report['actual_O5']==123
    assert report['sixth_entry_bindings']==115 and report['ordered_seventh_bindings']==12995
    assert report['distinct_H7_source_bindings']=={'main':6441,'intercept4':113}
    assert report['all_source_contracts_complete'] is True and report['opaque_policies_preserved'] is True
    assert report['actual_only_OWIN'] is True and report['full_board_DRAW_only'] is True
    assert report['runtime_restored'] is True and report['all_loaded_repository_python_inputs_bound'] is True
    assert len(report['ordinary_fullplays'])==4
    assert all(p['terminal'] in ('DRAW','OWIN') for p in report['ordinary_fullplays'])
    assert report['empty_board_claimed'] is False and report['proof_inputs']==input_pins()
    return report


def proof_inputs():
    completed_receipt()
    return {**input_pins(),str((HERE/'verified.json').relative_to(ROOT)):meta(HERE/'verified.json')}


def waiting(kind,q,x,o,**extra):
    assert len(x)==len(o) and not x&o and not d.g.won(x)
    if d.g.won(o):
        return {'kind':'OWIN','reply':q,'x':sorted(x),'o':sorted(o)}
    return {'kind':kind,'reply':q,'x':sorted(x),'o':sorted(o),**extra}


class _SourceBoundFamily:
    """Private constructor for the complete composition gate."""
    def __init__(self):
        self.sources = {name:s.Family(name) for name in s.FRAMES}
        self.inputs = input_pins()
        self.pin_check()

    def pin_check(self):
        for provider in self.sources.values():
            provider.pin_check()
        assert all(meta(ROOT/n)==pin for n,pin in self.inputs.items())

    def proof_inputs(self):
        return dict(self.inputs)

    def close(self):
        for provider in self.sources.values():
            provider.close()
        self.pin_check()

    def start(self,x5,before_o4):
        x,o = cells(x5),cells(before_o4)
        assert x==BASE and o==BEFORE and d.g.holes(x,o)=={123}
        return 123,waiting('await_sixth',123,x,d.O5)

    def adopt(self,name,q,policy):
        assert name in self.sources and policy['mode'] in ('pure','DRAW') and policy['remaining']==0
        x,o = cells(policy['x']),cells(policy['o'])
        assert not x&o and not d.g.won(x)
        if q is None:
            assert policy['mode']=='DRAW' and x|o==BOARD and len(x)==63 and len(o)==62 and not d.g.won(o)
            return {'kind':'DRAW','reply':None,'x':sorted(x),'o':sorted(o)}
        assert type(q) is int and q in o and policy['mode']=='pure'
        return waiting('source',q,x,o,frame=name,policy=deepcopy(policy))

    def step(self,state,xp):
        state = deepcopy(state)
        x,o = cells(state['x']),cells(state['o'])
        assert len(x)==len(o) and not x&o and not d.g.won(x) and not d.g.won(o)
        assert state['kind'] not in ('DRAW','OWIN') and type(xp) is int and xp in BOARD-x-o
        xx = x | {xp}
        assert not d.g.won(xx)
        if state['kind']=='await_sixth':
            assert state==self.start(BASE,BEFORE)[1]
            q,name = (120,'intercept4') if xp==4 else (4,'main')
            assert not d.g.holes(xx,o)
            child = waiting('await_seventh',q,xx,o | {q},frame=name)
        elif state['kind']=='await_seventh':
            assert set(state)=={'kind','reply','x','o','frame'} and len(x)==6
            name = state['frame']
            base,before,degree,total = d.FRAMES[name]
            assert base<=x and o==before
            q,policy = self.sources[name].reply(xx)
            child = self.adopt(name,q,policy)
        else:
            assert state['kind']=='source' and set(state)=={'kind','reply','x','o','frame','policy'}
            name,policy = state['frame'],state['policy']
            assert name in self.sources and policy['x']==sorted(x) and policy['o']==sorted(o)
            assert policy['mode']=='pure' and policy['remaining']==0
            q,policy = self.sources[name].step(policy,xp)
            child = self.adopt(name,q,policy)
        assert child['x']==sorted(xx) and child['reply']==q
        if q is None:
            assert child['kind']=='DRAW' and child['o']==sorted(o) and xx|o==BOARD
        else:
            assert type(q) is int and q in BOARD-xx-o and child['o']==sorted(o | {q})
            assert (child['kind']=='OWIN') == d.g.won(o | {q})
            if child['kind']!='OWIN':
                holes = d.g.holes(xx,o)
                assert len(holes)<=1 and (not holes or holes=={q})
        return q,child


class Family(_SourceBoundFamily):
    def __init__(self):
        self.receipt = completed_receipt()
        super().__init__()
        self.inputs[str((HERE/'verified.json').relative_to(ROOT))] = meta(HERE/'verified.json')
        self.pin_check()
