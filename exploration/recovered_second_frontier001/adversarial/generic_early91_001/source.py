"""Pure H7 selector facade, with exact opaque finite-source adoption."""
if not __debug__:
    raise RuntimeError('Assertions required')
from pathlib import Path
if __package__:
    from . import domains as d
    from .source_proof import source as p
else:
    import domains as d
    from source_proof import source as p
HERE=Path(__file__).resolve().parent
ROOT,CASE,BOARD,BASE,BEFORE=d.ROOT,d.CASE,d.BOARD,d.BASE,d.BEFORE
meta,read,encoded,cells=p.meta,p.read,p.encoded,d.cells
runtime,v=p.runtime,p.v
FORMAT='SHARED-EARLY91-PURE-SELECTOR-COMPLETE-V1'

class MissingSelectorContract(RuntimeError):pass

def input_pins():
    pins={}
    for name in d.PURE_NAMES:
        for key,value in p.proof_inputs(name).items():
            assert key not in pins or pins[key]==value;pins[key]=value
    paths={HERE/n for n in('domains.py','source.py','verify.py','facade_geometry.cpp')}
    for path in tuple(paths):
        for parent in path.parents:
            if parent==ROOT:break
            init=parent/'__init__.py'
            if init.is_file():paths.add(init)
    for path in paths:
        key=str(path.relative_to(ROOT));value=meta(path);assert key not in pins or pins[key]==value;pins[key]=value
    return dict(sorted(pins.items()))

def completed_receipt():
    path=HERE/'verified.json'
    if not path.is_file():raise MissingSelectorContract('The shared early91 pure selector receipt is missing')
    r=read(path)
    assert r['format']==FORMAT and r['complete_pure_selector']is True
    assert r['completed_source_frames']==list(d.PURE_NAMES)
    assert r['fresh_independent_geometry']is True and r['all_selected_H7_interfaces_bound']is True
    assert r['all_pending_H8_interfaces_bound']is True and r['opaque_source_policies_preserved']is True
    assert r['no_virtual_OWIN']is True and r['full_board_DRAW_only']is True
    assert r['source_archives_replayed_here']is False and r['complete_ordinary_family_claimed']is False
    assert r['runtime_restored']is True and r['loaded_repository_inputs_bound']is True
    assert r['actual_H7_calls']==7413467 and r['actual_pending_H8_calls']==2144520
    assert r['rejected_actual_wins']==124 and r['forced_H7_replies_checked']==24148
    assert r['H7_calls_by_selector']=={'24':7160122,'104':246904,'20':6441}
    assert r['geometry']['selected_nonwinning_H7']==7413467 and r['geometry']['pending_H7']==19320
    assert r['geometry']['native_and_independent_python_geometry_agree']is True
    assert {row['route'][0]for row in r['pure_fixtures']}=={24,104,20}
    assert r['pure_fixtures']and all(row['result']=='DRAW'for row in r['pure_fixtures'])
    assert any(row['finite_steps']for row in r['pure_fixtures'])
    assert type(r['max_reply_remaining'])is int and 0<=r['max_reply_remaining']<=55
    assert r['proof_inputs']==input_pins()
    return r

def proof_inputs():
    completed_receipt();return {**input_pins(),str((HERE/'verified.json').relative_to(ROOT)):meta(HERE/'verified.json')}

def certificate_image(cert,flip):
    p.flat(cert)
    if not flip:return [cert[0],list(cert[1])]
    axis,masks=cert;motion=d.XY
    plane=[i for i in BOARD if v.ORIENTED[axis][i]%5==0]
    targets=[a for a in range(3)if len({v.ORIENTED[a][motion[i]]%5 for i in plane})==1]
    assert len(targets)==1;target=targets[0];out=[0]*5
    for old in BOARD:
        z=v.ORIENTED[axis][old]
        if masks[z%5]>>(z//5)&1:
            q=v.ORIENTED[target][motion[old]];out[q%5]|=1<<(q//5)
    return [target,out]

def wrap(name,flip,payload):
    assert name in d.PURE_NAMES and payload['mode']in('pure','book','DRAW')
    x,o=d.image(payload['x'],flip),d.image(payload['o'],flip)
    node={'mode':payload['mode'],'remaining':payload['remaining'],'x':sorted(x),'o':sorted(o),
          'phase':'source','provider':name,'flip':flip,'payload':payload}
    if payload['mode']=='pure':
        assert payload['remaining']==0;node['certificate']=certificate_image(payload['certificate'],flip)
    elif payload['mode']=='DRAW':assert x|o==BOARD and len(x)==63 and len(o)==62
    else:assert type(payload['remaining'])is int and payload['remaining']>0
    return node

class _SourceBoundFamily:
    """Private composition verifier constructor; every source is already complete."""
    def __init__(self):
        self.sources={name:p.Family(name)for name in d.PURE_NAMES}
        self.inputs=input_pins();self.closed=False;self.max_reply_remaining=max(
            self.sources['main24'].receipt['max_reply_remaining'],
            self.sources['corner20'].receipt['max_reply_remaining'],
            *(1+self.sources['force'+str(h)].receipt['max_reply_remaining']for h in d.H))
        self.pin_check()
    def proof_inputs(self):return dict(self.inputs)
    def pin_check(self):
        for family in self.sources.values():family.pin_check()
        assert all(meta(ROOT/n)==v for n,v in self.inputs.items())
    def close(self):
        if not self.closed:self.pin_check();self.sources.clear();self.closed=True
    def pending(self,x7,q6,h,flip):
        name='force'+str(h);family=self.sources[name]
        x=d.image(x7,flip);o=d.image(BEFORE|{q6},flip)
        assert o==d.BEFORE|{24} and d.holes(x,o)=={h} and len(x&d.H)==2
        oo=o|{h};assert family.frame.base<=x and family.BEFORE==oo
        return {'mode':'dispatch','remaining':1+family.receipt['max_reply_remaining'],
                'x':sorted(cells(x7)),'o':sorted(d.image(oo,flip)),
                'phase':'pending_force','provider':name,'flip':flip}
    def reply_after_selector(self,raw):
        assert not self.closed
        x=cells(raw);q6,name,flip,canonical=d.selected_frame(x)
        if name=='main24'and len(canonical&d.H)==2:
            h,=d.H-canonical;q7=d.XY[h]if flip else h;node=self.pending(x,q6,h,flip)
        else:
            q,policy=self.sources[name].reply(canonical);q7=d.XY[q]if flip else q
            node=wrap(name,flip,policy)
        assert q7 in BOARD-x-BEFORE-{q6}
        assert node['x']==sorted(x)and node['o']==sorted(BEFORE|{q6,q7})
        hs=d.holes(x,BEFORE|{q6});assert len(hs)<=1 and(not hs or hs=={q7})
        assert 0<=node['remaining']<=self.max_reply_remaining
        return q6,q7,node
    def step(self,node,xp):
        assert not self.closed
        x,o=cells(node['x']),cells(node['o'])
        assert len(x)==len(o)and not x&o and not d.won(x)and node['mode']!='DRAW'
        assert type(xp)is int and xp in BOARD-x-o
        xx=x|{xp};assert not d.won(xx)
        name,flip=node['provider'],node['flip'];assert name in self.sources and flip in(0,1)
        family=self.sources[name];canonical_x=d.image(xx,flip);canonical_xp=d.XY[xp]if flip else xp
        if node['phase']=='pending_force':
            assert set(node)=={'mode','remaining','x','o','phase','provider','flip'}
            assert node['mode']=='dispatch'and name.startswith('force')and len(x)==7
            assert d.image(o,flip)==family.BEFORE and family.frame.base<=d.image(x,flip)
            assert node['remaining']==1+family.receipt['max_reply_remaining']
            q,child=family.reply(canonical_x)
        else:
            assert node['phase']=='source';payload=node['payload']
            assert node==wrap(name,flip,payload)
            assert d.image(payload['x'],flip)==x and d.image(payload['o'],flip)==o
            q,child=family.step(payload,canonical_xp)
        actual=None if q is None else d.XY[q]if flip else q
        out=wrap(name,flip,child);assert out['x']==sorted(xx)
        if actual is None:
            assert out['mode']=='DRAW'and out['o']==sorted(o)and xx|o==BOARD
        else:
            assert actual in BOARD-xx-o and out['o']==sorted(o|{actual})
        if node['remaining']>0:assert out['remaining']<node['remaining']
        else:assert out['remaining']==0
        return actual,out

class Family(_SourceBoundFamily):
    def __init__(self):
        self.receipt=completed_receipt();super().__init__()
        assert self.max_reply_remaining==self.receipt['max_reply_remaining']
        self.inputs[str((HERE/'verified.json').relative_to(ROOT))]=meta(HERE/'verified.json');self.pin_check()
