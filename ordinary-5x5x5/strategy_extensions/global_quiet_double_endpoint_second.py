"""Complete ordinary continuation for the second endpoint interception.

Finite books certify permanent Maker--Breaker defenses. An ordinary counter
pair transports them through at most two forced exterior blocks.
"""
from collections import Counter
from functools import cache
from itertools import combinations
from pathlib import Path
import json,resource

from opening_transport_double import BOARD,LINES,unique_object
from threat_closure_replay import policy_from_certificate,defender as policy_defender
from global_quiet_double_counter_pair import start_pair,advance as counter_advance
from global_quiet_double_complete import check_state
from global_quiet_double_five import (
    D,won,initial as five_initial,advance as five_advance,verify as verify_five,
)

BASE=frozenset({1,4,120,123,124})
O4=frozenset({0,33,62,91})
O5=O4|{20}
O6=O5|{104}
PAIR=frozenset({41,83})
SPECIAL=frozenset({41,83,104,121})
MAIN=BOARD-BASE-O5-SPECIAL-{122}
P=frozenset(p for p in BOARD if p//25==p//5%5)
ROW=frozenset({120,121,122,123,124})
COLUMN=frozenset({4,34,64,94,124})
EXPOSED=frozenset({ROW,COLUMN})
BOOKS={
    'virtual41':(BASE|{41},O6,tuple((p,) for p in sorted(MAIN))),
    'virtual83':(BASE|{83},O6,tuple((p,) for p in sorted(MAIN))),
    'special':(BASE,O5|{122},tuple(t for t in combinations(sorted(BOARD-BASE-O5-{122}),2)
                               if set(t)&SPECIAL)),
    'forced122':(BASE|{122},O5|{121},tuple((p,) for p in sorted(BOARD-BASE-O5-{121,122}))),
}


def initial():
    return {'kind':'endpoint_second_four','x':sorted(BASE-{124}),'o':sorted(O4)}


def holes(x,o):
    return {next(iter(line-x)) for line in LINES if not line&o and len(line&x)==4}


def actual(state):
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
    assert set(data)=={'format','books'}
    assert data['format']=='double-endpoint-second-v1' and set(data['books'])==set(BOOKS)
    for name,(x,o,domain) in BOOKS.items():
        book=data['books'][name]
        assert set(book)=={'rows','coverage'}
        rows=book['rows'];assert isinstance(rows,list) and 0<len(rows)<=len(domain)
        for row in rows:
            row_schema(row);assert row[0] in BOARD-x-o
            if name=='virtual41':assert row[0]==83
            if name=='virtual83':assert row[0]==41
        tokens=book['coverage']
        assert isinstance(tokens,list) and len(tokens)==len(domain)
        assert all(type(t) is int and 1<=t<=len(rows) for t in tokens)
        assert set(tokens)==set(range(1,len(rows)+1))
    return data


def load():return records(Path(__file__).with_suffix('.json').read_text())


def literal(x,o,row):
    q,axis,masks=row
    assert q in BOARD-x-o
    oo=o|{q};assert not won(x) and not won(oo)
    policy=policy_from_certificate(x,oo,[axis,masks])
    check_state(x,oo,policy['components'])
    if policy_defender.cache_info().currsize>250000:policy_defender.cache_clear()
    return {**policy,'reply':q}


def book_handoff(name,extra):
    x,o,domain=BOOKS[name];extra=tuple(sorted(extra))
    assert all(type(p) is int for p in extra) and extra in domain
    book=load()['books'][name];token=book['coverage'][domain.index(extra)]
    return literal(x|set(extra),o,book['rows'][token-1])


def advance(state,xp):
    """Make the next real O move, including every later permanent-policy move."""
    if policy_defender.cache_info().currsize>250000:policy_defender.cache_clear()
    if state['kind']=='existing_five':
        assert state['o']==sorted(D) and state['reply']==124
        return five_advance(five_initial(state['x']),xp)
    if state['kind'] in {'five','source','counter','permanent'}:
        return five_advance(state,xp)
    if state['kind'] in {'counter_pair','pair_pending'}:return counter_advance(state,xp)
    assert state['kind'] in {'endpoint_second_four','endpoint_second_five',
                            'endpoint_second_special','endpoint_second_forced122'}
    x,o=frozenset(state['x']),frozenset(state['o'])
    assert type(xp) is int and xp in BOARD-x-o
    assert not won(x) and not won(o)
    xx=x|{xp};assert not won(xx)
    if state['kind']=='endpoint_second_four':
        assert state==initial()
        if xp!=124:return {**five_initial(xx),'kind':'existing_five','reply':124}
        return {'kind':'endpoint_second_five','reply':20,'x':sorted(xx),'o':sorted(O5)}
    if state['kind']=='endpoint_second_five':
        assert x==BASE and o==O5
        if xp==122:
            return {'kind':'endpoint_second_forced122','reply':121,
                    'x':sorted(xx),'o':sorted(O5|{121})}
        if xp in SPECIAL:
            return {'kind':'endpoint_second_special','reply':122,
                    'x':sorted(xx),'o':sorted(O5|{122})}
        assert xp in MAIN
        virtual={p:book_handoff('virtual'+str(p),{xp}) for p in PAIR}
        return start_pair(xx,O6,PAIR,virtual,reply=104)
    if state['kind']=='endpoint_second_forced122':
        assert x==BASE|{122} and o==O5|{121}
        return actual(book_handoff('forced122',{xp}))
    assert o==O5|{122} and BASE<x and len(x)==6 and (x-BASE)<=SPECIAL
    return actual(book_handoff('special',xx-BASE))


def verify():
    source=verify_five();assert source['complete_five_round_roots']==460
    assert {name:len(spec[2]) for name,spec in BOOKS.items()}=={
        'virtual41':110,'virtual83':110,'special':446,'forced122':113}
    canonical=0;largest=0
    for name,(_,_,domain) in BOOKS.items():
        for extra in domain:
            plan=book_handoff(name,extra);canonical+=1
            largest=max(largest,max(len({p for t in group for p in t})
                                    for group in plan['components']))
    assert canonical==779
    x4=BASE-{124}
    assert max(len(line&x4) for line in LINES if not line&O4)==2
    assert max(len(line&BASE) for line in LINES if not line&O5)==3
    live=tuple(line for line in LINES if not line&O6)
    assert {line for line in live if len(line&BASE)>1}==EXPOSED
    assert len(ROW&BASE)==3 and len(COLUMN&BASE)==2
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
        if a in SPECIAL or a==122:
            for b in BOARD-set(state['x'])-set(state['o']):
                assert not holes(BASE|{a,b},set(state['o']))
                plan=advance(state,b);assert plan['kind']=='permanent'
                counts['forced122_O7_handoffs' if a==122 else 'special_O7_handoffs']+=1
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
                h=next(iter(hs));line=next(line for line in EXPOSED if len(line&xx)==4)
                assert line-xx=={h}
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
    assert counts=={'special_O7_handoffs':452,'forced122_O7_handoffs':113,
                    'voluntary_O7_handoffs':220,'forced_O7_blocks':226,
                    'quiet_O7_pair_forcings':11984}
    assert sum(counts.values())==115*113 and quiet_fixtures==110

    delayed=Counter();second=[];delayed_fixtures=0
    for state in forced:
        x,o=set(state['x']),set(state['o']);exercised=False
        for c in BOARD-x-o:
            xx=x|{c};assert not won(xx)
            if c in PAIR:
                child=advance(state,c);assert child['kind']=='permanent'
                delayed['O8_handoffs']+=1;continue
            hs=holes(xx,o)
            if hs:
                assert len(hs)==1
                h=next(iter(hs));child=advance(state,c)
                assert child['kind']=='counter_pair' and child['reply']==h
                assert xx<=P
                assert all(line&set(child['o']) for line in EXPOSED)
                second.append(child);delayed['second_blocks']+=1;continue
            delayed['quiet_O9_handoffs']+=1
            if not exercised:
                child=advance(state,c);assert child['kind']=='pair_pending'
                finish=advance(child,41);assert finish['kind']=='permanent'
                assert len(finish['x'])==len(finish['o'])==9
                delayed_fixtures+=1;exercised=True
    assert delayed=={'O8_handoffs':452,'second_blocks':24,'quiet_O9_handoffs':24610}
    assert delayed_fixtures==226
    late=Counter();late_fixtures=0;later=0
    for state in second:
        x,o=set(state['x']),set(state['o']);exercised=False
        assert x<=P and max(len(line&x) for line in LINES if not line&o)<=1
        for d in BOARD-x-o:
            xx=x|{d};assert not won(xx) and not holes(xx,o)
            if d in PAIR:
                child=advance(state,d);assert child['kind']=='permanent'
                late['O9_handoffs']+=1;continue
            late['quiet_O10_handoffs']+=1
            if not exercised:
                child=advance(state,d);assert child['kind']=='pair_pending'
                finish=advance(child,41);assert finish['kind']=='permanent'
                assert len(finish['x'])==len(finish['o'])==10
                late_fixtures+=1;exercised=True
                if later<2:
                    xp=min(BOARD-set(finish['x'])-set(finish['o']))
                    final=advance(finish,xp);assert len(final['x'])==len(final['o'])==11;later+=1
    assert late=={'O9_handoffs':48,'quiet_O10_handoffs':2568} and late_fixtures==24
    return {'complete_endpoint_interceptions':1,'complete_four_round_roots':1,
            'normal_fifth_move_handoffs':normal,'canonical_certificates':canonical,
            'book_allocations':{k:len(v['rows']) for k,v in load()['books'].items()},
            'maximum_local_cells':largest,**counts,'quiet_pending_routes_replayed':quiet_fixtures,
            'delayed_routes_counted':dict(delayed),'delayed_pending_routes_replayed':delayed_fixtures,
            'two_block_routes_counted':dict(late),'two_block_pending_routes_replayed':late_fixtures,
            'later_replies_replayed':later,
            'new_certificate_bytes':Path(__file__).with_suffix('.json').stat().st_size,
            'latest_handoff_or_actual_win':10,'complete_universal_source_replayed':False,
            'empty_board_solution_claimed':False}


if __name__=='__main__':
    if not __debug__:raise SystemExit('Run with Python assertions enabled.')
    soft,hard=resource.getrlimit(resource.RLIMIT_AS);bound=512<<20
    if soft!=resource.RLIM_INFINITY:bound=min(bound,soft)
    resource.setrlimit(resource.RLIMIT_AS,(bound,hard))
    print(json.dumps(verify(),indent=2))
