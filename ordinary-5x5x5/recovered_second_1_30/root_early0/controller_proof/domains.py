"""Literal early0 reply rules and independent board geometry."""
if not __debug__:raise RuntimeError('Assertions required')
from itertools import product,combinations
from dataclasses import dataclass
from functools import cached_property
from math import comb
from pathlib import Path
import hashlib
import json

HERE=Path(__file__).resolve().parent
ROOT=next(p for p in HERE.parents if (p/'ordinary-5x5x5/FiveCube/Board.lean').is_file())
BOARD=frozenset(range(125));BASE=frozenset((0,1,30))
BEFORE=frozenset((31,62));O3=BEFORE|{4}
H6={
 'main120':(BASE|{120},frozenset((4,31,33,62,91))),
 'early33':(BASE|{33},frozenset((4,31,62,91,120))),
 'early91':(BASE|{91},frozenset((4,31,33,62,120))),
 'both33_120':(BASE|{33,120},frozenset((4,24,31,62,91))),
 'both91_120':(BASE|{91,120},frozenset((4,24,31,33,62))),
 'forced60':(BASE|{90,120},frozenset((4,31,33,60,62))),
 'forced90':(BASE|{60,120},frozenset((4,31,33,62,90))),
}
PURE_FRAMES=('main60','force90','force60_owned91','force90_owned91',
 'early33_93','early33_owned93','early33_owned93_24','early91_owned93','early91_owned93_24',
 'both33_120_preempt60','both33_120_force90','both91_120_preempt60','both91_120_force90')
FRAMES=PURE_FRAMES+('early91_union',)

H7={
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
 'early91_union':(frozenset((0,1,30,91)),frozenset((4,31,33,62,93,120))),
}
assert set(H7)==set(FRAMES)
H7_FOURS={name:0 for name in FRAMES}
H7_FOURS.update(main60=52,early33_93=48,early33_owned93=3,early91_owned93=3,early91_union=48)
H6_REQUIRED={'main120':6669,'early33':6670,'early91':6670,
 'both33_120':115,'both91_120':115,'forced60':115,'forced90':115}
EXPECTED_PREFIX={'X4_entries':119,'X4_X5_histories':13923,'X4_X5_X6_histories':1601145,
 'actual_O6_win_histories':1520760,'main120_H6_bindings':39558,'early33_H6_bindings':13340,
 'early91_H6_bindings':26682,'both33_120_H6_bindings':115,'both91_120_H6_bindings':230,
 'forced60_H6_bindings':230,'forced90_H6_bindings':230}

@dataclass(frozen=True)
class Frame:
    name:str
    @cached_property
    def base(self):return H7[self.name][0]
    @cached_property
    def before(self):return H7[self.name][1]
    @cached_property
    def variables(self):return tuple(sorted(BOARD-self.base-self.before))
    @cached_property
    def degree(self):return 7-len(self.base)
    @cached_property
    def total(self):return comb(len(self.variables),self.degree)
    @cached_property
    def rank(self):return {p:i for i,p in enumerate(self.variables)}
    def index(self,x):
        assert len(x)==7 and self.base<=x and not x&self.before
        extra=sorted(self.rank[p] for p in x-self.base)
        assert len(extra)==self.degree
        return sum(comb(p,j+1) for j,p in enumerate(extra))
    def decode(self,index):
        assert type(index)is int and 0<=index<self.total
        remaining=index;upper=len(self.variables)-1;result=set(self.base)
        for size in range(self.degree,0,-1):
            while comb(upper,size)>remaining:upper-=1
            result.add(self.variables[upper]);remaining-=comb(upper,size);upper-=1
        assert remaining==0
        return frozenset(result)
    def spec(self):
        return {'base_x':sorted(self.base),'before_o':sorted(self.before),'degree':self.degree,
                'name':self.name,'raw':self.total,'variables':list(self.variables)}



def build_lines():
    result=set()
    for step in product((-1,0,1),repeat=3):
        if next((q for q in step if q),0)!=1:continue
        for start in product(range(5),repeat=3):
            if all(0<=start[i]+4*step[i]<5 for i in range(3)):
                result.add(frozenset(sum((start[i]+t*step[i])*(25,5,1)[i] for i in range(3)) for t in range(5)))
    assert len(result)==109
    return tuple(sorted(result,key=lambda e:tuple(sorted(e))))
LINES=build_lines()


def cells(raw,size=None):
    assert isinstance(raw,(list,tuple,set,frozenset))
    assert all(type(p)is int and p in BOARD for p in raw)
    x=frozenset(raw);assert len(x)==len(raw) and (size is None or len(x)==size)
    return x
def won(x):return any(e<=x for e in LINES)
def holes(x,o):return {next(iter(e-x)) for e in LINES if not e&o and len(e&x)==4}
def encoded(value):return (json.dumps(value,sort_keys=True,separators=(',',':'),allow_nan=False)+'\n').encode()
def meta(path):
    raw=Path(path).read_bytes()
    return {'bytes':len(raw),'sha256':hashlib.sha256(raw).hexdigest()}


def fifth(x,o):
    assert BASE<=x and len(x)==5 and len(o)==4 and not x&o and not won(x)
    hs=holes(x,o)
    if hs:
        h,=hs
        assert o==O3|{33} and h in (60,90,120)
        assert x==BASE|({60,90,120}-{h})
        return h,('counter91' if h==120 else 'forced'+str(h))
    if 33 in x:return (24,'both33_120') if 120 in x else (120,'early33')
    if 91 in x:return (24,'both91_120') if 120 in x else (120,'early91')
    return 91,'counter120'


def sixth_frame(route,x):
    if route=='counter120':return None if 120 not in x else 'main120'
    if route=='counter91':return None if 91 not in x else 'early91'
    assert route in H6
    return route


def sixth(name,x):
    base,before=H6[name]
    assert base<=x and len(x)==6 and not x&before and not won(x)
    hs=holes(x,before);assert len(hs)<=1
    if name=='main120':return (90,'force90') if 60 in x else (60,'main60')
    if name in ('early33','early91'):
        assert not hs
        if 93 in x:return (100,name+'_owned93_24') if 24 in x else (24,name+'_owned93')
        return 93,('early91_union' if name=='early91' else 'early33_93')
    if name in ('forced60','forced90'):
        assert not hs
        if 91 in x:return 124,'force'+name.removeprefix('forced')+'_owned91'
        return 91,('main60' if name=='forced60' else 'force90')
    assert name in ('both33_120','both91_120')
    return (90,name+'_force90') if 60 in x else (60,name+'_preempt60')
