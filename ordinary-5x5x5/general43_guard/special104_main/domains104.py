"""Exact proposed O5=41, O6=31/83 special104 source domains."""
if not __debug__:
    raise RuntimeError('Assertions required.')
from itertools import combinations,product
from math import comb

BOARD=frozenset(range(125))
BASE=frozenset({0,1,43,91,104})
O4=frozenset({4,20,33,62})
O5=O4|{41}
BEFORE=O5|{31}
EARLY_X=BASE|{31}
EARLY_O=O5|{83}
VARIABLES=tuple(sorted(BOARD-BASE-BEFORE))
RANK={p:i for i,p in enumerate(VARIABLES)}
TOTAL=6441

def lines():
    result=set()
    for delta in product((-1,0,1),repeat=3):
        if next((z for z in delta if z),0)!=1:continue
        for start in product(range(5),repeat=3):
            if all(0<=start[k]+4*delta[k]<5 for k in range(3)):
                result.add(frozenset(sum((start[k]+i*delta[k])*(25,5,1)[k]
                    for k in range(3)) for i in range(5)))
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
    assert not BASE&O4 and len(BASE)==5 and len(O4)==4
    assert max(len(e&BASE) for e in LINES if not e&O5)<=2
    forced=[];quiet_forks=[];unsafe=[]
    for i,x in roots():
        assert index(x)==i and not won(x)
        hs=holes(x,BEFORE);assert len(hs)<=1
        if hs:
            h,=hs;o=BEFORE|{h}
            bound=max(len(e&x) for e in LINES if not e&o)
            forced.append({'index':i,'x7':sorted(x),'extra':sorted(x-BASE),
                           'reply7':h,'postblock_live_incidence':bound})
            assert bound<=2
            for xp in BOARD-x-o:
                xx=x|{xp};assert not won(xx)
                if len(holes(xx,o))>1:unsafe.append([i,xp])
        else:
            ff=forks(x,BEFORE)
            if ff:quiet_forks.append({'index':i,'x7':sorted(x),'forks':ff})
    count=0;normal=set();early=set();early_forced=[]
    for xp in BOARD-BASE-O5:
        x=BASE|{xp};q=83 if xp==31 else 31;o=O5|{q}
        assert q in BOARD-x-O5 and not won(x) and not holes(x,O5)
        assert not won(o) and max(len(e&x) for e in LINES if not e&o)<=3
        for yp in BOARD-x-o:
            xx=x|{yp};assert not won(xx);count+=1
            if xp==31:
                assert x==EARLY_X and o==EARLY_O
                hs=holes(xx,o);assert len(hs)<=1
                if hs:
                    h,=hs;assert max(len(e&xx)for e in LINES if not e&(o|{h}))<=2
                    early_forced.append({'xp':yp,'reply7':h,'x7':sorted(xx)})
                else:assert not forks(xx,o)
                early.add(yp)
            else:
                assert o==BEFORE;normal.add(index(xx))
    assert count==12995 and normal==set(range(TOTAL))
    assert early==set(BOARD-EARLY_X-EARLY_O) and len(early)==113
    assert not quiet_forks and not unsafe
    return {'base_x5':sorted(BASE),'before_o4':sorted(O4),'reply5':41,
        'normal_reply6':31,'early31_reply6':83,'normal_source_before_o6':sorted(BEFORE),
        'normal_positions':TOTAL,'winning_X_positions':0,'forced_positions':forced,
        'quiet_forks':quiet_forks,'forced_H8_double_fours':unsafe,
        'early31_x6':sorted(EARLY_X),'early31_o6':sorted(EARLY_O),
        'early31_positions':113,'early31_forced_positions':sorted(early_forced,key=lambda r:r['xp']),
        'actual_setup_bindings':count,
        'source_completeness_claim':False,'whole_fifth_completeness_claim':False}

if __name__=='__main__':
    from pathlib import Path
    import json
    report=geometry()
    Path(__file__).with_name('geometry.json').write_text(json.dumps(report,indent=2,sort_keys=True)+'\n')
    print(json.dumps({k:v for k,v in report.items() if k!='forced_positions'},sort_keys=True))
    print('forced',len(report['forced_positions']))
