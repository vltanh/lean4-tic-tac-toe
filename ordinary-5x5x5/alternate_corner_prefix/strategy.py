"""Actual ordinary replies for the 6,783 quiet initially-X124 roots."""
if not __debug__:
    raise RuntimeError('Run with assertions enabled.')

from array import array
import json
from math import comb
from pathlib import Path
import sys

HERE=Path(__file__).resolve().parent
CASE=HERE.parent
sys.path.insert(0,str(CASE))
from alternate_corner_prefix import domains as d, sources
from alternate_corner_normal import strategy as normal
from corner_prefix import strategy as early
from corner_normal.strategy import image_certificate,terminal
from three_round import verify as v

MAPS={name:d.motion(name) for name in ('D2','D3')}
MAPS['identity']=tuple(range(125))
BACK={name:tuple(f.index(p) for p in range(125)) for name,f in MAPS.items()}
XY=tuple(25*(p//5%5)+5*(p//25)+p%5 for p in range(125))
O5=d.K|{0}
OUTER_BEFORE=d.K|{0,24}
STARTUP=frozenset((1,24,104,120,124))
STARTUP_BEFORE=d.K|{0,100}
STARTUP_LATE={
    frozenset((1,24,48,72,104,120,124)):96,
    frozenset((1,24,72,96,104,120,124)):48,
}
OUTER_LATER_SPECS={
    'outer110':(frozenset((19,100,105,115,120,124)),OUTER_BEFORE|{110},2),
    'outer94':(frozenset((19,44,69,100,119,120,124)),OUTER_BEFORE|{94},1),
    'outer16':(frozenset((15,17,18,19,100,120,124)),OUTER_BEFORE|{16},1),
}


def cells(value):
    return normal.cells(value)


def image(points,f):
    return frozenset(f[p] for p in points)


class Family:
    def __init__(self):
        manifest, _ = sources.checked_files()
        archive = sources.Archive(manifest)
        self.normal = normal.Family()
        self.early = early.Family()
        self.tables = {name: sources.Table(name, archive) for name in sources.FRAMES}
        self.outer = self.tables['outer124']
        self.outer_later = {name: self.tables[name] for name in OUTER_LATER_SPECS}
        self.outer_late = sources.outer_bindings(self.outer, self.outer_later)
        self.startup = self.tables['startup']
        self.startup_later = {h: self.tables['startup'+str(h)] for h in (48, 96)}
        sources.startup_bindings(self.startup, self.startup_later)

    def outer_response(self,x):
        x=cells(x);index=self.outer.index(x)
        if self.outer.tokens[index] != sources.LATE:
            q,cert=self.outer.find(x)
            return q,terminal(x,self.outer.before|{q},cert)
        label,h=self.outer_late[index]
        assert h in d.BOARD-x-self.outer.before and d.holes(x,self.outer.before)=={h}
        return h,state('outer_later',x,self.outer.before|{h},label=label)


def adopt(child,kind):
    assert len(child['x'])==len(child['o'])
    if child['mode'] in ('handoff','OWIN','DRAW'):
        return child
    assert kind in ('normal','early')
    return {'mode':kind+'_delegate','x':child['x'],'o':child['o'],'delegate':child}


def state(mode,x,o,**extra):
    assert len(x)==len(o) and not x&o and not d.won(x) and not d.won(o)
    return {'mode':mode,'x':sorted(x),'o':sorted(o),**extra}


def canonical_advance(node,xp,family):
    x,o=cells(node['x']),cells(node['o'])
    assert len(x)==len(o) and not x&o and not d.won(x) and not d.won(o)
    assert type(xp) is int and xp in d.BOARD-x-o
    xx=x|{xp};mode=node['mode'];assert not d.won(xx)
    if mode=='sixth':
        assert len(x)==5 and d.B<=x and o==O5 and not x&{24,124}
        hs=d.holes(xx,o);assert len(hs)<=1
        if hs:
            h,=hs
            assert all(e&(o|{h}) or len(e&xx)<=2 for e in d.LINES)
            child=state('normal_seventh' if h==124 else 'forced_sixth',xx,o|{h},hole=h)
            return h,child
        q=24 if 124 in xx else 124
        assert q in d.BOARD-xx-o
        return q,state('outer_seventh' if q==24 else 'normal_seventh',xx,o|{q})
    if mode=='startup_reuse_sixth':
        assert len(x)==5 and d.B|{124}<=x and o==O5 and not x&{0,24}
        assert x-(d.B|{124}) in (frozenset({20}),frozenset({104}))
        assert not d.holes(xx,o)
        q=31 if xp==24 else 24
        assert q in d.BOARD-xx-o
        return q,state('early124_seventh' if xp==24 else 'outer_seventh',xx,o|{q})
    if mode=='normal_seventh':
        assert len(x)==6 and d.B<=x and o==d.C
        q,child=normal.start(xx,family.normal)
        assert cells(child['x'])==xx and cells(child['o'])==o|{q}
        return q,adopt(child,'normal')
    if mode=='outer_seventh':
        assert len(x)==6 and d.B|{124}<=x and o==OUTER_BEFORE
        return family.outer_response(xx)
    if mode=='forced_sixth':
        h=node['hole']
        assert len(x)==6 and o==O5|{h} and h!=124 and d.holes(x,O5)=={h}
        assert not d.holes(xx,o)
        if 124 not in xx:
            q=124;child=normal.blocked_start(xx,h,family.normal)
            assert cells(child['x'])==xx and cells(child['o'])==o|{q}
            return q,adopt(child,'normal')
        if h==24:
            assert o==OUTER_BEFORE
            return family.outer_response(xx)
        if 24 not in xx:
            virtual_q,child=family.outer_response(xx)
            assert virtual_q==h and d.holes(xx,OUTER_BEFORE)=={h}
            q=24;assert o|{q}==OUTER_BEFORE|{virtual_q}
            assert cells(child['x'])==xx and cells(child['o'])==o|{q}
            return q,child
        fixed=frozenset((19,24,100,120,124))
        assert fixed<=xx and len(xx-fixed)==2 and not (xx-fixed)&{0,31,93,124}
        virtual_q,child=early.early124_start(xx,family.early)
        assert virtual_q==h and d.holes(xx,early.d.E6)=={h}
        q=31;assert q in d.BOARD-xx-o
        assert cells(child['x'])==xx and cells(child['o'])==o|{q}
        return q,adopt(child,'early')
    if mode=='early124_seventh':
        assert len(x)==6 and early.d.B<=x and o==early.d.E6 and not x&{31,93}
        q,child=early.early124_start(xx,family.early)
        return q,adopt(child,'early')
    if mode=='outer_later':
        assert len(x)==7 and node['label'] in family.outer_later
        table=family.outer_later[node['label']]
        assert table.base<=x and len(x-table.base)==table.degree-1 and o==table.before
        q,cert=table.find(xx)
        return q,terminal(xx,o|{q},cert)
    if mode=='startup_sixth':
        assert x==STARTUP and o==O5 and not d.holes(xx,o)
        q=20 if xp==100 else 100
        assert q in d.BOARD-xx-o
        return q,state('startup_seventh',xx,o|{q},flip=(xp==100))
    if mode=='startup_seventh':
        assert len(x)==6 and STARTUP<=x and type(node['flip']) is bool
        f=XY if node['flip'] else MAPS['identity']
        virtual=image(xx,f);assert image(o,f)==STARTUP_BEFORE
        if family.startup.token(virtual) != sources.LATE:
            q,cert=family.startup.find(virtual);reply=f[q]
            return reply,terminal(xx,o|{reply},image_certificate(cert,f))
        h=STARTUP_LATE[virtual];reply=f[h]
        assert d.holes(xx,o)=={reply} and reply in d.BOARD-xx-o
        return reply,state('startup_later',xx,o|{reply},flip=node['flip'],hole=h)
    if mode=='startup_later':
        assert len(x)==7
        f=XY if node['flip'] else MAPS['identity']
        table=family.startup_later[node['hole']]
        assert image(x,f)==table.base and image(o,f)==table.before
        q,cert=table.find(image(xx,f));reply=f[q]
        return reply,terminal(xx,o|{reply},image_certificate(cert,f))
    if mode=='normal_delegate':
        delegate=node['delegate'];assert cells(delegate['x'])==x and cells(delegate['o'])==o
        q,child=normal.advance(delegate,xp,family.normal)
        assert cells(child['x'])==xx and cells(child['o'])==o|{q}
        return q,adopt(child,'normal')
    assert mode=='early_delegate'
    delegate=node['delegate'];assert cells(delegate['x'])==x and cells(delegate['o'])==o
    q,child=early.canonical_advance(delegate,xp,family.early)
    assert cells(child['x'])==xx and cells(child['o'])==o|{q}
    return q,adopt(child,'early')


def wrap(node,name):
    back=BACK[name];x,o=image(cells(node['x']),back),image(cells(node['o']),back)
    assert len(x)==len(o) and 5<=len(o)<=10 and not x&o and not d.won(x)
    if node['mode']=='handoff':
        cert=image_certificate(node['certificate'],back)
        v.check_cert(set(x),set(o),cert)
        return {'mode':'handoff','x':sorted(x),'o':sorted(o),'certificate':cert}
    if node['mode']=='OWIN':
        assert d.won(o)
        return {'mode':'OWIN','x':sorted(x),'o':sorted(o)}
    if node['mode']=='DRAW':
        assert x|o==d.BOARD and not d.won(o)
        return {'mode':'DRAW','x':sorted(x),'o':sorted(o)}
    assert not d.won(o)
    return {'mode':'alternate_corner_prefix','x':sorted(x),'o':sorted(o),
            'orientation':name,'canonical':node}


def start(x5,family=None):
    x=cells(x5)
    assert len(x)==5 and d.A|{124}<=x and not x&(d.K|{0})
    assert not d.won(x) and not d.holes(x,d.K)
    if not x&{24,100}:
        name,mode='D2','sixth'
    elif not x&{20,104}:
        name,mode='D3','sixth'
    else:
        choices=[]
        for label in ('D2','D3'):
            xx=image(x,MAPS[label])
            if d.B|{124}<=xx and not xx&{0,24}:
                choices.append(label)
        if choices:
            name,mode=choices[0],'startup_reuse_sixth'
        else:
            assert x==STARTUP
            name,mode='identity','startup_sixth'
    xx=image(x,MAPS[name]);q=BACK[name][0]
    assert q in d.BOARD-x-d.K
    node=wrap(state(mode,xx,O5),name)
    assert cells(node['x'])==x and cells(node['o'])==d.K|{q}
    return q,node


def advance(node,xp,family):
    assert node['mode']=='alternate_corner_prefix'
    x,o=cells(node['x']),cells(node['o'])
    assert type(xp) is int and xp in d.BOARD-x-o
    name=node['orientation'];f=MAPS[name];back=BACK[name]
    canonical=node['canonical']
    assert cells(canonical['x'])==image(x,f) and cells(canonical['o'])==image(o,f)
    q,child=canonical_advance(canonical,f[xp],family)
    reply=back[q];actual=wrap(child,name)
    assert reply in d.BOARD-x-o-{xp}
    assert cells(actual['x'])==x|{xp} and cells(actual['o'])==o|{reply}
    return reply,actual
