"""Independent finite opening census; source completeness is a separate gate."""
if not __debug__:
    raise RuntimeError('Assertions required')
from collections import Counter
from functools import lru_cache
from itertools import combinations, permutations, product
from pathlib import Path
import hashlib
import json

HERE = Path(__file__).resolve().parent
ROOT = next(p for p in HERE.parents if (p/'ordinary-5x5x5/FiveCube/Board.lean').is_file())
CASE = ROOT/'ordinary-5x5x5'
EXT = CASE/'strategy_extensions'
BOARD = frozenset(range(125))
C = frozenset((1,120))
O2 = frozenset((33,62))
O3 = O2 | {91}
A = O3 | {0}
K = O3 | {4}
FORMAT = 'OWNED124-OPENINGS-GEOMETRY-V1'

def cells(raw, size=None):
    assert isinstance(raw,(list,tuple,set,frozenset))
    assert all(type(p) is int and p in BOARD for p in raw)
    answer = frozenset(raw)
    assert len(answer) == len(raw) and (size is None or len(answer) == size)
    return answer

def encoded(value):
    return (json.dumps(value,sort_keys=True,separators=(',',':'),allow_nan=False)+'\n').encode()

def unique(pairs):
    result = dict(pairs)
    assert len(result) == len(pairs)
    return result

def read(path, limit=16<<20):
    path=Path(path)
    assert path.stat().st_size <= limit
    def bad(value):
        raise ValueError(value)
    return json.loads(path.read_text(),object_pairs_hook=unique,parse_constant=bad)

def meta(path):
    path=Path(path); h=hashlib.sha256()
    with path.open('rb') as f:
        for part in iter(lambda:f.read(1<<20),b''):
            h.update(part)
    return {'bytes':path.stat().st_size,'sha256':h.hexdigest()}

def digest(values):
    return hashlib.sha256('\n'.join(sorted(','.join(map(str,sorted(x))) for x in values)).encode()).hexdigest()

def roots(values):
    return [sorted(x) for x in sorted(values,key=lambda x:tuple(sorted(x)))]

@lru_cache(maxsize=1)
def lines():
    answer=set()
    for a in range(125):
        aa=(a//25,a//5%5,a%5)
        for b in range(a+1,125):
            bb=(b//25,b//5%5,b%5)
            dd=tuple(v-u for u,v in zip(aa,bb))
            if any(v not in (-4,0,4) for v in dd):
                continue
            answer.add(frozenset(sum((aa[j]+t*dd[j]//4)*(25,5,1)[j] for j in range(3)) for t in range(5)))
    assert len(answer)==109 and all(len(x)==5 for x in answer)
    return frozenset(answer)

def won(x):
    return any(line <= x for line in lines())

def holes(x,o):
    return {next(iter(line-x)) for line in lines() if not line&o and len(line&x)==4}

@lru_cache(maxsize=1)
def motions():
    answer=set()
    for rank in permutations(range(5)):
        if any(rank[4-i] != 4-rank[i] for i in range(5)):
            continue
        for axes in permutations(range(3)):
            for bits in product((False,True),repeat=3):
                mapping=[]
                for p in range(125):
                    cc=(p//25,p//5%5,p%5)
                    vv=[4-rank[cc[a]] if bit else rank[cc[a]] for a,bit in zip(axes,bits)]
                    mapping.append(sum(v*w for v,w in zip(vv,(25,5,1))))
                answer.add(tuple(mapping))
    result=tuple(sorted(answer))
    assert len(result)==192 and result[0]==tuple(range(125))
    for m in result:
        assert set(m)==BOARD and {frozenset(m[p] for p in line) for line in lines()}==lines()
    assert all(tuple(a[b[p]] for p in range(125)) in answer for a in result for b in result)
    return result

def image(x,m):
    return frozenset(m[p] for p in x)

def input_paths():
    return [HERE/'prior_fourths.json',
            EXT/'endpoint0_120_reuse.json',
            *(EXT/(s+'_replay.json') for s in ('normal_fiber_openings','normal_pair24_openings','early81_openings','general43_openings')),
            CASE/'marker114_guard/openings_verified.json',
            CASE/'broad_counter_openings/verified.json',
            CASE/'second0_openings/inventory_verified.json']

def old_inventory():
    fourths={cells(x,4) for x in read(HERE/'prior_fourths.json')['fourths']}
    assert len(fourths)==45827 and all(1 in x and not x&O3 for x in fourths)
    start=read(EXT/'endpoint0_120_reuse.json')
    thirds={cells(x,3) for x in start['third_roots']}
    assert len(thirds)==284 and digest(thirds)==start['expected']['third_sha256']
    for path in input_paths()[2:7]:
        inv=read(path)['inventory']
        assert len(thirds)==inv['prior_thirds']
        thirds.update(cells(x,3) for x in inv['new_third_roots'])
        assert len(thirds)==inv['thirds'] and digest(thirds)==inv['third_sha256']
    assert len(thirds)==303
    broad=read(CASE/'broad_counter_openings/verified.json')
    assert broad['complete'] is True and broad['complete_target_thirds']==120
    thirds.update(cells(x,3) for x in broad['target_thirds'])
    assert len(thirds)==408 and digest(thirds)==broad['inventory']['third_sha256']
    thirds.add(frozenset((0,1,4)))
    inv=read(CASE/'second0_openings/inventory_verified.json')
    assert len(thirds)==409
    # Field names are explicit, avoiding reliance on an unverified count-only inventory.
    assert inv['fourth_sha256']==digest(fourths)
    assert inv['third_sha256']==digest(thirds)
    return fourths,thirds

def third_closure(fourths):
    counts=Counter(frozenset(t) for x in fourths for t in combinations(sorted(x),3) if 1 in t)
    assert all(n<=119 for n in counts.values())
    return {x for x,n in counts.items() if n==119}

@lru_cache(maxsize=1)
def census():
    old4,old3=old_inventory()
    group=motions()
    stab=tuple(i for i,m in enumerate(group) if image(O3,m)==O3)
    assert len(stab)==24
    canonical={C|frozenset(pair) for pair in combinations(sorted(BOARD-C-A),2)}
    assert len(canonical)==7021
    # The ordered list retains a complete actual transport witness for each root.
    fourth={}
    for mi in stab:
        m=group[mi]
        for x in sorted(canonical,key=lambda x:tuple(sorted(x))):
            xx=image(x,m)
            if 1 not in xx:
                continue
            fourth.setdefault(xx,{'motion':mi,'source_x4':sorted(x),'reply':m[0]})
    assert len(fourth)==7712
    all4=old4|fourth.keys()
    regular=third_closure(all4)
    all3=old3|regular
    new3=all3-old3
    assert len(all4)==52749 and len(all3)==544 and len(new3)==135
    assert len(set(fourth)-old4)==6922 and len(regular)==425
    missing={C|{p} for p in BOARD-C-O2}-all3
    assert missing=={frozenset((1,91,120))}
    old_needed=set()
    for x in new3:
        assert not x&O3
        children={x|{p} for p in BOARD-x-O3}
        assert len(children)==119 and children<=all4
        old_needed.update(children-set(fourth))
    assert len(old_needed)==1940 and old_needed<=old4
    frames=sorted({(tuple(sorted(image(C,group[i]))),group[i][0]) for i in stab})
    report={'format':FORMAT,'conditional_geometry_only':True,
            'source_completeness_claimed':False,'lines':109,'motions':192,'O3_stabilizer':24,
            'canonical_fourths':7021,'canonical_only_new_fourths':len(canonical-old4),
            'canonical_only_total_fourths':len(canonical|old4),
            'canonical_only_total_thirds':len(old3|third_closure(canonical|old4)),
            'transport_frames':[{'pair':list(pair),'O4':q} for pair,q in frames],
            'physical_fourth_interface_roots':7712,'new_fourths':6922,'total_fourths':52749,
            'old_fourths':45827,'old_thirds':409,'regular_O3_91_thirds':425,
            'new_thirds':135,'total_thirds':544,'new_third_roots':roots(new3),
            'new_third_X4_bindings':135*119,'old_fourth_interfaces_needed':1940,
            'fourth_X5_bindings':7712*117,'fourth_sha256':digest(all4),'third_sha256':digest(all3),
            'prior_fourth_sha256':digest(old4),'prior_third_sha256':digest(old3),
            'known_second_choices':[0,4,37,57,67,87,121],
            'no_new_second_first_or_empty_board_claim':True,
            'remaining_second120_third':roots(missing)}
    return fourth,new3,old_needed,report

if __name__=='__main__':
    print(json.dumps(census()[3],sort_keys=True,indent=2))
