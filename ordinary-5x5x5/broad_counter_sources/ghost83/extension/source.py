"""A pure core plus exactly one response, never recursively projected."""
if not __debug__:raise RuntimeError('Assertions required')
from bisect import bisect_right
from contextlib import contextmanager
from functools import lru_cache
from math import comb
from pathlib import Path
if __package__:
    from . import core
else:
    import core
from early81_guard.strategy import Family as Published
from delayed_counter import response
d=core.d;v=core.v;proof=core.proof
HERE=Path(__file__).resolve().parent;ROOT=core.ROOT;CASE=core.CASE
BASE,BEFORE,VARIABLES=core.BASE,core.BEFORE,core.VARIABLES
BOARD=d.BOARD;LINES=d.LINES;RANK={p:i for i,p in enumerate(VARIABLES)}
C4=tuple(comb(i,4) for i in range(115))
FORMAT='BROAD83-ONE-RESPONSE-VERIFIED-V1'
read=core.read;meta=core.meta

@contextmanager
def bounded_runtime():
    """The unchanged exact recurrence, with bounded and restored caches."""
    with proof.response_runtime():
        old=v.local_setup
        bounded=lru_cache(maxsize=8192)(getattr(old,'__wrapped__',old))
        v.local_setup=bounded
        try:yield
        finally:
            bounded.cache_clear();v.local_setup=old

def cells(raw):return frozenset(v.cells(list(raw)))
def index7(x):
    x=cells(x);assert len(x)==7 and BASE<=x and not x&BEFORE
    a,b,c=sorted(RANK[p] for p in x-BASE)
    return a+d.C2[b]+d.C3[c]

def safe(x):
    tails=[]
    for e in LINES:
        if e&BEFORE:continue
        n=len(e&x)
        if n>=4:return False
        if n==3:tails.append(e-x)
    return not any(a!=b and a&b for i,a in enumerate(tails) for b in tails[:i])
def decode4(index):
    assert type(index)is int and 0<=index<comb(114,4)
    z=bisect_right(C4,index)-1;r=index-C4[z]
    y=bisect_right(d.C3,r,0,z)-1;r-=d.C3[y]
    b=bisect_right(d.C2,r,0,y)-1;a=r-d.C2[b]
    assert 0<=a<b<y<z<114
    return BASE|{VARIABLES[i] for i in (a,b,y,z)}
def index4(x):
    x=cells(x);assert len(x)==8 and BASE<=x and not x&BEFORE
    a,b,c,z=sorted(RANK[p] for p in x-BASE)
    return a+d.C2[b]+d.C3[c]+C4[z]
def pure_node(x,o,cert):
    assert isinstance(cert,list) and len(cert)==2
    return {'mode':'pure','x':sorted(x),'o':sorted(o),'certificate':[cert[0],list(cert[1])],'remaining':0}
def published_pins():
    proof.completed_receipt();pins=proof.proof_inputs()
    p=CASE/'early81_guard/verified.json';pins[str(p.relative_to(ROOT))]=meta(p)
    return pins
def proof_inputs():
    pins=core.proof_inputs()|published_pins()
    for name in ('core_verified.json','source.py','verify.py','extension_check.cpp','h8.json','h8.coverage'):
        p=HERE/name;pins[str(p.relative_to(ROOT))]=meta(p)
    return dict(sorted(pins.items()))

class Family:
    def __init__(self,*,_gate=False):
        self.core=core.Family();self.prior=Published();self.h8=read(HERE/'h8.json')
        assert set(self.h8)=={'format','base_x','fixed_o','variables','indices','supports'}
        assert self.h8['format']=='BROAD83-FINITE-H8-V1'
        assert self.h8['base_x']==sorted(BASE) and self.h8['fixed_o']==sorted(BEFORE)
        assert self.h8['variables']==list(VARIABLES)
        self.indices=self.h8['indices'];assert self.indices==sorted(set(self.indices))
        assert all(type(i)is int and 0<=i<comb(114,4) for i in self.indices)
        self.rows=self.h8['supports'];assert isinstance(self.rows,list)
        for row in self.rows:
            assert isinstance(row,list) and len(row)==3
            q,axis,masks=row
            assert type(q)is int and q in BOARD-BASE-BEFORE
            assert type(axis)is int and axis in range(3) and isinstance(masks,list) and len(masks)==5
            assert all(type(m)is int and 0<=m<1<<25 for m in masks)
        self.tokens=core.binary(HERE/'h8.coverage',len(self.indices))
        assert all(1<=t<=len(self.rows) for t in self.tokens)
        assert set(self.tokens)==set(range(1,len(self.rows)+1))
        self.h8_rank={i:j for j,i in enumerate(self.indices)};self.pins=proof_inputs()
        if not _gate:
            r=read(HERE/'verified.json')
            assert r['format']==FORMAT and r['complete'] is True and r['safe_roots']==239750
            assert r['maximum_source_round']==8 and r['proof_inputs']==self.pins
            assert r['recursive_projected_seeds_used'] is False
            assert r['all_unique_projected_callbacks_freshly_checked'] is True
            assert r['all_H8_originals_freshly_checked'] is True
            assert r['fresh_H8_matchings']==len(self.indices)

    def policy(self,x7):
        x=cells(x7);i=index7(x)
        assert safe(x),'This source excludes every current four, X win, and quiet fork.'
        if self.core.tokens[i]:return self.core.policy(x)
        if 81 in x:
            node=self.prior.ghost(83,x)
            assert node['x']==sorted(x) and node['o']==sorted(BEFORE)
            assert node['mode'] in ('pure','extension83')
            if node['mode']=='pure':return pure_node(x,BEFORE,node['certificate'])
            return {'mode':'published81','x':sorted(x),'o':sorted(BEFORE),'node':node,'remaining':1}
        return {'mode':'projection','x':sorted(x),'o':sorted(BEFORE),'remaining':1}

    def projection_seed(self,x8):
        x=cells(x8);assert len(x)==8 and BASE<=x and not x&BEFORE and not v.won(x)
        direct=[];known=[]
        for erased in sorted(x-BASE):
            y=x-{erased};i=index7(y);token=self.core.tokens[i]
            if token:direct.append((token,i,erased))
            elif 81 in y and safe(y):known.append((i,erased))
        if direct:
            _,i,erased=min(direct);return 'core',i,erased
        if known:
            i,erased=min(known);return 'published81',i,erased
        return 'H8',index4(x),None

    def reply8(self,x8):
        x=cells(x8);kind,index,erased=self.projection_seed(x)
        if kind=='core':
            y=x-{erased};assert index7(y)==index
            parent=self.core.policy(y)
            q,cert=response.defensive_response(x,BEFORE,erased,parent['certificate'])
        elif kind=='published81':
            y=x-{erased};assert index7(y)==index and safe(y)
            parent=self.prior.ghost(83,y);q,child=self.prior.step(parent,erased)
            assert child['mode']=='pure' and child['x']==sorted(x) and child['o']==sorted(BEFORE|{q})
            cert=child['certificate']
        else:
            token=self.tokens[self.h8_rank[index]];q,axis,masks=self.rows[token-1]
            cert=[axis,list(masks)]
        assert type(q)is int and q in BOARD-x-BEFORE
        # The public pure responder already checks its actual terminal.
        # Prior mixed policies and the finite literal table are checked here.
        if kind!='core':v.check_cert(x,BEFORE|{q},cert)
        return q,pure_node(x,BEFORE|{q},cert)

    def step(self,node,xp):
        x,o=cells(node['x']),cells(node['o'])
        assert len(x)==len(o) and not x&o and type(xp)is int and xp in BOARD-x-o
        xx=x|{xp};assert not v.won(xx)
        mode=node['mode']
        if mode=='pure':
            assert node['remaining']==0
            q,cert=response.defensive_response(xx,o,xp,node['certificate'])
            if q is None:
                assert cert=='DRAW' and xx|o==BOARD and len(xx)==63 and len(o)==62
                return None,{'mode':'DRAW','x':sorted(xx),'o':sorted(o),'remaining':0}
            assert q in BOARD-xx-o
            return q,pure_node(xx,o|{q},cert)
        assert node['remaining']==1 and len(x)==7 and o==BEFORE
        assert node==self.policy(x)
        if mode=='published81':
            q,child=self.prior.step(node['node'],xp)
            assert child['mode']=='pure' and child['x']==sorted(xx) and child['o']==sorted(o|{q})
            v.check_cert(xx,o|{q},child['certificate'])
            return q,pure_node(xx,o|{q},child['certificate'])
        assert mode=='projection'
        return self.reply8(xx)
