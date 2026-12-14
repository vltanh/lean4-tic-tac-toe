"""Seven exact post-O6 interception books with pure, playable O7 leaves."""
if not __debug__:
    raise RuntimeError('Assertions required.')
from pathlib import Path
import hashlib,json,sys

HERE=Path(__file__).resolve().parent
ROOT=next(p for p in HERE.parents if (p/'ordinary-5x5x5/FiveCube/Board.lean').is_file())
CASE=ROOT/'ordinary-5x5x5';sys.path[:0]=[str(HERE),str(CASE)]
from . import literal_domains as d
from three_round import verify as v
from delayed_counter import response

NAMES=tuple(sorted([f'forced_{h}' for a,b,h in d.FORCED]+['both41_83']))
assert len(NAMES)==7

def meta(path):
    raw=path.read_bytes();return {'bytes':len(raw),'sha256':hashlib.sha256(raw).hexdigest()}

def read(path):
    raw=path.read_bytes();assert len(raw)<=2<<20
    def reject(_):raise ValueError('Nonfinite JSON')
    return json.loads(raw,object_pairs_hook=v.unique_object,parse_constant=reject)

def proof_inputs():
    paths=[HERE/name for name in ('__init__.py','literal_domains.py','literal_source.py','literal_verify.py','h7_ghost41/__init__.py','h7_ghost41/domains41.py')]
    paths += [HERE/'literals'/name/'book.json' for name in NAMES]
    paths += [CASE/name for name in ('three_round/verify.py','three_round/lift_response.py',
        'four_round/verify.py','delayed_counter/response.py','endpoint0_120/proof.py',
        'endpoint0_120/domains.py','bulk_verify/verify.py',
        'strategy_extensions/threat_closure_replay.py','strategy_extensions/threat_closure_geometry.py')]
    return {str(p.relative_to(ROOT)):meta(p) for p in paths}

class Family:
    def __init__(self,require_complete=True):
        self.pins=proof_inputs();self.books={}
        for name in NAMES:
            x,o=d.CASES[name];node=read(HERE/'literals'/name/'book.json')
            assert set(node)=={'x','o','book','unknown'} and node['unknown']==[]
            assert node['x']==sorted(x) and node['o']==sorted(o)
            entries=v.indexed_book(node['book']);assert set(entries)==d.BOARD-x-o and len(entries)==113
            for p,entry in entries.items():
                assert isinstance(entry,list) and len(entry)==2
                q,cert=entry;assert type(q)is int and q in d.BOARD-x-o-{p}
                assert isinstance(cert,list) and len(cert)==2 and not d.geometry.won(o|{q})
            self.books[name]=node
        if require_complete:
            report=read(HERE/'literal_verified.json')
            assert report['format']=='GENERAL-SWAPPED43-LITERALS-VERIFIED-V1'
            assert report['complete_exact_books'] is True and report['books']==7 and report['pure_H7_leaves']==791
            assert report['all_local_games_fresh'] is True and report['all_actual_bindings_fresh'] is True
            assert report['files']==self.pins
        self.pin_check()

    def pin_check(self):
        assert all((ROOT/n).resolve().is_relative_to(ROOT) and meta(ROOT/n)==m for n,m in self.pins.items())

    def start(self,name):
        assert name in NAMES;x,o=d.CASES[name];q,=o-d.O5
        assert o==d.O5|{q} and q in d.BOARD-x-d.O5
        return {'kind':'book','name':name,'reply':q,'x':sorted(x),'o':sorted(o)}

    def advance(self,node,xp):
        x,o=frozenset(v.cells(node['x'])),frozenset(v.cells(node['o']))
        assert len(x)==len(o) and not x&o and not d.geometry.won(x) and not d.geometry.won(o)
        assert type(xp)is int and xp in d.BOARD-x-o
        xx=x|{xp};assert not d.geometry.won(xx)
        if node['kind']=='book':
            name=node['name'];assert node==self.start(name)
            q,cert=self.books[name]['book'][str(xp)]
            assert isinstance(cert,list)
        else:
            assert node['kind']=='handoff'
            q,cert=response.defensive_response(xx,o,xp,node['certificate'])
            if q is None:
                assert cert=='DRAW' and xx|o==d.BOARD
                return {'kind':'DRAW','reply':None,'x':sorted(xx),'o':sorted(o)}
        assert type(q)is int and q in d.BOARD-xx-o;oo=o|{q}
        if cert=='OWIN':
            assert d.geometry.won(oo)
            return {'kind':'OWIN','reply':q,'x':sorted(xx),'o':sorted(oo)}
        assert isinstance(cert,list);v.check_cert(set(xx),set(oo),cert)
        if d.geometry.won(oo):return {'kind':'OWIN','reply':q,'x':sorted(xx),'o':sorted(oo)}
        return {'kind':'handoff','reply':q,'x':sorted(xx),'o':sorted(oo),'certificate':cert}
