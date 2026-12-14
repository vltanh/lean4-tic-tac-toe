"""Actual owned-124 fifth defense from compact pure endpoint fibers."""
if not __debug__:
    raise RuntimeError('Assertions required.')

from copy import deepcopy
import hashlib
import json
from pathlib import Path
import sys

HERE=Path(__file__).resolve().parent
sys.path.insert(0,str(HERE))
import pair24_domains as d
from pair24_proof import CASE,ROOT,v,response
from bulk_verify import verify as bulk

FORMAT='OWNED124-PAIR24-FIBERS-V1'


def meta(path):
    raw=path.read_bytes()
    return {'bytes':len(raw),'sha256':hashlib.sha256(raw).hexdigest()}


def load(path):
    raw=path.read_bytes();assert len(raw)<=16<<20
    return json.loads(raw,object_pairs_hook=bulk.unique_object,parse_constant=bulk.reject_constant)


def proof_inputs():
    manifest=load(HERE/'manifest.json')
    assert manifest['format']==FORMAT and manifest['pairs']==[list(p) for p in d.PAIRS]
    assert manifest['maximum_round']==9 and manifest['roots']==[sorted(x) for x in sorted(d.physical_roots(),key=lambda x:sorted(x))]
    result={str((HERE/'manifest.json').relative_to(ROOT)):meta(HERE/'manifest.json')}
    for name,pin in manifest['files'].items():
        path=(HERE/name).resolve();assert path.is_relative_to(HERE)
        assert meta(path)==pin;result[str(path.relative_to(ROOT))]=pin
    for name,pin in manifest['primitives'].items():
        path=(CASE/name).resolve();assert path.is_relative_to(CASE)
        assert meta(path)==pin;result[str(path.relative_to(ROOT))]=pin
    return result


def image_certificate(cert,swap):
    axis,masks=cert
    if not swap:return [axis,list(masks)]
    target,=[a for a in range(3) if all(len({v.ORIENTED[a][d.xy(p)]%5
               for p in d.BOARD if v.ORIENTED[axis][p]%5==layer})==1 for layer in range(5))]
    out=[0]*5
    for p in d.BOARD:
        z=v.ORIENTED[axis][p]
        if masks[z%5]>>(z//5)&1:
            q=v.ORIENTED[target][d.xy(p)];out[q%5]|=1<<(q//5)
    return [target,out]


def flat(cert):
    assert isinstance(cert,list) and len(cert)==2
    axis,masks=cert
    assert type(axis) is int and axis in range(3)
    assert isinstance(masks,list) and len(masks)==5
    assert all(type(m) is int and 0<=m<1<<25 for m in masks)


def schema_book(node,x,o):
    assert set(node)=={'x','o','book','unknown'}
    assert node['x']==sorted(x) and node['o']==sorted(o) and node['unknown']==[]
    assert len(x)==len(o) and 6<=len(o)<=7
    book=v.indexed_book(node['book'])
    assert set(book)==d.BOARD-x-o
    for p,entry in book.items():
        assert isinstance(entry,list) and len(entry)==2
        q,cert=entry
        assert type(q) is int and q in d.BOARD-x-o-{p}
        xx,oo=x|{p},o|{q}
        assert not d.won(xx)
        if isinstance(cert,dict):schema_book(cert,xx,oo)
        else:flat(cert)


class Family:
    def __init__(self,require_complete=True):
        self.inputs=proof_inputs();self.data={};self.collisions={}
        assert set(d.LINES)==set(map(frozenset,v.LINES))
        for pair in d.PAIRS:
            s=d.validate_pair(pair);stem='_'.join(map(str,pair))
            source=load(HERE/'fiber_exports'/('pair_'+stem+'.json'))
            assert set(source)=={'format','pair','x5','before_o4','reply5','normal_reply6',
                                 'normal_o6','complete_normal_permanent_sources','normal','double'}
            assert source['format']=='OWNED124-QUIET-FIBER-CANDIDATE-V1'
            assert source['pair']==list(pair) and source['x5']==sorted(d.BASE|s)
            assert source['before_o4']==sorted(d.BEFORE) and source['reply5']==20
            assert source['normal_reply6']==104 and source['normal_o6']==sorted(d.NORMAL)
            assert source['complete_normal_permanent_sources'] is True
            assert set(source['normal'])=={'41','83'}
            for e in d.ENDPOINTS:
                assert set(v.indexed_book(source['normal'][str(e)]))==d.variables(pair)
                for cert in source['normal'][str(e)].values():flat(cert)
            z=source['double']
            assert set(z)=={'x7','reply','certificate'}
            assert z['x7']==sorted(d.BASE|s|d.ENDPOINTS)
            assert type(z['reply']) is int and z['reply'] in d.BOARD-d.BASE-s-d.ENDPOINTS-d.NORMAL
            flat(z['certificate'])
            self.data[pair]=source
            node=load(HERE/'fiber_data'/('collision_'+stem+'.json'))
            schema_book(node,d.BASE|s|{104},d.O5|{4})
            self.collisions[pair]=node
        if require_complete:
            receipt=load(HERE/'verified.json')
            assert receipt['complete'] is True and receipt['maximum_round']==9
            assert receipt['proof_inputs']==self.inputs
        self.pin_check()

    def pin_check(self):
        assert all(meta(ROOT/name)==pin for name,pin in self.inputs.items())

    def start(self,raw):
        x=d.cells(raw,5);pair,swap=d.identify(x)
        image=d.xy if swap else lambda p:p
        assert not x&d.BEFORE and not d.won(x)
        return {'kind':'sixth','reply':image(20),'x':sorted(x),
                'o':sorted(d.BEFORE|{image(20)}),'pair':list(pair),'swap':swap}

    def actual(self,q,child,pair,swap):
        image=d.xy if swap else lambda p:p
        x=frozenset(map(image,d.cells(child['x'])))
        o=frozenset(map(image,d.cells(child['o'])))
        assert not x&o and not d.won(x)
        kind=child['mode'];reply=image(q) if q is not None else None
        assert len(x)==len(o) or (kind=='DRAW' and q is None and x|o==d.BOARD)
        out={'kind':kind,'reply':reply,'x':sorted(x),'o':sorted(o)}
        if kind=='handoff':
            cert=image_certificate(child['certificate'],swap)
            v.check_cert(set(x),set(o),cert);out['certificate']=cert
            if d.won(o):out['kind']='OWIN'
        elif kind=='OWIN':assert d.won(o)
        elif kind=='DRAW':assert x|o==d.BOARD and q is None
        else:
            assert kind in ('dual','counter','one','collision')
            out.update(pair=list(pair),swap=swap,source=deepcopy(child))
        return out

    def handoff(self,x,o,q,cert,pair,swap):
        assert q in d.BOARD-x-o
        return self.actual(q,{'mode':'handoff','x':sorted(x),'o':sorted(o|{q}),
                              'certificate':cert},pair,swap)

    def collision_node(self,pair,path):
        node=self.collisions[pair]
        for p in path:
            node=node['book'][str(p)][1]
            assert isinstance(node,dict)
        return node

    def advance(self,state,xp):
        x,o=d.cells(state['x']),d.cells(state['o'])
        assert len(x)==len(o) and not x&o and not d.won(x) and not d.won(o)
        assert type(xp) is int and xp in d.BOARD-x-o
        xx=x|{xp};assert not d.won(xx)
        if state['kind']=='handoff':
            q,cert=response.defensive_response(xx,o,xp,state['certificate'])
            if q is None:
                assert cert=='DRAW' and xx|o==d.BOARD
                return {'kind':'DRAW','reply':None,'x':sorted(xx),'o':sorted(o)}
            oo=o|{q}
            return {'kind':'OWIN' if d.won(oo) else 'handoff','reply':q,
                    'x':sorted(xx),'o':sorted(oo),'certificate':cert}
        pair=tuple(state['pair']);assert pair in d.PAIRS
        swap=state['swap'];assert type(swap) is bool
        image=d.xy if swap else lambda p:p
        cx,co=frozenset(map(image,xx)),frozenset(map(image,o));cp=image(xp)
        source=self.data[pair];s=frozenset(pair)
        if state['kind']=='sixth':
            assert state==self.start(x) and co==d.O5
            assert not d.holes(cx,co)
            if cp==104:
                return self.actual(4,{'mode':'collision','x':sorted(cx),
                                      'o':sorted(co|{4}),'path':[]},pair,swap)
            assert 104 in d.BOARD-cx-co
            owned=cx&d.ENDPOINTS
            if owned:
                e,=owned
                return self.actual(104,{'mode':'one','x':sorted(cx),
                                       'o':sorted(d.NORMAL),'endpoint':e},pair,swap)
            assert cp in d.variables(pair)
            dual={'mode':'dual','x':sorted(cx),'o':sorted(d.NORMAL),'r':41,'s':83,
                  'r_certificate':source['normal']['41'][str(cp)],
                  's_certificate':source['normal']['83'][str(cp)]}
            response.validate_dual(dual)
            return self.actual(104,dual,pair,swap)
        child=state['source']
        assert d.cells(child['x'])==cx-{cp} and d.cells(child['o'])==co
        if state['kind']=='one':
            e=child['endpoint'];assert e in d.ENDPOINTS and cx-{cp}==d.BASE|s|{e}
            other,=d.ENDPOINTS-{e}
            if cp==other:
                z=source['double'];assert d.cells(z['x7'])==cx
                return self.handoff(cx,co,z['reply'],z['certificate'],pair,swap)
            assert cp in d.variables(pair)
            return self.handoff(cx,co,other,source['normal'][str(e)][str(cp)],pair,swap)
        if state['kind']=='collision':
            node=self.collision_node(pair,child['path'])
            assert d.cells(node['x'])==cx-{cp} and d.cells(node['o'])==co
            q,cert=node['book'][str(cp)]
            if isinstance(cert,list):return self.handoff(cx,co,q,cert,pair,swap)
            assert d.cells(cert['x'])==cx and d.cells(cert['o'])==co|{q}
            return self.actual(q,{'mode':'collision','x':sorted(cx),'o':sorted(co|{q}),
                                  'path':child['path']+[cp]},pair,swap)
        if state['kind']=='dual':q,answer=response.advance(child,cp)
        else:
            assert state['kind']=='counter';q,answer=response.settle_counter(child,cp)
        return self.actual(q,answer,pair,swap)
