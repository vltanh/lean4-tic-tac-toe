"""Complete-receipt-gated ordinary strategy for the single special104 fifth."""
if not __debug__:
    raise RuntimeError('Assertions required.')
from array import array
from pathlib import Path
import hashlib,json,sys

HERE=Path(__file__).resolve().parent
ROOT=next(p for p in HERE.parents if (p/'ordinary-5x5x5/FiveCube/Board.lean').is_file())
CASE=ROOT/'ordinary-5x5x5';sys.path[:0]=[str(HERE),str(CASE)]
from . import domains104 as d
from three_round import verify as v
from delayed_counter import response

def meta(path):
    raw=path.read_bytes();return {'bytes':len(raw),'sha256':hashlib.sha256(raw).hexdigest()}

def read(path):
    raw=path.read_bytes();assert len(raw)<=4<<20
    def reject(_):raise ValueError('Nonfinite JSON')
    return json.loads(raw,object_pairs_hook=v.unique_object,parse_constant=reject)

def proof_inputs():
    paths=[HERE/n for n in ('domains104.py','source104.py','verify104.py',
        'table.json','table.coverage','late.json','early31.json')]
    paths += [HERE/'__init__.py',HERE.parent/'__init__.py']
    paths += [CASE/n for n in ('three_round/verify.py','three_round/lift_response.py',
        'four_round/verify.py','delayed_counter/response.py','endpoint0_120/proof.py',
        'endpoint0_120/domains.py','bulk_verify/verify.py','bulk_verify/check.cpp',
        'matching_reduction/hall_components.hpp','strategy_extensions/threat_closure_replay.py',
        'strategy_extensions/threat_closure_geometry.py')]
    return {str(p.relative_to(ROOT)):meta(p) for p in paths}

def cells(raw,count=None):
    assert isinstance(raw,(list,tuple,set,frozenset))
    assert all(type(p)is int and p in d.BOARD for p in raw)
    x=frozenset(raw);assert len(raw)==len(x)
    if count is not None:assert len(x)==count
    return x

def exact_book(node,x,o):
    assert isinstance(node,dict) and set(node)=={'x','o','book','unknown'}
    assert node['x']==sorted(x) and node['o']==sorted(o) and node['unknown']==[]
    entries=v.indexed_book(node['book']);assert set(entries)==d.BOARD-x-o
    return entries

class Family:
    def __init__(self,require_complete=True):
        self.pins=proof_inputs()
        if require_complete:
            report=read(HERE/'verified.json')
            assert report['format']=='GENERAL-SWAPPED43-SPECIAL104-VERIFIED-V1'
            assert report['complete_fifth_controller'] is True
            assert report['x5']==sorted(d.BASE) and report['o4']==sorted(d.O4)
            assert report['main_positions']==6441 and report['actual_setup_bindings']==12995
            assert report['maximum_handoff_round']<=8 and report['all_terminal_leaves_pure'] is True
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
        self.early=read(HERE/'early31.json')
        self.early_entries=exact_book(self.early,d.EARLY_X,d.EARLY_O)
        assert len(self.early_entries)==113
        self.pin_check()

    def pin_check(self):
        assert all((ROOT/n).resolve().is_relative_to(ROOT) and meta(ROOT/n)==pin for n,pin in self.pins.items())

    def find_main(self,x7):
        i=d.index(x7);x=cells(x7,7);token=self.tokens[i]
        if token:
            final,axis,masks=self.table['supports'][token-1]
            o=frozenset(v.cells(final));q,=o-d.BEFORE
            assert o==d.BEFORE|{q} and q in d.BOARD-x-d.BEFORE and not d.won(o)
            cert=[axis,list(masks)];v.check_cert(x,o,cert);return q,cert
        entry=self.late[i];assert set(entry)=={'reply','node'}
        q,node=entry['reply'],entry['node']
        assert type(q)is int and q in d.BOARD-x-d.BEFORE
        exact_book(node,x,d.BEFORE|{q});return q,node

    def adopt(self,x,o,q,result):
        assert len(x)==len(o)+1 and not x&o and not d.won(x) and not d.won(o)
        assert type(q)is int and q in d.BOARD-x-o
        oo=o|{q};assert not d.won(oo)
        node={'kind':'handoff'if isinstance(result,list)else'reserve',
              'reply':q,'x':sorted(x),'o':sorted(oo)}
        if isinstance(result,list):
            v.check_cert(x,oo,result);node['certificate']=result
        else:
            exact_book(result,x,oo);node['continuation']=result
        return node

    def start(self,x5):
        x=cells(x5,5);assert x==d.BASE and not x&d.O4 and not d.won(x)
        assert not d.won(d.O5)
        return {'kind':'setup6','reply':41,'x':sorted(x),'o':sorted(d.O5)}

    def advance(self,node,xp):
        x,o=cells(node['x']),cells(node['o'])
        assert len(x)==len(o) and not x&o and not d.won(x) and not d.won(o)
        assert type(xp)is int and xp in d.BOARD-x-o
        xx=x|{xp};assert not d.won(xx)
        kind=node['kind']
        if kind=='setup6':
            assert node==self.start(sorted(d.BASE))
            q=83 if xp==31 else 31;oo=o|{q}
            assert q in d.BOARD-xx-o and not d.won(oo)
            return {'kind':'early7'if xp==31 else'main7','reply':q,
                    'x':sorted(xx),'o':sorted(oo)}
        if kind=='main7':
            assert len(x)==6 and d.BASE<=x and o==d.BEFORE and node['reply']==31
            q,result=self.find_main(sorted(xx));return self.adopt(xx,o,q,result)
        if kind=='early7':
            assert x==d.EARLY_X and o==d.EARLY_O and node['reply']==83
            q,result=self.early_entries[xp];return self.adopt(xx,o,q,result)
        if kind=='reserve':
            assert len(x)==7
            entries=exact_book(node['continuation'],x,o);q,cert=entries[xp]
            assert isinstance(cert,list);return self.adopt(xx,o,q,cert)
        assert kind=='handoff'
        q,cert=response.defensive_response(xx,o,xp,node['certificate'])
        if q is None:
            assert cert=='DRAW' and xx|o==d.BOARD
            return {'kind':'DRAW','reply':None,'x':sorted(xx),'o':sorted(o)}
        assert type(q)is int and q in d.BOARD-xx-o;oo=o|{q}
        if cert=='OWIN':
            assert d.won(oo);return {'kind':'OWIN','reply':q,'x':sorted(xx),'o':sorted(oo)}
        assert isinstance(cert,list);v.check_cert(xx,oo,cert)
        if d.won(oo):return {'kind':'OWIN','reply':q,'x':sorted(xx),'o':sorted(oo)}
        return {'kind':'handoff','reply':q,'x':sorted(xx),'o':sorted(oo),'certificate':cert}

def start(x5,family):return family.start(x5)
def advance(node,xp,family):return family.advance(node,xp)
