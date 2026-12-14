"""Exact ordinary H7 source with pure terminal leaves; completed receipt required."""
if not __debug__:
    raise RuntimeError('Assertions required.')
from array import array
from pathlib import Path
import hashlib,json,sys

HERE=Path(__file__).resolve().parent
ROOT=next(p for p in HERE.parents if (p/'ordinary-5x5x5/FiveCube/Board.lean').is_file())
CASE=ROOT/'ordinary-5x5x5';sys.path[:0]=[str(HERE),str(CASE)]
from . import domains83 as d
from three_round import verify as v
from delayed_counter import response

def meta(path):
    raw=path.read_bytes();return {'bytes':len(raw),'sha256':hashlib.sha256(raw).hexdigest()}

def read(path):
    raw=path.read_bytes();assert len(raw)<=4<<20
    def reject(_):raise ValueError('Nonfinite JSON')
    return json.loads(raw,object_pairs_hook=v.unique_object,parse_constant=reject)

def proof_inputs():
    names=['domains83.py','source83.py','verify83.py','table.json','table.coverage','late.json']
    paths=[HERE/n for n in names]+[HERE/'__init__.py',HERE.parent/'__init__.py']
    paths += [CASE/n for n in ('three_round/verify.py','three_round/lift_response.py',
        'four_round/verify.py','delayed_counter/response.py','endpoint0_120/proof.py',
        'endpoint0_120/domains.py','bulk_verify/verify.py','bulk_verify/check.cpp',
        'matching_reduction/hall_components.hpp','strategy_extensions/threat_closure_replay.py',
        'strategy_extensions/threat_closure_geometry.py')]
    return {str(p.relative_to(ROOT)):meta(p) for p in paths}

class Family:
    def __init__(self,require_complete=True):
        self.pins=proof_inputs()
        if require_complete:
            report=read(HERE/'verified.json')
            assert report['format']=='GENERAL-SWAPPED43-GHOST83-VERIFIED-V1'
            assert report['complete_exact_source'] is True and report['positions']==6441
            assert report['all_terminal_leaves_pure'] is True and report['maximum_source_round']<=8
            assert report['all_local_games_fresh'] is True and report['all_actual_matchings_fresh'] is True
            assert report['files']==self.pins
        self.table=read(HERE/'table.json')
        assert set(self.table)=={'base_x','base_o','degree','variables','total','covered','supports'}
        assert self.table['base_x']==sorted(d.BASE) and self.table['base_o']==sorted(d.BEFORE)
        assert self.table['degree']==2 and self.table['variables']==list(d.VARIABLES) and self.table['total']==6441
        raw=(HERE/'table.coverage').read_bytes();assert len(raw)==4*6441
        self.tokens=array('I');self.tokens.frombytes(raw);assert self.tokens.itemsize==4
        if sys.byteorder!='little':self.tokens.byteswap()
        assert all(t==0 or 1<=t<=len(self.table['supports']) for t in self.tokens)
        assert self.table['covered']==sum(bool(t) for t in self.tokens)
        self.late=v.indexed_book(read(HERE/'late.json'))
        assert set(self.late)=={i for i,t in enumerate(self.tokens) if not t}
        self.pin_check()

    def pin_check(self):
        assert all((ROOT/n).resolve().is_relative_to(ROOT) and meta(ROOT/n)==pin for n,pin in self.pins.items())

    def find(self,x7):
        i=d.index(x7);x=frozenset(x7);token=self.tokens[i]
        if token:
            final,axis,masks=self.table['supports'][token-1]
            o=frozenset(v.cells(final));q,=o-d.BEFORE
            assert o==d.BEFORE|{q} and q in d.BOARD-x-d.BEFORE and not d.won(o)
            cert=[axis,list(masks)];v.check_cert(set(x),set(o),cert)
            return q,cert
        entry=self.late[i];assert set(entry)=={'reply','node'}
        q,node=entry['reply'],entry['node']
        assert type(q)is int and q in d.BOARD-x-d.BEFORE
        assert set(node)=={'x','o','book','unknown'} and node['unknown']==[]
        assert node['x']==sorted(x) and node['o']==sorted(d.BEFORE|{q})
        assert set(v.indexed_book(node['book']))==d.BOARD-x-d.BEFORE-{q}
        return q,node

    def start(self,x7):
        q,result=self.find(x7);x=frozenset(x7);o=d.BEFORE|{q}
        node={'kind':'handoff' if isinstance(result,list) else 'reserve',
              'reply':q,'x':sorted(x),'o':sorted(o)}
        node['certificate' if isinstance(result,list) else 'continuation']=result
        return node

    def advance(self,node,xp):
        x,o=frozenset(v.cells(node['x'])),frozenset(v.cells(node['o']))
        assert len(x)==len(o) and not x&o and not d.won(x) and not d.won(o)
        assert type(xp)is int and xp in d.BOARD-x-o
        xx=x|{xp};assert not d.won(xx)
        if node['kind']=='reserve':
            assert node==self.start(sorted(x))
            q,cert=node['continuation']['book'][str(xp)]
            assert isinstance(cert,list) and type(q)is int and q in d.BOARD-xx-o
        else:
            assert node['kind']=='handoff'
            q,cert=response.defensive_response(xx,o,xp,node['certificate'])
            if q is None:
                assert cert=='DRAW' and xx|o==d.BOARD
                return {'kind':'DRAW','reply':None,'x':sorted(xx),'o':sorted(o)}
        assert type(q)is int and q in d.BOARD-xx-o;oo=o|{q}
        if cert=='OWIN':
            assert d.won(oo);return {'kind':'OWIN','reply':q,'x':sorted(xx),'o':sorted(oo)}
        assert isinstance(cert,list);v.check_cert(set(xx),set(oo),cert)
        if d.won(oo):
            return {'kind':'OWIN','reply':q,'x':sorted(xx),'o':sorted(oo)}
        return {'kind':'handoff','reply':q,'x':sorted(xx),'o':sorted(oo),'certificate':cert}

def start(x7,family):return family.start(x7)
def advance(node,xp,family):return family.advance(node,xp)
