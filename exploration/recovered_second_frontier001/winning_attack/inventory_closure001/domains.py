"""Independent finite inventory; source completion is a separate premise."""
if not __debug__:
    raise RuntimeError('Assertions required')
from collections import defaultdict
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
ACTUAL_O2 = frozenset((33,62))
SOURCE_X2 = frozenset((1,123))
SOURCE_O2 = frozenset((31,62))
THIRD31 = frozenset((1,91,120))
LIFTS = ROOT/'exploration/recovered_next_global/owned124_lifts/verified.json'
THIRD = ROOT/'exploration/recovered_third_1_91_120/opening_lifts/verified.json'
SECONDS = ROOT/'exploration/recovered_third_1_91_120/opening_lifts/second_verified.json'
OLD_SECONDS = (0,4,37,57,67,87,120,121,124)

def cells(raw,size=None):
    assert isinstance(raw,(list,tuple,set,frozenset))
    assert all(type(p) is int and p in BOARD for p in raw)
    value=frozenset(raw)
    assert len(value)==len(raw) and (size is None or len(value)==size)
    return value

def read(path):
    def unique(pairs):
        result=dict(pairs);assert len(result)==len(pairs);return result
    def bad(value):raise ValueError(value)
    with Path(path).open('rb') as stream:
        raw=stream.read((16<<20)+1)
    assert len(raw)<=16<<20
    return json.loads(raw,object_pairs_hook=unique,parse_constant=bad)

def encoded(value):
    return (json.dumps(value,sort_keys=True,separators=(',',':'),allow_nan=False)+'\n').encode()

def meta(path):
    path=Path(path);h=hashlib.sha256();size=0
    with path.open('rb') as stream:
        for block in iter(lambda:stream.read(1<<20),b''):
            h.update(block);size+=len(block)
    return {'bytes':size,'sha256':h.hexdigest()}

def roots(values):
    return [sorted(x) for x in sorted(values,key=lambda x:tuple(sorted(x)))]

def digest(values):
    return hashlib.sha256('\n'.join(sorted(','.join(map(str,sorted(x))) for x in values)).encode()).hexdigest()

@lru_cache(maxsize=1)
def lines():
    result=set()
    for delta in product((-1,0,1),repeat=3):
        if not any(delta):continue
        starts=[range(5) if x==0 else (0,) if x==1 else (4,) for x in delta]
        for start in product(*starts):
            result.add(frozenset(sum((start[j]+k*delta[j])*(25,5,1)[j] for j in range(3))
                                 for k in range(5)))
    assert len(result)==109
    return frozenset(result)

def won(x):return any(line<=x for line in lines())
def image(x,m):return frozenset(m[p] for p in x)

@lru_cache(maxsize=1)
def motions():
    result=set()
    # Permuting the two opposite-rank pairs and reversing either pair gives
    # the eight common coordinate rank maps. Axis permutations/signs follow.
    ranks=[]
    for low in permutations((0,1,3,4),2):
        if low[0] == 4-low[1]:continue
        rank=(low[0],low[1],2,4-low[1],4-low[0])
        assert set(rank)==set(range(5));ranks.append(rank)
    assert len(ranks)==8
    for rank in ranks:
        for axes in permutations(range(3)):
            for bits in product((0,1),repeat=3):
                m=[]
                for p in BOARD:
                    c=(p//25,p//5%5,p%5)
                    v=[4-rank[c[a]] if b else rank[c[a]] for a,b in zip(axes,bits)]
                    m.append(25*v[0]+5*v[1]+v[2])
                result.add(tuple(m))
    answer=tuple(sorted(result));assert len(answer)==192
    for m in answer:
        assert set(m)==BOARD and m[62]==62
        assert {image(line,m) for line in lines()}==lines()
    return answer

def prior_paths():
    return [EXT/'endpoint0_120_reuse.json',
            *(EXT/(name+'_replay.json') for name in ('normal_fiber_openings','normal_pair24_openings',
                                                     'early81_openings','general43_openings')),
            CASE/'marker114_guard/openings_verified.json',
            CASE/'broad_counter_openings/verified.json',
            CASE/'second0_openings/inventory_verified.json',LIFTS,THIRD,SECONDS]

def prior_inventory():
    paths=prior_paths();initial=read(paths[0])
    thirds={cells(x,3) for x in initial['third_roots']}
    assert len(thirds)==284 and digest(thirds)==initial['expected']['third_sha256']
    for path in paths[1:6]:
        inv=read(path)['inventory']
        assert len(thirds)==inv['prior_thirds']
        thirds.update(cells(x,3) for x in inv['new_third_roots'])
        assert len(thirds)==inv['thirds'] and digest(thirds)==inv['third_sha256']
    assert len(thirds)==303
    broad=read(paths[6]);assert broad['complete'] is True and broad['complete_target_thirds']==120
    thirds.update(cells(x,3) for x in broad['target_thirds'])
    assert len(thirds)==408 and digest(thirds)==broad['inventory']['third_sha256']
    thirds.add(frozenset((0,1,4)))
    last4=read(paths[7]);assert last4['complete_inventory_union'] is True
    assert len(thirds)==409 and digest(thirds)==last4['third_sha256']
    lift=read(LIFTS)
    assert lift['format']=='OWNED124-OPENING-LIFTS-VERIFIED-V1' and lift['complete'] is True
    assert lift['all_source_contracts_completed'] is True
    assert lift['old_thirds']==409 and lift['prior_third_sha256']==digest(thirds)
    new={cells(x,3) for x in lift['new_third_roots']}
    assert len(new)==135 and not new&thirds
    thirds|=new
    assert len(thirds)==544 and digest(thirds)==lift['third_sha256']
    third=read(THIRD)
    assert third['format']=='THIRD31-OPENING-COMPOSITION-VERIFIED-V1'
    assert third['complete_third'] is True and third['all_fifth_sources_complete'] is True
    assert third['geometry']['root_x3']==sorted(THIRD31)
    assert third['geometry']['before_o2']==sorted(ACTUAL_O2) and third['actual_O3']==31
    assert THIRD31 not in thirds;thirds.add(THIRD31)
    second=read(SECONDS)
    assert second['format']=='SECOND120-TWO-POSITION-COMPOSITION-VERIFIED-V1'
    assert second['complete_second_positions'] is True and second['all_third_sources_complete'] is True
    assert second['unresolved']==[] and tuple(second['known_second_choices'])==OLD_SECONDS
    assert len(thirds)==545 and all(1 in x and not x&ACTUAL_O2 for x in thirds)
    return frozenset(thirds)

def second_census(thirds):
    routes=defaultdict(set)
    for m in motions():
        q=m[33]
        for x in thirds:
            xx=image(x,m)
            if 1 in xx and not xx&{q,62}:routes[q].add(xx)
    complete={};residuals={}
    for a in sorted(BOARD-{1,62}):
        replies=[];missing=[]
        for q,table in sorted(routes.items()):
            if q in (1,a,62):continue
            needed={frozenset((1,a,p)) for p in BOARD-{1,a,q,62}}
            assert len(needed)==121
            gap=needed-table
            missing.append({'O2':q,'missing_thirds':len(gap)})
            if not gap:replies.append(q)
        if replies:complete[a]=replies
        else:residuals[a]=sorted(missing,key=lambda row:(row['missing_thirds'],row['O2']))
    return complete,{'first_X':1,'first_O':62,'legal_second_X_choices':123,
                    'tested_O2_choices':sorted(routes),'third_policies_may_differ_per_X3':True,
                    'motions_per_third':192,'input_third_entries':len(thirds),
                    'complete_from_this_third_inventory':list(complete),
                    'unclosed_minimum_missing_by_X2':{str(a):rows[0] for a,rows in sorted(residuals.items())},
                    'no_impossibility_claim_for_unclosed_positions':True}

@lru_cache(maxsize=1)
def census():
    prior=prior_inventory();group=motions()
    source_thirds={SOURCE_X2|{p} for p in BOARD-SOURCE_X2-SOURCE_O2}
    assert len(source_thirds)==121
    eligible=[i for i,m in enumerate(group) if image(SOURCE_O2,m)==ACTUAL_O2]
    assert len(eligible)==12
    routes={}
    for i in eligible:
        m=group[i]
        for x in sorted(source_thirds,key=lambda x:tuple(sorted(x))):
            xx=image(x,m)
            if 1 in xx and not xx&ACTUAL_O2:
                routes.setdefault(xx,{'motion':i,'source_x3':sorted(x)})
    new=frozenset(routes)-prior;all_thirds=prior|new
    assert len(routes)==126 and len(new)==109 and len(all_thirds)==654
    paired={x for x in new if SOURCE_X2<=x};other=new-paired
    assert len(paired)==105
    assert other=={frozenset(x) for x in ((1,9,115),(1,19,105),(1,29,95),(1,45,79))}
    before,before_domain=second_census(prior);after,after_domain=second_census(all_thirds)
    # The separate completed second121 theorem is a prior premise; its whole
    # strategy was not fully expanded into the historical fixed-O2 inventory.
    assert set(before)==set(OLD_SECONDS)-{121}
    assert set(after)==set(before)|{123}
    known_after=sorted(set(OLD_SECONDS)|set(after))
    assert known_after==[0,4,37,57,67,87,120,121,123,124]
    bindings=0;binding_hash=hashlib.sha256()
    for x in sorted(new,key=lambda x:tuple(sorted(x))):
        row=routes[x];m=group[row['motion']];cx=cells(row['source_x3'],3)
        assert image(cx,m)==x and SOURCE_X2<cx and not cx&SOURCE_O2
        p,=cx-SOURCE_X2
        # All newly added roots use the ordinary new-third prefix. The three
        # separately proved prior thirds occur only in the already-known union.
        assert p not in (0,120,124)
        q=m[0];assert q in BOARD-x-ACTUAL_O2
        actual_o3=ACTUAL_O2|{q};canonical_o3=SOURCE_O2|{0}
        assert image(canonical_o3,m)==actual_o3
        inverse=tuple(m.index(p) for p in BOARD)
        for xp in sorted(BOARD-x-actual_o3):
            cp=inverse[xp]
            assert cp in BOARD-cx-canonical_o3
            assert image(cx|{cp},m)==x|{xp}
            binding_hash.update(encoded([sorted(x),row,xp,cp]));bindings+=1
    assert bindings==109*119
    report={'format':'SECOND123-INVENTORY-TRANSPORT-GEOMETRY-V1',
        'conditional_on_complete_second123':True,'new_completeness_claim':False,
        'lines':109,'automorphisms':192,'O2_transport_maps':12,
        'source_thirds':121,'transported_distinct_thirds':126,'already_known_transported_thirds':17,
        'prior_thirds':545,'new_thirds':109,'total_thirds':654,
        'new_pair123_thirds':105,'new_other_third_roots':roots(other),
        'new_third_roots':roots(new),'prior_third_sha256':digest(prior),
        'new_third_sha256':digest(new),'third_sha256':digest(all_thirds),
        'new_third_fourth_bindings':bindings,'binding_sha256':binding_hash.hexdigest(),
        'prior_second_choices':list(OLD_SECONDS),'second_choices':known_after,
        'prior_mixed_inventory_second_choices':list(before),'mixed_inventory_second_choices':list(after),
        'separate_prior_second_theorem_choices':[121],
        'prior_mixed_second_census_domain':before_domain,'mixed_second_census_domain':after_domain,
        'second_reply_options':{str(k):v for k,v in after.items()},
        'new_second_choices':[123],'complete_first_position_claimed':False,'empty_board_claimed':False}
    return {x:routes[x] for x in new},report

if __name__=='__main__':
    print(json.dumps(census()[1],sort_keys=True,indent=2))
