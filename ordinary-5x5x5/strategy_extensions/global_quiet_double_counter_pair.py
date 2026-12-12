"""Actual ordinary play from two opposite permanent defensive completions.

The two free cells lie on a winning line otherwise owned by O. Each virtual
policy owns one endpoint with X and the other with O. Policies must be full
Maker--Breaker defenses: virtual O wins are ignored. See opening_transport.md
for the general composition theorem. No source table or discovery tool is
needed by this adapter.
"""
from opening_transport_double import BOARD,LINES
from threat_closure_replay import policy_reply,check_policy
from global_quiet_double_complete import check_state,advance as permanent_advance


def won(marks):return any(line<=marks for line in LINES)


def holes(x,o):
    return {next(iter(line-x)) for line in LINES if not line&o and len(line&x)==4}


def actual_result(state):
    """A virtual win becomes an ordinary win only when all its O marks are real."""
    if won(set(state['o'])):
        return {'kind':'OWIN','reply':state['reply'],'x':state['x'],'o':state['o'],
                'components':[]}
    if state['kind']=='permanent':
        state={**state,'components':[group for group in state['components'] if group]}
        check_state(state['x'],state['o'],state['components'])
    return state


def check_pair(state):
    x,o=frozenset(state['x']),frozenset(state['o'])
    raw=state['pair'];assert isinstance(raw,list) and len(raw)==2
    assert all(type(p) is int and p in BOARD for p in raw)
    pair=frozenset(raw)
    assert len(pair)==2 and raw==sorted(pair) and not pair&(x|o)
    assert len(x)==len(o) and not x&o and x|o<=BOARD
    assert not won(x) and not won(o)
    assert any(pair<=line and line-pair<=o for line in LINES)
    assert set(state['virtual'])=={str(p) for p in pair}
    for endpoint in pair:
        policy=state['virtual'][str(endpoint)]
        assert set(policy['x'])==x|{endpoint}
        assert set(policy['o'])==o|(pair-{endpoint})
        check_policy(policy)
    return pair


def start_pair(actual_x,actual_o,pair,virtuals,reply=None):
    """Build a real state from literal policies indexed by their ghost X cell.

    For pair (u,v), virtuals[u] must have X=actual_x+u, O=actual_o+v;
    virtuals[v] has the opposite assignment. Each policy supplies components.
    reply optionally records the actual O move that produced actual_o.
    """
    x,o=frozenset(actual_x),frozenset(actual_o)
    assert all(type(p) is int and p in BOARD for p in x|o)
    pair=tuple(pair)
    assert len(pair)==2 and len(set(pair))==2
    assert reply is None or type(reply) is int and reply in o
    policies={}
    for p in pair:
        policy=virtuals[p] if p in virtuals else virtuals[str(p)]
        policies[str(p)]={**policy,'kind':'permanent'}
    state={'kind':'counter_pair','reply':reply,'x':sorted(x),'o':sorted(o),
           'pair':sorted(pair),'virtual':policies}
    check_pair(state);return state


def advance(state,xp):
    """Respond to a real X move, preserving a pending virtual turn when needed."""
    if state['kind']=='permanent':return permanent_advance(state,xp)
    if state['kind']=='pair_pending':return pending_advance(state,xp)
    assert state['kind']=='counter_pair'
    pair=check_pair(state)
    x,o=frozenset(state['x']),frozenset(state['o'])
    assert type(xp) is int and xp in BOARD-x-o
    xx=x|{xp};assert not won(xx)
    if xp in pair:
        q=next(iter(pair-{xp}));policy=state['virtual'][str(xp)]
        assert set(policy['x'])==xx and set(policy['o'])==o|{q}
        return actual_result({**policy,'reply':q})
    previews={p:policy_reply(state['virtual'][str(p)],xp) for p in pair}
    forced=holes(xx,o)
    assert len(forced)<=1 and not forced&pair
    if forced:
        q=next(iter(forced))
        assert all(preview[0]==q for preview in previews.values())
        return actual_result({'kind':'counter_pair','reply':q,'x':sorted(xx),
                              'o':sorted(o|{q}),'pair':sorted(pair),
                              'virtual':{str(p):preview[1] for p,preview in previews.items()}})
    # Do not play either optional virtual reply yet. First turn one ghost
    # assignment into real marks, leaving this virtual X/O turn pending.
    counter=min(pair);mate=next(iter(pair-{counter}))
    q,policy=previews[counter]
    assert mate in BOARD-xx-o and won(o|pair)
    return actual_result({'kind':'pair_pending','reply':mate,'x':sorted(xx),
                          'o':sorted(o|{mate}),'counter':counter,
                          'virtual_reply':q,'virtual_after':policy})


def pending_advance(state,xp):
    x,o=frozenset(state['x']),frozenset(state['o'])
    assert type(xp) is int and xp in BOARD-x-o
    assert not won(x) and not won(o) and not holes(x,o)
    counter=state['counter']
    assert type(counter) is int and counter in BOARD-x-o
    xx=x|{xp};assert not won(xx)
    if xp!=counter:
        assert won(o|{counter})
        return {'kind':'OWIN','reply':counter,'x':sorted(xx),'o':sorted(o|{counter}),
                'components':[]}
    q,policy=state['virtual_reply'],state['virtual_after']
    assert set(policy['x'])==xx
    if q is None:
        assert policy['kind']=='DRAW' and set(policy['o'])==o and xx|o==BOARD
        return {'kind':'DRAW','reply':None,'x':sorted(xx),'o':sorted(o),'components':[]}
    assert q in BOARD-xx-o and set(policy['o'])==o|{q}
    return actual_result({**policy,'reply':q})
