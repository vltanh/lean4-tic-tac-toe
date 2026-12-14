"""Pure source policies for the adaptive early81 guard.

The public Family binds a completed full replay receipt. No
discovery oracle, native candidate library or semantic checkpoint is loaded.
"""
if not __debug__:
    raise RuntimeError('Assertions are required.')

from array import array
from itertools import combinations
from math import comb
from pathlib import Path
import json
import sys
from .proof import BOARD, F, O5, R, ROOT, CASE, v, meta, lines, holes, fork

sys.path.insert(0,str(CASE))
from delayed_counter import response

from . import data
from .proof import proof_inputs

HERE=data.root()
PROJECT,WIN=0xfffffffe,0xffffffff


def read(path):
    def reject(_):raise ValueError('Nonfinite JSON')
    return json.loads(path.read_bytes(),object_pairs_hook=v.unique_object,parse_constant=reject)


def tokens(path,count):
    raw=path.read_bytes();assert len(raw)==4*count
    out=array('I');out.frombytes(raw);assert out.itemsize==4
    if sys.byteorder!='little':out.byteswap()
    return out


def pure(x,o,cert):
    assert isinstance(cert,list) and len(cert)==2
    v.check_cert(set(x),set(o),cert)
    return {'mode':'pure','x':sorted(x),'o':sorted(o),'certificate':cert}


def book(node,x,o):
    assert node['x']==sorted(x) and node['o']==sorted(o) and node['unknown']==[]
    assert set(v.indexed_book(node['book']))==BOARD-x-o
    return {'mode':'book','x':sorted(x),'o':sorted(o),'node':node}


class PairSource:
    def __init__(self,name,pure_source):
        self.table=read(HERE/name/'table.json')
        self.base=frozenset(self.table['base_x'])
        self.before=frozenset(self.table['fixed_o' if pure_source else 'base_o'])
        self.variables=tuple(sorted(BOARD-self.base-self.before))
        assert self.table['variables']==list(self.variables)
        self.index={p:i for i,p in enumerate(self.variables)}
        self.coverage=tokens(HERE/name/'table.coverage',comb(len(self.variables),2))
        assert all(t==0 or 1<=t<=len(self.table['supports']) for t in self.coverage)

    def find(self,x):
        assert len(x)==len(self.base)+2 and self.base<=x and not x&self.before
        rest=sorted(self.index[p] for p in x-self.base);a,b=rest
        index=a+comb(b,2);return index,self.coverage[index]


class _SourceFamily:
    def __init__(self):
        self.inputs=proof_inputs();self.lines=lines()
        self.ghost41=PairSource('early81_ghost41',True)
        self.take31=PairSource('interception104_take31',False)
        self.take31_late=v.indexed_book(read(HERE/'interception104_take31/late.json'))
        assert {i for i,t in enumerate(self.take31.coverage) if not t}==set(self.take31_late)
        self.owns31=read(HERE/'interception104_owns31/proof.json')
        self.special104={tuple(r['x']):r for r in read(HERE/'special104/proof.json')['roots']}
        self.small={tuple(r['x7']):r for r in read(HERE/'small_interceptions/proof.json')['roots']}
        assert len(self.special104)==16 and len(self.small)==141
        path=HERE/'early81_ghost83_extension'
        self.seed83=read(path/'pair_seed.json');self.pairs83=tokens(path/'pair_seed.coverage',6328)
        self.extension83=read(path/'table.json');self.coverage83=tokens(path/'table.coverage',234136)
        self.base83=F|{83};self.o83=O5|{41,104}
        self.v83=tuple(sorted(BOARD-self.base83-self.o83));self.i83={p:i for i,p in enumerate(self.v83)}
        assert self.seed83['base_x']==sorted(self.base83) and self.seed83['fixed_o']==sorted(self.o83)
        assert self.extension83['base_x']==sorted(self.base83) and self.extension83['base_o']==sorted(self.o83)
        self.pin_check()

    def pin_check(self):
        assert all(meta(ROOT/rel)==pin for rel,pin in self.inputs.items())

    def ghost(self,u,x):
        x=frozenset(x);o=O5|(R-{u})
        assert u in R and F|{u}<=x and len(x)==7 and not x&o
        assert not v.won(x) and not holes(x,o,self.lines) and not fork(x,o,self.lines)
        if u==41:
            _,token=self.ghost41.find(x);assert token
            return pure(x,o,self.ghost41.table['supports'][token-1])
        if u==104:
            row=self.special104[tuple(sorted(x))];assert row['o']==sorted(o)
            return pure(x,o,row['certificate']) if 'certificate' in row else book(row['continuation'],x,o)
        a,b=sorted(self.i83[p] for p in x-self.base83)
        token=self.pairs83[a+comb(b,2)]
        if token:return pure(x,o,self.seed83['supports'][token-1])
        return {'mode':'extension83','x':sorted(x),'o':sorted(o)}

    def extension_reply(self,x):
        assert self.base83<=x and len(x)==8 and not x&self.o83 and not v.won(x)
        rest=sorted(self.i83[p] for p in x-self.base83)
        index=sum(comb(i,j+1) for j,i in enumerate(rest))
        token=self.coverage83[index];assert token and token!=WIN
        if token==PROJECT:
            for a,b in combinations(rest,2):
                ptoken=self.pairs83[a+comb(b,2)]
                if not ptoken:continue
                source=self.base83|{self.v83[a],self.v83[b]}
                erased,=x-source
                cert=self.seed83['supports'][ptoken-1]
                q,cc=response.defensive_response(x,self.o83,erased,cert)
                assert type(q)is int
                return q,pure(x,self.o83|{q},cc)
            raise AssertionError('Unbound projection')
        final_o,axis,masks=self.extension83['supports'][token-1]
        o=frozenset(final_o);q,=o-self.o83
        assert o==self.o83|{q} and q in BOARD-x-self.o83
        return q,pure(x,o,[axis,masks])

    def step(self,policy,xp):
        x,o=frozenset(policy['x']),frozenset(policy['o'])
        assert len(x)==len(o) and xp in BOARD-x-o
        xx=x|{xp};assert not v.won(xx)
        if policy['mode']=='pure':
            q,cert=response.defensive_response(xx,o,xp,policy['certificate'])
            assert type(q)is int
            return q,pure(xx,o|{q},cert)
        if policy['mode']=='extension83':
            assert o==self.o83
            return self.extension_reply(xx)
        assert policy['mode']=='book'
        q,cert=policy['node']['book'][str(xp)]
        assert q in BOARD-xx-o and isinstance(cert,list)
        return q,pure(xx,o|{q},cert)

    def small_reply(self,x):
        x=frozenset(x);row=self.small[tuple(sorted(x))]
        before=O5|{104};assert row['o6']==sorted(before)
        q=row['reply7'];assert q in BOARD-x-before
        child=pure(x,before|{q},row['certificate']) if 'certificate' in row else book(row['continuation'],x,before|{q})
        return q,child

    def owned104_reply(self,which,x):
        x=frozenset(x)
        if which=='owns31':
            before=O5|{78};root=frozenset(self.owns31['x']);xp,=x-root
            assert self.owns31['o']==sorted(before)
            q,cert=self.owns31['book'][str(xp)]
        else:
            assert which=='take31';before=O5|{31}
            index,token=self.take31.find(x)
            if token:
                oo,axis,masks=self.take31.table['supports'][token-1]
                q,=set(oo)-before;cert=[axis,masks]
                assert set(oo)==before|{q}
            else:
                record=self.take31_late[index]
                q,cert=record['reply'],record['node']
        assert q in BOARD-x-before
        child=pure(x,before|{q},cert) if isinstance(cert,list) else book(cert,x,before|{q})
        return q,child
