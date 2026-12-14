"""Independent geometry for six compact owned-124 source fibers."""
if not __debug__:
    raise RuntimeError('Assertions required.')

from itertools import product

BOARD=frozenset(range(125))
BASE=frozenset({1,120,124})
BEFORE=frozenset({0,33,62,91})
O5=BEFORE|{20}
NORMAL=O5|{104}
ENDPOINTS=frozenset({41,83})
PAIRS=((90,94),(92,94),(52,79),(90,92),(30,90),(24,115))


def lines():
    result=set()
    for a in product(range(5),repeat=3):
        for d in product((-1,0,1),repeat=3):
            if not any(d):continue
            ps=[tuple(a[j]+t*d[j] for j in range(3)) for t in range(5)]
            if all(0<=c<5 for p in ps for c in p):
                result.add(frozenset(25*x+5*y+z for x,y,z in ps))
    assert len(result)==109
    return tuple(sorted(result,key=lambda e:tuple(sorted(e))))


LINES=lines()


def xy(p):
    return 25*(p//5%5)+5*(p//25)+p%5


assert {frozenset(map(xy,e)) for e in LINES}==set(LINES)
assert frozenset(map(xy,BASE))==BASE and frozenset(map(xy,BEFORE))==BEFORE


def cells(raw,n=None):
    assert isinstance(raw,(list,tuple,set,frozenset))
    assert all(type(p) is int and p in BOARD for p in raw)
    result=frozenset(raw)
    assert len(result)==len(raw) and (n is None or len(result)==n)
    return result


def won(x):
    return any(e<=x for e in LINES)


def holes(x,o):
    return frozenset(next(iter(e-x)) for e in LINES if not e&o and len(e&x)==4)


def bound(x,o):
    return max((len(e&x) for e in LINES if not e&o),default=0)


def validate_pair(pair):
    s=cells(pair,2)
    assert tuple(pair) in PAIRS
    assert not s&(BASE|NORMAL|ENDPOINTS|{4})
    assert bound(BASE|s,O5)<=2
    assert all(bound(BASE|s|{e},NORMAL)<=2 for e in ENDPOINTS)
    return s


def variables(pair):
    s=validate_pair(pair)
    result=BOARD-BASE-s-NORMAL-ENDPOINTS
    assert len(result)==112
    return result


def physical_roots():
    return frozenset(BASE|frozenset(image(p) for p in pair)
                     for pair in PAIRS for image in (lambda p:p,xy))


def identify(raw):
    x=cells(raw,5)
    for pair in PAIRS:
        if x==BASE|set(pair):return pair,False
    for pair in PAIRS:
        if x==frozenset(map(xy,BASE|set(pair))):return pair,True
    raise AssertionError('Root outside the exact fiber family')


def forced_geometry(pair):
    """Exhaust every possible common-block continuation before the counter.

    Only actual unique-four branches are followed. A quiet arrival starts
    the real counter and needs one further X move. Endpoints immediately
    align with one of the permanent virtual sources.
    """
    s=validate_pair(pair)
    counts={'normal_X6':0,'ordinary_next_moves':0,'forced_blocks':0,
            'quiet_counter_arrivals':0,'endpoint_arrivals':0,'maximum_blocks':0}
    fixtures=[]

    def walk(x,o,path,blocks):
        assert len(x)==len(o)==6+blocks and not x&o
        assert not won(x) and not won(o) and not (x|o)&ENDPOINTS
        assert bound(x,o)<=3 and not holes(x,o)
        for p in sorted(BOARD-x-o):
            xx=x|{p};assert not won(xx)
            counts['ordinary_next_moves']+=1
            if p in ENDPOINTS:
                counts['endpoint_arrivals']+=1
                continue
            hs=holes(xx,o)
            assert len(hs)<=1 and not hs&ENDPOINTS
            if not hs:
                counts['quiet_counter_arrivals']+=1
                assert bound(xx,o)<=3
                assert 6+blocks+2<=9
                continue
            h,=hs;oo=o|{h}
            counts['forced_blocks']+=1
            counts['maximum_blocks']=max(counts['maximum_blocks'],blocks+1)
            assert blocks+1<=1,('Second common block',pair,path,p,h)
            assert bound(xx,oo)<=3 and not holes(xx,oo)
            if len(fixtures)<32 or blocks==1:
                fixtures.append({'x':sorted(xx),'o':sorted(oo),'moves':path+[p],
                                 'hole':h,'blocks':blocks+1})
            if not won(oo):walk(xx,oo,path+[p],blocks+1)

    for p in sorted(variables(pair)):
        x=BASE|s|{p}
        assert bound(x,O5)<=3 and not holes(x,O5)
        walk(x,NORMAL,[p],0)
        counts['normal_X6']+=1
    return {'pair':list(pair),'counts':counts,'fixtures':fixtures,
            'maximum_handoff_round':9,'all_common_block_continuations_enumerated':True}
