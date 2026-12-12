"""Actual third transport from the completed second123 ordinary strategy."""
if not __debug__:
    raise RuntimeError('Assertions required')
from copy import deepcopy
from pathlib import Path
import sys
from . import domains as d

HERE,ROOT,BOARD = d.HERE,d.ROOT,d.BOARD
sys.path.insert(0,str(ROOT))
from exploration.recovered_second_frontier001.root_opening123 import strategy as parent
FORMAT='SECOND123-COMPLETED-INVENTORY-TRANSPORT-V1'

class MissingComposition(RuntimeError):pass

def checked(pins):
    assert isinstance(pins,dict) and pins
    for name,pin in pins.items():
        path=(ROOT/name).resolve()
        assert path.is_relative_to(ROOT) and str(path.relative_to(ROOT))==name
        assert d.meta(path)==pin,('Changed inventory premise',name)
    return pins

def merge(*maps):
    result={}
    for pins in maps:
        for name,pin in pins.items():
            assert name not in result or result[name]==pin
            result[name]=pin
    return dict(sorted(result.items()))

def code_inputs():
    paths={HERE/name for name in ('__init__.py','domains.py','source.py','verify.py','geometry.json')}
    for path in tuple(paths):
        for ancestor in path.parents:
            if ancestor==ROOT:break
            init=ancestor/'__init__.py'
            if init.is_file():paths.add(init)
    return {str(p.relative_to(ROOT)):d.meta(p) for p in sorted(paths)}

def input_pins():
    # Both actual adapters and their entire input closures must be complete.
    parent.completed_receipt()
    d.prior_inventory()
    prior=[d.read(p)['proof_inputs'] for p in (d.LIFTS,d.THIRD,d.SECONDS)]
    explicit={str(p.relative_to(ROOT)):d.meta(p) for p in d.prior_paths()}
    result=merge(*prior,parent.proof_inputs(),explicit,code_inputs())
    return checked(result)

def completed_receipt():
    path=HERE/'verified.json'
    if not path.is_file():raise MissingComposition('Completed inventory/transport receipt is missing.')
    report=d.read(path)
    assert report['format']==FORMAT and report['complete_inventory_union'] is True
    assert report['complete_new_third_transport'] is True
    assert report['prior_thirds']==545 and report['new_thirds']==109 and report['thirds']==654
    assert report['third_entry_bindings']==109 and report['fourth_interface_bindings']==12971
    assert report['second_entry_bindings']==121 and report['new_second_choices']==[123]
    assert report['known_second_choices']==[0,4,37,57,67,87,120,121,123,124]
    assert report['geometry']==d.census()[1] and report['proof_inputs']==input_pins()
    assert report['actual_terminal_only'] is True and report['opaque_source_policies_preserved'] is True
    assert report['loaded_repository_python_inputs_bound'] is True
    assert report['complete_first_position_claimed'] is False and report['empty_board_claimed'] is False
    return report

def proof_inputs():
    completed_receipt()
    return {**input_pins(),str((HERE/'verified.json').relative_to(ROOT)):d.meta(HERE/'verified.json')}

def shape(node):
    x,o=d.cells(node['x']),d.cells(node['o']);q=node['reply']
    assert 1 in x and d.ACTUAL_O2<=o and not x&o and not d.won(x)
    if node['kind']=='DRAW':
        assert q is None and x|o==BOARD and len(x)==63 and len(o)==62 and not d.won(o)
    else:
        assert len(x)==len(o) and type(q) is int and q in o
        assert (node['kind']=='OWIN')==d.won(o)
    return x,o

class _PremiseBoundFamily:
    """Gate-only boundary; the whole second source is still mandatory."""
    def __init__(self):
        self.inputs=input_pins();self.routes,_=d.census();self.group=d.motions()
        self.parent=parent.Family()
        self.inverse={i:tuple(m.index(p) for p in BOARD) for i,m in enumerate(self.group)
                      if any(row['motion']==i for row in self.routes.values())}
    def close(self):self.parent.close()
    def pin_check(self):
        checked(self.inputs);self.parent.pin_check()
        if hasattr(self,'receipt_pin'):assert d.meta(HERE/'verified.json')==self.receipt_pin
    def proof_inputs(self):
        self.pin_check()
        return {**self.inputs,**({str((HERE/'verified.json').relative_to(ROOT)):self.receipt_pin}
                               if hasattr(self,'receipt_pin') else {})}
    def wrap(self,index,inner):
        assert index in self.inverse
        cx,co=parent.shape(inner);m=self.group[index]
        x,o=d.image(cx,m),d.image(co,m);q=inner['reply']
        if q is None:
            assert inner['kind']=='DRAW' and cx|co==BOARD
            node={'kind':'DRAW','reply':None,'x':sorted(x),'o':sorted(o)}
        else:
            assert type(q) is int and q in co
            node={'kind':'OWIN' if d.won(o) else 'third_transport','reply':m[q],
                  'x':sorted(x),'o':sorted(o)}
            if node['kind']=='third_transport':node.update(motion=index,inner=deepcopy(inner))
        shape(node);return node
    def start(self,raw):
        x=d.cells(raw,3);row=self.routes[x];i=row['motion'];cx=d.cells(row['source_x3'],3)
        p,=cx-d.SOURCE_X2
        seed=self.parent.start()
        assert set(seed['x'])==d.SOURCE_X2 and set(seed['o'])==d.SOURCE_O2
        child=self.parent.advance(deepcopy(seed),p)
        assert set(child['x'])==cx and child['reply'] in BOARD-cx-d.SOURCE_O2
        assert set(child['o'])==d.SOURCE_O2|{child['reply']}
        node=self.wrap(i,child);xx,oo=shape(node)
        assert xx==x and node['reply'] in BOARD-x-d.ACTUAL_O2
        assert oo==d.ACTUAL_O2|{node['reply']}
        return node
    def advance(self,node,xp):
        node=deepcopy(node);x,o=shape(node)
        assert node['kind']=='third_transport' and not d.won(o)
        assert type(xp) is int and xp in BOARD-x-o
        xx=x|{xp};assert not d.won(xx)
        i,inner=node['motion'],node['inner']
        assert self.wrap(i,inner)==node
        child=self.parent.advance(deepcopy(inner),self.inverse[i][xp])
        cx,co=parent.shape(child);m=self.group[i]
        assert d.image(cx,m)==xx
        q=child['reply']
        if q is None:assert child['kind']=='DRAW' and d.image(co,m)==o
        else:assert m[q] in BOARD-xx-o and d.image(co,m)==o|{m[q]}
        result=self.wrap(i,child);ax,ao=shape(result)
        assert ax==xx and (ao==o if result['reply'] is None else ao==o|{result['reply']})
        return result

class Family(_PremiseBoundFamily):
    def __init__(self):
        self.receipt=completed_receipt();self.receipt_pin=d.meta(HERE/'verified.json')
        super().__init__()
