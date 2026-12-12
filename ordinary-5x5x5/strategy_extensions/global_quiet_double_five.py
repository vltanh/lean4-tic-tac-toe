"""Complete ordinary continuation from 460 five-round occupied sets.

Four line-preserving maps transport the complete double-interception source.
Two small actual O6 allocations handle occupation of both counter cells.
The full source theorem is a dependency; this gate does not replay its
246,905-position proof.
"""
from collections import Counter
from functools import cache
from itertools import product
from pathlib import Path
import json,resource

from opening_transport_double import BOARD,LINES,BASE_X,BASE_O,unique_object
from global_quiet_double_complete import respond as source_response,advance as permanent_advance,check_state
from threat_closure_replay import policy_from_certificate


D=frozenset({0,33,62,91,124})
P=frozenset(p for p in BOARD if p//25==p//5%5)
LEFT=frozenset({1,121})
RIGHT=frozenset({3,123})
COUNTERS=frozenset({31,93})
COLLISION_BASES=(frozenset({1,3,4,31,93,120}),frozenset({1,4,31,93,120,123}))


def identity(p):return p
def antipodal(p):return 124-p
def rank_swap(p):
    r=(0,3,2,1,4)
    return 25*r[p//25]+5*r[p//5%5]+r[p%5]
def both(p):return rank_swap(antipodal(p))
MAPS={'identity':identity,'rank':rank_swap,'antipodal':antipodal,'both':both}


def won(marks):return any(line<=marks for line in LINES)


@cache
def five_roots():
    result=set()
    for s,t in product(LEFT,RIGHT):
        core=frozenset({4,120,s,t})
        result.update(core|{a} for a in BOARD-core-D)
    assert len(result)==460
    assert sum(not x&COUNTERS for x in result)==452
    return frozenset(result)


def position(x5):
    x=frozenset(x5)
    assert all(type(p) is int and p in BOARD for p in x)
    assert len(x)==5 and not x&D and {4,120}<=x and x&LEFT and x&RIGHT
    assert x in five_roots()
    return x


def initial(x5):
    x=position(x5)
    assert not won(x) and not won(D)
    return {'kind':'five','x':sorted(x),'o':sorted(D)}


def route(x6):
    """Choose an empty counter cell and a source transport, if available."""
    x=frozenset(x6)
    assert len(x)==6 and not x&D and {4,120}<=x and x&LEFT and x&RIGHT
    if 31 not in x:
        return 31,93,'identity' if 1 in x else 'both'
    if 93 not in x:
        return 93,31,'rank' if 3 in x else 'antipodal'
    return None


def transported(plan,mapping):
    result={'kind':'permanent','reply':mapping(plan['reply']),
            'x':sorted(mapping(p) for p in plan['x']),
            'o':sorted(mapping(p) for p in plan['o']),
            'components':[[[mapping(p) for p in t] for t in group]
                          for group in plan['components']]}
    check_state(result['x'],result['o'],result['components'])
    return result


@cache
def collision_contents(contents):
    data=json.loads(contents,object_pairs_hook=unique_object)
    assert set(data)=={'format','base_o','rows'}
    assert data['format']=='double-five-collisions-v1'
    assert data['base_o']==sorted(D) and all(type(p) is int for p in data['base_o'])
    assert isinstance(data['rows'],list) and len(data['rows'])==2
    result={}
    for row in data['rows']:
        assert set(row)=={'x','reply','axis','masks'}
        assert isinstance(row['x'],list) and all(type(p) is int for p in row['x'])
        x=frozenset(row['x'])
        assert row['x']==sorted(x) and x in COLLISION_BASES and x not in result
        q=row['reply'];assert type(q) is int and q in BOARD-x-D
        assert type(row['axis']) is int and row['axis'] in range(3)
        assert isinstance(row['masks'],list) and len(row['masks'])==5
        assert all(type(m) is int and 0<=m<1<<25 for m in row['masks'])
        plan=policy_from_certificate(x,D|{q},[row['axis'],row['masks']])
        assert not won(x) and not won(D|{q})
        result[x]={**plan,'reply':q}
    assert set(result)==set(COLLISION_BASES)
    return result


def collision_handoff(x6):
    x=frozenset(x6)
    assert len(x)==6 and COUNTERS<=x
    records=collision_contents(Path(__file__).with_suffix('.json').read_text())
    for original,plan in records.items():
        for mapping in MAPS.values():
            if frozenset(mapping(p) for p in x)==original:
                actual=transported(plan,mapping)
                assert set(actual['x'])==x and set(actual['o'])==D|{actual['reply']}
                return actual
    raise AssertionError('An unsupported collision was requested.')


def advance(state,xp):
    """Return the actual O6 or O7 move, then continue the permanent policy."""
    if state['kind']=='permanent':return permanent_advance(state,xp)
    assert state['kind'] in {'five','source','counter'}
    x,o=frozenset(state['x']),frozenset(state['o'])
    assert type(xp) is int and xp in BOARD-x-o
    assert not won(x) and not won(o)
    xx=x|{xp};assert not won(xx)
    if state['kind']=='five':
        assert state==initial(x)
        chosen=route(xx)
        if chosen is None:return collision_handoff(xx)
        q,counter,name=chosen
        assert q in BOARD-xx-o
        kind='source' if counter in xx else 'counter'
        return {'kind':kind,'reply':q,'x':sorted(xx),'o':sorted(o|{q}),
                'counter':counter,'transport':name}
    q,counter,name=route(x)
    assert len(x)==len(o)==6 and o==D|{q}
    assert state['counter']==counter and state['transport']==name
    assert state['kind']==('source' if counter in x else 'counter')
    if state['kind']=='counter' and xp!=counter:
        assert counter in BOARD-xx-o and won(o|{counter})
        return {'kind':'OWIN','reply':counter,'x':sorted(xx),
                'o':sorted(o|{counter}),'components':[]}
    mapping=MAPS[name]
    source_x=frozenset(mapping(p) for p in xx)
    assert frozenset(mapping(p) for p in o)==BASE_O and BASE_X<=source_x
    actual=transported(source_response(source_x),mapping)
    assert set(actual['x'])==xx and set(actual['o'])==o|{actual['reply']}
    return actual


def verify():
    assert len(P)==25 and D<=P and {4,120}|LEFT|RIGHT|COUNTERS<=P
    assert all(not line<=P or line&D for line in LINES)
    assert all(len(line&P)<=1 for line in LINES if not line&D)
    assert not won(D)
    for mapping in MAPS.values():
        assert {mapping(p) for p in BOARD}==BOARD
        assert all(mapping(mapping(p))==p for p in BOARD)
        assert {frozenset(mapping(p) for p in l) for l in LINES}==set(LINES)
        assert {mapping(p) for p in D}==D
    assert identity(1)==1 and both(1)==121 and rank_swap(1)==3 and antipodal(1)==123
    for name,q,counter in [('identity',31,93),('both',31,93),('rank',93,31),('antipodal',93,31)]:
        mapping=MAPS[name]
        assert {mapping(p) for p in BASE_O}==D|{q}
        assert {mapping(p) for p in BASE_X}=={4,120,counter,mapping(1)}

    counts=Counter();collisions=set()
    for x5 in five_roots():
        assert len(x5&P)>=4 and not won(x5)
        for xp in BOARD-x5-D:
            x6=x5|{xp}
            # Every live line has at most one point in P and at most two
            # outside P. Hence this entire X6 domain has no current four.
            assert len(x6-P)<=2
            chosen=route(x6)
            if chosen is None:
                assert len(x6-P)==0
                collisions.add(x6);counts['collision_X6_branches']+=1
                plan=collision_handoff(x6)
                assert plan['reply'] in BOARD-x6-D
                continue
            q,counter,name=chosen;mapping=MAPS[name]
            assert q in BOARD-x6-D
            assert {mapping(p) for p in D|{q}}==BASE_O
            if counter in x6:
                assert BASE_X<={mapping(p) for p in x6}
                counts['direct_source_X6_branches']+=1
            else:
                assert counter in BOARD-x6-D-{q}
                assert won(D|{q,counter})
                source_x=frozenset(mapping(p) for p in x6|{counter})
                assert len(source_x)==7 and BASE_X<=source_x and not source_x&BASE_O
                counts['counter_X6_branches']+=1
    assert counts=={'collision_X6_branches':8,'direct_source_X6_branches':1816,
                    'counter_X6_branches':51076}
    assert len(collisions)==4 and sum(counts.values())==460*115

    collision_replies=0
    for x6 in collisions:
        plan=collision_handoff(x6)
        for xp in BOARD-x6-set(plan['o']):
            child=advance(plan,xp)
            assert set(child['x'])==x6|{xp} and len(child['o'])==7
            collision_replies+=1
    assert collision_replies==4*113

    cases=[({1,2,3,4,120},93,5,'identity'),
           ({2,3,4,120,121},93,5,'both'),
           ({1,2,3,4,120},31,5,'rank'),
           ({1,2,4,120,123},31,5,'antipodal'),
           ({1,2,3,4,120},5,93,'identity'),
           ({2,3,4,120,121},5,93,'both')]
    source_routes=0;later=0
    for x5,x6,x7,name in cases:
        step=advance(initial(x5),x6)
        assert step['transport']==name
        final=advance(step,x7)
        assert final['kind']=='permanent' and len(final['x'])==len(final['o'])==7
        source_routes+=1
        for xp in sorted(BOARD-set(final['x'])-set(final['o']))[:2]:
            child=advance(final,xp);assert len(child['x'])==len(child['o'])==8;later+=1
    for x5 in ({1,2,3,4,120},{2,3,4,120,121}):
        final=advance(advance(initial(x5),5),6)
        assert final['kind']=='OWIN' and final['reply']==93 and won(set(final['o']))
    return {'complete_five_round_roots':460,'initially_clear_counter_roots':452,
            'initially_intercepted_counter_roots':8,**counts,
            'all_X6_branches':sum(counts.values()),'distinct_collision_positions':4,
            'literal_collision_allocations':2,'collision_X7_replies_replayed':collision_replies,
            'source_transport_routes_replayed':source_routes,'later_source_replies_replayed':later,
            'actual_counter_win_fixtures':2,'source_O7_handoff_histories':1816*113+51076,
            'immediate_O7_win_histories':51076*112,'collision_continuation_histories':8*113,
            'new_certificate_bytes':Path(__file__).with_suffix('.json').stat().st_size,
            'complete_source_coverage_replayed':False,'handoff_by_o7':True,
            'empty_board_solution_claimed':False}


if __name__=='__main__':
    if not __debug__:raise SystemExit('Run with Python assertions enabled.')
    soft,hard=resource.getrlimit(resource.RLIMIT_AS);bound=512<<20
    if soft!=resource.RLIM_INFINITY:bound=min(bound,soft)
    resource.setrlimit(resource.RLIMIT_AS,(bound,hard))
    print(json.dumps(verify(),indent=2))
