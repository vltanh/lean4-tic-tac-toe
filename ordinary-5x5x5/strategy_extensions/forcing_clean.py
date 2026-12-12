"""Check the CLEAN obstruction theorem's graph criterion and counterhistory.

This file constructs the board independently. It does not import search code,
continuation tables, or any of the existing game verifiers.
"""
from collections import Counter
from itertools import combinations,product
import json


BOARD=set(range(125))
def point(x,y,z):return 25*x+5*y+z
def xyz(p):return (p//25,(p//5)%5,p%5)


def lines():
    result=set()
    for direction in product((-1,0,1),repeat=3):
        if not any(direction):continue
        if next(c for c in direction if c)!=1:continue
        for start in product(range(5),repeat=3):
            row=[tuple(s+t*d for s,d in zip(start,direction)) for t in range(5)]
            if all(all(0<=c<5 for c in p) for p in row):
                result.add(frozenset(point(*p) for p in row))
    return tuple(sorted(result,key=lambda l:tuple(sorted(l))))


LINES=lines()
assert len(LINES)==109 and all(len(l)==5 for l in LINES)
assert all(len(a&b)<=1 for a,b in combinations(LINES,2))


def weight(line):
    return sum(len({xyz(p)[i] for p in line})>1 for i in range(3))


def threats(x,o):
    return {next(iter(l-x)) for l in LINES if not l&o and len(l&x)==4}


def forks(x,o):
    triples=[l for l in LINES if not l&o and len(l&x)==3]
    result={}
    for a,b in combinations(triples,2):
        shared=a&b
        if shared and not shared&(x|o):
            q=next(iter(shared));result.setdefault(q,[]).append((a,b))
    return result


def won(x):return any(l<=x for l in LINES)
def clean(x,o):return not won(x) and not threats(x,o) and not forks(x,o)


def dominates(edges):
    return not edges or any(all(a==u or b==v for a,b in edges) for u,v in edges)


def short_path(edges):
    """Whether the nonisolated part is a path of one to three edges."""
    if not edges:
        return True
    if len(edges)>3:
        return False
    neighbors={}
    for a,b in edges:
        u,v=(0,a),(1,b)
        neighbors.setdefault(u,set()).add(v)
        neighbors.setdefault(v,set()).add(u)
    if any(len(adjacent)>2 for adjacent in neighbors.values()):
        return False
    seen=set();stack=[next(iter(neighbors))]
    while stack:
        vertex=stack.pop()
        if vertex not in seen:
            seen.add(vertex);stack.extend(neighbors[vertex]-seen)
    return len(seen)==len(neighbors)


def obstruction(edges,left,right):
    """The two induced forbidden bipartite graphs: 2K2 and C4."""
    for a,c in combinations(range(left),2):
        for b,d in combinations(range(right),2):
            square={(a,b),(a,d),(c,b),(c,d)}&edges
            if len(square)==4:return 'C4'
            if square=={(a,b),(c,d)} or square=={(a,d),(c,b)}:return '2K2'
    return None


def transition_graph(x,o,p):
    assert p in BOARD-x-o and clean(x,o)
    xx=x|{p}
    old=[l for l in LINES if not l&o and len(l&x)==3 and p not in l]
    new=[l for l in LINES if not l&o and len(l&x)==2 and p in l]
    edges={};free=BOARD-xx-o
    for i,a in enumerate(old):
        for j,b in enumerate(new):
            shared=a&b&free
            if shared:edges[i,j]=next(iter(shared))
    assert len(set(edges.values()))==len(edges)
    assert set(edges.values())==set(forks(xx,o))
    # Each supporting triple has exactly two free cells. Thus the actual
    # fork graph has maximum degree two on both sides.
    assert max(Counter(i for i,j in edges).values(),default=0)<=2
    assert max(Counter(j for i,j in edges).values(),default=0)<=2
    assert dominates(set(edges))==short_path(set(edges))
    holes=threats(xx,o);assert len(holes)<=1
    # A forced threat block lies on neither old nor new fork supports.
    if holes:
        q=next(iter(holes))
        assert all(q not in l for l in old+new)
        predicted=not edges
    else:predicted=dominates(set(edges))
    # A final board-filling X move cannot win from a clean position.
    actual=any(clean(xx,o|{q}) for q in free) if free else clean(xx,o)
    assert predicted==actual
    return old,new,edges,holes


def check_graphs():
    counts=Counter()
    for mask in range(1<<16):
        edges={(i,j) for i in range(4) for j in range(4) if mask>>(4*i+j)&1}
        bad=obstruction(edges,4,4)
        assert dominates(edges)==(bad is None)
        if (max(Counter(i for i,j in edges).values(),default=0)<=2 and
            max(Counter(j for i,j in edges).values(),default=0)<=2):
            assert dominates(edges)==short_path(edges)
        counts['repairable' if bad is None else 'first_witness_'+bad]+=1
    return dict(counts)


def check_counterhistory():
    x_order=[5,24,25,43,10,50,83,104,52,0,62]
    o_order=[1,2,64,6,7,13,14,18,19]
    x9=set(x_order[:9]);o9=set(o_order)
    assert len(x9)==len(o9)==9 and not x9&o9
    assert all(len(l&x9)<=2 for l in LINES)
    # The first carrier has only its two occupied board points.
    first,second=map(xyz,x_order[:2])
    direction=tuple(b-a for a,b in zip(first,second))
    def on_carrier(p):
        v=tuple(b-a for a,b in zip(first,xyz(p)))
        return all(v[i]*direction[j]==v[j]*direction[i] for i in range(3) for j in range(3))
    assert {p for p in BOARD if on_carrier(p)}==set(x_order[:2])
    # The initial noncollinear plane is4x+4y-3z=4. Its sole winning line
    # is blocked at64; the fourth X move43 leaves the plane.
    plane={p for p in BOARD if 4*xyz(p)[0]+4*xyz(p)[1]-3*xyz(p)[2]==4}
    assert set(x_order[:3])<=plane and 43 not in plane
    planar=[l for l in LINES if l<=plane]
    assert planar==[frozenset({24,44,64,84,104})] and o_order[2]==64
    x=set();o=set()
    for xp,op in zip(x_order[:9],o_order):
        assert xp in BOARD-x-o;x.add(xp)
        assert not won(x) and not threats(x,o) and not forks(x,o)
        assert op in BOARD-x-o;o.add(op)
        assert not won(o) and clean(x,o)
    assert (x,o)==(x9,o9)
    x10=x9|{0}
    live=[l for l in LINES if not l&o9 and len(l&x10)==3]
    expected=[{0,5,10,15,20},{0,25,50,75,100},{0,26,52,78,104}]
    assert set(live)==set(map(frozenset,expected))
    assert not threats(x10,o9) and not forks(x10,o9)
    highest=[l for l in live if weight(l)==max(map(weight,live))]
    assert highest==[frozenset(expected[2])]
    assert highest[0]-x10-o9=={26,78}
    # This stronger cap property excludes every ordinary O counterthreat.
    assert max(len(l&(o9|{26,78})) for l in LINES)==2
    replies=0
    for q10 in (26,78):
        o10=o9|{q10};assert clean(x10,o10)
        old,new,edges,holes=transition_graph(x10,o10,62)
        assert len(old)==len(new)==2 and len(edges)==2 and not holes
        assert obstruction(set(edges),2,2)=='2K2'
        x11=x10|{62}
        assert set(forks(x11,o10))=={20,100}
        assert not any(clean(x11,o10|{q}) for q in BOARD-x11-o10)
        for q11 in BOARD-x11-o10:
            oo=o10|{q11}
            assert max(len(l&oo) for l in LINES)<=3
            available=forks(x11,oo)
            assert available
            xp=min(available);x12=x11|{xp}
            assert len(threats(x12,oo))>=2
            # O12 cannot complete five from at most three existing marks,
            # and its single move cannot fill two distinct X winning holes.
            replies+=1
    assert replies==208
    return {'x_moves':x_order,'o_first_nine':o_order,
            'ranked_tenth_replies':[26,78],
            'fork_sites_after_x11':[20,100],
            'all_eleventh_o_replies_checked':replies,
            'x_forces_win_by_move':13}


if __name__=='__main__':
    assert __debug__,'Run without Python optimization flags'
    print(json.dumps({'bipartite_graphs':check_graphs(),
                      'ranked_rule_counterhistory':check_counterhistory()},indent=2))
