"""Complete continuations from eight four-round occupied sets.

The single interception of the intended O5 move is handled by an ordinary
counter and two small one-variable families. Every other X5 enters the
separately checked 460-root theorem. Its complete universal source remains
a dependency; this gate does not repeat that 246,905-position proof.
"""
from functools import cache
from itertools import product
from pathlib import Path
import json,resource

from opening_transport_double import BOARD,LINES,unique_object
from threat_closure_replay import policy_from_certificate
from global_quiet_double_complete import check_state
from global_quiet_double_five import (
    D,LEFT,RIGHT,MAPS,won,initial as five_initial,advance as five_advance,
    transported,verify as verify_five,
)

CORES=(frozenset({1,3,4,120}),frozenset({1,4,120,123}))
SOURCE_O4=D-{33}
SOURCE_O5=SOURCE_O4|{31}
SOURCE_O6=SOURCE_O5|{63}


def roots():
    return tuple((frozenset({4,120,s,t}),d)
                 for s,t,d in product(sorted(LEFT),sorted(RIGHT),(33,91)))


def initial(x4,missing):
    x=frozenset(x4)
    assert all(type(p) is int and p in BOARD for p in x)
    assert type(missing) is int and (x,missing) in roots()
    o=D-{missing}
    assert len(x)==len(o)==4 and not x&o and not won(x) and not won(o)
    return {'kind':'four','x':sorted(x),'o':sorted(o),'missing':missing}


def binding(x4,missing):
    """Return an involution taking this actual prefix to one representative."""
    for name,mapping in MAPS.items():
        if mapping(missing)!=33:continue
        core=frozenset(mapping(p) for p in x4)
        if core in CORES:return CORES.index(core),name
    raise AssertionError('No inner-interception transport exists.')


@cache
def records(contents):
    data=json.loads(contents,object_pairs_hook=unique_object)
    assert set(data)=={'format','families'} and data['format']=='double-four-inner-v1'
    assert isinstance(data['families'],list) and len(data['families'])==2
    result=[]
    for i,family in enumerate(data['families']):
        assert set(family)=={'core','rows','coverage'}
        assert family['core']==sorted(CORES[i])
        assert all(type(p) is int for p in family['core'])
        rows=family['rows'];assert isinstance(rows,list) and 0<len(rows)<=113
        for row in rows:
            assert isinstance(row,list) and len(row)==3
            q,axis,masks=row
            assert type(q) is int and q in {20,100}
            assert type(axis) is int and axis in range(3)
            assert isinstance(masks,list) and len(masks)==5
            assert all(type(m) is int and 0<=m<1<<25 for m in masks)
        tokens=family['coverage']
        assert isinstance(tokens,list) and len(tokens)==113
        assert all(type(t) is int and 1<=t<=len(rows) for t in tokens)
        assert set(tokens)==set(range(1,len(rows)+1))
        result.append(family)
    return tuple(result)


def load():return records(Path(__file__).with_suffix('.json').read_text())


def inner_handoff(frame,xp):
    """Freshly reconstruct the actual seventh reply at a representative."""
    assert type(frame) is int and frame in (0,1)
    x6=CORES[frame]|{33,93}
    variables=tuple(sorted(BOARD-x6-SOURCE_O6))
    assert type(xp) is int and xp in variables and len(variables)==113
    family=load()[frame]
    token=family['coverage'][variables.index(xp)]
    q,axis,masks=family['rows'][token-1]
    x,o=x6|{xp},SOURCE_O6|{q}
    assert q in BOARD-x-SOURCE_O6 and not won(x) and not won(o)
    policy=policy_from_certificate(x,o,[axis,masks])
    check_state(x,o,policy['components'])
    return {**policy,'reply':q}


def advance(state,xp):
    """Give each actual O move, including the O5 interception and later play."""
    if state['kind']=='five_handoff':
        assert state['o']==sorted(D) and state['reply'] in {33,91}
        return five_advance(five_initial(state['x']),xp)
    if state['kind'] in {'five','source','counter','permanent'}:
        return five_advance(state,xp)
    assert state['kind'] in {'four','inner_counter','inner_ready'}
    x,o=frozenset(state['x']),frozenset(state['o'])
    assert type(xp) is int and xp in BOARD-x-o
    assert not won(x) and not won(o)
    xx=x|{xp};assert not won(xx)
    if state['kind']=='four':
        d=state['missing'];assert state==initial(x,d)
        if xp!=d:
            handoff=five_initial(xx)
            assert o|{d}==D
            return {**handoff,'kind':'five_handoff','reply':d}
        frame,name=binding(x,d);mapping=MAPS[name]
        q=mapping(31);assert q in BOARD-xx-o
        return {'kind':'inner_counter','reply':q,'x':sorted(xx),'o':sorted(o|{q}),
                'frame':frame,'transport':name}
    frame,name=state['frame'],state['transport']
    assert type(frame) is int and frame in (0,1) and name in MAPS
    mapping=MAPS[name]
    if state['kind']=='inner_counter':
        assert {mapping(p) for p in x}==CORES[frame]|{33}
        assert {mapping(p) for p in o}==SOURCE_O5
        counter=mapping(93)
        if xp!=counter:
            assert counter in BOARD-xx-o and won(o|{counter})
            return {'kind':'OWIN','reply':counter,'x':sorted(xx),
                    'o':sorted(o|{counter}),'components':[]}
        q=mapping(63);assert q in BOARD-xx-o
        return {'kind':'inner_ready','reply':q,'x':sorted(xx),'o':sorted(o|{q}),
                'frame':frame,'transport':name}
    assert {mapping(p) for p in x}==CORES[frame]|{33,93}
    assert {mapping(p) for p in o}==SOURCE_O6
    actual=transported(inner_handoff(frame,mapping(xp)),mapping)
    assert set(actual['x'])==xx and set(actual['o'])==o|{actual['reply']}
    return actual


def verify():
    source=verify_five()
    assert source['complete_five_round_roots']==460
    assert not source['complete_source_coverage_replayed']
    assert len(roots())==len(set(roots()))==8
    checked=0;largest=0
    for frame in (0,1):
        x6=CORES[frame]|{33,93}
        for xp in BOARD-x6-SOURCE_O6:
            plan=inner_handoff(frame,xp)
            largest=max(largest,max(len({p for t in group for p in t})
                                    for group in plan['components']))
            checked+=1
    assert checked==226

    normal=interceptions=wins=handoffs=later=0
    final_sets=set()
    for x4,d in roots():
        o4=D-{d}
        # D blocks the plane x=y. Removing 33 or 91 exposes a row containing
        # none of the four fixed X cells and a column containing only one.
        assert max(len(line&x4) for line in LINES if not line&o4)==1
        frame,name=binding(x4,d);mapping=MAPS[name]
        assert {mapping(p) for p in o4}==SOURCE_O4
        for xp in BOARD-x4-o4:
            state=advance(initial(x4,d),xp)
            assert set(state['x'])==x4|{xp} and len(state['o'])==5
            if xp!=d:
                assert state['kind']=='five_handoff'
                assert state['o']==sorted(D)
                five_initial(state['x']);normal+=1
                final_sets.add(frozenset(state['x']))
                continue
            interceptions+=1
            assert state['kind']=='inner_counter'
            x5,o5=frozenset(state['x']),frozenset(state['o'])
            assert max(len(line&x5) for line in LINES if not line&o5)<=2
            for x6 in BOARD-x5-o5:
                child=advance(state,x6)
                if child['kind']=='OWIN':
                    assert won(set(child['o'])) and not won(set(child['x']))
                    wins+=1;continue
                assert child['kind']=='inner_ready'
                assert max(len(line&set(child['x'])) for line in LINES
                           if not line&set(child['o']))<=3
                variables=sorted(BOARD-set(child['x'])-set(child['o']))
                assert len(variables)==113
                for x7 in variables:
                    plan=advance(child,x7)
                    assert plan['kind']=='permanent' and len(plan['x'])==len(plan['o'])==7
                    handoffs+=1
                    if x7==variables[0]:
                        for x8 in sorted(BOARD-set(plan['x'])-set(plan['o']))[:2]:
                            final=advance(plan,x8)
                            assert len(final['x'])==len(final['o'])==8
                            later+=1
    assert (normal,interceptions,wins,handoffs,later)==(928,8,912,904,16)
    assert len(final_sets)==460 and normal+interceptions==8*117
    return {'complete_four_round_roots':8,'all_X5_branches':normal+interceptions,
            'existing_five_round_handoffs':normal,'distinct_five_round_roots':len(final_sets),
            'exceptional_X5_branches':interceptions,'actual_counter_wins_at_O6':wins,
            'fresh_canonical_X7_certificates':checked,'actual_X7_handoffs_replayed':handoffs,
            'later_replies_replayed':later,'allocations':[len(f['rows']) for f in load()],
            'maximum_local_cells':largest,
            'new_certificate_bytes':Path(__file__).with_suffix('.json').stat().st_size,
            'five_round_composition_replayed':True,'complete_universal_source_replayed':False,
            'handoff_or_actual_win_by_o7':True,'empty_board_solution_claimed':False}


if __name__=='__main__':
    if not __debug__:raise SystemExit('Run with Python assertions enabled.')
    soft,hard=resource.getrlimit(resource.RLIMIT_AS);bound=512<<20
    if soft!=resource.RLIM_INFINITY:bound=min(bound,soft)
    resource.setrlimit(resource.RLIMIT_AS,(bound,hard))
    print(json.dumps(verify(),indent=2))
