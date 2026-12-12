"""Exact certified continuation domains for X3=91, O3=4, and O4=31.

The domain construction is pure Python and imports only the public geometry.
The public verifier independently replays every continuation.
"""
from itertools import combinations
from pathlib import Path
import json,sys

BASE=Path(__file__).resolve().parent
sys.path.insert(0,str(BASE.parent))
from three_round.verify import BOARD,LINES,won

B={1,57,91};O4={4,31,33,62};O5=O4|{0}
CORE={
    'force93':(B|{93},O4|{0,124}),
    'force124':(B|{124},O4|{0,93}),
    'early0':(B|{0},O4|{93,124}),
}


def domains():
    d={}
    def add(name,x,o):
        x,o=set(x),set(o)
        assert name not in d and len(o)==7 and not x&o
        assert 4<=len(x)<=7 and not won(x) and not won(o)
        d[name]=(x,o)
    x,o=CORE['force93']
    add('force93_block92',x,o|{92})
    add('force93_pin92_block94',x|{92},o|{94})
    add('force93_pin92_94_block90',x|{92,94},o|{90})
    x,o=CORE['force124']
    add('force124_default120',x,o|{120})
    add('force124_block122',x|{120},o|{122})
    add('force124_pin122_block123',x|{120,122},o|{123})
    add('force124_pin122_123_block121',x|{120,122,123},o|{121})
    x,o=CORE['early0']
    add('early0_default120',x,o|{120})
    add('early0_pin120_corner24',x|{120},o|{24})
    add('early0_pin120_24_corner104',x|{120,24},o|{104})
    add('early0_pin120_24_104_corner20',x|{120,24,104},o|{20})
    for r,corner,first,second in [(0,124,60,30),(124,0,122,123)]:
        x=B|{r,93};o=O4|{corner,92};tag=f'paired{r}_93_r92'
        assert all(set(l)&o or len(set(l)&x)<=1 for l in LINES)
        add(tag+'_default120',x,o|{120})
        add(tag+'_pin120',x|{120},o|{first})
        add(tag+'_pin120_first',x|{120,first},o|{second})
        x=x|{92};o=O4|{corner,94};tag=f'paired{r}_93_r94'
        assert all(set(l)&o or len(set(l)&x)<=1 for l in LINES)
        add(tag+'_default120',x,o|{120})
        add(tag+'_pin120',x|{120},o|{first})
    x=B|{0,124}
    add('doublecorner_force41',x|{41},O4|{104,20,83})
    add('doublecorner_preempt83',x|{83},O4|{104,20,41})
    add('doublecorner_preempt20',x|{20},O4|{104,83,41})
    add('doublecorner_pair41_83',x|{41,83},O4|{104,20,24})
    add('doublecorner_pair20_41',x|{20,41},O4|{104,83,24})
    count=0
    for raw in LINES:
        line=set(raw)
        if line&O5 or not line&B:continue
        assert len(line&B)==1 and not line&{24,124}
        for q in sorted(line-B):
            x=B|(line-B-{q});o=O5|{q}
            assert len(x)==len(o)==6
            assert all(set(l)&o or len(set(l)&x)<=2 for l in LINES)
            tag='early6_'+'_'.join(map(str,sorted(line)))+'_q'+str(q)
            # When 93 is free, O7=93 forces X8=124 and reaches the
            # existing force124 response book. X7=93 instead reaches
            # the force93 book after O7=124. Only the three states
            # already containing X93 need their own universal table.
            if 93 in x:add(tag,x,o|{124})
            elif won(o|{124}):assert q==93
            # Almost every X7=124 collision is a retiming of a core or
            # paired continuation. Only this fixed state needs a new table.
            if q==90 and line=={90,91,92,93,94}:
                add(tag+'_x7_124_retimed',x|{124},o|{120})
            count+=1
    assert count==36 and len(d)==30
    return d


# The controller depends only on occupancy of these priority cells.  Keep the
# lists shared with the symbolic core checker so its domain partition checks
# the actual controller, rather than a separately reconstructed policy.
CORE_PRIORITY={
    'force93':((92,'force93_block92'),(94,'force93_pin92_block94'),
               (90,'force93_pin92_94_block90')),
    'force124':((120,'force124_default120'),(122,'force124_block122'),
                (123,'force124_pin122_block123'),(121,'force124_pin122_123_block121')),
    'early0':((120,'early0_default120'),(24,'early0_pin120_corner24'),
              (104,'early0_pin120_24_corner104'),(20,'early0_pin120_24_104_corner20')),
}
CORE_GUARDED_LINES={
    'force93':frozenset({90,91,92,93,94}),
    'force124':frozenset({120,121,122,123,124}),
}


def default_reply(label,x):
    for q,name in CORE_PRIORITY[label]:
        if q not in x:return q,name
    raise AssertionError((label,x,'no free default'))


def commutation_exceptions():
    result={};ds=domains()
    for label,(xb,o) in CORE.items():
        variables=BOARD-xb-o;threatened=set()
        guarded=CORE_GUARDED_LINES.get(label)
        if guarded is not None:
            # First-free priority play always blocks this line; if all its
            # priority cells are occupied, X has already won. It therefore
            # contributes no nonwinning forced-response exception.
            assert guarded in map(frozenset,LINES) and not guarded&o
            assert guarded-xb=={q for q,_ in CORE_PRIORITY[label]}
        for raw in LINES:
            line=set(raw)
            if line&o or line==guarded:continue
            need=4-len(line&xb)
            if not 0<=need<=3:continue
            for chosen in combinations(sorted(line-xb),need):
                for rest in combinations(sorted(variables-set(chosen)),3-need):
                    threatened.add(frozenset(xb|set(chosen)|set(rest)))
        count=0
        for frozen in sorted(threatened,key=lambda s:tuple(sorted(s))):
            x=set(frozen)
            if won(x):continue
            holes=set().union(*(set(l)-x for l in LINES if not set(l)&o and len(set(l)&x)==4))
            assert len(holes)==1
            y=next(iter(holes));q,name=default_reply(label,x)
            base,oo=ds[name]
            assert base<=x and oo==o|{q} and not x&oo
            if q==y:continue
            xx=x|{q};actual_o=o|{y}
            assert len(xx)==8 and len(actual_o)==7 and not xx&actual_o
            assert not won(xx) and not won(actual_o)
            key=label+'_'+'_'.join(map(str,sorted(x)))
            result[key]={'core':label,'x7':sorted(x),'o6':sorted(o),'forced':y,
                         'default':q,'table':name,'x':sorted(xx),'o':sorted(actual_o)}
            count+=1
        print('COMMUTATION',label,count,flush=True)
    return result

