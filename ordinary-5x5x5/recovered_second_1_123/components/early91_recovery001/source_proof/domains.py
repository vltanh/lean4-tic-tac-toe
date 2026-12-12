"""Independent early91 geometry; no discovery modules or saved flags are used."""
if not __debug__:
    raise RuntimeError('Assertions required')
from bisect import bisect_right
from functools import lru_cache
from itertools import product
from math import comb
from pathlib import Path
import hashlib
import json

HERE=Path(__file__).resolve().parent
ROOT=next(p for p in HERE.parents if (p/'ordinary-5x5x5/FiveCube/Board.lean').is_file())
CASE=ROOT/'ordinary-5x5x5';BOARD=frozenset(range(125))
B=frozenset((1,91,93,123));O5=frozenset((0,31,33,62,124));H=frozenset((90,92,94))
NAMES=('corner','force90','force92','force94','main24')
COUNTS={'corner':(113,0,0,0,0),'force90':(6216,0,0,0,0),
        'force92':(6216,0,0,0,0),'force94':(6216,0,0,0,0),
        'main24':(246520,1,48,0,336)}
CHOOSE={k:tuple(comb(i,k) for i in range(126)) for k in (1,2,3)}

def encoded(value):
    return (json.dumps(value,sort_keys=True,separators=(',',':'),allow_nan=False)+'\n').encode()

def cells(raw):
    assert isinstance(raw,(list,tuple,set,frozenset))
    assert all(type(p) is int and p in BOARD for p in raw)
    out=frozenset(raw);assert len(out)==len(raw)
    return out

def bits(raw):return sum(1<<p for p in raw)

def lines():
    result=set()
    for start in product(range(5),repeat=3):
        for step in product((-1,0,1),repeat=3):
            if not any(step):continue
            if all(0<=a+4*b<5 for a,b in zip(start,step)):
                result.add(frozenset(sum((start[j]+i*step[j])*(25,5,1)[j]
                                         for j in range(3)) for i in range(5)))
    assert len(result)==109
    return tuple(sorted(result,key=lambda e:tuple(sorted(e))))

LINES=lines();MASKS=tuple(map(bits,LINES))
assert {e for e in LINES if not e&O5 and len(e&B)>=2}=={frozenset((90,91,92,93,94))}

@lru_cache(maxsize=32)
def live(o):return tuple(e for e in MASKS if not e&bits(o))

def classify_bits(x,edges):
    holes,tails=set(),[]
    for edge in edges:
        n=(edge&x).bit_count()
        if n==5:return 1,()
        if n==4:
            hole=edge&~x;assert hole.bit_count()==1;holes.add(hole.bit_length()-1)
        elif n==3:tails.append(edge&~x)
    assert len(holes)<=1,'Multiple current holes are not admitted'
    if holes:return 2,tuple(holes)
    if any(a!=b and a&b for i,a in enumerate(tails) for b in tails[:i]):return 3,()
    return 0,()

def classify(x,o):
    x,o=cells(x),cells(o);assert not x&o
    return classify_bits(bits(x),live(o))

def won(x):
    value=bits(cells(x));return any(e&value==e for e in MASKS)

def holes(x,o):
    x,o=cells(x),cells(o);assert not x&o
    return frozenset(next(iter(e-x)) for e in LINES if not e&o and len(e&x)==4)

class Frame:
    def __init__(self,name='main24'):
        assert name in NAMES;self.name=name;self.which=NAMES.index(name)
        if name=='corner':self.base,self.before,self.degree=B|{24,104},O5|{20},1
        elif name=='main24':self.base,self.before,self.degree=B,O5|{24},3
        else:
            h=int(name[5:]);self.base,self.before,self.degree=B|(H-{h}),O5|{24,h},2
        self.variables=tuple(sorted(BOARD-self.base-self.before));self.order={p:i for i,p in enumerate(self.variables)}
        self.total=comb(len(self.variables),self.degree)
        assert len(self.base)+self.degree==len(self.before)+1 and not self.base&self.before
        assert self.total=={'corner':113,'force90':6216,'force92':6216,'force94':6216,'main24':246905}[name]
        self.required=self.total-(337 if name=='main24' else 0)

    def record(self):
        return {'name':self.name,'base_x':sorted(self.base),'before_o':sorted(self.before),
                'variables':list(self.variables),'degree':self.degree,'total':self.total,'required':self.required}

    def index_of(self,raw):
        x=cells(raw);assert self.base<=x and not x&self.before and len(x)==len(self.before)+1
        ranks=sorted(self.order[p] for p in x-self.base);assert len(ranks)==self.degree
        index=sum(comb(p,j+1) for j,p in enumerate(ranks));assert self.decode(index)==x
        return index

    def decode(self,index):
        assert type(index) is int and 0<=index<self.total
        left=index;ranks=[];limit=len(self.variables)
        for choose in range(self.degree,0,-1):
            p=bisect_right(CHOOSE[choose],left,0,limit)-1
            assert p>=choose-1;ranks.append(p);left-=comb(p,choose);limit=p
        assert left==0
        return self.base|{self.variables[p] for p in ranks}

    def positions(self):
        n=len(self.variables)
        if self.degree==1:
            for i in range(n):yield i,self.base|{self.variables[i]}
        elif self.degree==2:
            for j in range(1,n):
                for i in range(j):yield i+comb(j,2),self.base|{self.variables[i],self.variables[j]}
        else:
            for k in range(2,n):
                for j in range(1,k):
                    for i in range(j):yield i+comb(j,2)+comb(k,3),self.base|{self.variables[i],self.variables[j],self.variables[k]}

    def flags(self):return flags(self.name)

    def geometry(self):
        value=self.flags()
        wins=[i for i,k in enumerate(value) if k==1]
        delegated=[i for i,k in enumerate(value) if k==4]
        return {'raw_positions':self.total,'required_positions':self.required,
                'quiet_positions':value.count(0),'required_single_fours':value.count(2),
                'quiet_forks':value.count(3),'excluded_X_win_indices':wins,
                'delegated_carrier_indices':delegated,
                'classification_sha256':hashlib.sha256(value).hexdigest()}

@lru_cache(maxsize=5)
def flags(name):
    frame=Frame(name);edges=live(frame.before);result=bytearray(frame.total)
    for index,x in frame.positions():
        kind,hs=classify_bits(bits(x),edges)
        if name=='main24' and len(x&H)==2:
            assert kind==2 and frozenset(hs)==H-x;kind=4
        result[index]=kind
    assert tuple(result.count(k) for k in range(5))==COUNTS[name]
    if name=='main24':
        assert {i for i,k in enumerate(result) if k==1}=={frame.index_of(B|H)}
    assert sum(k not in (1,4) for k in result)==frame.required
    return bytes(result)
