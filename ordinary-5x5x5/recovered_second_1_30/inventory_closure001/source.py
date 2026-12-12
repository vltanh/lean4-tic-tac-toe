"""Actual new-third transports with explicit completed prior and second premises."""
if not __debug__:
    raise RuntimeError('Assertions required')
from copy import deepcopy
from pathlib import Path
from . import domains as d
from ..root_opening30 import strategy as parent30
from ..root_second94 import source as parent94

HERE,ROOT,BOARD=d.HERE,d.ROOT,d.BOARD
FORMAT='SECOND30-94-COMPLETED-INVENTORY-TRANSPORT-V1'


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
    paths.add(d.PROJECTION)
    for path in tuple(paths):
        for ancestor in path.parents:
            if ancestor==ROOT:break
            init=ancestor/'__init__.py'
            if init.is_file():paths.add(init)
    return {str(p.relative_to(ROOT)):d.meta(p) for p in sorted(paths)}


def contracts():
    old_path=d.prior.HERE/'verified.json';old_pin=d.meta(old_path)
    old=d.prior_receipt();assert d.meta(old_path)==old_pin
    pins=[]
    for name,module in (('second30',parent30),('second94',parent94)):
        p=module.HERE/'verified.json'
        if not p.is_file():raise MissingComposition('Missing completed '+name+' contract')
        before=d.meta(p);r=module.completed_receipt();assert d.meta(p)==before
        assert r['complete_second_position'] is True
        assert r['third_entry_bindings']==121 and r['fourth_interface_bindings']==14399
        assert r['root_X2']==([1,30] if name=='second30' else [1,94])
        assert r['root_O2']==([31,62] if name=='second30' else [62,91])
        assert r['empty_board_claimed'] is False and r['complete_first_position_claimed'] is False
        pins.append(merge(r['proof_inputs'],{str(p.relative_to(ROOT)):before}))
    return merge(old['proof_inputs'],{str(old_path.relative_to(ROOT)):old_pin},*pins)


def input_pins():
    # The prior654 receipt is an explicit completed theorem. Its complete
    # pinned closure is rehashed; no old source archive or policy is replayed.
    return checked(merge(contracts(),code_inputs()))


def completed_receipt():
    path=HERE/'verified.json'
    if not path.is_file():raise MissingComposition('Completed659 inventory receipt is missing')
    r=d.read(path)
    assert r['format']==FORMAT and r['complete_inventory_union'] is True
    assert r['complete_new_third_transport'] is True and r['both_new_second_contracts_complete'] is True
    assert (r['prior_thirds'],r['new_thirds'],r['thirds'])==(654,5,659)
    assert (r['third_entry_bindings'],r['fourth_interface_bindings'])==(5,595)
    assert r['second_entry_bindings']=={'30':121,'94':121}
    assert r['known_second_choices']==[0,4,30,37,57,67,87,94,120,121,123,124]
    assert r['new_second_choices']==[30,94]
    assert r['geometry']==d.census()[1] and r['proof_inputs']==input_pins()
    assert r['actual_terminal_only'] is True and r['opaque_source_policies_preserved'] is True
    assert r['full_board_DRAW_only'] is True and r['loaded_repository_python_inputs_bound'] is True
    assert r['source_archives_replayed'] is False and r['runtime_restored'] is True
    assert r['complete_first_position_claimed'] is False and r['empty_board_claimed'] is False
    assert r['unresolved']==[]
    return r


def proof_inputs():
    completed_receipt()
    return {**input_pins(),str((HERE/'verified.json').relative_to(ROOT)):d.meta(HERE/'verified.json')}


def shape(node):
    assert isinstance(node,dict)
    assert set(node)=={'kind','reply','x','o','motion','inner'}
    x,o=d.cells(node['x']),d.cells(node['o']);q=node['reply']
    assert 1 in x and d.ACTUAL_O2<=o and not x&o and not d.won(x)
    if node['kind']=='DRAW':
        assert q is None and x|o==BOARD and len(x)==63 and len(o)==62 and not d.won(o)
    else:
        assert node['kind'] in ('OWIN','third_transport')
        assert len(x)==len(o) and type(q)is int and q in o
        assert (node['kind']=='OWIN')==d.won(o)
    return x,o


class _PremiseBoundFamily:
    """The full gate uses this only with all completed parent contracts."""
    def __init__(self):
        self.inputs=input_pins();self.routes,_=d.census();self.group=d.motions()
        self.parent=parent30.Family()
        used={row['motion'] for row in self.routes.values()}
        self.inverse={i:tuple(self.group[i].index(p) for p in range(125)) for i in used}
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
        cx,co=parent30.shape(inner);m=self.group[index]
        x,o=d.image(cx,m),d.image(co,m);q=inner['reply']
        if q is None:
            assert inner['kind']=='DRAW' and cx|co==BOARD
            kind='DRAW';reply=None
        else:
            assert type(q)is int and q in co
            kind='OWIN' if d.won(o) else 'third_transport';reply=m[q]
        result={'kind':kind,'reply':reply,'x':sorted(x),'o':sorted(o),
                'motion':index,'inner':deepcopy(inner)}
        shape(result);return result
    def start(self,raw):
        x=d.cells(raw,3);row=self.routes[x];i=row['motion'];cx=d.cells(row['source_x3'],3)
        p,=cx-d.SOURCE_X2;seed=self.parent.start()
        assert seed['x']==[1,30] and seed['o']==[31,62] and seed['reply']==31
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
        assert type(xp)is int and xp in BOARD-x-o
        xx=x|{xp};assert not d.won(xx)
        i,inner=node['motion'],node['inner'];assert self.wrap(i,inner)==node
        child=self.parent.advance(deepcopy(inner),self.inverse[i][xp])
        cx,co=parent30.shape(child);m=self.group[i]
        assert d.image(cx,m)==xx
        q=child['reply']
        if q is None:assert child['kind']=='DRAW' and d.image(co,m)==o
        else:assert m[q] in BOARD-xx-o and d.image(co,m)==o|{m[q]}
        result=self.wrap(i,child);ax,ao=shape(result)
        assert ax==xx and (ao==o if result['reply'] is None else ao==o|{result['reply']})
        return result
    def step(self,node,xp):
        child=self.advance(node,xp);return child['reply'],child


class Family(_PremiseBoundFamily):
    def __init__(self):
        self.receipt=completed_receipt();self.receipt_pin=d.meta(HERE/'verified.json')
        super().__init__()
