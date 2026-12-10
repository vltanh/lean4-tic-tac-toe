"""Two exact owned124 fifth roots, after the self-contained full gate."""
if not __debug__:
    raise RuntimeError('Assertions are required.')

from array import array
import hashlib
import json
from pathlib import Path
import sys

HERE=Path(__file__).resolve().parent
CASE=next((p if (p/'FiveCube/Board.lean').is_file() else p/'ordinary-5x5x5')
          for p in HERE.parents if (p/'FiveCube/Board.lean').is_file()
          or (p/'ordinary-5x5x5/FiveCube/Board.lean').is_file())
ROOT=CASE.parent
sys.path.insert(0,str(CASE))
from three_round import verify as v
from bulk_verify import verify as bulk
from delayed_counter import response

BASE=frozenset((1,41,83,120,124))
BEFORE=frozenset((0,33,62,91))
O5=BEFORE|{20}
NORMAL=O5|{104}
COLLISION_X=BASE|{104}
COLLISION_O=O5|{4}
FORMAT='OWNED124-DOUBLE-FIFTH-V1'


def xy(p):
    return 25*(p//5%5)+5*(p//25)+p%5


def cells(raw,number):
    assert isinstance(raw,(list,tuple,set,frozenset))
    assert all(type(p) is int and p in v.BOARD for p in raw)
    result=frozenset(raw)
    assert len(result)==len(raw)==number
    return result


def metadata(path):
    raw=path.read_bytes()
    return {'bytes':len(raw),'sha256':hashlib.sha256(raw).hexdigest()}


def load(path):
    raw=path.read_bytes();assert len(raw)<=8<<20
    return json.loads(raw,object_pairs_hook=bulk.unique_object,
                      parse_constant=bulk.reject_constant)


def proof_inputs():
    """Exact package and primitive bytes consumed by the default verifier."""
    manifest=load(HERE/'manifest.json')
    assert manifest['format']==FORMAT
    result={str((HERE/'manifest.json').relative_to(ROOT)):metadata(HERE/'manifest.json')}
    for name,pin in manifest['files'].items():
        assert Path(name).name==name
        path=HERE/name;assert metadata(path)==pin;result[str(path.relative_to(ROOT))]=pin
    for name,pin in manifest['primitives'].items():
        path=CASE/name;assert path.resolve().is_relative_to(CASE)
        assert metadata(path)==pin;result[str(path.relative_to(ROOT))]=pin
    return result


def image_certificate(cert,swap):
    axis,masks=cert
    if not swap:return [axis,list(masks)]
    target,=[a for a in range(3) if all(len({v.ORIENTED[a][xy(p)]%5
               for p in v.BOARD if v.ORIENTED[axis][p]%5==layer})==1 for layer in range(5))]
    result=[0]*5
    for p in v.BOARD:
        z=v.ORIENTED[axis][p]
        if masks[z%5]>>(z//5)&1:
            q=v.ORIENTED[target][xy(p)];result[q%5]|=1<<(q//5)
    return [target,result]


class Family:
    def __init__(self,require_complete=True):
        self.inputs=proof_inputs();manifest=load(HERE/'manifest.json')
        assert manifest['roots']==[sorted(BASE),sorted(map(xy,BASE))]
        assert manifest['before_o4']==sorted(BEFORE) and manifest['maximum_round']==7
        data=load(HERE/'double.json')
        assert set(data)=={'base_x','base_o','degree','variables','total','covered','supports'}
        assert data['base_x']==sorted(BASE) and data['base_o']==sorted(NORMAL)
        assert type(data['degree']) is int and data['degree']==2
        assert data['variables']==sorted(v.BOARD-BASE-NORMAL)
        assert data['total']==data['covered']==6441
        self.variables=data['variables'];self.rank={p:i for i,p in enumerate(self.variables)}
        raw=(HERE/'double.coverage').read_bytes();assert len(raw)==4*6441
        self.tokens=array('I');self.tokens.frombytes(raw)
        if sys.byteorder!='little':self.tokens.byteswap()
        self.rows=data['supports']
        assert all(1<=t<=len(self.rows) for t in self.tokens)
        for final,axis,masks in self.rows:
            oo=cells(final,7)
            assert final==sorted(oo) and NORMAL<oo and not oo&BASE
            assert type(axis) is int and axis in range(3)
            assert isinstance(masks,list) and len(masks)==5
            assert all(type(m) is int and 0<=m<1<<25 for m in masks)
        self.collision=load(HERE/'double_collision.json')
        assert set(self.collision)=={'x','o','book','unknown'}
        assert self.collision['x']==sorted(COLLISION_X) and self.collision['o']==sorted(COLLISION_O)
        assert self.collision['unknown']==[]
        assert set(v.indexed_book(self.collision['book']))==v.BOARD-COLLISION_X-COLLISION_O
        for xp,entry in v.indexed_book(self.collision['book']).items():
            assert isinstance(entry,list) and len(entry)==2
            q,cert=entry
            assert type(q) is int and q in v.BOARD-COLLISION_X-COLLISION_O-{xp}
            assert isinstance(cert,list) and len(cert)==2
            axis,masks=cert
            assert type(axis) is int and axis in range(3)
            assert isinstance(masks,list) and len(masks)==5
            assert all(type(m) is int and 0<=m<1<<25 for m in masks)
        if require_complete:
            receipt=load(HERE/'verified.json')
            assert receipt['complete'] is True and receipt['maximum_round']==7
            assert receipt['roots']==manifest['roots']
            assert receipt['proof_inputs']==self.inputs
        self.pin_check()

    def pin_check(self):
        assert all(metadata(ROOT/name)==pin for name,pin in self.inputs.items())

    def lookup(self,x):
        assert len(x)==7 and BASE<=x and not x&NORMAL and not v.won(x)
        a,b=sorted(self.rank[p] for p in x-BASE)
        token=self.tokens[a+b*(b-1)//2]
        final,axis,masks=self.rows[token-1]
        q,=set(final)-NORMAL;assert q in v.BOARD-x-NORMAL
        return q,[axis,list(masks)]

    def start(self,raw):
        x=cells(raw,5)
        if x==BASE:swap=False
        else:assert x==frozenset(map(xy,BASE));swap=True
        image=xy if swap else lambda p:p
        assert not x&BEFORE and not v.won(x)
        return {'kind':'sixth','reply':image(20),'x':sorted(x),
                'o':sorted(BEFORE|{image(20)}),'swap':swap}

    def advance(self,state,xp):
        x=cells(state['x'],len(state['x']));o=cells(state['o'],len(state['o']))
        assert len(x)==len(o) and not x&o and not v.won(x) and not v.won(o)
        assert type(xp) is int and xp in v.BOARD-x-o
        xx=x|{xp};assert not v.won(xx)
        if state['kind']=='handoff':
            q,cert=response.defensive_response(xx,o,xp,state['certificate'])
            if q is None:
                assert cert=='DRAW' and xx|o==v.BOARD
                return {'kind':'DRAW','reply':None,'x':sorted(xx),'o':sorted(o)}
            assert q in v.BOARD-xx-o
            final=o|{q}
            return {'kind':'OWIN' if v.won(final) else 'handoff','reply':q,
                    'x':sorted(xx),'o':sorted(final),'certificate':cert}
        assert type(state['swap']) is bool
        swap=state['swap'];image=xy if swap else lambda p:p
        cx=frozenset(image(p) for p in xx)
        if state['kind']=='sixth':
            assert state==self.start(x)
            canonical_xp=image(xp)
            q,branch=(4,'collision') if canonical_xp==104 else (104,'normal')
            assert q in v.BOARD-cx-O5
            return {'kind':'seventh','reply':image(q),'x':sorted(xx),
                    'o':sorted(o|{image(q)}),'swap':swap,'branch':branch}
        assert state['kind']=='seventh' and len(x)==6
        co=frozenset(image(p) for p in o)
        if state['branch']=='normal':
            assert BASE<=frozenset(image(p) for p in x) and co==NORMAL
            q,cert=self.lookup(cx)
        else:
            assert state['branch']=='collision'
            assert frozenset(image(p) for p in x)==COLLISION_X and co==COLLISION_O
            q,cert=self.collision['book'][str(image(xp))]
        q=image(q);cert=image_certificate(cert,swap)
        assert q in v.BOARD-xx-o
        final=o|{q};v.check_cert(set(xx),set(final),cert)
        return {'kind':'OWIN' if v.won(final) else 'handoff','reply':q,
                'x':sorted(xx),'o':sorted(final),'certificate':cert}
