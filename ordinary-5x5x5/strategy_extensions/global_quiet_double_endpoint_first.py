"""Ordinary counter-pair continuation for the first endpoint interception.

The complete source books are finite Maker--Breaker defenses. Virtual O
wins never terminate the real controller. A pending virtual reply is made
only after the corresponding counter pair has become real.
"""
from collections import Counter
from functools import cache
from itertools import combinations
from pathlib import Path
import json,resource

from opening_transport_double import BOARD,LINES,unique_object
from threat_closure_replay import policy_from_certificate
from global_quiet_double_counter_pair import start_pair,advance as counter_advance
from global_quiet_double_complete import check_state
from global_quiet_double_five import (
    D,won,rank_swap as rank,initial as five_initial,advance as five_advance,
    transported,verify as verify_five,
)

BASE=frozenset({1,3,4,120,124})
O4=frozenset({0,33,62,91})
O5=O4|{20}
O6=O5|{104}
PAIR=frozenset({41,83})
COUNTER_LINE=frozenset({20,41,62,83,104})
BOOKS={'virtual':(BASE|{41},O6,BOARD-BASE-O6-PAIR),
       'corner':(BASE|{104},O5|{112},BOARD-BASE-{104}-O5-{112})}
P=frozenset(p for p in BOARD if p//25==p//5%5)
EXPOSED=(frozenset({120,121,122,123,124}),frozenset({4,34,64,94,124}))


def initial():
    return {'kind':'endpoint_four','x':sorted(BASE-{124}),'o':sorted(O4)}


def holes(x,o):
    return {next(iter(line-x)) for line in LINES if not line&o and len(line&x)==4}


def actual(state):
    """Classify wins using only real marks, and normalize permanent targets."""
    if won(set(state['o'])):
        return {'kind':'OWIN','reply':state['reply'],'x':state['x'],'o':state['o'],
                'components':[]}
    if state['kind']=='permanent':
        state={**state,'components':[group for group in state['components'] if group]}
        check_state(state['x'],state['o'],state['components'])
    return state


def row_schema(row):
    assert isinstance(row,list) and len(row)==3
    q,axis,masks=row
    assert type(q) is int and q in BOARD
    assert type(axis) is int and axis in range(3)
    assert isinstance(masks,list) and len(masks)==5
    assert all(type(m) is int and 0<=m<1<<25 for m in masks)


@cache
def records(contents):
    data=json.loads(contents,object_pairs_hook=unique_object)
    assert set(data)=={'format','books','double'}
    assert data['format']=='double-endpoint-first-v1' and set(data['books'])==set(BOOKS)
    for name,(x,o,variables) in BOOKS.items():
        book=data['books'][name]
        assert set(book)=={'rows','coverage'}
        rows=book['rows'];assert isinstance(rows,list) and 0<len(rows)<=len(variables)
        for row in rows:
            row_schema(row);assert row[0] in BOARD-x-o
            if name=='virtual':assert row[0]==83
        tokens=book['coverage']
        assert isinstance(tokens,list) and len(tokens)==len(variables)
        assert all(type(t) is int and 1<=t<=len(rows) for t in tokens)
        assert set(tokens)==set(range(1,len(rows)+1))
    row_schema(data['double'])
    return data


def load():return records(Path(__file__).with_suffix('.json').read_text())


def literal(x,o,row):
    q,axis,masks=row
    assert q in BOARD-x-o
    oo=o|{q};assert not won(x) and not won(oo)
    policy=policy_from_certificate(x,oo,[axis,masks])
    check_state(x,oo,policy['components'])
    return {**policy,'reply':q}


def book_handoff(name,xp):
    x,o,variables=BOOKS[name]
    assert type(xp) is int and xp in variables
    book=load()['books'][name]
    token=book['coverage'][sorted(variables).index(xp)]
    return literal(x|{xp},o,book['rows'][token-1])


def completion(endpoint,xp):
    assert endpoint in PAIR and xp in BOOKS['virtual'][2]
    if endpoint==41:return book_handoff('virtual',xp)
    return transported(book_handoff('virtual',rank(xp)),rank)


def double_handoff():return literal(BASE|PAIR,O6,load()['double'])


def advance(state,xp):
    """Respond to the next actual X move throughout the complete strategy."""
    if state['kind']=='existing_five':
        assert state['o']==sorted(D) and state['reply']==124
        return five_advance(five_initial(state['x']),xp)
    if state['kind'] in {'five','source','counter','permanent'}:
        return five_advance(state,xp)
    if state['kind'] in {'counter_pair','pair_pending'}:return counter_advance(state,xp)
    assert state['kind'] in {'endpoint_four','endpoint_five','endpoint_single','endpoint_corner'}
    x,o=frozenset(state['x']),frozenset(state['o'])
    assert type(xp) is int and xp in BOARD-x-o
    assert not won(x) and not won(o)
    xx=x|{xp};assert not won(xx)
    if state['kind']=='endpoint_four':
        assert state==initial()
        if xp!=124:
            return {**five_initial(xx),'kind':'existing_five','reply':124}
        return {'kind':'endpoint_five','reply':20,'x':sorted(xx),'o':sorted(O5)}
    if state['kind']=='endpoint_five':
        assert x==BASE and o==O5
        if xp==104:
            return {'kind':'endpoint_corner','reply':112,'x':sorted(xx),'o':sorted(O5|{112})}
        if xp in PAIR:
            return {'kind':'endpoint_single','reply':104,'x':sorted(xx),'o':sorted(O6),
                    'endpoint':xp}
        virtual={p:completion(p,xp) for p in PAIR}
        return start_pair(xx,O6,PAIR,virtual,reply=104)
    if state['kind']=='endpoint_corner':
        assert x==BASE|{104} and o==O5|{112}
        return actual(book_handoff('corner',xp))
    endpoint=state['endpoint']
    assert endpoint in PAIR and x==BASE|{endpoint} and o==O6
    if xp in PAIR:return actual(double_handoff())
    return actual(completion(endpoint,xp))


def verify():
    source=verify_five();assert source['complete_five_round_roots']==460
    assert len(BOOKS['virtual'][2])==112 and len(BOOKS['corner'][2])==113
    assert {rank(p) for p in BOARD}==BOARD
    assert all(rank(rank(p))==p for p in BOARD)
    assert {frozenset(rank(p) for p in line) for line in LINES}==set(LINES)
    assert {rank(p) for p in BASE}==BASE and {rank(p) for p in O6}==O6
    assert rank(41)==83 and rank(83)==41 and rank(112)==112
    canonical=0;largest=0
    for name,(_,_,variables) in BOOKS.items():
        for xp in variables:
            plan=book_handoff(name,xp);canonical+=1
            largest=max(largest,max(len({p for t in group for p in t})
                                    for group in plan['components']))
    double_handoff();canonical+=1;assert canonical==226

    x4=BASE-{124}
    assert max(len(line&x4) for line in LINES if not line&O4)==1
    assert max(len(line&BASE) for line in LINES if not line&O5)==2
    live=tuple(line for line in LINES if not line&O6)
    assert {line for line in live if len(line&BASE)==2}==set(EXPOSED)
    assert all(len(line&BASE)<=1 for line in live if line not in EXPOSED)
    assert all(line<=P for line in EXPOSED) and BASE<=P
    start=advance(initial(),124)
    normal=0
    for xp in BOARD-x4-O4-{124}:
        handoff=advance(initial(),xp)
        assert handoff['kind']=='existing_five';five_initial(handoff['x']);normal+=1
    assert normal==116

    counts=Counter();forced=[];quiet_fixtures=0
    for a in BOARD-BASE-O5:
        state=advance(start,a)
        if a==104:
            for b in BOARD-set(state['x'])-set(state['o']):
                plan=advance(state,b);assert plan['kind']=='permanent'
                counts['corner_O7_handoffs']+=1
            continue
        if a in PAIR:
            for b in BOARD-set(state['x'])-set(state['o']):
                plan=advance(state,b);assert plan['kind']=='permanent'
                counts['double_O7_handoffs' if b in PAIR else 'single_O7_handoffs']+=1
            continue
        assert state['kind']=='counter_pair'
        exercised=False
        for b in BOARD-set(state['x'])-set(state['o']):
            xx=BASE|{a,b};assert not won(xx)
            if b in PAIR:
                plan=advance(state,b);assert plan['kind']=='permanent'
                counts['voluntary_O7_handoffs']+=1;continue
            hs=holes(xx,O6)
            if hs:
                assert len(hs)==1
                h=next(iter(hs));line=next(line for line in EXPOSED if {a,b,h}<=line-BASE)
                assert line-BASE=={a,b,h}
                after=advance(state,b)
                assert after['kind']=='counter_pair' and after['reply']==h
                forced.append(after);counts['forced_O7_blocks']+=1
            else:
                counts['quiet_O7_pair_forcings']+=1
                if not exercised:
                    pending=advance(state,b);assert pending['kind']=='pair_pending'
                    finish=advance(pending,41);assert finish['kind']=='permanent'
                    other=next(p for p in BOARD-set(pending['x'])-set(pending['o']) if p!=41)
                    win=advance(pending,other);assert win['kind']=='OWIN' and won(set(win['o']))
                    quiet_fixtures+=1;exercised=True
    assert counts=={'corner_O7_handoffs':113,'single_O7_handoffs':224,
                    'double_O7_handoffs':2,'voluntary_O7_handoffs':224,
                    'forced_O7_blocks':12,'quiet_O7_pair_forcings':12420}
    assert sum(counts.values())==115*113 and quiet_fixtures==112

    delayed=Counter();later=0
    for state in forced:
        x,o=set(state['x']),set(state['o'])
        assert x<=P
        # The two extra marks lie on the line just blocked. On every other
        # surviving P-line only the original two fixed X marks can remain;
        # every line outside P meets all seven X marks at most once.
        assert max(len(line&x) for line in LINES if not line&o)<=2
        for c in BOARD-x-o:
            xx=x|{c};assert not holes(xx,o) and not won(xx)
            child=advance(state,c)
            if c in PAIR:
                assert child['kind']=='permanent';delayed['O8_handoffs']+=1
            else:
                assert child['kind']=='pair_pending'
                finish=advance(child,41)
                assert finish['kind']=='permanent' and len(finish['x'])==len(finish['o'])==9
                delayed['O9_handoffs']+=1
                assert not holes(set(child['x']),set(child['o']))
                assert won(set(child['o'])|{41})
                if later<2:
                    xp=min(BOARD-set(finish['x'])-set(finish['o']))
                    final=advance(finish,xp);assert len(final['x'])==len(final['o'])==10;later+=1
    assert delayed=={'O8_handoffs':24,'O9_handoffs':1308}
    return {'complete_endpoint_interceptions':1,'complete_four_round_roots':1,
            'normal_fifth_move_handoffs':normal,'canonical_certificates':canonical,
            'book_allocations':{k:len(v['rows']) for k,v in load()['books'].items()},
            'maximum_local_cells':largest,**counts,'quiet_pending_routes_replayed':quiet_fixtures,
            'delayed_routes_replayed':dict(delayed),'later_replies_replayed':later,
            'new_certificate_bytes':Path(__file__).with_suffix('.json').stat().st_size,
            'latest_handoff_or_actual_win':9,'complete_universal_source_replayed':False,
            'empty_board_solution_claimed':False}


if __name__=='__main__':
    if not __debug__:raise SystemExit('Run with Python assertions enabled.')
    soft,hard=resource.getrlimit(resource.RLIMIT_AS);bound=512<<20
    if soft!=resource.RLIM_INFINITY:bound=min(bound,soft)
    resource.setrlimit(resource.RLIMIT_AS,(bound,hard))
    print(json.dumps(verify(),indent=2))
