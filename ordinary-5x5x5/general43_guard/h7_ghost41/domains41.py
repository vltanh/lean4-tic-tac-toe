"""Independent exact geometry for the generalized swapped43 ghost41 source."""
if not __debug__:
    raise RuntimeError('Assertions required.')
from itertools import combinations,product
from math import comb

BOARD=frozenset(range(125))
BASE=frozenset({0,1,41,43,91})
BEFORE=frozenset({4,20,33,62,83,104})
VARIABLES=tuple(sorted(BOARD-BASE-BEFORE))
RANK={p:i for i,p in enumerate(VARIABLES)}
TOTAL=6441

def lines():
    result=set()
    for step in product((-1,0,1),repeat=3):
        if next((z for z in step if z),0)!=1:continue
        for start in product(range(5),repeat=3):
            if all(0<=start[j]+4*step[j]<5 for j in range(3)):
                result.add(frozenset(sum((start[j]+i*step[j])*(25,5,1)[j] for j in range(3)) for i in range(5)))
    assert len(result)==109
    return tuple(sorted(result,key=lambda e:tuple(sorted(e))))

LINES=lines()
def won(x):return any(e<=x for e in LINES)
def holes(x,o):return {next(iter(e-x)) for e in LINES if not e&o and len(e&x)==4}
def forks(x,o):
    tails=[e-x for e in LINES if not e&o and len(e&x)==3]
    return [(sorted(a),sorted(b),sorted(a&b)) for a,b in combinations(tails,2) if a&b]

def roots():
    for j in range(1,len(VARIABLES)):
        for i in range(j):yield i+comb(j,2),BASE|{VARIABLES[i],VARIABLES[j]}

def index(raw):
    assert isinstance(raw,(list,tuple,set,frozenset)) and all(type(p)is int and p in BOARD for p in raw)
    x=frozenset(raw);assert len(raw)==len(x)==7 and BASE<=x and not x&BEFORE and not won(x)
    a,b=sorted(RANK[p] for p in x-BASE);return a+comb(b,2)

def geometry():
    assert len(VARIABLES)==114 and comb(114,2)==TOTAL
    assert not BASE&BEFORE and len(BASE)==5 and len(BEFORE)==6
    fixed=max(len(e&BASE) for e in LINES if not e&BEFORE)
    assert fixed<=2
    forced=[];quiet_forks=[];reserve_unsafe=[]
    for i,x in roots():
        assert index(x)==i and not won(x)
        hs=holes(x,BEFORE);assert len(hs)<=1
        if hs:
            h,=hs;o=BEFORE|{h}
            f={'index':i,'x7':sorted(x),'extra':sorted(x-BASE),'reply7':h,
               'postblock_live_incidence':max(len(e&x) for e in LINES if not e&o)}
            forced.append(f)
            for xp in BOARD-x-o:
                xx=x|{xp};assert not won(xx)
                hh=holes(xx,o)
                if len(hh)>1:reserve_unsafe.append({'parent':i,'x8':xp,'holes':sorted(hh)})
        else:
            ff=forks(x,BEFORE)
            if ff:quiet_forks.append({'index':i,'x7':sorted(x),'extra':sorted(x-BASE),'forks':ff})
    return {'base_x':sorted(BASE),'before_o6':sorted(BEFORE),'total':TOTAL,'winning_X_positions':0,
            'double_fours':0,'fixed_live_incidence':fixed,'forced_positions':forced,
            'quiet_fork_positions':quiet_forks,'forced_H8_double_four_positions':reserve_unsafe,
            'source_completeness_claim':False}

if __name__=='__main__':
    from pathlib import Path
    import json
    report=geometry();Path(__file__).with_name('geometry41.json').write_text(json.dumps(report,indent=2,sort_keys=True)+'\n')
    print(json.dumps({k:z for k,z in report.items() if k not in ('forced_positions','quiet_fork_positions','forced_H8_double_four_positions')},sort_keys=True))
    print('forced',len(report['forced_positions']),'quiet_forks',len(report['quiet_fork_positions']),
          'forced_H8_double_fours',len(report['forced_H8_double_four_positions']))
