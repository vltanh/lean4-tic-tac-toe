"""Exhaustive ordinary prefix/source binding and the generic counter invariant."""
if not __debug__:
    raise RuntimeError('Assertions required')
from collections import Counter
from itertools import combinations,product
from pathlib import Path
import argparse,hashlib,json,resource,sys,time
if __package__:
    from . import controller as c
    from ..source_proof import verify as sv
else:
    import controller as c
    from exploration.recovered_second_frontier001.b30.components.collision.source_proof import verify as sv
s,d=c.s,c.d

def geometry():
    board=frozenset(range(125));lines=set()
    for step in product((-1,0,1),repeat=3):
        if next((v for v in step if v),0)!=1:continue
        starts=[range(5)if v==0 else(0,)if v>0 else(4,)for v in step]
        for start in product(*starts):
            lines.add(frozenset(sum((start[j]+t*step[j])*(25,5,1)[j]
                                    for j in range(3))for t in range(5)))
    assert len(lines)==109 and lines==set(d.LINES)
    base=frozenset((1,30,93,124));before=frozenset((0,31,62));o4=before|{24}
    endpoints=frozenset((43,81,100));carrier=frozenset((24,43,62,81,100))
    assert c.BASE==base and c.BEFORE==before and c.R==endpoints and c.O4==o4
    assert carrier in lines and max(len(e&base)for e in lines if not e&o4)==1
    source={name:sv.independent_geometry(name)[0]for name in d.SPECS}
    sixths={};counts=Counter();digest=hashlib.sha256()
    for p in sorted(board-base-o4):
        x5=base|{p};q5=81 if p==100 else 100;o5=o4|{q5}
        assert q5 not in x5|o4 and not any(e<=x5 or e<=o5 for e in lines)
        counts['fifths']+=1
        for xp in sorted(board-x5-o5):
            x6=x5|{xp};assert not any(e<=x6 for e in lines)
            assert not any(len(e&x6)==4 for e in lines if not e&o5)
            route='dual'if p not in endpoints else'collision'if xp==next(iter(endpoints-{p,q5}))else'pending_adopt'
            counts['sixths']+=1;counts[route]+=1
            digest.update(s.encoded([p,q5,xp,route,sorted(x6),sorted(o5)]))
    assert counts['fifths']==117 and counts['sixths']==13455
    assert counts['dual']==114*115 and counts['collision']==3 and counts['pending_adopt']==3*114
    for name in d.SPECS:
        f=d.Frame(name)
        parents=[f.base|{p}for p in f.variables]if name.startswith('ghost')else[f.base]
        seen=Counter()
        for x6 in parents:
            assert len(x6)==6 and not any(e<=x6 for e in lines)
            assert not any(len(e&x6)==4 for e in lines if not e&f.before)
            for xp in sorted(board-x6-f.before):
                x7=x6|{xp};index=f.index_of(x7);assert source[name][index]==x7
                seen[index]+=1
        assert len(parents)==(114 if name.startswith('ghost')else 1)
        assert set(seen)==set(range(f.total))
        assert set(seen.values())==({2}if name.startswith('ghost')else{1})
        sixths[name]=parents
    return {'format':'B30-COLLISION-CONDITIONAL-GEOMETRY-V1','conditional_only':True,
            'root_x4':sorted(base),'before_o3':sorted(before),'actual_O4':24,
            'prefix_counts':dict(sorted(counts.items())),
            'H6_source_parents':{name:len(xs)for name,xs in sixths.items()},
            'H6_dispatch_to_H7_bindings':3*114*113+2*113,
            'geometry_sha256':digest.hexdigest()},sixths,lines

def run():
    started=time.monotonic();g,dispatches,lines=geometry();pins=c.input_pins()
    family=c._SourceBoundFamily();assert family.inputs==pins
    old=s.runtime.state();counts=Counter();digest=hashlib.sha256();pure_seen=set()
    def check_policy(policy):
        x,o=d.cells(policy['x']),d.cells(policy['o'])
        assert not x&o and not any(e<=x for e in lines)
        mode=policy['mode'];assert mode!='OWIN'
        if mode=='dispatch':
            assert policy==family._dispatch(policy['source_frame'],x)
            counts['completed_dispatch_bindings']+=1
        elif mode=='book':
            name=policy['source_frame'];payload=policy['payload'];provider=family.sources[name]
            assert payload==provider._policy(payload['source_index'],payload['path'])
            assert policy==family._wrap(name,payload)
            counts['completed_finite_bindings']+=1
        elif mode=='pure':
            assert policy==s.pure_policy(x,o,policy['certificate'])
            key=s.encoded(policy)
            if key not in pure_seen:
                s.v.check_cert(set(x),set(o),policy['certificate'])
                pure_seen.add(key);counts['fresh_actual_pure_checks']+=1
        else:
            assert mode=='DRAW'and policy['remaining']==0 and x|o==d.BOARD
            assert len(x)==63 and len(o)==62
    def check_state(state):
        x,o=d.cells(state['x']),d.cells(state['o']);kind=state['kind']
        assert not x&o and not any(e<=x for e in lines)
        counts['observed_'+kind]+=1
        if kind=='OWIN':assert len(x)==len(o)and any(e<=o for e in lines)
        elif kind=='DRAW':
            assert state['reply']is None and len(x)==63 and len(o)==62 and x|o==d.BOARD
        else:
            assert len(x)==len(o)and not any(e<=o for e in lines)
            if kind=='policy':
                assert state['policy']['x']==sorted(x)and state['policy']['o']==sorted(o)
                check_policy(state['policy'])
            elif kind=='dual':
                a,b=state['endpoints'];assert a!=b and {a,b}<=d.BOARD-x-o
                assert any({a,b}<=e<=o|{a,b}for e in lines)
                assert state['left']['x']==sorted(x|{a})and state['left']['o']==sorted(o|{b})
                assert state['right']['x']==sorted(x|{b})and state['right']['o']==sorted(o|{a})
                check_policy(state['left']);check_policy(state['right'])
            elif kind=='pending':
                forced,q,child=state['forced_x'],state['saved_reply'],state['child']
                assert forced in d.BOARD-x-o and any(e<=o|{forced}for e in lines)
                assert not d.holes(x,o)and child['x']==sorted(x|{forced})
                if q is None:assert child['mode']=='DRAW'and child['o']==sorted(o)
                else:assert q in d.BOARD-x-o-{forced}and child['o']==sorted(o|{q})
                check_policy(child)
            else:assert kind in('setup5','single')
    try:
        with s.runtime.bounded_runtime():
            q,initial=family.start();assert q==24;check_state(initial)
            # A complete H6 LocalBook is the dispatch of its verified H7 source.
            # Exhaust every ordered H6/X7 interface, preserving exact payloads.
            for name,parents in dispatches.items():
                observed=Counter();provider=family.sources[name]
                for x6 in parents:
                    policy=family._dispatch(name,x6);check_policy(policy)
                    for xp in sorted(d.BOARD-x6-provider.BEFORE):
                        q,child=family.counter.step(policy,xp)
                        qq,payload=provider.reply(x6|{xp})
                        assert q==qq and child==family._wrap(name,payload)
                        check_policy(child);index=provider.frame.index_of(x6|{xp})
                        observed[index]+=1;counts['dispatch_callbacks']+=1
                        digest.update(s.encoded(['dispatch',name,sorted(x6),xp,q,child]))
                assert set(observed)==set(range(provider.frame.total))
                assert set(observed.values())==({2}if name.startswith('ghost')else{1})
                print(json.dumps({'phase':'dispatch_bound','frame':name,'callbacks':counts['dispatch_callbacks'],
                                  **s.runtime.collect_and_check()},sort_keys=True),flush=True)
            for number,p in enumerate(sorted(d.BOARD-c.BASE-c.O4),1):
                q,state=family.step(initial,p);assert(q,state)==family.after_fifth(c.BASE|{p})
                check_state(state);counts['fifth_interfaces']+=1
                x,o=d.cells(state['x']),d.cells(state['o'])
                for xp in sorted(d.BOARD-x-o):
                    q,child=family.step(state,xp);check_state(child);counts['sixth_interfaces']+=1
                    digest.update(s.encoded(['actual',p,xp,q,child]))
                    if child['kind']=='pending':
                        forced=child['forced_x'];_,adopted=family.step(child,forced);check_state(adopted)
                        counts['pending_compliance_callbacks']+=1
                        free=d.BOARD-d.cells(child['x'])-d.cells(child['o'])-{forced}
                        if free:
                            q,declined=family.step(child,min(free));check_state(declined)
                            assert declined['kind']=='OWIN'and q==forced
                            counts['pending_decline_callbacks']+=1
                    elif child['kind']=='dual':
                        for endpoint in child['endpoints']:
                            _,adopted=family.step(child,endpoint);check_state(adopted)
                            counts['continued_dual_endpoint_callbacks']+=1
                if number%8==0:
                    print(json.dumps({'phase':'actual_prefix','fifths':number,'sixth_calls':counts['sixth_interfaces'],
                                      **s.runtime.collect_and_check()},sort_keys=True),flush=True)
            # Force both actual collision entries and both virtual endpoint
            # adoptions before continuing ordinary play to a real terminal.
            fixtures=[(43,81),(81,43),(100,43),(2,43),(2,81),(2,3)]
            for p,xp6 in fixtures:
                for reverse in(False,True):
                    _,state=family.step(initial,p);_,state=family.step(state,xp6);moves=0
                    while state['kind']not in('OWIN','DRAW'):
                        x,o=d.cells(state['x']),d.cells(state['o']);free=sorted(d.BOARD-x-o)
                        if state['kind']=='pending':xp=state['forced_x']
                        elif state['kind']=='dual':xp=state['endpoints'][int(reverse)]
                        else:xp=free[-1]if reverse else free[0]
                        q,child=family.step(state,xp);check_state(child)
                        assert len(d.BOARD-d.cells(child['x'])-d.cells(child['o']))==len(free)-(1 if q is None else 2)
                        state=child;moves+=1;assert moves<=58
                    counts['ordinary_fixture_'+state['kind']]+=1
            s.runtime.collect_and_check()
    finally:assert s.runtime.state()==old
    class Deliberate(Exception):pass
    try:
        with s.runtime.bounded_runtime():
            with s.runtime.bounded_runtime():raise Deliberate()
    except Deliberate:pass
    assert s.runtime.state()==old
    family.pin_check();assert pins==c.input_pins()
    assert counts['fifth_interfaces']==117 and counts['sixth_interfaces']==13455
    assert counts['dispatch_callbacks']==38872
    report={'format':c.FORMAT,'complete_fourth':True,'earlier_third_claimed':False,
            'complete_second_claimed':False,'root_x4':sorted(c.BASE),'before_o3':sorted(c.BEFORE),'actual_O4':24,
            'actual_fifth_interfaces':117,'actual_sixth_interfaces':13455,
            'H6_dispatch_to_H7_bindings':38872,'geometry':g,'source_contracts':c.source_contracts(),
            'all_completed_source_entries_bound':True,'generic_two_LocalBook_nonloss':True,
            'generic_theorem':'FiveCube.CounterDefense.two_endpoint_nonloss_of_books',
            'concrete_data_Lean_checked':False,'ordinary_handoff_round_bound':None,
            'actual_OWIN_only':True,'full_board_DRAW_only':True,'runtime_restored':True,
            'unresolved':[],'counts':dict(sorted(counts.items())),
            'binding_sha256':digest.hexdigest(),'proof_inputs':pins}
    return report,{'seconds':time.monotonic()-started,'peak_rss_kib':resource.getrusage(resource.RUSAGE_SELF).ru_maxrss}

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--report',type=Path);p.add_argument('--geometry-only',action='store_true')
    a=p.parse_args()
    if a.geometry_only:
        report=geometry()[0];report['proof_inputs']={**s.code_inputs(),**c.code_inputs()}
        destination=a.report or c.HERE/'conditional_geometry.json';s.atomic(destination,report)
        print(json.dumps({k:v for k,v in report.items()if k!='proof_inputs'},sort_keys=True))
    else:
        report,performance=run();destination=a.report or c.HERE/'verified.json';s.atomic(destination,report)
        if destination.resolve()==(c.HERE/'verified.json').resolve():assert c.completed_receipt()==report
        print(json.dumps({'phase':'complete','report':str(destination),**performance,
                          **{k:v for k,v in report.items()if k not in('proof_inputs','geometry')}},sort_keys=True),flush=True)
