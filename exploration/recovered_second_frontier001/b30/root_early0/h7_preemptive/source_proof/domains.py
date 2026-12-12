"""Thirteen exact b30 early0 H7 frames; every raw state requires a defense."""
if not __debug__:raise RuntimeError('Assertions required.')
from dataclasses import dataclass
from itertools import combinations,product
from functools import lru_cache
from math import comb
from pathlib import Path
import hashlib,json
HERE=Path(__file__).resolve().parent
ROOT=next(p for p in HERE.parents if (p/'ordinary-5x5x5/FiveCube/Board.lean').is_file())
CASE=ROOT/'ordinary-5x5x5';BOARD=frozenset(range(125))
SPECS={
 'main60':(frozenset((0,1,30,120)),frozenset((4,31,33,60,62,91))),
 'force90':(frozenset((0,1,30,60,120)),frozenset((4,31,33,62,90,91))),
 'force60_owned91':(frozenset((0,1,30,90,91,120)),frozenset((4,31,33,60,62,124))),
 'force90_owned91':(frozenset((0,1,30,60,91,120)),frozenset((4,31,33,62,90,124))),
 'early33_93':(frozenset((0,1,30,33)),frozenset((4,31,62,91,93,120))),
 'early33_owned93':(frozenset((0,1,30,33,93)),frozenset((4,24,31,62,91,120))),
 'early33_owned93_24':(frozenset((0,1,24,30,33,93)),frozenset((4,31,62,91,100,120))),
 'early91_owned93':(frozenset((0,1,30,91,93)),frozenset((4,24,31,33,62,120))),
 'early91_owned93_24':(frozenset((0,1,24,30,91,93)),frozenset((4,31,33,62,100,120))),
 'both33_120_preempt60':(frozenset((0,1,30,33,120)),frozenset((4,24,31,60,62,91))),
 'both33_120_force90':(frozenset((0,1,30,33,60,120)),frozenset((4,24,31,62,90,91))),
 'both91_120_preempt60':(frozenset((0,1,30,91,120)),frozenset((4,24,31,33,60,62))),
 'both91_120_force90':(frozenset((0,1,30,60,91,120)),frozenset((4,24,31,33,62,90))),
}
assert len(SPECS)==13 and 'early91_union' not in SPECS



def build_lines():
    result=set()
    for direction in product((-1,0,1),repeat=3):
        if next((p for p in direction if p),0)!=1:continue
        for start in product(range(5),repeat=3):
            if all(0<=p+4*q<5 for p,q in zip(start,direction)):
                result.add(frozenset(sum((start[j]+t*direction[j])*(25,5,1)[j]
                                         for j in range(3))for t in range(5)))
    assert len(result)==109
    assert all(len(a&b)<=1 for a,b in combinations(result,2))
    return tuple(sorted(result,key=lambda e:tuple(sorted(e))))
LINES=build_lines()


def cells(raw,size=None):
    assert isinstance(raw,(list,tuple,set,frozenset))and all(type(p)is int and p in BOARD for p in raw)
    x=frozenset(raw);assert len(x)==len(raw)and(size is None or len(x)==size);return x
def won(x):return any(e<=x for e in LINES)
def holes(x,o):return {next(iter(e-x))for e in LINES if not e&o and len(e&x)==4}
def live_max(x,o):return max((len(e&x)for e in LINES if not e&o),default=0)
def encoded(value):return(json.dumps(value,sort_keys=True,separators=(',',':'),allow_nan=False)+'\n').encode()
def meta(path):
    path=Path(path);h=hashlib.sha256()
    with path.open('rb')as stream:
        for block in iter(lambda:stream.read(1<<20),b''):h.update(block)
    return {'bytes':path.stat().st_size,'sha256':h.hexdigest()}


@dataclass(frozen=True)
class Frame:
    name:str
    base:frozenset
    before:frozenset
    @property
    def nx(self):return len(self.before)+1
    @property
    def degree(self):return self.nx-len(self.base)
    @property
    def variables(self):return tuple(sorted(BOARD-self.base-self.before))
    @property
    def total(self):return comb(len(self.variables),self.degree)
    def spec(self):return {'name':self.name,'base_x':sorted(self.base),'before_o':sorted(self.before),
                           'degree':self.degree,'variables':list(self.variables),'raw':self.total}
    def decode(self,index):
        assert type(index)is int and 0<=index<self.total
        left=index;rank=[];upper=len(self.variables)-1
        for size in range(self.degree,0,-1):
            while comb(upper,size)>left:upper-=1
            rank.append(upper);left-=comb(upper,size);upper-=1
        assert left==0
        return self.base|frozenset(self.variables[i]for i in rank)
    def index(self,raw):
        x=cells(raw,self.nx);assert self.base<=x and not x&self.before
        rank={p:i for i,p in enumerate(self.variables)}
        extra=sorted(rank[p]for p in x-self.base)
        assert len(extra)==self.degree
        answer=sum(comb(r,j+1)for j,r in enumerate(extra));assert self.decode(answer)==x;return answer


def frame(name):
    base,before=SPECS[name];f=Frame(name,base,before)
    assert len(before)==6 and f.nx==7 and 1<=f.degree<=3
    assert not base&before and not won(base)and not won(before)
    return f


def status(x,o):
    if won(x):return {'kind':1,'holes':[]}
    hs=holes(x,o)
    if hs:return {'kind':2,'holes':sorted(hs)}
    tails=[e-x for e in LINES if not e&o and len(e&x)==3]
    return {'kind':3 if any(a!=b and a&b for i,a in enumerate(tails)for b in tails[:i])else 0,'holes':[]}


@lru_cache(maxsize=len(SPECS))
def classify(f):
    lines=[sum(1<<p for p in e)for e in LINES if not e&f.before]
    base=sum(1<<p for p in f.base);bits=[1<<p for p in f.variables]
    flags=bytearray(f.total);counts=[0]*4;wins=[];forced=[]
    for ranks in combinations(range(len(bits)),f.degree):
        index=sum(comb(r,j+1)for j,r in enumerate(ranks));x=base
        for r in ranks:x|=bits[r]
        four=False;tails=[];kind=0
        for line in lines:
            n=(line&x).bit_count()
            if n==5:kind=1;break
            if n==4:four=True
            elif n==3:tails.append(line&~x)
        if kind!=1:
            kind=2 if four else 3 if any(a!=b and a&b for i,a in enumerate(tails)for b in tails[:i])else 0
        flags[index]=kind;counts[kind]+=1
        if kind==1:wins.append(index)
        elif kind==2:forced.append(index)
    assert sum(counts)==f.total
    return bytes(flags),{'frame':f.spec(),'counts':{'quiet':counts[0],'win':counts[1],'four':counts[2],'fork':counts[3]},
                         'winning_indices':wins,'forced_indices':forced,'required':f.total-counts[1]}


EXPECTED={
 'main60':(246853,0,52,0),'force90':(6441,0,0,0),
 'force60_owned91':(113,0,0,0),'force90_owned91':(113,0,0,0),
 'early33_93':(246857,0,48,0),'early33_owned93':(6438,0,3,0),
 'early33_owned93_24':(113,0,0,0),'early91_owned93':(6438,0,3,0),
 'early91_owned93_24':(113,0,0,0),'both33_120_preempt60':(6441,0,0,0),
 'both33_120_force90':(113,0,0,0),'both91_120_preempt60':(6441,0,0,0),
 'both91_120_force90':(113,0,0,0),
}
assert set(EXPECTED)==set(SPECS)

def flags(f):
    result,report=classify(f)
    assert tuple(report['counts'][k] for k in ('quiet','win','four','fork'))==EXPECTED[f.name]
    assert 1 not in result and 3 not in result
    return result

def geometry(f):
    result=flags(f)
    return {'frame':f.spec(),'raw_positions':f.total,
            'nonwinning_positions':f.total-result.count(1),
            'quiet_positions':result.count(0),'current_fours':result.count(2),
            'quiet_forks':result.count(3),
            'excluded_X_win_indices':[i for i,t in enumerate(result) if t==1]}

def positions(f):
    for i in range(f.total):yield i,f.decode(i)
