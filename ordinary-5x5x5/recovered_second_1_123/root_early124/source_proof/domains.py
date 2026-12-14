"""Exact changed-X123 early124 frames; no old selector is a premise."""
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
B=frozenset((1,123,124));O3=frozenset((0,31,62));O4=O3|{120};O5=O4|{4};N6=O5|{91}
A=B|{33};Q=N6|{93};C=B|{91,93};D=B|{4}
SPECS={
 'late93':(A|{93},N6),
 'early4_main':(D,O4|{64,91}),
 'early4_91':(D|{91},O4|{64,93}),
 'early4_64':(D|{64},O4|{34,93}),
 'early91_axis_main':(C,O5|{63,92}),
 'early91_axis92':(C|{92},O5|{63,90}),
 'early91_axis9290':(C|{92,90},O5|{63,94}),
 'early91_axis63':(C|{63},O5|{33,92}),
 'early91_axis6392':(C|{63,92},O5|{33,90}),
 'early4_9193_axis':(D|{91,93},O4|{64,63,92}),
 'early4_9193_axis92':(D|{91,92,93},O4|{64,63,90}),
 'early4_64_93_h8':(D|{64,93},O4|{34,91,104}),
 'first_h3_collision':(frozenset((1,33,63,91,93,123,124)),frozenset((0,3,4,31,62,120))),
}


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
    assert not base&before and 0<=f.degree<=3 and not won(base)and not won(before)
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


def first_blocks():
    rows={}
    for e in LINES:
        if e&O5:continue
        for h in e-B:
            x=B|(e-{h})
            if len(x)!=6:continue
            assert not won(x)and holes(x,O5)=={h}
            rows[tuple(sorted(x))]=h
    assert len(rows)==36
    assert sum(h in(3,33,63,93)for h in rows.values())==4
    return rows


def late_blocks():
    rows={}
    for e in LINES:
        if e&Q:continue
        for h in e-A:
            x=A|(e-{h})
            if len(x)!=7 or 93 in x:continue
            assert not won(x)and holes(x,N6)=={h}
            rows[tuple(sorted(x))]=h
    assert len(rows)==48
    return rows


EXPECTED={
 'late93':(6216,1,224,0),'early4_main':(246853,0,52,0),
 'early4_91':(6441,0,0,0),'early4_64':(6441,0,0,0),
 'early91_axis_main':(234072,0,64,0),'early91_axis92':(6216,0,0,0),
 'early91_axis9290':(111,0,0,0),'early91_axis63':(6216,0,0,0),
 'early91_axis6392':(111,0,0,0),'early4_9193_axis':(6216,0,0,0),
 'early4_9193_axis92':(111,0,0,0),'early4_64_93_h8':(6213,0,3,0),
 'first_h3_collision':(1,0,0,0),
}
def flags(f):
    result,report=classify(f)
    assert tuple(report['counts'][k] for k in ('quiet','win','four','fork'))==EXPECTED[f.name]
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
