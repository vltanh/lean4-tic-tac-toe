"""Actual entry adapters for the explicitly pinned earlier fourth sources.

The old source theorems are premises. This module adds the missing ordinary
O5/O6 routing for the first-diagonal entries, retaining all later policies.
"""
if not __debug__:
    raise RuntimeError('Assertions required')
import gc
from importlib import import_module
import sys
try:
    from . import domains as d
except ImportError:
    import domains as d
sys.path[:0] = [str(d.CASE),str(d.EXT)]
import threat_closure_replay as replay

MODULES = {
    'initial0_prefix':'initial0_prefix.strategy',
    'initial124':'alternate_corner_prefix.strategy',
    'both_corners':'corner_prefix.strategy',
    'initial0_outer_pair':'initial0_outer_pair.strategy',
    'quiet':'threat_closure_quiet_setup',
    'two_round_121.normal_x5':'two_round_121.strategy',
    'first_diagonal':'row_public_reuse',
    'forced_face':'forced_fifth_face.strategy',
    'forced_clean':'forced_fifth_clean.strategy',
    'forced121':'forced_fifth121.strategy',
    'forced_neighbors':'forced_fifth_neighbors.strategy',
    'forced_corners':'threat_closure_corners',
}

def motion_compose(outer,inner):
    group=d.motions(); a,b=group[outer],group[inner]
    return group.index(tuple(a[b[p]] for p in range(125)))

def shape(node):
    x,o=d.cells(node['x']),d.cells(node['o'])
    assert not x&o and not d.won(x)
    q=node['reply']; kind=node['kind']
    if kind=='DRAW':
        assert q is None and len(x)==63 and len(o)==62 and x|o==d.BOARD
        assert not d.won(o)
    else:
        assert type(q) is int and q in o and len(x)==len(o)
        assert (kind=='OWIN')==d.won(o)
    return x,o

class Legacy:
    def __init__(self):
        record=d.read(d.HERE/'legacy_entries.json')
        assert record['format']=='OWNED124-LIFT-LEGACY-ENTRIES-V1'
        self.fourths={d.cells(r['x4'],4):r for r in record['fourths']}
        self.fifths={d.cells(r['x5'],5):r for r in record['fifths']}
        assert len(self.fourths)==1940 and len(self.fifths)==7736
        self.modules={}
        self.active=None; self.family=None; self.diagonal=None
        self.inverses=tuple(tuple(m.index(p) for p in range(125)) for m in d.motions())

    def module(self,name):
        if name not in self.modules:
            self.modules[name]=import_module(MODULES[name])
        return self.modules[name]

    def _drop_active(self):
        if self.family is not None and hasattr(self.family,'close'):
            self.family.close()
        self.family=None; self.active=None
        gc.collect()

    def close(self):
        self._drop_active()
        if self.diagonal is not None:self.diagonal.close()
        self.diagonal=None
        gc.collect()

    def get(self,name,hole=None):
        if name=='first_diagonal':
            # This provider retains at most two small row tables. Keep it
            # across adjacent forced exchanges without rebuilding the much
            # larger normal source; explicit close releases both providers.
            assert hole is None
            if self.diagonal is None:
                self.diagonal=self.module(name).FirstDiagonalFamily()
            return self.diagonal
        key=(name,hole)
        if self.active!=key:
            self._drop_active()
            module=self.module(name)
            if name=='two_round_121.normal_x5':
                assert hole in ('six','early124')
                self.family=module.source(hole).NormalFamily()
            else:
                self.family=module.Family() if hole is None else module.Family(hole)
            self.active=key
        return self.family

    def wrap(self,name,mi,q,child):
        # One historical adapter stores its internal orientation in the node.
        # Its public actual_state and actual_certificate give its external view.
        if name=='initial0_outer_pair':
            x,o=self.module(name).actual_state(child)
            if child.get('mode')=='handoff':
                child=replay.policy_from_certificate(x,o,child['actual_certificate'])
                name='permanent'
        else:
            x,o=d.cells(child['x']),d.cells(child['o'])
        kind=child.get('kind',child.get('mode'))
        if kind in ('handoff','certificate'):
            child=replay.policy_from_certificate(x,o,child['certificate'])
            name='permanent'
        elif kind=='component_handoff':
            child=dict(child,kind='permanent')
            replay.check_policy(child)
            name='permanent'
        elif kind=='permanent':
            name='permanent'
        assert not x&o and not d.won(x)
        mapping=d.motions()[mi]; xx,oo=d.image(x,mapping),d.image(o,mapping)
        if q is None:
            assert kind=='DRAW' and len(x)==63 and x|o==d.BOARD and not d.won(o)
            result={'kind':'DRAW','reply':None,'x':sorted(xx),'o':sorted(oo)}
        else:
            assert type(q) is int and q in o and len(x)==len(o)
            if kind=='OWIN':assert d.won(o)
            result={'kind':'OWIN' if d.won(o) else 'legacy','reply':mapping[q],
                    'x':sorted(xx),'o':sorted(oo),'source':name,'motion':mi,'child':child}
        shape(result)
        return result

    def start_fourth(self,raw):
        x=d.cells(raw,4); row=self.fourths[x]
        mi=row['motion']; m=d.motions()[mi]; sx=d.cells(row['source_x4'],4)
        assert d.image(sx,m)==x
        q=row['reply']; assert q in d.BOARD-x-d.O3
        if row['source']=='baseline':
            assert d.image(d.O3,m)==d.O3
            assert d.image(d.K,m)==d.O3|{q}
            return {'kind':'legacy_fourth','reply':q,'x':sorted(x),'o':sorted(d.O3|{q}),
                    'motion':mi,'source_x4':sorted(sx)}
        assert row['source']=='two_round_121.normal_x5'
        child={'mode':'normal_x5','x':sorted(sx),'o':[0,31,62,124]}
        assert d.image(d.cells(child['o']),m)==d.O3|{q}
        return self.wrap(row['source'],mi,self.inverses[mi][q],child)

    def start_fifth(self,raw,outer=0):
        x=d.cells(raw,5); row=self.fifths[x]
        name=row['source']; sx=d.cells(row['source_x5'],5)
        mi=motion_compose(outer,row['motion'])
        if name=='generic_four':
            assert {1,57,120}<=sx and not sx&{0,31,93,124} and not d.holes(sx,d.K)
            q,child=0,{'mode':'generic_sixth','x':sorted(sx),'o':sorted(d.K|{0})}
        elif name=='forced':
            q,=d.holes(sx,d.K)
            if q in (30,60,90): name='forced_face'
            elif q in (72,112): name='forced_clean'
            elif q==121:name='forced121'
            elif q in (122,123):name='forced_neighbors'
            else:assert q in (24,104,124);name='forced_corners'
            module=self.module(name)
            if name=='forced_corners':child=module.start(q)
            else:
                qq,child=module.initial() if name=='forced121' else module.initial(q)
                assert qq==q
        elif name=='two_round_121.normal_x5':
            assert {1,93,121}<=sx and 33 not in sx
            node={'mode':'normal_x5','x':sorted(sx-{93}),'o':[0,31,62,124]}
            q,child=self.module(name).advance(node,93)
        elif name=='quiet':q,child=self.module(name).start(sx)
        else:q,child=self.module(name).start(sx,None)
        result=self.wrap(name,mi,q,child)
        target=d.image(x,d.motions()[outer]); before=d.image(d.K,d.motions()[outer])
        assert d.cells(result['x'])==target and d.cells(result['o'])==before|{result['reply']}
        assert result['reply'] in d.BOARD-target-before
        return result

    def _generic(self,child,p):
        x,o=d.cells(child['x']),d.cells(child['o']); xx=x|{p}
        quiet=self.module('quiet'); mode=child['mode']
        if mode=='generic_sixth':
            if p==124:
                q=next(q for q in (122,121,123) if q not in xx|o)
                return 'generic_four',q,{'mode':'generic_cut','x':sorted(xx),'o':sorted(o|{q})}
            q,following=quiet.after_six(xx)
            if following['mode']=='postponed':
                return 'generic_four',q,dict(following,mode='generic_postponed')
            return 'quiet',q,following
        if mode=='generic_cut':
            q,following=self.get('first_diagonal').start_cut(xx,o)
            return 'first_diagonal',q,following
        assert mode=='generic_postponed'
        h=child['hole']; assert d.holes(x,d.K|{0})=={h}
        if p==124:
            virtual=d.K|{0,122}
            assert 122 not in xx|o and d.holes(xx,virtual)=={h}
            q,following=self.get('first_diagonal').start_cut(xx,virtual)
            assert q==h and d.cells(following['o'])==o|{122}
            return 'first_diagonal',122,following
        q,following=quiet.advance(dict(child,mode='postponed'),p,self.get('quiet'))
        return 'quiet',q,following

    def advance(self,node,xp):
        x,o=shape(node); assert node['kind'] in ('legacy','legacy_fourth')
        assert type(xp) is int and xp in d.BOARD-x-o
        xx=x|{xp}; assert not d.won(xx)
        mi=node['motion']; moved=self.inverses[mi][xp]
        if node['kind']=='legacy_fourth':
            sx=d.cells(node['source_x4']); assert d.image(sx,d.motions()[mi])==x
            assert o==d.image(d.K,d.motions()[mi])
            if 120 not in sx and moved!=120:
                q=d.motions()[mi][120]; assert q in d.BOARD-xx-o and d.won(o|{q})
                return {'kind':'OWIN','reply':q,'x':sorted(xx),'o':sorted(o|{q})}
            result=self.start_fifth(sx|{moved},mi)
        else:
            name,child=node['source'],node['child']
            if name=='initial0_outer_pair':cx,co=self.module(name).actual_state(child)
            else:cx,co=d.cells(child['x']),d.cells(child['o'])
            assert d.image(cx,d.motions()[mi])==x and d.image(co,d.motions()[mi])==o
            if name=='permanent':q,following=replay.policy_reply(child,moved)
            elif name=='generic_four':name,q,following=self._generic(child,moved)
            elif name=='forced_corners':q,following=self.module(name).advance(child,moved)
            elif name=='first_diagonal':q,following=self.get(name).advance(child,moved)
            elif name=='two_round_121.normal_x5':
                ff=None
                if child['mode']=='delegated' and child['source'] in ('six','early124'):
                    ff=self.get(name,child['source'])
                q,following=self.module(name).advance(child,moved,ff)
            elif name.startswith('forced'):
                hole=None if name=='forced121' else child['hole']
                ff=None if len(cx)<7 else self.get(name,hole)
                q,following=self.module(name).advance(child,moved,ff)
            else:q,following=self.module(name).advance(child,moved,self.get(name))
            result=self.wrap(name,mi,q,following)
        assert d.cells(result['x'])==xx
        q=result['reply']
        if q is None:assert result['kind']=='DRAW' and d.cells(result['o'])==o
        else:assert q in d.BOARD-xx-o and d.cells(result['o'])==o|{q}
        return result
