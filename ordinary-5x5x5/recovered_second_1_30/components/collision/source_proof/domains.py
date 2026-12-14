"""Exact five source frames for the b30 both93/124 fourth collision."""
if not __debug__:
    raise RuntimeError('Assertions required')
from collections import Counter
from itertools import combinations,product
from math import comb
from pathlib import Path
import hashlib,json

HERE=Path(__file__).resolve().parent
ROOT=next(p for p in HERE.parents if (p/'ordinary-5x5x5/FiveCube/Board.lean').is_file())
CASE=ROOT/'ordinary-5x5x5';BOARD=frozenset(range(125))
BASE=frozenset((1,30,93,124));BEFORE=frozenset((0,31,62))
O4=BEFORE|{24};R=frozenset((43,81,100))
SPECS={
 'ghost43':(BASE|{43},O4|{81,100}),
 'ghost81':(BASE|{81},O4|{43,100}),
 'ghost100':(BASE|{100},O4|{43,81}),
 'both43_81':(BASE|{43,81},O4|{33,100}),
 'both43_100':(BASE|{43,100},O4|{33,81}),
}

def lines():
    out=set()
    for start in product(range(5),repeat=3):
        for delta in product((-1,0,1),repeat=3):
            if next((v for v in delta if v),0)!=1:continue
            if all(0<=start[j]+4*delta[j]<5 for j in range(3)):
                out.add(frozenset(sum((start[j]+t*delta[j])*(25,5,1)[j]
                                     for j in range(3))for t in range(5)))
    assert len(out)==109
    return tuple(sorted(out,key=lambda e:tuple(sorted(e))))
LINES=lines()

def cells(raw,size=None):
    assert isinstance(raw,(list,tuple,set,frozenset))
    assert all(type(p)is int and p in BOARD for p in raw)
    x=frozenset(raw);assert len(x)==len(raw)and(size is None or len(x)==size);return x

def won(x):return any(e<=x for e in LINES)
def holes(x,o):return {next(iter(e-x))for e in LINES if not e&o and len(e&x)==4}

def status(x,o):
    x,o=cells(x),cells(o);assert not x&o
    if won(x):return {'kind':1,'holes':[]}
    hs=sorted(holes(x,o))
    if hs:return {'kind':2 if len(hs)==1 else 5,'holes':hs}
    tails=[e-x for e in LINES if not e&o and len(e&x)==3]
    fork=any(a!=b and a&b for i,a in enumerate(tails)for b in tails[:i])
    return {'kind':3 if fork else 0,'holes':[]}

class Frame:
    def __init__(self,name):
        assert name in SPECS
        self.name=name;self.base,self.before=SPECS[name]
        self.nx=len(self.before)+1;self.degree=self.nx-len(self.base)
        self.variables=tuple(sorted(BOARD-self.base-self.before))
        self.order={p:i for i,p in enumerate(self.variables)}
        self.total=comb(len(self.variables),self.degree)
        assert len(self.before)==6 and self.nx==7 and not self.base&self.before
        assert (self.degree,self.total)==((2,6441)if name.startswith('ghost')else(1,113))
    def record(self):
        return {'name':self.name,'base_x':sorted(self.base),'before_o6':sorted(self.before),
                'variables':list(self.variables),'degree':self.degree,'total':self.total}
    spec=record
    def positions(self):
        for ranks in combinations(range(len(self.variables)),self.degree):
            index=sum(comb(v,k+1)for k,v in enumerate(ranks))
            yield index,self.base|frozenset(self.variables[v]for v in ranks)
    def decode(self,index):
        assert type(index)is int and 0<=index<self.total
        if self.degree==1:return self.base|{self.variables[index]}
        j=1
        while comb(j+1,2)<=index:j+=1
        i=index-comb(j,2)
        assert 0<=i<j<len(self.variables)
        return self.base|{self.variables[i],self.variables[j]}
    def index_of(self,raw):
        x=cells(raw,7);assert self.base<=x and not x&self.before
        ranks=sorted(self.order[p]for p in x-self.base)
        assert len(ranks)==self.degree
        index=sum(comb(v,k+1)for k,v in enumerate(ranks))
        assert self.decode(index)==x;return index
    index=index_of
    def flags(self):return classify(self)[0]

def frame(name):return Frame(name)

def classify(f):
    out=bytearray(f.total);counts=Counter();forced=[]
    for i,x in f.positions():
        assert i==f.index_of(x)
        state=status(x,f.before);kind=state['kind'];out[i]=kind;counts[kind]+=1
        if kind==2:forced.append({'index':i,'x':sorted(x),'reply':state['holes'][0]})
    expected={0:6438,2:3}if f.name.startswith('ghost')else{0:113}
    assert dict(counts)==expected
    return bytes(out),{'frame':f.record(),'counts':dict(counts),'forced':forced}

def encoded(value):return(json.dumps(value,sort_keys=True,separators=(',',':'),allow_nan=False)+'\n').encode()
def meta(path):
    raw=Path(path).read_bytes();return {'bytes':len(raw),'sha256':hashlib.sha256(raw).hexdigest()}

if __name__=='__main__':
    print(json.dumps({name:classify(Frame(name))[1]for name in SPECS},sort_keys=True))
