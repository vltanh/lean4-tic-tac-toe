"""Fail-closed ordinary transport; parent states are never rewritten."""
if not __debug__:
    raise RuntimeError('Assertions must remain enabled')
from copy import deepcopy
import gc
import importlib
from pathlib import Path
import sys
if __package__:from . import domains as d
else:import domains as d
sys.dont_write_bytecode=True
sys.path.insert(0,str(d.ROOT))
PARENT='exploration.recovered_second_frontier001.b30.root_opening30.strategy'
parent=importlib.import_module(PARENT)
assert Path(parent.__file__).resolve()==d.ROOT/(PARENT.replace('.','/')+'.py')
HERE,ROOT,CASE,BOARD=d.HERE,d.ROOT,d.CASE,d.BOARD
X2,O1,O2=d.X2,d.O1,d.O2
FORMAT='SECOND94-ORDINARY-M12-TRANSPORT-VERIFIED-V1'


class MissingSourceContract(RuntimeError):pass


def checked(pins):
    assert isinstance(pins,dict) and pins
    for name,pin in pins.items():
        path=(ROOT/name).resolve()
        assert path.is_relative_to(ROOT) and str(path.relative_to(ROOT))==name
        assert d.meta(path)==pin,('Changed proof input',name)
    return pins


def merge(*parts):
    result={}
    for pins in parts:
        for name,pin in checked(pins).items():
            assert name not in result or result[name]==pin
            result[name]=pin
    return dict(sorted(result.items()))


def code_inputs():
    paths={HERE/name for name in ('__init__.py','domains.py','source.py','verify.py')}
    for path in tuple(paths):
        for ancestor in path.parents:
            if ancestor==ROOT:break
            init=ancestor/'__init__.py'
            if init.is_file():paths.add(init)
    return {str(path.relative_to(ROOT)):d.meta(path) for path in sorted(paths)}


def _parent_shape(record):
    assert record['complete_second_position'] is True
    assert record['root_X2']==sorted(d.PARENT_X2) and record['root_O2']==sorted(d.PARENT_O2)
    assert record['third_entry_bindings']==121 and record['fourth_interface_bindings']==14399
    assert parent.d.X2==d.PARENT_X2 and parent.d.O2==d.PARENT_O2
    assert set(parent.d.LINES)==set(d.LINES)


def parent_contract():
    path=parent.HERE/'verified.json'
    if not path.is_file():raise MissingSourceContract('The complete ordinary second30 parent receipt is missing.')
    before=d.meta(path);record=parent.completed_receipt();assert d.meta(path)==before
    _parent_shape(record)
    return record,merge(record['proof_inputs'],{str(path.relative_to(ROOT)):before})


def input_pins():
    _,pins=parent_contract()
    return merge(code_inputs(),pins)


def completed_receipt():
    path=HERE/'verified.json'
    if not path.is_file():raise MissingSourceContract('The completed second94 transport receipt is missing.')
    r=d.read(path)
    assert r['format']==FORMAT and r['complete_second_position'] is True
    assert r['root_X2']==[1,94] and r['root_O2']==[62,91] and r['actual_O2']==91
    assert r['parent_complete_second_position'] is True
    assert r['third_entry_bindings']==121 and r['fourth_interface_bindings']==14399
    assert r['all_109_lines_preserved'] is True and r['motion_involution'] is True
    assert r['opaque_parent_states_preserved'] is True and r['actual_OWIN_only'] is True
    assert r['full_board_DRAW_only'] is True and r['full_board_DRAW_played'] is True
    assert r['paired_fullplays']>=6 and len(r['fullplays'])==r['paired_fullplays']
    assert r['runtime_restored'] is True and r['loaded_repository_python_inputs_bound'] is True
    assert r['unresolved']==[] and r['source_archives_replayed'] is False
    assert r['complete_first_position_claimed'] is False and r['empty_board_claimed'] is False
    assert r['fixed_O2_33_62_third_inventory_enlarged'] is False
    assert r['proof_inputs']==input_pins()
    return r


def proof_inputs():
    completed_receipt()
    return {**input_pins(),str((HERE/'verified.json').relative_to(ROOT)):d.meta(HERE/'verified.json')}


def shape(node):
    assert isinstance(node,dict) and set(node)=={'kind','reply','x','o','inner'}
    x,o=d.cells(node['x']),d.cells(node['o']);inner=node['inner']
    ix,io=parent.shape(inner)
    assert d.image(ix)==x and d.image(io)==o and d.X2<=x and d.O2<=o
    assert not x&o and not d.won(x)
    q=None if inner['reply'] is None else d.M[inner['reply']]
    assert node['reply']==q
    kind=inner['kind'] if inner['kind'] in ('OWIN','DRAW') else 'transport'
    assert node['kind']==kind
    if kind=='DRAW':
        assert q is None and x|o==BOARD and len(x)==63 and len(o)==62 and not d.won(o)
    else:
        assert type(q)is int and q in o and len(x)==len(o)
        assert (kind=='OWIN')==d.won(o)
    return x,o


def wrap(inner):
    parent.shape(inner)
    result={'kind':inner['kind'] if inner['kind'] in ('OWIN','DRAW') else 'transport',
            'reply':None if inner['reply'] is None else d.M[inner['reply']],
            'x':sorted(d.image(inner['x'])),'o':sorted(d.image(inner['o'])),
            'inner':deepcopy(inner)}
    shape(result)
    return result


class _ParentBoundFamily:
    """Full-gate entry point: the parent always uses its completed constructor."""
    def __init__(self):
        # No incomplete-parent injection or constructor bypass exists.
        if not (parent.HERE/'verified.json').is_file():
            raise MissingSourceContract('The complete ordinary second30 parent receipt is missing.')
        self.parent=parent.Family()
        _parent_shape(self.parent.receipt)
        self.inputs=merge(code_inputs(),self.parent.proof_inputs())
    def close(self):
        if self.parent is not None:self.parent.close();self.parent=None
        gc.collect()
    def pin_check(self):
        checked(self.inputs)
        if self.parent is not None:self.parent.pin_check()
        if hasattr(self,'receipt_pin'):assert d.meta(HERE/'verified.json')==self.receipt_pin
    def proof_inputs(self):
        self.pin_check()
        return {**self.inputs,**({str((HERE/'verified.json').relative_to(ROOT)):self.receipt_pin}
                                 if hasattr(self,'receipt_pin') else {})}
    def start(self,x2=d.X2):
        assert d.cells(x2,2)==d.X2 and self.parent is not None
        result=wrap(self.parent.start())
        assert shape(result)==(d.X2,d.O2) and result['reply']==91
        return result
    def advance(self,node,xp):
        assert self.parent is not None
        node=deepcopy(node);x,o=shape(node)
        assert node['kind']=='transport' and type(xp)is int and xp in BOARD-x-o
        xx=x|{xp};assert not d.won(xx)
        child=self.parent.advance(node['inner'],d.M[xp]);result=wrap(child)
        xxx,oo=shape(result);assert xxx==xx
        q=result['reply']
        if q is None:assert result['kind']=='DRAW' and oo==o and xx|o==BOARD
        else:
            assert q in BOARD-xx-o and oo==o|{q}
            if result['kind']!='OWIN':assert not d.holes(xx,oo)
        return result
    def step(self,node,xp):
        result=self.advance(node,xp)
        return result['reply'],result


class Family(_ParentBoundFamily):
    def __init__(self):
        self.receipt=completed_receipt();super().__init__()
        assert self.receipt['proof_inputs']==self.inputs
        self.receipt_pin=d.meta(HERE/'verified.json')
