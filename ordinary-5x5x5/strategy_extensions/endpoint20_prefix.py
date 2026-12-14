"""Earlier endpoint-20/100 controller with explicit complete-source premises.

The full gate replays both restricted sources, the collision and exceptional
controller. Geometry-only and normal-only gates state their smaller scope.
"""
if not __debug__:
    raise RuntimeError('Run the endpoint prefix with assertions enabled.')
from itertools import combinations
from pathlib import Path
import json
import sys
HERE = Path(__file__).resolve().parent
sys.path[:0] = [str(HERE), str(HERE.parent)]
from threat_closure_geometry import BOARD, LINES
from threat_closure_replay import check_policy
from global_quiet_double_complete import Family as LeftFamily
from global_quiet_double_counter_pair import start_pair, advance as pair_advance, actual_result
BASE = frozenset((1,4,20,120))
O3 = frozenset((33,62,91))
O4 = O3 | {0}
D = O4 | {124}
PAIR = frozenset((31,93))
VARIABLES = tuple(sorted(BOARD-BASE-D-PAIR))
RICH = frozenset((frozenset((4,8,12,16,20)),frozenset((20,45,70,95,120))))
OPPOSITE_BASE, OPPOSITE_O = BASE | {31}, D | {93}
LEFT_BASE, LEFT_O = frozenset((1,4,93,120)), D | {31}

def won(x):
    return any(line <= x for line in LINES)

def cells(raw, size=None):
    assert isinstance(raw,(set,frozenset,list,tuple))
    values=tuple(raw)
    assert all(type(p) is int and p in BOARD for p in values)
    result=frozenset(values)
    assert len(result)==len(values) and (size is None or len(result)==size)
    return result

def holes(x,o):
    return {next(iter(line-x)) for line in LINES if not line&o and len(line&x)==4}

def xy(p):
    return 25*(p//5%5)+5*(p//25)+p%5

def physical(plan):
    return cells(plan['x']),cells(plan['o'])

def checked_permanent(plan,x,before):
    assert isinstance(plan,dict) and plan['kind']=='permanent'
    q=plan['reply']
    assert type(q) is int and q in BOARD-x-before
    assert physical(plan)==(x,before|{q})
    check_policy(plan)
    return plan

class MissingPremise(RuntimeError):
    pass

class Family:
    """Bind the completed source readers and the actual exceptional controller."""
    def __init__(self, *, opposite=None, collision=None, exception=None):
        if opposite is None:
            import endpoint20_opposite_source
            opposite=endpoint20_opposite_source.Family()
        if collision is None:
            collision=opposite.collision
        if exception is None:
            import endpoint20_interception
            exception=endpoint20_interception
            exception.default_family()
        self.left=LeftFamily()
        self.opposite=opposite
        self.collision=collision
        self.exception=exception
    def source(self,u,x7):
        x=cells(x7,7)
        assert BASE|{u}<=x and u in PAIR
        before=D|(PAIR-{u})
        assert not x&before and not won(x)
        if u==93:
            assert LEFT_BASE<=x and before==LEFT_O
            result=self.left.respond(x)
        else:
            assert OPPOSITE_BASE<=x and before==OPPOSITE_O
            result=self.opposite.respond(x)
        return checked_permanent(result,x,before)

def exception_node(inner):
    if inner['kind'] in ('permanent','OWIN','DRAW'):
        return actual_result(inner)
    return {'kind':'endpoint20_exception','reply':inner['reply'],
            'x':list(inner['x']),'o':list(inner['o']),'inner':inner}

def xy_node(inner):
    if inner['kind'] in ('permanent','OWIN','DRAW'):
        result={**inner,'reply':None if inner['reply'] is None else xy(inner['reply']),
                'x':sorted(map(xy,inner['x'])),'o':sorted(map(xy,inner['o']))}
        if 'components' in inner:
            result['components']=[[[xy(p) for p in target] for target in part]
                                  for part in inner['components']]
        return actual_result(result)
    return {'kind':'endpoint20_xy','reply':xy(inner['reply']),
            'x':sorted(map(xy,inner['x'])),'o':sorted(map(xy,inner['o'])),'inner':inner}

def initial(x4=BASE):
    """Make actual O4=0 at either exact fourth root."""
    x=cells(x4,4)
    if x==frozenset(map(xy,BASE)):
        return xy_node(initial(BASE))
    assert x==BASE
    assert 0 in BOARD-x-O3 and not won(x) and not won(O4)
    return {'kind':'endpoint20_four','reply':0,'x':sorted(x),'o':sorted(O4)}

def advance(state,xp,family):
    """One actual X/O round, with exact permanent-source bindings."""
    assert isinstance(family,Family)
    x,o=physical(state)
    assert len(x)==len(o) and not x&o and not won(x) and not won(o)
    assert type(xp) is int and xp in BOARD-x-o
    xx=x|{xp}
    assert not won(xx)
    kind=state['kind']
    if kind=='endpoint20_xy':
        inner=state['inner']
        assert physical(inner)==(frozenset(map(xy,x)),frozenset(map(xy,o)))
        return xy_node(advance(inner,xy(xp),family))
    if kind=='endpoint20_exception':
        assert physical(state['inner'])==(x,o)
        result=exception_node(family.exception.advance(state['inner'],xp))
        q=result['reply']
        assert physical(result)==(xx,o|({q} if q is not None else set()))
        return result
    if kind in ('counter_pair','pair_pending','permanent'):
        return pair_advance(state,xp)
    if kind=='endpoint20_four':
        assert state==initial()
        if xp==124:
            result=exception_node(family.exception.initial())
            assert physical(result)==(xx,O4|{24}) and result['reply']==24
            return result
        assert 124 in BOARD-xx-o and not holes(xx,o)
        return {'kind':'endpoint20_five','reply':124,'x':sorted(xx),'o':sorted(D)}
    if kind=='endpoint20_source':
        u=state['ghost_x']
        assert u in PAIR and BASE|{u}<=x and o==D|(PAIR-{u}) and len(x)==6
        return actual_result(family.source(u,xx))
    assert kind=='endpoint20_five' and len(x)==5 and BASE<=x and o==D
    endpoints=xx&PAIR
    if len(endpoints)==2:
        assert xx==BASE|PAIR and not holes(xx,o)
        return actual_result(checked_permanent(family.collision(),xx,o))
    if len(endpoints)==1:
        u=next(iter(endpoints));q=next(iter(PAIR-endpoints))
        assert not holes(xx,o)
        return {'kind':'endpoint20_source','reply':q,'ghost_x':u,
                'x':sorted(xx),'o':sorted(o|{q})}
    previews={u:family.source(u,xx|{u}) for u in PAIR}
    forced=holes(xx,o)
    assert len(forced)<=1 and not forced&PAIR
    if forced:
        q=next(iter(forced))
        assert all(plan['reply']==q for plan in previews.values())
        return start_pair(xx,o|{q},PAIR,previews,reply=q)
    u,v=31,93;plan=previews[u]
    assert not holes(xx,o|{v}) and won(o|PAIR)
    return {'kind':'pair_pending','reply':v,'x':sorted(xx),'o':sorted(o|{v}),
            'counter':u,'virtual_reply':plan['reply'],'virtual_after':plan}

def geometry():
    assert len(LINES)==109 and len(VARIABLES)==114
    assert {xy(p) for p in BOARD}==BOARD
    assert {frozenset(map(xy,line)) for line in LINES}==set(LINES)
    assert frozenset(map(xy,O3))==O3 and frozenset(map(xy,BASE))=={1,4,100,120}
    assert all(xy(xy(p))==p for p in BOARD)
    assert frozenset(line for line in LINES if not line&D and len(line&BASE)==2)==RICH
    assert frozenset(line for line in LINES if not line&O4 and len(line&BASE)==2)==RICH
    assert max(len(line&BASE) for line in LINES if not line&O4)==2
    assert all(not line&PAIR for line in RICH)
    assert any(PAIR<=line and line-PAIR<=D for line in LINES)
    forced={}
    for line in RICH:
        outside=BASE-line
        assert len(outside)==2
        # Another carrier meets the old four once at most, and cannot contain
        # both outsiders because their only common carrier is already blocked.
        assert all(not outside<=other for other in LINES if not other&D)
        for extra in combinations(sorted(line-BASE),2):
            x=BASE|set(extra);h=next(iter(line-x))
            assert holes(x,D)=={h} and x.isdisjoint(PAIR)
            assert max(len(other&x) for other in LINES if not other&(D|{h}))<=2
            forced[x]=h
    assert len(forced)==6
    return {'fourth_roots':[sorted(BASE),sorted(map(xy,BASE))],
            'normal_fifth_roots':116,'exceptional_fifth_roots':1,
            'normal_unordered_X6_states':6670,'normal_ordered_X6_histories':13340,
            'two_counter_sources_each':6441,'distinct_forced_X6_states':6,
            'forced_ordered_X6_histories':12,'maximum_exterior_blocks':1,
            'normal_handoff_by_O8_if_sources_complete':True,
            'source_premises_supplied':False,'empty_board_solution_claimed':False}

def verify_normal(family):
    report=geometry();state4=initial()
    first_nodes={a:advance(state4,a,family) for a in sorted(BOARD-BASE-D)}
    assert len(first_nodes)==116
    source_inputs={u:set() for u in PAIR};forced_nodes={}
    pending=counter_wins=0
    for a,b in combinations(VARIABLES,2):
        x=BASE|{a,b};child=advance(first_nodes[a],b,family)
        for u in PAIR:source_inputs[u].add(frozenset(x|{u}))
        if child['kind']=='counter_pair':
            assert holes(x,D)=={child['reply']};forced_nodes[x]=child
        else:
            assert child['kind']=='pair_pending' and not holes(x,D)
            final=advance(child,child['counter'],family)
            assert final['kind']=='permanent' and len(final['o'])==7
            assert physical(final)[0]==x|{child['counter']};pending+=1
            if counter_wins<2:
                xp=min(BOARD-cells(child['x'])-cells(child['o'])-{child['counter']})
                win=advance(child,xp,family)
                assert win['kind']=='OWIN' and won(cells(win['o']));counter_wins+=1
    assert pending==6435 and len(forced_nodes)==6
    assert all(len(inputs)==6441 for inputs in source_inputs.values())
    bindings=direct_actual=0
    for u in PAIR:
        for a in VARIABLES:
            first=advance(first_nodes[u],a,family)
            second=advance(first_nodes[a],u,family)
            assert first==second and first['kind']=='endpoint20_source'
            choices=sorted(BOARD-cells(first['x'])-cells(first['o']))
            assert len(choices)==113
            for b in choices:
                assert frozenset(BASE|{u,a,b}) in source_inputs[u];bindings+=1
            for b in choices[:2]:
                final=advance(first,b,family)
                assert final['kind']=='permanent' and len(final['o'])==7
                assert physical(final)[0]==BASE|{u,a,b};direct_actual+=1
    assert bindings==25764 and direct_actual==456
    forced_next=forced_immediate=forced_delayed=0
    for x,state in forced_nodes.items():
        assert max(len(line&x) for line in LINES if not line&cells(state['o']))<=2
        for xp in sorted(BOARD-x-cells(state['o'])):
            child=advance(state,xp,family);forced_next+=1
            if xp in PAIR:
                assert child['kind']=='permanent' and len(child['o'])==7;forced_immediate+=1
            else:
                assert child['kind']=='pair_pending'
                final=advance(child,child['counter'],family)
                assert final['kind']=='permanent' and len(final['o'])==8;forced_delayed+=1
    assert (forced_next,forced_immediate,forced_delayed)==(678,12,666)
    collision=advance(first_nodes[31],93,family)
    assert collision==advance(first_nodes[93],31,family)
    assert collision['kind']=='permanent' and collision['reply']==100
    collision_replies=0
    for xp in sorted(BOARD-cells(collision['x'])-cells(collision['o'])):
        child=advance(collision,xp,family)
        assert child['kind'] in ('permanent','OWIN') and physical(child)[0]==BASE|PAIR|{xp}
        collision_replies+=1
    assert collision_replies==113
    mirrored=0
    for history in ((2,5,31),(31,5,6),(31,93,5),(8,12,5,31),(2,5,6)):
        canonical=initial();reflected=initial(frozenset(map(xy,BASE)))
        for xp in history:
            canonical=advance(canonical,xp,family)
            reflected=advance(reflected,xy(xp),family)
            assert physical(reflected)==(frozenset(map(xy,canonical['x'])),frozenset(map(xy,canonical['o'])))
            assert reflected['reply']==xy(canonical['reply'])
        assert canonical['kind'] in ('permanent','OWIN');mirrored+=1
    return {**report,'complete_normal_fifth_continuations':116,
            'fresh_left_source_responses':6441,'fresh_right_source_responses':6441,
            'ordered_normal_X6_histories_bound_by_sets':13340,
            'normal_pending_handoffs':pending,'exact_direct_next_bindings':bindings,
            'actual_direct_next_replies':direct_actual,'actual_forced_next_replies':forced_next,
            'forced_O7_handoffs':forced_immediate,'forced_O8_handoffs':forced_delayed,
            'actual_collision_next_replies':collision_replies,'actual_counter_wins':counter_wins,
            'actual_reflected_full_routes':mirrored,'complete_fourth_roots_claimed':0,
            'exceptional_fifth_replayed_here':False,'left_restricted_source_freshly_replayed':True,
            'full_246905_source_theorem_assumed':False}


def proof_inputs():
    import hashlib
    relative=('endpoint20_prefix.py','endpoint20_opposite_source.py',
        'endpoint20_opposite_source.json','endpoint20_interception.py',
        'endpoint20_interception.json','global_quiet_double_complete.py',
        'global_quiet_double_complete.manifest.json','global_quiet_double_complete.json.gz',
        'global_quiet_double_complete.coverage.gz','global_quiet_double_counter_pair.py',
        'opening_transport_double.py','threat_closure_geometry.py','threat_closure_replay.py',
        '../three_round/verify.py','../four_round/verify.py')
    return {p:hashlib.sha256((HERE/p).read_bytes()).hexdigest() for p in relative}

def verify():
    before=proof_inputs();family=Family()
    normal=verify_normal(family)
    exception=family.exception.verify()
    assert exception['complete'] and exception['latest_handoff_or_actual_win']==9
    assert exception['canonical_source_positions']==338
    first_replies=0
    for root in (BASE,frozenset(map(xy,BASE))):
        state=initial(root)
        for xp in sorted(BOARD-root-O4):
            child=advance(state,xp,family)
            assert physical(child)[0]==root|{xp}
            assert child['reply'] in BOARD-root-O4-{xp}
            first_replies+=1
    assert first_replies==234
    # Actual exception entry, early interception, pair resolution and a delayed block.
    reflected_exception_routes=0
    for history in ((124,100,2),(124,2,43),(124,43,81),(124,8,12,5,43)):
        left=initial();right=initial(frozenset(map(xy,BASE)))
        for xp in history:
            left=advance(left,xp,family);right=advance(right,xy(xp),family)
            assert physical(right)==(frozenset(map(xy,left['x'])),frozenset(map(xy,left['o'])))
            assert right['reply']==xy(left['reply'])
        assert left['kind']=='permanent' and len(left['o'])<=9
        reflected_exception_routes+=1
    assert proof_inputs()==before,'Proof inputs changed during the full gate'
    return {'format':'endpoint20-prefix-v1','complete':True,
        'complete_fourth_roots':[sorted(BASE),sorted(map(xy,BASE))],
        'actual_first_fifth_replies':first_replies,'normal':normal,'exception':exception,
        'actual_reflected_exception_routes':reflected_exception_routes,
        'latest_handoff_or_actual_win':9,'proof_inputs':before,
        'large_246905_source_theorem_assumed':False,
        'empty_board_solution_claimed':False,'Lean_formalization_claimed':False}

if __name__=='__main__':
    import argparse
    parser=argparse.ArgumentParser()
    group=parser.add_mutually_exclusive_group()
    group.add_argument('--normal-only',action='store_true')
    group.add_argument('--geometry-only',action='store_true')
    parser.add_argument('--report',type=Path)
    args=parser.parse_args()
    result=geometry() if args.geometry_only else verify_normal(Family()) if args.normal_only else verify()
    text=json.dumps(result,indent=2)+'\n'
    if args.report:args.report.write_text(text)
    print(text,end='')
