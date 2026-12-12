"""Actual second120/124 strategies, conditional on completed third interfaces."""
if not __debug__:
    raise RuntimeError('Assertions required')
from copy import deepcopy
from functools import lru_cache
import gc
import json
from pathlib import Path
from . import domains as d, strategy as third, old_fourths as old

HERE,ROOT,BOARD=d.HERE,d.ROOT,d.BOARD
C=frozenset((1,120))
O1=frozenset((62,))
O2=frozenset((33,62))
ROOTS=(C,frozenset((1,124)))
REPLIES=(33,93)
RANK=(0,3,2,1,4)
MAPPINGS=(tuple(range(125)),tuple(25*RANK[p//25]+5*RANK[p//5%5]+4-RANK[p%5] for p in range(125)))
INVERSES=tuple(tuple(m.index(p) for p in range(125)) for m in MAPPINGS)
CODE=('__init__.py','domains.py','second.py','second_verify.py','second.md')
FORMAT='SECOND120-TWO-POSITION-COMPOSITION-VERIFIED-V1'

class MissingComposition(RuntimeError):pass

def image(x,m):return frozenset(m[p] for p in x)

def geometry():
    lines=set(d.LINES);digest=__import__('hashlib').sha256();thirds=fourths=0
    expected={C|{p} for p in BOARD-C-O2}
    assert len(expected)==121
    for i,m in enumerate(MAPPINGS):
        assert set(m)==BOARD and {image(line,m) for line in lines}==lines
        assert m[1]==1 and m[62]==62 and image(C,m)==ROOTS[i] and m[33]==REPLIES[i]
        assert all(INVERSES[i][m[p]]==p and m[INVERSES[i][p]]==p for p in BOARD)
        root=ROOTS[i];o=O1|{REPLIES[i]}
        for xp in sorted(BOARD-root-o):
            x3=image(root|{xp},INVERSES[i]);assert x3 in expected
            q3=31 if x3==d.P else 91
            before=O2|{q3};assert q3 not in x3|O2
            for p in sorted(BOARD-x3-before):
                x4=x3|{p}
                if x3==d.P:q4,after=d.fourth(x4)
                else:
                    assert x4 in old.routes()
                    route=old.routes()[x4]
                    if route=='baseline':q4=4
                    elif route=='endpoint0':q4=3
                    else:q4=None  # The completed fourth provider chooses its actual reply.
                digest.update(d.encoded([i,xp,q3,p,q4]));fourths+=1
            thirds+=1
    assert thirds==242 and fourths==28798
    return {'format':'SECOND120-TWO-POSITION-GEOMETRY-V1','conditional_geometry_only':True,
            'complete_second_claimed':False,'physical_roots':[sorted(x) for x in ROOTS],
            'actual_O2_replies':list(REPLIES),'third_entry_bindings':thirds,
            'fourth_interface_bindings':fourths,'canonical_old_thirds':120,
            'canonical_new_third':sorted(d.P),'line_maps_checked':2,
            'binding_sha256':digest.hexdigest()}

@lru_cache(maxsize=1)
def _validated_source_inputs():
    """Validate source contracts once; callers rehash every pinned file."""
    parts=[]
    for module,name in ((third,'verified.json'),(old,'old_fourths_verified.json')):
        path=HERE/name;pin=d.meta(path)
        receipt=module.completed_receipt()
        assert d.meta(path)==pin
        parts.extend((receipt['proof_inputs'],{str(path.relative_to(ROOT)):pin}))
    return d.encoded(third.merge(*parts))

def input_pins():
    paths={HERE/name for name in CODE}|{HERE/'second_geometry.json'}
    for path in tuple(paths):
        for parent in path.parents:
            if parent==ROOT:break
            init=parent/'__init__.py'
            if init.is_file():paths.add(init)
    return third.merge(json.loads(_validated_source_inputs()),
                       {str(p.relative_to(ROOT)):d.meta(p) for p in paths})

def completed_receipt():
    path=HERE/'second_verified.json'
    if not path.is_file():raise MissingComposition('Completed second-position receipt is absent.')
    r=third.read(path)
    assert r['format']==FORMAT and r['complete_second_positions'] is True and r['unresolved']==[]
    assert r['geometry']==geometry() and r['third_entry_bindings']==242 and r['fourth_interface_bindings']==28798
    assert r['all_third_sources_complete'] is True and r['opaque_inner_policies_preserved'] is True
    assert r['actual_OWIN_only'] is True and r['runtime_restored'] is True
    assert r['loaded_repository_python_inputs_bound'] is True
    assert r['complete_first_position_claimed'] is False and r['empty_board_claimed'] is False
    assert r['uniform_early_handoff_round_claimed'] is False
    assert r['known_second_choices']==[0,4,37,57,67,87,120,121,124]
    assert r['proof_inputs']==input_pins()
    return r

def proof_inputs():
    completed_receipt()
    return {**input_pins(),str((HERE/'second_verified.json').relative_to(ROOT)):d.meta(HERE/'second_verified.json')}

def shape(node):
    x,o=d.cells(node['x']),d.cells(node['o']);q=node['reply']
    assert 1 in x and 62 in o and not x&o and not d.won(x)
    if node['kind']=='DRAW':
        assert q is None and len(x)==63 and len(o)==62 and x|o==BOARD and not d.won(o)
    else:
        assert type(q) is int and q in o and len(x)==len(o)
        assert (node['kind']=='OWIN')==d.won(o)
    return x,o

class _Router:
    def __init__(self,provider_factory):
        self.provider_factory=provider_factory;self.active=None;self.family=None

    def close(self):
        if self.family is not None and hasattr(self.family,'close'):self.family.close()
        self.family=None;self.active=None;gc.collect()

    def provider(self,name):
        assert name in ('old','third31')
        if self.active!=name:
            self.close();self.family=self.provider_factory(name);self.active=name
        return self.family

    def start(self,raw=C):
        x=d.cells(raw,2);i=ROOTS.index(x);q=REPLIES[i]
        return {'kind':'second120','reply':q,'x':sorted(x),'o':sorted(O1|{q}),'orientation':i}

    def wrap(self,name,inner,i):
        assert name in ('old','third31') and type(i) is int and i in (0,1)
        x,o=d.cells(inner['x']),d.cells(inner['o']);q=inner['reply'];kind=inner['kind']
        assert C<=x and O2<=o and not x&o and not d.won(x)
        m=MAPPINGS[i];xx,oo=image(x,m),image(o,m)
        if q is None:
            assert kind=='DRAW' and x|o==BOARD and not d.won(o)
            result={'kind':'DRAW','reply':None,'x':sorted(xx),'o':sorted(oo)}
        else:
            assert type(q) is int and q in o and len(x)==len(o)
            assert (kind=='OWIN')==d.won(o)
            result={'kind':'OWIN' if d.won(o) else 'second_delegate','reply':m[q],
                    'x':sorted(xx),'o':sorted(oo),'orientation':i,'source':name,'inner':deepcopy(inner)}
        shape(result);return result

    def advance(self,node,xp):
        node=deepcopy(node);x,o=shape(node)
        assert node['kind'] in ('second120','second_delegate') and not d.won(o)
        assert type(xp) is int and xp in BOARD-x-o
        xx=x|{xp};assert not d.won(xx)
        i=node['orientation'];cp=INVERSES[i][xp];cx=image(xx,INVERSES[i])
        if node['kind']=='second120':
            assert node==self.start(x)
            if cx==d.P:
                name='third31';inner=self.provider(name).start(cx)
            else:
                assert len(cx)==3 and C<=cx and not cx&(O2|{91})
                name='old';inner={'kind':'old_third','reply':91,'x':sorted(cx),'o':sorted(O2|{91})}
        else:
            name,previous=node['source'],node['inner']
            assert self.wrap(name,previous,i)==node
            if name=='old' and previous['kind']=='old_third':
                assert len(previous['x'])==3 and previous['o']==sorted(old.O3) and previous['reply']==91
                inner=self.provider(name).start(cx)
            else:inner=self.provider(name).advance(deepcopy(previous),cp)
        assert d.cells(inner['x'])==cx
        co=image(o,INVERSES[i]);q=inner['reply']
        if q is None:assert inner['kind']=='DRAW' and d.cells(inner['o'])==co
        else:assert q in BOARD-cx-co and d.cells(inner['o'])==co|{q}
        result=self.wrap(name,inner,i);xx2,oo=shape(result);assert xx2==xx
        q=result['reply']
        if q is None:assert result['kind']=='DRAW' and oo==o
        else:assert q in BOARD-xx-o and oo==o|{q}
        return result

class _SourceBoundFamily(_Router):
    def __init__(self):
        self.inputs=input_pins()
        super().__init__(lambda name:old.Family() if name=='old' else third.Family())

    def pin_check(self):
        assert self.inputs==input_pins()
        if hasattr(self,'receipt_pin'):assert d.meta(HERE/'second_verified.json')==self.receipt_pin

    def proof_inputs(self):
        self.pin_check();result=dict(self.inputs)
        if hasattr(self,'receipt_pin'):result[str((HERE/'second_verified.json').relative_to(ROOT))]=self.receipt_pin
        return result

class Family(_SourceBoundFamily):
    def __init__(self):
        self.receipt=completed_receipt();super().__init__()
        self.receipt_pin=d.meta(HERE/'second_verified.json')
