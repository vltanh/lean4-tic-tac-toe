"""Independent replay of the ordinary center-X six-round frontier.

Only Python's standard library and the existing mathematical checkers in
three_round/ and four_round/ are used. No native search library is loaded.
"""
from itertools import combinations
from pathlib import Path
import math
import struct
import sys

ROOT=Path(__file__).resolve().parents[1]
sys.path.insert(0,str(ROOT))
from three_round.verify import BOARD,check_cert,cells,load_json,won

HERE=Path(__file__).resolve().parent
X6=frozenset({1,14,29,62,98,113})
O6=frozenset({4,38,41,72,81,112})

class Table:
    def __init__(self,name):
        stem=HERE/name
        data=load_json(stem.with_suffix('.json'))
        assert set(data)=={'base_x','base_o','degree','variables','supports'}
        self.name=name
        self.x=cells(data['base_x']);self.o=cells(data['base_o'])
        assert not self.x&self.o and not won(self.x) and not won(self.o)
        self.degree=data['degree']
        assert type(self.degree) is int and self.degree in range(1,5)
        self.variables=data['variables'];cells(self.variables)
        assert self.variables==sorted(BOARD-self.x-self.o)
        self.rank={p:i for i,p in enumerate(self.variables)}
        self.total=math.comb(len(self.variables),self.degree)
        raw=stem.with_suffix('.coverage').read_bytes()
        assert len(raw)==4*self.total
        self.coverage=struct.unpack('<'+'I'*self.total,raw)
        self.supports=data['supports']
        assert isinstance(self.supports,list) and self.supports
        assert set(self.coverage)==set(range(1,len(self.supports)+1))
        for row in self.supports:
            assert isinstance(row,list) and len(row)==3
            oo=cells(row[0])
            assert self.o<oo and len(oo)==len(self.o)+1

    def index(self,variables):
        assert len(variables)==self.degree
        ranks=sorted(self.rank[p] for p in variables)
        return sum(math.comb(r,k+1) for k,r in enumerate(ranks))

    def response(self,variables):
        row=self.supports[self.coverage[self.index(variables)]-1]
        extra=cells(row[0])-self.o
        assert len(extra)==1
        return next(iter(extra)),[row[1],row[2]]

    def verify(self):
        checked=0
        for variables in combinations(self.variables,self.degree):
            row=self.supports[self.coverage[self.index(variables)]-1]
            xx=self.x|set(variables);oo=cells(row[0])
            assert not xx&oo and len(xx)==len(oo)
            assert not won(xx)
            check_cert(xx,oo,[row[1],row[2]])
            checked+=1
        assert checked==self.total
        print(f'{self.name}: checked {checked} positions with {len(self.supports)} supports.',flush=True)
        return checked

def verify():
    primary=Table('main')
    exception=Table('early_zero')
    last=Table('early_93')
    assert primary.x==X6 and primary.o==O6|{0} and primary.degree==2
    assert exception.x==X6|{0} and exception.o==O6|{100,93} and exception.degree==2
    assert last.x==X6|{0,93} and last.o==O6|{100,31} and last.degree==1
    assert sum(t.verify() for t in (primary,exception,last))==12320

    # The tables describe final occupied sets. This loop checks their complete
    # ordinary move-order reduction, including both early preemption cases.
    count7=count8=count9=0
    assert len(X6)==len(O6)==6 and not X6&O6
    assert not won(X6) and not won(O6)
    for a in sorted(BOARD-X6-O6):
        xx7=X6|{a};assert not won(xx7)
        y7=100 if a==0 else 0
        assert y7 in BOARD-xx7-O6
        oo7=O6|{y7};assert not won(oo7)
        count7+=1
        for b in sorted(BOARD-xx7-oo7):
            xx8=xx7|{b};assert not won(xx8)
            if a!=0:
                assert primary.x|{a,b}==xx8 and primary.o==oo7
                y8,_=primary.response({a,b})
                assert y8 in BOARD-xx8-oo7
                count8+=1
                continue
            y8=31 if b==93 else 93
            assert y8 in BOARD-xx8-oo7
            oo8=oo7|{y8};assert not won(oo8)
            table=last if b==93 else exception
            for c in sorted(BOARD-xx8-oo8):
                xx9=xx8|{c};assert not won(xx9)
                variables={c} if b==93 else {b,c}
                assert table.x|variables==xx9 and table.o==oo8
                y9,_=table.response(variables)
                assert y9 in BOARD-xx9-oo8
                count9+=1
    assert (count7,count8,count9)==(113,12432,12099)
    print('Verified all 113 seventh X moves: 12,432 round-eight handoffs and 12,099 round-nine handoffs.')

if __name__=='__main__':
    if not __debug__:
        raise SystemExit('Run this verifier with Python assertions enabled.')
    verify()
