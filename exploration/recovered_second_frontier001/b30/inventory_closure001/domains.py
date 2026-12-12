"""Independent finite inventory with the completed prior654 as a premise."""
if not __debug__:
    raise RuntimeError('Assertions required')
from collections import defaultdict
from functools import lru_cache
from itertools import permutations, product
from pathlib import Path
import hashlib
import json
import sys

HERE=Path(__file__).resolve().parent
ROOT=next(p for p in HERE.parents if (p/'ordinary-5x5x5/FiveCube/Board.lean').is_file())
CASE=ROOT/'ordinary-5x5x5'
sys.path.insert(0,str(ROOT))
from exploration.recovered_second_frontier001.winning_attack.inventory_closure001 import domains as prior

BOARD=frozenset(range(125))
ACTUAL_O2=frozenset((33,62))
SOURCE_X2=frozenset((1,30))
SOURCE_O2=frozenset((31,62))
OLD_SECONDS=(0,4,37,57,67,87,120,121,123,124)
PROJECTION=HERE.parent/'root_opening30/inventory_projection002.json'


def cells(raw,size=None):
    assert isinstance(raw,(list,tuple,set,frozenset))
    assert all(type(p)is int and p in BOARD for p in raw)
    value=frozenset(raw)
    assert len(value)==len(raw) and (size is None or len(value)==size)
    return value


def read(path):
    def unique(pairs):
        result=dict(pairs);assert len(result)==len(pairs);return result
    def bad(value):raise ValueError(value)
    with Path(path).open('rb') as stream:raw=stream.read((16<<20)+1)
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
    for a in product(range(5),repeat=3):
        for v in product((-1,0,1),repeat=3):
            if next((p for p in v if p),0)!=1:continue
            if all(0<=a[j]+4*v[j]<5 for j in range(3)):
                result.add(frozenset(sum((a[j]+k*v[j])*(25,5,1)[j] for j in range(3)) for k in range(5)))
    assert len(result)==109
    return frozenset(result)


def won(x):return any(line<=x for line in lines())
def image(x,m):return frozenset(m[p] for p in x)


@lru_cache(maxsize=1)
def motions():
    result=set()
    for rank in permutations(range(5)):
        if any(rank[4-i]!=4-rank[i] for i in range(5)):continue
        for axes in permutations(range(3)):
            for flips in product((0,1),repeat=3):
                m=[]
                for p in range(125):
                    xyz=(p//25,p//5%5,p%5)
                    q=[4-rank[xyz[a]] if f else rank[xyz[a]] for a,f in zip(axes,flips)]
                    m.append(25*q[0]+5*q[1]+q[2])
                result.add(tuple(m))
    answer=tuple(sorted(result));assert len(answer)==192
    for m in answer:
        assert set(m)==BOARD and m[62]==62
        assert {image(line,m) for line in lines()}==lines()
    return answer


def prior_receipt():
    r=read(prior.HERE/'verified.json')
    assert r['format']=='SECOND123-COMPLETED-INVENTORY-TRANSPORT-V1'
    assert r['complete_inventory_union'] is True and r['complete_new_third_transport'] is True
    assert (r['prior_thirds'],r['new_thirds'],r['thirds'])==(545,109,654)
    assert (r['third_entry_bindings'],r['fourth_interface_bindings'],r['second_entry_bindings'])==(109,12971,121)
    assert tuple(r['known_second_choices'])==OLD_SECONDS
    assert r['actual_terminal_only'] and r['opaque_source_policies_preserved']
    assert r['loaded_repository_python_inputs_bound'] is True
    assert r['complete_first_position_claimed'] is False and r['empty_board_claimed'] is False
    assert isinstance(r['proof_inputs'],dict) and r['proof_inputs']
    for path in [Path(prior.__file__),*prior.prior_paths()]:
        assert r['proof_inputs'].get(str(path.relative_to(ROOT)))==meta(path)
    return r


def prior_inventory():
    r=prior_receipt();old=prior.prior_inventory()
    assert len(old)==545 and digest(old)==r['geometry']['prior_third_sha256']
    new=frozenset(cells(x,3) for x in r['new_third_roots'])
    assert len(new)==109 and not old&new and digest(new)==r['new_third_sha256']
    result=old|new
    assert len(result)==654 and digest(result)==r['third_sha256']
    assert all(1 in x and not x&ACTUAL_O2 for x in result)
    return result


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
            gap=needed-table;missing.append({'O2':q,'missing_thirds':len(gap)})
            if not gap:replies.append(q)
        if replies:complete[a]=replies
        else:residuals[a]=min(missing,key=lambda row:(row['missing_thirds'],row['O2']))
    return complete,{'first_X':1,'first_O':62,'legal_second_X_choices':123,
        'tested_O2_choices':sorted(routes),'third_policies_may_differ_per_X3':True,
        'motions_per_third':192,'input_third_entries':len(thirds),
        'complete_from_this_third_inventory':list(complete),
        'unclosed_minimum_missing_by_X2':{str(k):v for k,v in sorted(residuals.items())},
        'no_impossibility_claim_for_unclosed_positions':True}


@lru_cache(maxsize=1)
def census():
    old=prior_inventory();group=motions()
    assert group==prior.motions() and lines()==prior.lines()
    source={SOURCE_X2|{p} for p in BOARD-SOURCE_X2-SOURCE_O2}
    assert len(source)==121
    eligible=[i for i,m in enumerate(group) if image(SOURCE_O2,m)==ACTUAL_O2]
    assert len(eligible)==12
    routes={}
    for i in eligible:
        m=group[i]
        for x in sorted(source,key=lambda x:tuple(sorted(x))):
            xx=image(x,m)
            if 1 in xx and not xx&ACTUAL_O2:routes.setdefault(xx,{'motion':i,'source_x3':sorted(x)})
    new=frozenset(routes)-old;union=old|new
    assert len(routes)==6 and len(new)==5 and len(union)==659
    assert new==frozenset(map(frozenset,((1,3,34),(1,8,29),(1,9,28),(1,45,108),(1,48,105))))
    counts=0;binding=hashlib.sha256()
    for raw in sorted(new,key=lambda x:tuple(sorted(x))):
        row=routes[raw];m=group[row['motion']];inverse=tuple(m.index(p) for p in range(125))
        x=cells(row['source_x3'],3);a,=x-SOURCE_X2;assert a!=0
        before=SOURCE_O2|{0};actual=ACTUAL_O2|{m[0]}
        assert image(x,m)==raw and image(before,m)==actual
        for xp in sorted(BOARD-raw-actual):
            cp=inverse[xp];xx=x|{cp}
            assert cp in BOARD-x-before
            q4=124 if 124 not in xx else 93 if 93 not in xx else 24
            assert q4 in BOARD-xx-before and m[q4] in BOARD-(raw|{xp})-actual
            assert image(xx,m)==raw|{xp} and image(before|{q4},m)==actual|{m[q4]}
            binding.update(encoded([sorted(raw),row,xp,cp,0,q4]));counts+=1
    assert counts==595
    mixed,domain=second_census(union)
    assert set(mixed)==set(OLD_SECONDS)-{121}
    second_routes={}
    for i,m in enumerate(group):
        xx,oo=image(SOURCE_X2,m),image(SOURCE_O2,m)
        if 1 not in xx:continue
        a,=xx-{1};q=m[31]
        assert oo=={q,62} and q not in xx|{62}
        assert image(BOARD-SOURCE_X2-SOURCE_O2,m)==BOARD-xx-oo
        second_routes.setdefault(a,{'motion':i,'actual_O2':q})
    assert second_routes=={30:{'motion':0,'actual_O2':31},94:{'motion':12,'actual_O2':91}}
    known=sorted(set(OLD_SECONDS)|set(mixed)|set(second_routes))
    assert known==[0,4,30,37,57,67,87,94,120,121,123,124]
    # The frozen projection is a comparison target only. Its embedded old
    # proof-input paths are not treated as current executable premises.
    projection=read(PROJECTION)
    expected={'prior_thirds':654,'new_thirds_if_complete':5,'thirds_if_complete':659,
        'new_third_roots':roots(new),'prior_third_sha256':digest(old),
        'new_third_sha256':digest(new),'third_sha256':digest(union),
        'new_third_fourth_bindings':counts,'binding_sha256':binding.hexdigest(),
        'known_second_choices_if_complete':known,'new_second_choices_if_complete':[30,94],
        'separate_parent_second_transports':{str(k):v for k,v in second_routes.items()},
        'mixed_second_census_domain':domain,'second_reply_options':{str(k):v for k,v in mixed.items()}}
    for key,value in expected.items():assert projection[key]==value,('Projection mismatch',key)
    report={'format':'SECOND30-94-INVENTORY-TRANSPORT-GEOMETRY-V1',
        'conditional_on_complete_parent_contracts':True,'new_completeness_claim':False,
        'lines':109,'automorphisms':192,'O2_transport_maps':12,'source_thirds':121,
        'transported_distinct_thirds':6,'already_known_transported_thirds':1,
        'prior_thirds':654,'new_thirds':5,'total_thirds':659,'new_early0_transports':0,
        'new_third_roots':roots(new),'prior_third_sha256':digest(old),
        'new_third_sha256':digest(new),'third_sha256':digest(union),
        'new_third_fourth_bindings':counts,'binding_sha256':binding.hexdigest(),
        'prior_second_choices':list(OLD_SECONDS),'second_choices':known,'new_second_choices':[30,94],
        'separate_second_contracts':{str(k):v for k,v in second_routes.items()},
        'separate_prior_second_theorem_choices':[121],
        'mixed_inventory_second_choices':list(mixed),'mixed_second_census_domain':domain,
        'second_reply_options':{str(k):v for k,v in mixed.items()},
        'frozen_projection_semantic_fields_matched':True,
        'projection_embedded_paths_are_not_runtime_premises':True,
        'complete_first_position_claimed':False,'empty_board_claimed':False}
    return {x:routes[x] for x in new},report
