"""Independent initially-X0 prefix geometry; no outer-source completion claim."""
if not __debug__:
    raise RuntimeError('Assertions are required.')
from collections import Counter
from itertools import combinations, product
from pathlib import Path
import hashlib, json, time

HERE = Path(__file__).resolve().parent
BOARD = frozenset(range(125))
K = frozenset({4,33,62,91})
A = frozenset({1,120})
B = frozenset({19,24,120})
O5 = K|{0}
C = K|{0,124}
OUTER = K|{0,100}
BOTH = frozenset({19,24,100,120,124})
EARLY = K|{0,31}
STARTUP = frozenset({0,1,24,104,120})
SMALL = frozenset({frozenset({0,1,20,24,120}),frozenset({0,1,20,100,120}),
                   frozenset({0,1,100,104,120})})


def make_lines():
    result = set()
    for direction in product((-1,0,1),repeat=3):
        if next((n for n in direction if n),0) != 1: continue
        for start in product(range(5),repeat=3):
            points = [tuple(start[j]+i*direction[j] for j in range(3)) for i in range(5)]
            if all(0<=c<5 for point in points for c in point):
                result.add(frozenset(25*x+5*y+z for x,y,z in points))
    assert len(result) == 109
    assert all(len(a&b)<=1 for a,b in combinations(result,2))
    return tuple(sorted(result,key=lambda e:tuple(sorted(e))))


LINES = make_lines()


def won(x): return any(line<=x for line in LINES)
def holes(x,o): return frozenset(next(iter(line-x)) for line in LINES if not line&o and len(line&x)==4)
def image(points,mapping): return frozenset(mapping[p] for p in points)
def max_live(x,o): return max(len(line&x) for line in LINES if not line&o)


def motion(name):
    assert name in ('G','J')
    result = []
    for p in range(125):
        x,y,z = p//25,p//5%5,p%5
        a,b,c = (x,4-z,4-y) if name=='G' else (y,4-z,4-x)
        result.append(25*a+5*b+c)
    result = tuple(result)
    assert set(result)==BOARD and {image(e,result) for e in LINES}==set(LINES)
    assert image(K,result)==K and image(A|{0},result)==B and result[124]==100
    return result


MAPS = {name:motion(name) for name in ('G','J')}
INVERSES = {name:tuple(f.index(p) for p in range(125)) for name,f in MAPS.items()}


def roots():
    return {A|{0}|frozenset(pair) for pair in combinations(sorted(BOARD-A-K-{0,124}),2)
            if not holes(A|{0}|frozenset(pair),K)}


def normalize(x):
    assert len(x)==5 and A|{0}<=x and not x&(K|{124}) and not won(x) and not holes(x,K)
    if not x&{24,100}: return 'G',image(x,MAPS['G'])
    if not x&{20,104}: return 'J',image(x,MAPS['J'])
    assert x==STARTUP or x in SMALL
    return 'startup' if x==STARTUP else 'small',x


def sixth(x6):
    assert len(x6)==6 and B<=x6 and not x6&O5 and not won(x6)
    hs=holes(x6,O5); assert len(hs)<=1
    if hs:
        h,=hs
        assert max_live(x6,O5|{h})<=2
        return h,'normal' if h==124 else 'forced'
    q=100 if 124 in x6 else 124
    assert q in BOARD-x6-O5
    return q,'outer' if q==100 else 'normal'


def forced_route(x7,h):
    """Describe the actual O7 response after an already-played O6=h."""
    assert len(x7)==7 and B<=x7 and not x7&(O5|{h}) and not won(x7)
    assert h!=124
    if 124 not in x7:
        assert not x7&C and holes(x7,C)=={h}
        return 124,'normal_blocked'
    if h==100:
        assert not x7&OUTER
        return None,'outer_direct'
    if 100 not in x7:
        assert holes(x7,OUTER)=={h} and O5|{h,100}==OUTER|{h}
        return 100,'outer_commuted'
    assert BOTH<=x7 and len(x7-BOTH)==2
    assert not (x7-BOTH)&{0,31,93,124}
    assert 31 in BOARD-x7-O5-{h}
    assert holes(x7,EARLY)=={h} and O5|{h,31}==EARLY|{h}
    return 31,'both_corner_commuted'


def census():
    started=time.monotonic(); initial=roots()
    assert len(initial)==6783 and all(not won(x) for x in initial)
    canonical={B|frozenset(pair) for pair in combinations(sorted(BOARD-B-K-{0,100,124}),2)
               if not holes(B|frozenset(pair),K)}
    assert len(canonical)==6552
    partition=Counter(); reached=set()
    for x in initial:
        name,xx=normalize(x); partition[name]+=1
        if name in MAPS:
            assert xx in canonical and not xx&{0,100,124}
            assert INVERSES[name][0] in BOARD-x-K
            reached.add(xx)
    assert reached==canonical
    assert partition=={'G':6552,'J':227,'small':3,'startup':1}

    # Regenerate the distinct sixth-X union from its actual fifth predecessors.
    cp={x-B for x in canonical}; candidates=[e for e in LINES if not e&O5 and e&B]
    union_counts=Counter(); history_counts=Counter(); forced={}; reachable_count=0
    for extra in combinations(sorted(BOARD-B-O5),3):
        t=frozenset(extra)
        count=sum(frozenset(pair) in cp for pair in combinations(extra,2))
        if not count: continue
        x=B|t; assert not won(x)
        hs={next(iter(e-x)) for e in candidates if len(e&x)==4}
        assert len(hs)<=1 and hs==set(holes(x,O5))
        q,kind=sixth(x)
        if hs:
            forced[x]=q
            category='forced_h124' if q==124 else 'forced_X124' if 124 in x else 'forced_outside'
        else:
            category='outer' if kind=='outer' else 'normal'
        union_counts[category]+=1; history_counts[category]+=count
        reachable_count+=1
    assert reachable_count==260008 and sum(history_counts.values())==6552*115
    assert len(forced)==372

    # Only forced sixth positions need an explicit O6/O7 exchange.  Enumerate
    # every actual seventh choice and bind the precise completed source state.
    routes=Counter(); collisions={}
    for x6,h in forced.items():
        if h==124: continue
        actual_o6=O5|{h}
        for p in BOARD-x6-actual_o6:
            x7=x6|{p}
            assert not won(x7) and not holes(x7,actual_o6)
            q,kind=forced_route(x7,h); routes[kind]+=1
            if kind=='both_corner_commuted':
                # The published corner_prefix entry is a full source for
                # this exact virtual X7/EARLY board.  Its unique forced reply
                # is the actual already-owned h, so actual O7=31 aligns it.
                a,b=sorted(x7-BOTH)
                virtual_x5=frozenset({19,24,100,120,a})
                virtual_x6=virtual_x5|{124}
                assert not holes(virtual_x5,K) and not holes(virtual_x6,O5)
                assert not {a,b}&{0,31,93,124}
                collisions[x7,h]={'x7':sorted(x7),'actual_o6':sorted(actual_o6),
                                   'actual_o7':31,'virtual_o6':sorted(EARLY),
                                   'forced_virtual_o7':h}
    assert len(collisions)==9
    # Exact source wins are allowed exclusions only in the broad source;
    # every actual caller above and below is explicitly nonwinning.
    outer_wins=set()
    ob=B|{124}
    for line in LINES:
        if line&OUTER: continue
        need=line-ob
        if len(need)>3: continue
        for fill in combinations(sorted(BOARD-ob-OUTER-need),3-len(need)):
            outer_wins.add(ob|need|frozenset(fill))
    assert len(outer_wins)==3
    report={'geometry_complete':True,'complete_prefix_proof':False,
            'scope':{'fixed_x':sorted(A|{0}),'o4':sorted(K),'forbidden_x':[124],
                     'requires_nonwinning_and_no_current_four':True},
            'initial_roots':6783,'initial_partition':dict(partition),
            'canonical_roots':6552,'canonical_base':sorted(B),
            'canonical_free_cells':[0,100,124],
            'reachable_x6':260008,'x6_union_partition':dict(union_counts),
            'canonical_x5_x6_histories':dict(history_counts),
            'forced_x6_count':372,'forced_x7_routes':dict(routes),
            'forced_sixth_states':[{'x6':sorted(x),'hole':h} for x,h in
                                    sorted(forced.items(),key=lambda row:tuple(sorted(row[0])))],
            'both_corner_retimings':list(collisions.values()),
            'outer_source':{'base_x':sorted(ob),'before_o7':sorted(OUTER),'degree':3,
                            'total':246905,'genuine_wins':[sorted(x) for x in sorted(outer_wins,key=lambda x:sorted(x))]},
            'remaining_premise':'Complete outer H7/H8/H9 source, checked separately by the public source gate.',
            'seconds':round(time.monotonic()-started,3)}
    return report


if __name__=='__main__':
    report=census()
    print(json.dumps({k:v for k,v in report.items() if k!='both_corner_retimings'},indent=2),flush=True)
