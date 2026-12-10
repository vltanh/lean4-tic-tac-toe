"""Uniform endpoint reduction to eight explicit ordinary-source obligations.

This file supplies geometry and the exact source-to-counter adapter. It does
NOT supply the eight source defenses, and makes no nonloss claim without them.
"""
from collections import Counter
from itertools import combinations
from math import comb
import json
from opening_transport_double import BOARD,LINES
from threat_closure_replay import check_policy,policy_reply
from global_quiet_double_counter_pair import start_pair

if not __debug__:
    raise RuntimeError('Run the conditional reduction with assertions enabled.')

B=frozenset({1,4,120})
O3=frozenset({33,62,91})
R=frozenset({0,1,2,3,4})
L0=frozenset({0,30,60,90,120})
PIVOTS=(41,43)
LIVE=tuple(l for l in LINES if not l&O3)
ARMS={(p,old):next(l for l in LINES if {p,old}<=l)
      for p in PIVOTS for old in (33,91)}
FREE={(p,old):ARMS[p,old]-{p,old} for p,old in ARMS}
SUPPORT={p:(ARMS[p,33]|ARMS[p,91])-{33,91} for p in PIVOTS}
MID={key:sorted(points)[1] for key,points in FREE.items()}
ENDS={key:points-{MID[key]} for key,points in FREE.items()}
FRAMES={}
for (p,old),ends in ENDS.items():
    for u in ends:
        mate=next(iter(ends-{u}))
        FRAMES[p,old,u]=(B|{u},O3|{p,MID[p,old],mate})


def holes(x,o):
    return {next(iter(l-x)) for l in LINES if not l&o and len(l&x)==4}


def triples(x,o):return tuple(l for l in LINES if not l&o and len(l&x)==3)


def fork_sites(x,o):
    return {next(iter(a&b)) for a,b in combinations(triples(x,o),2)
            if len(a&b)==1 and not (a&b)&(x|o)}


def source_position(key,x):
    raw=tuple(x);assert all(type(p) is int and p in BOARD for p in raw)
    fixed,o=FRAMES[key];x=frozenset(raw)
    assert len(raw)==len(x)
    assert fixed<=x<=BOARD and len(x)==6 and not x&o
    extra=x-fixed;assert len(extra)==2
    if key[0]==41:assert not extra<=SUPPORT[41]
    else:assert extra&SUPPORT[41]
    assert not holes(x,o)
    # This follows from the incidence proof, and is checked on every actual
    # source call. It is only a necessary condition for a permanent defense.
    assert not fork_sites(x,o)
    return x,o


def start(x4):
    raw=tuple(x4);assert all(type(p) is int and p in BOARD for p in raw)
    x=frozenset(raw);assert len(raw)==len(x)
    assert len(x)==4 and B<=x and not x&O3 and x<=BOARD
    a=next(iter(x-B))
    p=43 if a in SUPPORT[41] else 41
    assert not x&SUPPORT[p]
    return p,{'kind':'await_X5','x':sorted(x),'o':sorted(O3|{p}),
              'reply':p,'pivot':p,'initial_a':a}


def choose_counter(x,o,p,deleted=None,block=None):
    assert len(holes(x,o))==0
    ts=triples(x,o)
    options=[old for old in (33,91)
             if not ARMS[p,old]&x and not any(l&FREE[p,old] for l in ts)]
    assert options
    old=options[0];q=MID[p,old];pair=ENDS[p,old]
    assert q in BOARD-x-o and not pair&(x|o)
    oo=o|{q};sources={}
    for u in pair:
        v=next(iter(pair-{u}));xx=x|{u};vo=oo|{v}
        if deleted is None:
            sx,so=source_position((p,old,u),xx)
            assert so==vo
            replay=[]
        else:
            assert block is not None and deleted in xx and block in vo
            sx,so=source_position((p,old,u),xx-{deleted})
            assert so==vo-{block}
            assert holes(sx|{deleted},so)=={block}
            replay=[deleted,block]
        sources[str(u)]={'key':[p,old,u],'source_x':sorted(sx),
                         'source_o':sorted(so),'replay':replay,
                         'virtual_x':sorted(xx),'virtual_o':sorted(vo)}
    assert ARMS[p,old]-pair<=oo
    return q,{'kind':'permanent_sources_pending','reply':q,'x':sorted(x),'o':sorted(oo),
              'pair':sorted(pair),'sources':sources,'permanent_defense_claimed':False}


def advance(state,xp):
    kind=state['kind']
    assert kind in ('await_X5','after_R_block'), 'Permanent source policies are still required.'
    x,o=frozenset(state['x']),frozenset(state['o']);p=state['pivot']
    assert type(xp) is int and xp in BOARD-x-o and len(x)==len(o)
    xx=x|{xp}
    assert not any(l<=xx for l in LINES)
    if kind=='await_X5':
        assert len(x)==4 and o==O3|{p}
        hs=holes(xx,o)
        if hs:
            h=next(iter(hs));assert len(hs)==1 and R-xx=={h}
            assert len(xx&R)==4 and xx-R=={120}
            return h,{'kind':'after_R_block','reply':h,'x':sorted(xx),'o':sorted(o|{h}),
                      'pivot':p,'initial_a':state['initial_a'],'deleted_x':xp,'block':h}
        assert len([l for l in triples(xx,o) if l!=R])<=1
        return choose_counter(xx,o,p)
    assert len(x)==5 and len(x&R)==4 and x-R=={120}
    assert len(triples(xx,o))<=1 and not holes(xx,o)
    return choose_counter(xx,o,p,state['deleted_x'],state['block'])


def materialize(state,permanent_source):
    """Use a proved callback (frame key, actual X6) -> literal permanent policy.

    The callback's occupied sets and full Maker--Breaker components are checked.
    For a delayed row block, replay the deleted X move and its forced O reply.
    A virtual O win is ignored throughout this replay.
    """
    assert state['kind']=='permanent_sources_pending'
    virtual={}
    for endpoint,record in state['sources'].items():
        u=int(endpoint);key=tuple(record['key'])
        sx,so=source_position(key,record['source_x'])
        assert so==frozenset(record['source_o'])
        policy=permanent_source(key,sorted(sx))
        assert set(policy['x'])==sx and set(policy['o'])==so
        check_policy(policy)
        if record['replay']:
            xp,h=record['replay'];reply,policy=policy_reply(policy,xp)
            assert reply==h
        assert policy['x']==record['virtual_x'] and policy['o']==record['virtual_o']
        check_policy(policy);virtual[u]=policy
    return start_pair(state['x'],state['o'],state['pair'],virtual,reply=state['reply'])


def won(marks):return any(line<=marks for line in LINES)


def physical(policy):
    answer=[]
    for field in ('x','o'):
        raw=tuple(policy[field]);assert all(type(p) is int and p in BOARD for p in raw)
        marks=frozenset(raw);assert len(marks)==len(raw);answer.append(marks)
    x,o=answer;assert not x&o
    return x,o


def ordinary_step_checked(policy,xp,source_step):
    """Check a provider's one actual X/O turn; its nonloss theorem is external.

    source_step receives a private copy and returns (O reply, source state).
    Source states expose exact x/o lists; their other data is opaque here.
    """
    from copy import deepcopy
    x,o=physical(policy)
    assert len(x)==len(o) and not won(x) and not won(o)
    assert type(xp) is int and xp in BOARD-x-o
    xx=x|{xp};assert not won(xx)
    reply,child=source_step(deepcopy(policy),xp)
    cx,co=physical(child);assert cx==xx
    if reply is None:
        assert co==o and xx|o==BOARD
    else:
        assert type(reply) is int and reply in BOARD-xx-o and co==o|{reply}
    return reply,child


def ordinary_result(reply,policy):
    """The source position is now entirely real; preserve its future policy."""
    x,o=physical(policy);assert not won(x)
    if won(o):
        return {'kind':'OWIN','reply':reply,'x':sorted(x),'o':sorted(o)}
    if x|o==BOARD:
        return {'kind':'DRAW','reply':reply,'x':sorted(x),'o':sorted(o)}
    return {'kind':'ordinary_source','reply':reply,'x':sorted(x),'o':sorted(o),
            'source':policy}


def ordinary_materialize(state,source_start,source_step):
    """Conditional adapter for complete ordinary policies in the eight frames.

    source_start(key,x6) must supply a proved ordinary nonloss policy at that
    frame. It need not keep defending after an O win. No such source is included
    in this module. source_step uses the protocol in ordinary_step_checked.
    """
    assert state['kind']=='permanent_sources_pending'
    virtual={};blocked=[]
    for endpoint,record in state['sources'].items():
        u=int(endpoint);key=tuple(record['key'])
        sx,so=source_position(key,record['source_x'])
        assert so==frozenset(record['source_o'])
        # The old central triple and arm four are X-blocked. Every other
        # O-live line starts with at most two O marks, so O7/O8 cannot win.
        assert max(len(line&so) for line in LINES if not line&sx)<=2
        policy=source_start(key,sorted(sx))
        assert physical(policy)==(sx,so)
        if record['replay']:
            xp,h=record['replay'];reply,policy=ordinary_step_checked(policy,xp,source_step)
            assert reply==h and not won(physical(policy)[1])
            blocked=[sorted(R)]
        assert physical(policy)==(frozenset(record['virtual_x']),frozenset(record['virtual_o']))
        virtual[endpoint]=policy
    x,o=frozenset(state['x']),frozenset(state['o'])
    assert len(x)==len(o)==5+len(blocked)
    return {'kind':'ordinary_counter','reply':state['reply'],'x':sorted(x),'o':sorted(o),
            'pair':state['pair'],'virtual':virtual,'blocked':blocked}


def ordinary_advance(state,xp,source_step):
    """One real turn, then ordinary-source delegation by O9 at the latest."""
    x,o=physical(state)
    assert len(x)==len(o) and not won(x) and not won(o)
    assert type(xp) is int and xp in BOARD-x-o
    xx=x|{xp};assert not won(xx)
    if state['kind']=='ordinary_source':
        assert physical(state['source'])==(x,o)
        reply,child=ordinary_step_checked(state['source'],xp,source_step)
        return ordinary_result(reply,child)
    if state['kind']=='ordinary_pending':
        assert not holes(x,o)
        u=state['counter'];assert u in BOARD-x-o and won(o|{u})
        if xp!=u:
            return {'kind':'OWIN','reply':u,'x':sorted(xx),'o':sorted(o|{u})}
        q,policy=state['virtual_reply'],state['virtual_after']
        assert type(q) is int and q in BOARD-xx-o
        assert physical(policy)==(xx,o|{q})
        return ordinary_result(q,policy)
    assert state['kind']=='ordinary_counter'
    pair=frozenset(state['pair']);assert len(pair)==2 and not pair&(x|o)
    blocked=[frozenset(line) for line in state['blocked']]
    assert len(blocked)<=2 and len(x)==len(o)==5+len(blocked)
    assert all(line in LINES and line&o for line in blocked)
    assert any(line-pair<=o and pair<=line for line in LINES)
    assert set(state['virtual'])=={str(p) for p in pair}
    for u in pair:
        assert physical(state['virtual'][str(u)])==(x|{u},o|(pair-{u}))
    if xp in pair:
        mate=next(iter(pair-{xp}));policy=state['virtual'][str(xp)]
        assert physical(policy)==(xx,o|{mate})
        return ordinary_result(mate,policy)
    hs=holes(xx,o);assert len(hs)<=1 and not hs&pair
    if hs:
        assert len(blocked)<2
        h=next(iter(hs));virtual={}
        for u in pair:
            reply,policy=ordinary_step_checked(state['virtual'][str(u)],xp,source_step)
            assert len(physical(policy)[1])<=8 and not won(physical(policy)[1])
            assert reply==h
            virtual[str(u)]=policy
        line=next(line for line in LINES if line-xx=={h} and not line&o)
        blocked.append(line);oo=o|{h}
        if len(blocked)==2:
            assert xx<=set().union(*blocked)
            assert max(len(l&xx) for l in LINES if not l&oo)<=2
        return {'kind':'ordinary_counter','reply':h,'x':sorted(xx),'o':sorted(oo),
                'pair':sorted(pair),'virtual':virtual,'blocked':[sorted(l) for l in blocked]}
    # A quiet real X move gives time to make the ghost assignment real.
    # The selected virtual reply may now be a win; play it only after Xu.
    u=min(pair);v=next(iter(pair-{u}))
    reply,policy=ordinary_step_checked(state['virtual'][str(u)],xp,source_step)
    assert reply is not None and len(physical(policy)[1])<=9
    assert won(o|pair)
    return {'kind':'ordinary_pending','reply':v,'x':sorted(xx),'o':sorted(o|{v}),
            'counter':u,'virtual_reply':reply,'virtual_after':policy}


def verify_ordinary_guards():
    """Prove the timing guards and test finite prefixes, without source claims."""
    for fixed,o in FRAMES.values():
        assert max(len(line&o) for line in LINES if not line&fixed)<=2
    assert all(len(a&b)<=1 for a,b in combinations(LINES,2))

    # These callbacks test only the adapter's finite move-order bookkeeping.
    # They are not source defenses, are never used by the theorem's strategy,
    # and must not be mistaken for the missing ordinary source policies.
    def prefix_start(key,x):
        _,o=source_position(key,x)
        return {'x':sorted(x),'o':sorted(o),'prefix_fixture_only':True}
    def prefix_step(policy,xp):
        x,o=physical(policy);xx=x|{xp};hs=holes(xx,o)
        assert len(hs)<=1
        q=next(iter(hs)) if hs else min(BOARD-xx-o)
        return q,{'x':sorted(xx),'o':sorted(o|{q}),'prefix_fixture_only':True}

    _,four=start(B|{0})
    _,pending=advance(four,30)
    state=ordinary_materialize(pending,prefix_start,prefix_step)
    for xp,reply in ((2,3),(60,90)):
        state=ordinary_advance(state,xp,prefix_step)
        assert state['kind']=='ordinary_counter' and state['reply']==reply
    assert len(state['blocked'])==2
    pending=ordinary_advance(state,5,prefix_step)
    child=ordinary_advance(pending,pending['counter'],prefix_step)
    assert child['kind']=='ordinary_source' and len(child['o'])==9
    refused=min(BOARD-set(pending['x'])-set(pending['o'])-{pending['counter']})
    win=ordinary_advance(pending,refused,prefix_step)
    assert win['kind']=='OWIN' and won(set(win['o']))

    _,four=start(B|{0});_,blocked=advance(four,2)
    assert blocked['kind']=='after_R_block' and blocked['reply']==3
    _,pending=advance(blocked,30)
    state=ordinary_materialize(pending,prefix_start,prefix_step)
    state=ordinary_advance(state,60,prefix_step)
    assert state['kind']=='ordinary_counter' and state['reply']==90
    pending=ordinary_advance(state,5,prefix_step)
    child=ordinary_advance(pending,pending['counter'],prefix_step)
    assert child['kind']=='ordinary_source' and len(child['o'])==9
    return {'maximum_exterior_forced_blocks':2,
            'virtual_O_win_impossible_through':'O8',
            'ordinary_source_handoff_by':'O9',
            'direct_and_retimed_two_block_prefixes_replayed':True,
            'fixture_callbacks_are_not_source_defenses':True}


def verify_geometry():
    assert len(LIVE)==84 and len(FRAMES)==8
    assert {l for l in LIVE if len(l&B)>1}=={R}
    assert R&B=={1,4}
    assert {l for l in LIVE if 120 in l and l&(R-B)}=={L0}
    assert not SUPPORT[41]&SUPPORT[43]
    for p in PIVOTS:
        assert len(SUPPORT[p])==7 and not SUPPORT[p]&(B|O3|R|L0)
        a,b=ARMS[p,33],ARMS[p,91]
        assert a&b=={p} and a&O3=={33} and b&O3=={91}
        assert len(FREE[p,33])==len(FREE[p,91])==3
        assert not any(l&FREE[p,33] and l&FREE[p,91] for l in LINES)
    frame_counts={}
    for key,(fixed,o) in FRAMES.items():
        variables=BOARD-fixed-o;assert len(variables)==115
        domain_size=comb(115,2)-(3 if key[0]==41 else comb(108,2))
        # A source four uses exactly two fixed marks and both variable marks.
        four_pairs={frozenset(pair) for l in LINES if not l&o and len(l&fixed)==2
                    for pair in combinations(sorted(l-fixed),2)}
        if key[0]==41:four_pairs={t for t in four_pairs if not t<=SUPPORT[41]}
        else:four_pairs={t for t in four_pairs if t&SUPPORT[41]}
        assert all(len(l&fixed)<=2 for l in LINES if not l&o)
        frame_counts[str(key)]={'positions':domain_size-len(four_pairs),
                                'excluded_fours':len(four_pairs),'live_lines':sum(not l&o for l in LINES)}
    return frame_counts


def verify():
    frame_counts=verify_geometry();counts=Counter();pivots=Counter();used=Counter()
    for a in BOARD-B-O3:
        p,state=start(B|{a});pivots[p]+=1
        for b in BOARD-set(state['x'])-set(state['o']):
            q,node=advance(state,b);counts['X4_X5_histories']+=1
            if node['kind']=='after_R_block':
                counts['exterior_R_blocks']+=1
                for c in BOARD-set(node['x'])-set(node['o']):
                    reply,pending=advance(node,c)
                    assert pending['kind']=='permanent_sources_pending'
                    counts['delayed_counter_setups']+=1
                    for record in pending['sources'].values():
                        assert len(record['replay'])==2;used[tuple(record['key'])]+=1
            else:
                counts['direct_counter_setups']+=1
                for record in node['sources'].values():
                    assert not record['replay'];used[tuple(record['key'])]+=1
    assert pivots=={41:112,43:7}
    assert counts=={'X4_X5_histories':13923,'exterior_R_blocks':6,
                    'direct_counter_setups':13917,'delayed_counter_setups':690}
    assert set(used)==set(FRAMES)
    return {'fourth_X_roots':119,'pivots':dict(pivots),**counts,
            'source_frames':frame_counts,'source_positions':sum(d['positions'] for d in frame_counts.values()),
            'all_actual_source_calls_four_free_and_fork_free':True,
            'delayed_sources_reduced_by_forced_replay':True,
            'latest_counter_creation':'O6','ordinary_transport':verify_ordinary_guards(),
            'permanent_sources_supplied':False,'ordinary_sources_supplied':False,
            'complete_defense_claimed':False,'empty_board_solution_claimed':False}


if __name__=='__main__':
    print(json.dumps(verify(),indent=2))
