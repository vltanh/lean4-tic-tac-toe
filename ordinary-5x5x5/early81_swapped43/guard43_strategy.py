"""Actual ordinary defense of the sole swapped early81 fifth exception."""
if not __debug__:
    raise RuntimeError('Assertions are required.')

from pathlib import Path
import hashlib, json, sys

HERE=Path(__file__).resolve().parent;ROOT=HERE.parents[1]
CASE=ROOT/'ordinary-5x5x5'
sys.path[:0]=[str(CASE),str(CASE/'strategy_extensions')]
from three_round import verify as v
from delayed_counter import response

BOARD=frozenset(range(125));BASE=frozenset({0,1,43,81,91})
O4=frozenset({4,20,33,62});O5=O4|{104};ENDS=frozenset({41,83})


def meta(path):
    raw=path.read_bytes();return {'bytes':len(raw),'sha256':hashlib.sha256(raw).hexdigest()}


def load(path):
    def reject(_):raise ValueError('Nonfinite JSON')
    raw=path.read_bytes();assert len(raw)<=1<<20
    return json.loads(raw,object_pairs_hook=v.unique_object,parse_constant=reject)


def proof_inputs():
    names=['guard43_strategy.py','guard43_verify.py','book_41.json','book_83.json']
    public=['three_round/verify.py','three_round/lift_response.py','four_round/verify.py',
        'delayed_counter/response.py','endpoint0_120/proof.py','endpoint0_120/domains.py',
        'bulk_verify/verify.py','strategy_extensions/threat_closure_replay.py',
        'strategy_extensions/threat_closure_geometry.py']
    paths=[HERE/n for n in names]+[CASE/n for n in public]
    return {str(p.relative_to(ROOT)):meta(p) for p in paths}


def cells(raw):return frozenset(v.cells(raw))


class Family:
    def __init__(self,require_complete=True):
        self.inputs=proof_inputs();self.books={}
        for ghost in sorted(ENDS):
            mate,=ENDS-{ghost};node=load(HERE/f'book_{ghost}.json')
            assert set(node)=={'x','o','book','unknown'} and node['unknown']==[]
            assert node['x']==sorted(BASE|{ghost}) and node['o']==sorted(O5|{mate})
            assert set(v.indexed_book(node['book']))==BOARD-BASE-O5-ENDS
            assert len(node['book'])==113
            for p,row in v.indexed_book(node['book']).items():
                assert isinstance(row,list) and len(row)==2
                q,cert=row;assert type(q)is int and q in BOARD-BASE-O5-ENDS-{p}
                assert isinstance(cert,list) and len(cert)==2
            self.books[ghost]=node
        if require_complete:
            path=HERE/'guard43_verified.json';report=load(path)
            assert report['complete'] is True and report['maximum_handoff_round']==7
            assert report['proof_inputs']==self.inputs
            self.inputs[str(path.relative_to(ROOT))]=meta(path)

    def start(self,raw):
        x=cells(raw);assert x==BASE and not v.won(x)
        return {'kind':'sixth','reply':104,'x':sorted(x),'o':sorted(O5)}

    def handoff(self,x,o,q,cert):
        assert q in BOARD-x-o and isinstance(cert,list)
        oo=o|{q};v.check_cert(set(x),set(oo),cert)
        out={'kind':'OWIN' if v.won(oo) else 'handoff','reply':q,'x':sorted(x),'o':sorted(oo)}
        if out['kind']=='handoff':out['certificate']=cert
        return out

    def leaf(self,ghost,p):
        mate,=ENDS-{ghost};x=BASE|{ghost,p};o=O5|{mate}
        assert p in BOARD-BASE-O5-ENDS and not v.won(x)
        q,cert=self.books[ghost]['book'][str(p)]
        return self.handoff(x,o,q,cert)

    def advance(self,node,xp):
        x,o=cells(node['x']),cells(node['o'])
        assert len(x)==len(o) and not x&o and not v.won(x) and not v.won(o)
        assert type(xp)is int and xp in BOARD-x-o
        xx=x|{xp};assert not v.won(xx)
        if node['kind']=='sixth':
            assert node==self.start(sorted(x))
            q=41 if xp==83 else 83
            return {'kind':'book' if xp in ENDS else 'counter','reply':q,
                    'x':sorted(xx),'o':sorted(o|{q})}
        if node['kind']=='book':
            ghost,=x-BASE;mate,=ENDS-{ghost}
            assert ghost in ENDS and o==O5|{mate}
            return self.leaf(ghost,xp)
        if node['kind']=='counter':
            p,=x-BASE;assert p not in ENDS and o==O5|{83}
            if xp==41:return self.leaf(41,p)
            assert 41 in BOARD-xx-o and v.won(o|{41})
            return {'kind':'OWIN','reply':41,'x':sorted(xx),'o':sorted(o|{41})}
        assert node['kind']=='handoff'
        q,cert=response.defensive_response(xx,o,xp,node['certificate'])
        if q is None:
            assert cert=='DRAW' and xx|o==BOARD
            return {'kind':'DRAW','reply':None,'x':sorted(xx),'o':sorted(o)}
        return self.handoff(xx,o,q,cert)


def start(x5,family):return family.start(x5)
def advance(node,xp,family):return family.advance(node,xp)
