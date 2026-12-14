"""Actual ordinary defense of all 116 generalized swapped43 fifth roots with104 free."""
if not __debug__:
    raise RuntimeError('Assertions required.')
from pathlib import Path
import sys

HERE=Path(__file__).resolve().parent
sys.path[:0]=[str(HERE),str(HERE/'h7_ghost41'),str(HERE/'h7_ghost83')]
from . import literal_source as small
from .h7_ghost41 import source41
from .h7_ghost83 import source83

d=small.d;v=small.v;response=small.response;ROOT=small.ROOT
BOARD=d.BOARD;BASE=d.BASE;O4=d.O4;O5=d.O5;ENDS=frozenset({41,83})
DOMAIN=BOARD-BASE-O5
assert len(DOMAIN)==116

def proof_inputs():
    result={}
    for source in (small,source41,source83):
        for n,m in source.proof_inputs().items():
            assert n not in result or result[n]==m
            result[n]=m
    for path in (HERE/'normal_strategy.py',HERE/'normal_verify.py',
                 HERE/'literal_verified.json',HERE/'h7_ghost41/verified.json',HERE/'h7_ghost83/verified.json'):
        result[str(path.relative_to(ROOT))]=small.meta(path)
    return result

def cells(raw):return frozenset(v.cells(raw))

class Family:
    def __init__(self,require_complete=True):
        self.literal=small.Family();self.sources={41:source41.Family(),83:source83.Family()}
        self.pins=proof_inputs()
        if require_complete:
            report=small.read(HERE/'normal_verified.json')
            assert report['format']=='GENERAL-SWAPPED43-NORMAL-VERIFIED-V1'
            assert report['complete_116_fifth_roots'] is True and report['maximum_handoff_round']<=8
            assert report['all_actual_setup_and_seventh_calls'] is True
            assert report['files']==self.pins
        self.pin_check()

    def pin_check(self):
        assert all((ROOT/n).resolve().is_relative_to(ROOT) and small.meta(ROOT/n)==m for n,m in self.pins.items())

    def start(self,raw):
        x=cells(raw);assert len(x)==5 and BASE<=x and not x&O4 and not d.geometry.won(x)
        a,=x-BASE;assert a in DOMAIN and 104 in BOARD-x-O4
        return {'kind':'sixth','reply':104,'x':sorted(x),'o':sorted(O5)}

    def source(self,ghost,x):
        assert ghost in ENDS
        node=self.sources[ghost].start(sorted(x))
        if node['kind']=='reserve':
            return {'kind':'source_reserve','source':ghost,'reply':node['reply'],
                    'x':node['x'],'o':node['o'],'inner':node}
        assert node['kind']=='handoff';return node

    def advance(self,node,xp):
        x,o=cells(node['x']),cells(node['o'])
        assert len(x)==len(o) and not x&o and not d.geometry.won(x) and not d.geometry.won(o)
        assert type(xp)is int and xp in BOARD-x-o
        xx=x|{xp};assert not d.geometry.won(xx)
        if node['kind']=='sixth':
            assert node==self.start(sorted(x))
            hs=d.geometry.holes(xx,o);assert len(hs)<=1
            if hs:
                q,=hs;name=f'forced_{q}'
                assert name in small.NAMES and d.CASES[name]==(xx,o|{q})
                inner=self.literal.start(name)
                return {'kind':'literal','name':name,'reply':q,'x':inner['x'],'o':inner['o'],'inner':inner}
            owned=xx&ENDS
            if len(owned)==2:
                name='both41_83';inner=self.literal.start(name)
                assert cells(inner['x'])==xx and cells(inner['o'])==o|{31}
                return {'kind':'literal','name':name,'reply':31,'x':inner['x'],'o':inner['o'],'inner':inner}
            if owned:
                ghost,=owned;mate,=ENDS-owned
                assert mate in BOARD-xx-o
                return {'kind':'source7','source':ghost,'reply':mate,'x':sorted(xx),'o':sorted(o|{mate})}
            assert 83 in BOARD-xx-o
            return {'kind':'counter','reply':83,'x':sorted(xx),'o':sorted(o|{83})}
        if node['kind']=='source7':
            ghost=node['source'];mate,=ENDS-{ghost}
            assert ghost in ENDS and len(x)==6 and BASE|{ghost}<=x
            assert not x&{mate} and o==O5|{mate}
            return self.source(ghost,xx)
        if node['kind']=='counter':
            assert len(x)==6 and BASE<=x and not x&ENDS and o==O5|{83}
            assert not d.geometry.holes(x,o)
            if xp==41:return self.source(41,xx)
            assert 41 in BOARD-xx-o and d.geometry.won(o|{41})
            return {'kind':'OWIN','reply':41,'x':sorted(xx),'o':sorted(o|{41})}
        if node['kind']=='literal':
            assert node['inner']==self.literal.start(node['name'])
            assert node['x']==node['inner']['x'] and node['o']==node['inner']['o'] and node['reply']==node['inner']['reply']
            return self.literal.advance(node['inner'],xp)
        if node['kind']=='source_reserve':
            assert node['source']in ENDS and node['inner']['kind']=='reserve'
            assert node['x']==node['inner']['x'] and node['o']==node['inner']['o'] and node['reply']==node['inner']['reply']
            child=self.sources[node['source']].advance(node['inner'],xp)
            assert child['kind']=='handoff';return child
        assert node['kind']=='handoff'
        q,cert=response.defensive_response(xx,o,xp,node['certificate'])
        if q is None:
            assert cert=='DRAW' and xx|o==BOARD
            return {'kind':'DRAW','reply':None,'x':sorted(xx),'o':sorted(o)}
        assert type(q)is int and q in BOARD-xx-o;oo=o|{q}
        if cert=='OWIN':
            assert d.geometry.won(oo)
            return {'kind':'OWIN','reply':q,'x':sorted(xx),'o':sorted(oo)}
        assert isinstance(cert,list);v.check_cert(set(xx),set(oo),cert)
        if d.geometry.won(oo):return {'kind':'OWIN','reply':q,'x':sorted(xx),'o':sorted(oo)}
        return {'kind':'handoff','reply':q,'x':sorted(xx),'o':sorted(oo),'certificate':cert}

def start(x5,family):return family.start(x5)
def advance(node,xp,family):return family.advance(node,xp)
