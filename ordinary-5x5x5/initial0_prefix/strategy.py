"""Constructive initially-owned0 prefix using exact, checked source entries."""
if not __debug__:
    raise RuntimeError('Assertions are required.')
from pathlib import Path
import importlib.util
import sys

from initial0_prefix import domains as d, sources
from three_round import verify as v
from initial0_normal import strategy as normal
from initial0_corner_roots import strategy as small
from initial0_startup_small import strategy as startup
from corner_prefix import strategy as early


def cells(value):
    assert isinstance(value,(list,tuple,set,frozenset))
    return frozenset(v.cells(list(value)))


class Family:
    """Lazy published premises; the unfinished outer source is never inferred."""
    def __init__(self):
        self.outer_module=sources
        self._normal=self._early=self._small=self._startup=self._outer=None

    @property
    def normal(self):
        if self._normal is None:self._normal=normal.Family()
        return self._normal

    @property
    def early(self):
        if self._early is None:self._early=early.Family()
        return self._early

    @property
    def small(self):
        if self._small is None:self._small=small.Family()
        return self._small

    @property
    def startup(self):
        if self._startup is None:self._startup=startup.Family()
        return self._startup

    @property
    def outer(self):
        if self.outer_module is None:
            raise RuntimeError('The complete fixed24 outer source has not been supplied.')
        if self._outer is None:self._outer=self.outer_module.Family()
        return self._outer

    def outer_start(self,x7):
        q,child=self.outer_module.start(x7,self.outer) if self.outer_module is not None else (None,None)
        if child is None:
            raise RuntimeError('The complete fixed24 outer source has not been supplied.')
        return q,adopt_outer(child)


def state(mode,x,o,**extra):
    x,o=cells(x),cells(o)
    assert len(x)==len(o) and not x&o and not d.won(x) and not d.won(o)
    return {'mode':mode,'x':sorted(x),'o':sorted(o),**extra}


def adopt(child,kind):
    if child['mode'] in ('handoff','OWIN','DRAW'):
        return child
    assert kind in ('normal','early')
    return {'mode':kind+'_delegate','x':child['x'],'o':child['o'],'delegate':child}


def adopt_outer(child):
    x,o=cells(child['x']),cells(child['o'])
    assert len(x)==len(o)<=9 and not x&o and not d.won(x)
    if child['kind']=='handoff':
        v.check_cert(set(x),set(o),child['certificate'])
        return {'mode':'handoff','x':sorted(x),'o':sorted(o),'certificate':child['certificate']}
    assert child['kind'] in ('reserve','shared','shared_late')
    return state('outer_delegate',x,o,delegate=child)


def canonical_advance(node,xp,family):
    x,o=cells(node['x']),cells(node['o'])
    assert len(x)==len(o) and not x&o and not d.won(x) and not d.won(o)
    assert type(xp) is int and xp in d.BOARD-x-o
    xx=x|{xp};assert not d.won(xx);mode=node['mode']
    if mode=='sixth':
        assert len(x)==5 and d.B<=x and o==d.O5 and not x&{100,124}
        q,kind=d.sixth(xx)
        return q,state(kind+'_seventh',xx,o|{q},hole=q)
    if mode=='normal_seventh':
        assert len(x)==6 and d.B<=x and o==d.C
        q,child=normal.start(xx,family.normal)
        assert cells(child['x'])==xx and cells(child['o'])==o|{q}
        return q,adopt(child,'normal')
    if mode=='outer_seventh':
        assert len(x)==6 and d.B|{124}<=x and o==d.OUTER
        return family.outer_start(xx)
    if mode=='forced_seventh':
        h=node['hole']
        assert len(x)==6 and o==d.O5|{h} and h!=124 and d.holes(x,d.O5)=={h}
        assert d.max_live(x,o)<=2 and not d.holes(xx,o)
        q,kind=d.forced_route(xx,h)
        if kind=='normal_blocked':
            child=normal.blocked_start(xx,h,family.normal)
            assert cells(child['x'])==xx and cells(child['o'])==o|{q}
            return q,adopt(child,'normal')
        if kind=='outer_direct':
            assert o==d.OUTER
            return family.outer_start(xx)
        if kind=='outer_commuted':
            virtual_q,child=family.outer_start(xx)
            assert virtual_q==h and d.holes(xx,d.OUTER)=={h}
            assert q==100 and cells(child['x'])==xx and cells(child['o'])==o|{q}
            return q,child
        assert kind=='both_corner_commuted' and q==31
        virtual_q,child=early.early124_start(xx,family.early)
        assert virtual_q==h and d.holes(xx,early.d.E6)=={h}
        assert cells(child['x'])==xx and cells(child['o'])==o|{q}
        return q,adopt(child,'early')
    if mode=='normal_delegate':
        delegate=node['delegate'];assert cells(delegate['x'])==x and cells(delegate['o'])==o
        q,child=normal.advance(delegate,xp,family.normal)
        return q,adopt(child,'normal')
    if mode=='early_delegate':
        delegate=node['delegate'];assert cells(delegate['x'])==x and cells(delegate['o'])==o
        q,child=early.canonical_advance(delegate,xp,family.early)
        return q,adopt(child,'early')
    assert mode=='outer_delegate'
    delegate=node['delegate'];assert cells(delegate['x'])==x and cells(delegate['o'])==o
    q,child=family.outer_module.advance(delegate,xp,family.outer)
    assert cells(child['x'])==xx and cells(child['o'])==o|{q}
    return q,adopt_outer(child)


def wrap(child,name):
    back=d.INVERSES[name]
    x,o=d.image(cells(child['x']),back),d.image(cells(child['o']),back)
    assert len(x)==len(o)<=10 and not x&o and not d.won(x)
    mode=child['mode']
    if mode=='handoff':
        cert=normal.image_certificate(child['certificate'],back)
        v.check_cert(set(x),set(o),cert)
        return {'mode':'handoff','x':sorted(x),'o':sorted(o),'certificate':cert}
    if mode=='OWIN':
        assert d.won(o);return {'mode':mode,'x':sorted(x),'o':sorted(o)}
    if mode=='DRAW':
        assert x|o==d.BOARD and not d.won(o)
        return {'mode':mode,'x':sorted(x),'o':sorted(o)}
    assert not d.won(o)
    return {'mode':'prefix','orientation':name,'x':sorted(x),'o':sorted(o),'canonical':child}


def adopt_small(child):
    x,o=small.actual_state(child)
    if child['mode'] in ('handoff','OWIN'):
        result={'mode':child['mode'],'x':sorted(x),'o':sorted(o)}
        if child['mode']=='handoff':
            result['certificate']=child['actual_certificate'];v.check_cert(set(x),set(o),result['certificate'])
        else:assert d.won(o)
        return result
    return {'mode':'small_delegate','x':sorted(x),'o':sorted(o),'delegate':child}


def adopt_startup(child):
    x,o=cells(child['x']),cells(child['o'])
    if child['kind']=='handoff':
        v.check_cert(set(x),set(o),child['certificate'])
        return {'mode':'handoff','x':sorted(x),'o':sorted(o),'certificate':child['certificate']}
    return {'mode':'startup_delegate','x':sorted(x),'o':sorted(o),'delegate':child}


def start(x5,family=None):
    x=cells(x5);name,xx=d.normalize(x)
    if name=='small':
        q,child=small.fifth(x);return q,adopt_small(child)
    if name=='startup':
        q,child=startup.start(x,d.K,None)
        return q,adopt_startup(child)
    q=d.INVERSES[name][0]
    assert q in d.BOARD-x-d.K
    node=wrap(state('sixth',xx,d.O5),name)
    assert cells(node['x'])==x and cells(node['o'])==d.K|{q}
    return q,node


def advance(node,xp,family):
    x,o=cells(node['x']),cells(node['o'])
    assert type(xp) is int and xp in d.BOARD-x-o
    if node['mode']=='small_delegate':
        delegate=node['delegate'];assert small.actual_state(delegate)==(x,o)
        q,child=small.advance(delegate,xp,family.small);actual=adopt_small(child)
    elif node['mode']=='startup_delegate':
        delegate=node['delegate'];assert cells(delegate['x'])==x and cells(delegate['o'])==o
        q,child=startup.advance(delegate,xp,family.startup);actual=adopt_startup(child)
    else:
        assert node['mode']=='prefix'
        name=node['orientation'];mapping=d.MAPS[name];back=d.INVERSES[name]
        canonical=node['canonical']
        assert cells(canonical['x'])==d.image(x,mapping) and cells(canonical['o'])==d.image(o,mapping)
        qq,child=canonical_advance(canonical,mapping[xp],family)
        q=back[qq];actual=wrap(child,name)
    assert q in d.BOARD-x-o-{xp}
    assert cells(actual['x'])==x|{xp} and cells(actual['o'])==o|{q}
    return q,actual
