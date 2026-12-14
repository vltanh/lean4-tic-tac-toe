"""Regenerate geometry and exact domains for the initial-X124 prefix."""
if not __debug__:
    raise RuntimeError('Assertions are required.')

from collections import Counter
from itertools import combinations, product
import json
from math import comb
from pathlib import Path
from time import monotonic

HERE = Path(__file__).resolve().parent
BOARD = frozenset(range(125))
K = frozenset((4,33,62,91))
A = frozenset((1,120))
B = frozenset((19,100,120))
C = K | {0,124}
Q = C | {31}
D2 = frozenset((24,43,62,81,100))
D3 = frozenset((20,41,62,83,104))


def geometry():
    result = set()
    for d in product((-1,0,1),repeat=3):
        if next((n for n in d if n),0) != 1:
            continue
        for p in product(range(5),repeat=3):
            if all(0 <= p[j]+4*d[j] < 5 for j in range(3)):
                result.add(frozenset(sum((p[j]+i*d[j])*(25,5,1)[j]
                                              for j in range(3)) for i in range(5)))
    assert len(result) == 109
    assert all(len(a & b) <= 1 for a,b in combinations(result,2))
    return tuple(sorted(result,key=lambda e:tuple(sorted(e))))


LINES = geometry()


def won(x):
    return any(e <= x for e in LINES)


def holes(x,o):
    return {next(iter(e-x)) for e in LINES if not e & o and len(e & x)==4}


def motion(kind):
    assert kind in ('D2', 'D3')
    result=[]
    for p in range(125):
        x,y,z=p//25,p//5%5,p%5
        image=(x,4-z,4-y) if kind=='D2' else (y,4-z,4-x)
        result.append(25*image[0]+5*image[1]+image[2])
    f=tuple(result)
    assert len(set(f))==125
    assert {frozenset(f[p] for p in e) for e in LINES}==set(LINES)
    assert frozenset(f[p] for p in K)==K
    assert frozenset(f[p] for p in A|{124})==B
    assert f[0]==24
    assert frozenset(f[p] for p in (D2 if kind=='D2' else D3))=={0,31,62,93,124}
    return f


def winning_extras(base,o,size):
    degree=size-len(base);variables=BOARD-base-o;result=set()
    for line in LINES:
        if line & o:
            continue
        need=line-base
        if len(need)>degree:
            continue
        for fill in combinations(sorted(variables-need),degree-len(need)):
            result.add(frozenset(need)|frozenset(fill))
    return result


def four_domain(base,o,size):
    degree=size-len(base);variables=BOARD-base-o;result={}
    for line in LINES:
        if line & o:
            continue
        for h in line-base:
            required=line-base-{h}
            if len(required)>degree:
                continue
            for extra in combinations(sorted(variables-required-{h}),degree-len(required)):
                x=base|required|frozenset(extra)
                if won(x):
                    continue
                hs=holes(x,o)
                assert hs=={h},(sorted(x),sorted(o),sorted(hs))
                result[x]=(line,h)
    return result


def double_four_minimum(base,o):
    live=[e for e in LINES if not e & o]
    smallest=126; witnesses=[]
    for i,e in enumerate(live):
        for f in live[:i]:
            for h in e-base:
                for k in f-base:
                    if h==k:
                        continue
                    x=base|(e-{h})|(f-{k})
                    if h in x or k in x:
                        continue
                    if len(x)<smallest:
                        smallest=len(x);witnesses=[(x,h,k)]
                    elif len(x)==smallest and len(witnesses)<3:
                        witnesses.append((x,h,k))
    return smallest,[{'x':sorted(x),'holes':[h,k]} for x,h,k in witnesses]


def source_geometry(base,o,size):
    wins=winning_extras(base,o,size)
    minimum,witnesses=double_four_minimum(base,o)
    pairlines=[e for e in LINES if not e & o and len(e & base)>1]
    return {'base_x':sorted(base),'o_before_reply':sorted(o),'degree':size-len(base),
            'total':comb(125-len(base)-len(o),size-len(base)),
            'winning_exclusions':len(wins),
            'minimum_two_quad_size':minimum,'two_quad_witnesses':witnesses,
            'live_fixed_pair_lines':[sorted(e) for e in pairlines],
            'pair_to_other_star_intersections':sum(bool(e & f) for e in pairlines
                for f in LINES if f!=e and not f & o and f & (base-e))}


def census():
    started=monotonic()
    maps={name:motion(name) for name in ('D2','D3')}
    rank=(1,0,2,4,3)
    guard_map=tuple(25*rank[p//25]+5*rank[p//5%5]+4-rank[p%5]
                    for p in range(125))
    assert len(set(guard_map))==125
    assert {frozenset(guard_map[p] for p in e) for e in LINES}==set(LINES)
    assert frozenset(guard_map[p] for p in Q)==Q
    assert frozenset(guard_map[p] for p in Q|{93})==Q|{120}
    canonical={frozenset(t) for t in combinations(sorted(BOARD-B-K-{0,24,124}),2)
               if not holes(B|frozenset(t),K)}
    assert len(canonical)==6552
    routes=Counter();unrouted=[];images=set()
    for t in combinations(sorted(BOARD-A-K-{0,124}),2):
        x=A|{124}|frozenset(t)
        if holes(x,K):
            continue
        assert not won(x)
        if not x & {24,100}:
            label='D2'
        elif not x & {20,104}:
            label='D3'
        else:
            routes['both_outer_pairs_intercepted']+=1
            unrouted.append(sorted(x))
            continue
        f=maps[label];xx=frozenset(f[p] for p in x)
        assert xx-B in canonical
        images.add(xx-B);routes[label]+=1
    assert routes=={'D2':6552,'D3':227,'both_outer_pairs_intercepted':4}
    assert sum(routes.values())==6783 and images==canonical
    startup_reuse=[];startup_unresolved=[]
    for raw in unrouted:
        x=frozenset(raw)
        choices=[]
        for label,f in maps.items():
            xx=frozenset(f[p] for p in x)
            if not B|{124} <= xx or xx & {0,24}:
                continue
            b,=xx-(B|{124})
            assert b in (20,104)
            assert all(e & K or len(e & xx)<=2 for e in LINES)
            H=frozenset((19,24,100,120))
            virtual_x5=H|{b};virtual_x6=virtual_x5|{124}
            assert b not in {0,31,93,124}
            assert not holes(virtual_x5,K)
            assert not holes(virtual_x6,K|{0})
            choices.append({'map':label,'canonical_x5':sorted(xx),
                            'reply5':0,'normal_reply6':24,
                            'interception_x6':24,'interception_reply6':31,
                            'virtual_both_corner_x5':sorted(virtual_x5),
                            'virtual_both_corner_x6':sorted(virtual_x6)})
        if choices:
            startup_reuse.append({'original_x5':raw,'choices':choices})
        else:
            startup_unresolved.append(raw)
    assert len(startup_reuse)==3
    assert startup_unresolved==[[1,24,104,120,124]]

    # The last initial root uses a six-corner setup, normalized by x/y swap
    # when X6 preempts O's preferred cell100.
    startup_base=frozenset(startup_unresolved[0])
    startup_o5=K|{0};startup_o6=startup_o5|{100}
    xy=tuple(25*(p//5%5)+5*(p//25)+p%5 for p in range(125))
    assert {frozenset(xy[p] for p in e) for e in LINES}==set(LINES)
    assert frozenset(xy[p] for p in startup_base)==startup_base
    assert frozenset(xy[p] for p in startup_o5)==startup_o5
    assert xy[100]==20 and xy[20]==100
    assert all(e & startup_o5 or len(e & startup_base)<=2 for e in LINES)
    startup=source_geometry(startup_base,startup_o6,7)
    assert startup['total']==6441 and startup['winning_exclusions']==0
    assert startup['minimum_two_quad_size']>=8
    startup_targets=set();startup_histories=0;startup_four=0
    for p in sorted(BOARD-startup_base-startup_o5):
        xx=startup_base|{p}
        assert not won(xx) and not holes(xx,startup_o5)
        q=20 if p==100 else 100
        assert q not in xx|startup_o5
        f=xy if p==100 else tuple(range(125))
        oo=startup_o5|{q}
        assert frozenset(f[a] for a in oo)==startup_o6
        for a in sorted(BOARD-xx-oo):
            actual=xx|{a};virtual=frozenset(f[b] for b in actual)
            assert len(virtual)==7 and startup_base<=virtual
            assert not virtual & startup_o6 and not won(actual)
            assert len(holes(actual,oo))<=1
            startup_targets.add(virtual-startup_base)
            startup_histories+=1
    assert startup_histories==115*113==12995
    assert len(startup_targets)==6441
    startup_four=len(four_domain(startup_base,startup_o6,7))
    assert startup_four==18
    # With only two additional marks, a quiet fork must use two fixed-pair
    # lines meeting outside the fixed base.  Exhaust all such minimal pairs.
    fork_supports=set()
    live=[e for e in LINES if not e & startup_o6]
    for e,f in combinations(live,2):
        intersection=(e&f)-startup_base
        if not intersection:
            continue
        p,=intersection
        for left in combinations(sorted(e-startup_base-{p}),max(0,3-len(e&startup_base))):
            for right in combinations(sorted(f-startup_base-{p}),max(0,3-len(f&startup_base))):
                extra=frozenset(left)|frozenset(right)
                if len(extra)<=2:
                    fork_supports.add((extra,p))
    assert not fork_supports
    startup.update({'initial_x5':sorted(startup_base),'initial_o4':sorted(K),
                    'reply5':0,'normal_reply6':100,'interception_x6':100,
                    'interception_reply6':20,'interception_transport':'swap_x_y',
                    'ordered_x6_x7_histories':startup_histories,
                    'current_four_positions':startup_four,'quiet_forks':0})

    # Exact union over all ordered X5/X6 histories of the canonical setup.
    o5=K|{0};sixths=Counter();histories=Counter();forced={}
    candidates=[e for e in LINES if not e & o5 and e & B]
    possible_wins=[e for e in candidates if len(e & B)>=2]
    for t in combinations(sorted(BOARD-B-o5),3):
        t=frozenset(t)
        count=sum(frozenset(pair) in canonical for pair in combinations(t,2))
        if not count:
            continue
        x=B|t
        assert not any(e<=x for e in possible_wins)
        hs={next(iter(e-x)) for e in candidates if len(e & x)==4}
        assert len(hs)<=1
        if hs:
            h,=hs
            assert all(e & (o5|{h}) or len(e & x)<=2 for e in LINES)
            forced[x]=h
            label=('forced_counter_corner124' if h==124 else
                   'X124_forces_other_hole' if 124 in x else 'forced_outside')
        elif 124 in x:
            label='quiet_X124_interception'
        else:
            label='normal_reply124'
        sixths[label]+=1;histories[label]+=count
    assert sum(histories.values())==6552*115
    assert sixths['X124_forces_other_hole']==6
    assert sixths['forced_counter_corner124']==2

    # The only failed commutation to the O6=24 interception source has both
    # X24 and X124 already present.  Each of these nine states is also the
    # genuine X7 frontier of the separate both-corner early-X124 controller.
    collisions={}
    for x,h in forced.items():
        if 124 in x:
            assert 24 not in x|o5|{h}
            xx=x|{24}
        elif h!=124 and 24 in x:
            assert 124 not in x|o5|{h}
            xx=x|{124}
        else:
            continue
        oo=o5|{h}
        fixed=frozenset((19,24,100,120,124))
        assert fixed<=xx and len(xx-fixed)==2
        a,b=sorted(xx-fixed)
        assert not {a,b} & {0,31,93,124}
        H=frozenset((19,24,100,120))
        virtual_x5=H|{a};virtual_x6=virtual_x5|{124}
        assert not holes(virtual_x5,K) and not holes(virtual_x6,o5)
        virtual_o6=o5|{31}
        assert holes(xx,virtual_o6)=={h}
        assert not any(e<=virtual_o6|{p} for p in BOARD-xx-virtual_o6 for e in LINES)
        assert 31 not in xx|oo
        collisions[(xx,h)]={'x7':sorted(xx),'actual_o6':sorted(oo),'actual_reply7':31,
                            'virtual_x5':sorted(virtual_x5),'virtual_x6':sorted(virtual_x6),
                            'virtual_x7':sorted(xx),'virtual_o6':sorted(virtual_o6),
                            'forced_virtual_reply7':h}
    assert len(collisions)==9

    main=source_geometry(B,C,7)
    outer=source_geometry(B|{124},K|{0,24},7)
    inner=source_geometry(B|{31,93},C,7)
    primary=source_geometry(B|{93},Q,8)
    companion=source_geometry(frozenset((9,93,100,120)),Q,8)
    assert main['minimum_two_quad_size']>=8
    assert outer['total']==246905 and outer['winning_exclusions']==3
    assert outer['minimum_two_quad_size']>=8
    assert inner['total']==6441 and inner['winning_exclusions']==0
    assert primary['total']==companion['total']==6672876
    assert primary['winning_exclusions']==companion['winning_exclusions']==122
    assert primary['minimum_two_quad_size']>=9 and companion['minimum_two_quad_size']>=9
    assert not primary['pair_to_other_star_intersections']
    assert not companion['pair_to_other_star_intersections']
    core_fours=four_domain(B,C,7)
    four_routes=Counter();inner_collisions={}
    for x,(line,h) in core_fours.items():
        owns=len(x & {31,93})
        if owns==2:
            label='both_inner_H7'
        elif h in (31,93):
            label='counter_hole'
        elif owns==0:
            label='dual_outside'
        else:
            label='single_inner_outside'
            p,=frozenset((31,93))-x
            xx=x|{p}
            assert not won(xx)
            inner_collisions[(xx,h)]={'x8':sorted(xx),'o7':sorted(C|{h}),
                                      'missing_inner_before_x8':p,'hole':h}
        four_routes[label]+=1
    assert len(four_domain(B|{31,93},C,7))==3
    report={'geometry_complete':True,'new_strategy_complete':False,
            'scope':'Initial quiet X5 contains {1,120,124} and excludes0, O4={4,33,62,91}.',
            'initial_roots':6783,'initial_partition':dict(routes),
            'canonical_initial_roots':6552,'canonical_x_base':sorted(B),
            'canonical_o4':sorted(K),'canonical_initial_free':[0,24,124],
            'initial_unrouted':unrouted,
            'startup_outer_source_reuse':startup_reuse,
            'startup_unresolved':startup_unresolved,
            'startup_direct_source':startup,
            'five_block_bound_transport':{'rank':list(rank),'reflect_z':True,
                'from_prohibited':sorted(Q|{93}),'to_prohibited':sorted(Q|{120})},
            'x6_union_partition':dict(sixths),'x5_x6_histories':dict(histories),
            'forced_x6':[{'x6':sorted(x),'hole':h} for x,h in sorted(forced.items(),key=lambda row:tuple(sorted(row[0])))],
            'both_corner_retiming_obligations':list(collisions.values()),
            'normal_core':main,'normal_core_four_partition':dict(four_routes),
            'source_obligations':{'primary_H8':primary,'companion_H8':companion,
                                  'outer124_H7':outer,'both_inner_H7':inner,
                                  'startup_H7':startup},
            'single_inner_collision_obligations':list(inner_collisions.values()),
            'ordinary_controller_status':'Conditional on the listed source families and literal collisions; no completed prefix claim.',
            'seconds':monotonic()-started}
    return report


if __name__ == '__main__':
    report = census()
    print(json.dumps({key: value for key, value in report.items() if key not in
        ('forced_x6', 'single_inner_collision_obligations', 'both_corner_retiming_obligations')}, indent=2))
    print('GEOMETRY ONLY; use verify.py for the complete source and ordinary proof.')
