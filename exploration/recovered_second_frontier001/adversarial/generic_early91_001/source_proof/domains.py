"""Independent shared early91 domains. No discovery flags or modules are used."""
if not __debug__:
    raise RuntimeError('Assertions required')
from bisect import bisect_right
from functools import lru_cache
from itertools import combinations,product
from math import comb
from pathlib import Path
import hashlib,json

HERE=Path(__file__).resolve().parent
ROOT=next(p for p in HERE.parents if(p/'ordinary-5x5x5/FiveCube/Board.lean').is_file())
CASE=ROOT/'ordinary-5x5x5';BOARD=frozenset(range(125))
B=frozenset((1,91,93));O5=frozenset((0,31,33,62,124));H=frozenset((90,92,94))
NAMES=('all_three_actual4','corner20','force90','force92','force94','main24')
COUNTS={'main24':(7136248,123,4770,120,18984),'corner20':(6435,0,6,0,0),
        'force90':(234080,0,56,0,0),'force92':(234080,0,56,0,0),'force94':(234080,0,56,0,0),
        'all_three_actual4':(113,0,0,0,0)}
CHOOSE={k:tuple(comb(i,k)for i in range(126))for k in (1,2,3,4)}

def encoded(v):return (json.dumps(v,sort_keys=True,separators=(',',':'),allow_nan=False)+'\n').encode()
def cells(raw):
    assert isinstance(raw,(list,tuple,set,frozenset))and all(type(p)is int and p in BOARD for p in raw)
    result=frozenset(raw);assert len(result)==len(raw);return result
def bits(x):return sum(1<<p for p in x)

def lines():
    result=set()
    for step in product((-1,0,1),repeat=3):
        if not any(step)or next(t for t in step if t)<0:continue
        starts=[range(5)if t==0 else(0,)if t==1 else(4,)for t in step]
        for a in product(*starts):
            result.add(frozenset(sum((a[j]+k*step[j])*(25,5,1)[j]for j in range(3))for k in range(5)))
    assert len(result)==109 and all(len(a&b)<=1 for a,b in combinations(result,2))
    return tuple(sorted(result,key=lambda e:tuple(sorted(e))))

LINES=lines();MASKS=tuple(map(bits,LINES))
assert {e for e in LINES if not e&O5 and len(e&B)>=2}=={frozenset((90,91,92,93,94))}
@lru_cache(maxsize=32)
def live(o):return tuple(e for e in MASKS if not e&bits(o))
def classify_bits(x,edges):
    hs=set();seen=0;fork=False
    for e in edges:
        n=(e&x).bit_count()
        if n==5:return 1,()
        if n==4:hs.add((e&~x).bit_length()-1)
        if n==3:tail=e&~x;fork|=bool(tail&seen);seen|=tail
    assert len(hs)<=1,'Multiple current holes are excluded from this source contract'
    return (2,tuple(hs))if hs else(3,())if fork else(0,())
def classify(x,o):
    x,o=cells(x),cells(o);assert not x&o
    return classify_bits(bits(x),live(o))
def won(x):
    v=bits(cells(x));return any(e&v==e for e in MASKS)
def holes(x,o):
    x,o=cells(x),cells(o);assert not x&o
    return frozenset(next(iter(e-x))for e in LINES if not e&o and len(e&x)==4)

class Frame:
    def __init__(self,name='main24'):
        assert name in NAMES;self.name=name;self.which=NAMES.index(name)
        if name=='main24':self.base,self.before,self.degree=B,O5|{24},4
        elif name=='corner20':self.base,self.before,self.degree=B|{24,104},O5|{20},2
        elif name=='all_three_actual4':self.base,self.before,self.degree=B|{20,24,104},O5|{4},1
        else:
            h=int(name[5:]);self.base,self.before,self.degree=B|(H-{h}),O5|{24,h},3
        self.variables=tuple(sorted(BOARD-self.base-self.before));self.order={p:i for i,p in enumerate(self.variables)}
        self.total=comb(len(self.variables),self.degree);self.nx=len(self.before)+1
        assert len(self.base)+self.degree==self.nx and not self.base&self.before
        assert self.total==sum(COUNTS[name]);self.required=self.total-COUNTS[name][1]-COUNTS[name][4]
    def record(self):return {'name':self.name,'base_x':sorted(self.base),'before_o':sorted(self.before),
                             'variables':list(self.variables),'degree':self.degree,'total':self.total,'required':self.required}
    def raw_index(self,x):
        return sum(comb(self.order[p],k)for k,p in enumerate(sorted(x-self.base),1))
    def index_of(self,raw):
        x=cells(raw);assert len(x)==self.nx and self.base<=x and not x&self.before
        i=self.raw_index(x);assert self.decode(i)==x;return i
    def decode(self,i):
        assert type(i)is int and 0<=i<self.total
        left=i;ranks=[];limit=len(self.variables)
        for k in range(self.degree,0,-1):
            p=bisect_right(CHOOSE[k],left,0,limit)-1;assert p>=k-1
            ranks.append(p);left-=comb(p,k);limit=p
        assert left==0
        return self.base|{self.variables[p]for p in ranks}
    def positions(self):
        n=len(self.variables);v=self.variables
        if self.degree==1:
            for i in range(n):yield i,self.base|{v[i]}
        elif self.degree==2:
            for j in range(1,n):
                for i in range(j):yield i+comb(j,2),self.base|{v[i],v[j]}
        elif self.degree==3:
            for k in range(2,n):
                for j in range(1,k):
                    for i in range(j):yield i+comb(j,2)+comb(k,3),self.base|{v[i],v[j],v[k]}
        else:
            for l in range(3,n):
                for k in range(2,l):
                    for j in range(1,k):
                        for i in range(j):yield i+comb(j,2)+comb(k,3)+comb(l,4),self.base|{v[i],v[j],v[k],v[l]}
    def flags(self):return flags(self.name)
    def geometry(self):
        a=self.flags()
        return {'raw_positions':self.total,'required_positions':self.required,'quiet_positions':a.count(0),
                'required_single_fours':a.count(2),'quiet_forks':a.count(3),
                'excluded_X_win_indices':[i for i,k in enumerate(a)if k==1],
                'delegated_carrier_indices':[i for i,k in enumerate(a)if k==4],
                'classification_sha256':hashlib.sha256(a).hexdigest()}

@lru_cache(maxsize=6)
def flags(name):
    f=Frame(name);live_lines=[e for e in LINES if not e&f.before];out=bytearray(f.total)
    # Enumerate exact nonquiet seeds independently of the native complete scan.
    for e in live_lines:
        seed=f.base|e;n=f.nx-len(seed)
        if n>=0:
            for extra in combinations(sorted(BOARD-seed-f.before),n):out[f.raw_index(seed|frozenset(extra))]=1
    hs_by_index={}
    for e in live_lines:
        for h in e-f.base:
            seed=f.base|(e-{h});n=f.nx-len(seed)
            if n<0:continue
            for extra in combinations(sorted(BOARD-seed-f.before-{h}),n):
                x=seed|frozenset(extra);i=f.raw_index(x)
                if out[i]==1:continue
                if i in hs_by_index:assert hs_by_index[i]==h,'Double four outside source contract'
                hs_by_index[i]=h;out[i]=2
    for a,b in combinations(live_lines,2):
        meet=a&b
        if not meet or meet&f.base:continue
        p,=meet;na,nb=3-len(a&f.base),3-len(b&f.base)
        if min(na,nb)<0 or na+nb>f.degree:continue
        for xa in combinations(sorted(a-f.base-{p}),na):
            for xb in combinations(sorted(b-f.base-{p}),nb):
                seed=f.base|frozenset(xa)|frozenset(xb);n=f.nx-len(seed)
                if n<0:continue
                for extra in combinations(sorted(BOARD-seed-f.before-{p}),n):
                    x=seed|frozenset(extra);i=f.raw_index(x)
                    if out[i]in(1,2):continue
                    kind,_=classify(x,f.before)
                    if kind==3:out[i]=3
    if name=='main24':
        for i,h in hs_by_index.items():
            x=f.decode(i)
            if len(x&H)==2:
                assert H-x=={h}and out[i]==2;out[i]=4
    assert tuple(out.count(k)for k in range(5))==COUNTS[name]
    assert sum(k not in(1,4)for k in out)==f.required
    return bytes(out)
