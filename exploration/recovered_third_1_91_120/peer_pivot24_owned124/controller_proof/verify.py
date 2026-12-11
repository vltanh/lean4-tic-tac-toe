"""Exhaust actual setup/guard bindings and bind every dual to complete LocalBooks."""
if not __debug__:
    raise RuntimeError('Assertions required')
from collections import Counter
from copy import deepcopy
from itertools import combinations,product
from pathlib import Path
import argparse
import hashlib
import json
import sys
import time
if __package__:
    from . import controller as c
else:
    import controller as c
s,d=c.s,c.d


def independent_lines():
    result=set()
    for p in product(range(5),repeat=3):
        for step in product((-1,0,1),repeat=3):
            if step==(0,0,0):continue
            row=[tuple(p[j]+t*step[j] for j in range(3)) for t in range(5)]
            if all(0<=v<=4 for cell in row for v in cell):
                result.add(frozenset(25*a+5*b+c for a,b,c in row))
    assert len(result)==109 and result==set(d.LINES)
    return result


def run(root,report_path):
    started=time.monotonic();pins=c.input_pins(root);lines=independent_lines();geometry=d.geometry()
    family=c._SourceBoundFamily(root);old=s.runtime.state();rss_peak=0
    calls=checks=0;digest=hashlib.sha256();source_entries={r:set() for r in sorted(d.R)}
    both_entries=set();forced_states={};unique_entries={};fixtures=[];dual_fixtures=[]
    def progress(phase,**data):
        nonlocal rss_peak
        info=s.runtime.collect_and_check();rss_peak=max(rss_peak,info['current_rss_kib'])
        print(json.dumps({'phase':phase,'actual_calls':calls,'fresh_continued_certificates':checks,**data,**info}),flush=True)
    def won(x):return any(e<=x for e in lines)
    def independent_holes(x,o):return {next(iter(e-x)) for e in lines if not e&o and len(e&x)==4}
    def checked_policy(policy):
        nonlocal checks
        x,o=d.cells(policy['x']),d.cells(policy['o'])
        assert not x&o and not won(x)
        assert type(policy['remaining']) is int and 0<=policy['remaining']<=8
        if policy['mode']=='pure':
            assert policy['remaining']==0 and len(x)==len(o)
            s.v.check_cert(set(x),set(o),policy['certificate']);checks+=1
        elif policy['mode']=='DRAW':
            assert policy['remaining']==0 and x|o==d.BOARD and len(x)==63 and len(o)==62
        else:assert policy['mode']=='book' and policy['remaining']>0 and len(x)==len(o)
    def check_state_payload(state,fresh=False):
        kind=state['kind']
        if kind=='xy':check_state_payload(state['inner'],fresh);return
        if kind=='initial_guard':
            node=state['inner'];assert node['x']==state['x'] and node['o']==state['o'];return
        policies=[]
        if kind=='policy':policies=[state['policy']]
        elif kind=='pending':policies=[state['child']]
        elif kind=='dual':policies=[state['left'],state['right']]
        for policy in policies:
            if fresh:checked_policy(policy)
            else:
                assert policy['mode']!='OWIN' and 0<=policy['remaining']<=8
                assert not won(d.cells(policy['x']))
    def transition(parent,xp,child):
        nonlocal calls
        x,o=d.cells(parent['x']),d.cells(parent['o']);xx=x|{xp};q=child['reply']
        assert xp in d.BOARD-x-o and not won(xx) and child['x']==sorted(xx)
        if q is None:
            assert child['kind']=='DRAW' and child['o']==sorted(o) and xx|o==d.BOARD
        else:
            assert type(q) is int and q in d.BOARD-xx-o and child['o']==sorted(o|{q})
            assert (child['kind']=='OWIN')==won(o|{q})
            if not won(o|{q}):assert not independent_holes(xx,o|{q})
        calls+=1;digest.update(s.encoded([parent,xp,child]))
    def bind_quiet(marker,x,policy):
        f=family.quiet[marker];index=f.frame.index_of(x)
        assert not f.flags[index] and policy==f.policy(x)
        assert policy['x']==sorted(x) and policy['o']==sorted(d.D|(d.R-{marker}))
        source_entries[marker].add(index)
    physical=Counter();canonical_start=set()
    try:
        with s.runtime.bounded_runtime():
            for a in sorted(d.BOARD-d.F-d.O4):
                x5=d.F|{a};q,start=family.start(x5)
                assert start['x']==sorted(x5) and q in d.BOARD-x5-d.O4 and start['o']==sorted(d.O4|{q})
                assert q==(104 if a in d.R|{24} else 24)
                swapped=a in d.R|{24}
                canonical=start['inner'] if swapped else start
                assert canonical['kind']=='setup6' and canonical['o']==sorted(d.D)
                canonical_start.add(tuple(canonical['x']))
                assert not won(x5) and not won(d.cells(start['o']))
                if a in (2,12,24,43,81,100):fixtures.append(start)
                for xp in sorted(d.BOARD-x5-d.cells(start['o'])):
                    child=family.advance(start,xp);transition(start,xp,child)
                    canon=child['inner'] if child['kind']=='xy' else child
                    if swapped:assert canon['x']==sorted(d.transform(x5|{xp})) and canon['o']==sorted(d.transform(d.cells(child['o'])))
                    xx=d.cells(canon['x']);kind=canon['kind'];physical[kind]+=1
                    stamp=s.encoded(canon);unique_entries.setdefault((tuple(canon['x']),tuple(canon['o'])),stamp)
                    assert unique_entries[(tuple(canon['x']),tuple(canon['o']))]==stamp
                    if kind=='dual':
                        a1,b1=canon['endpoints'];oo=d.cells(canon['o'])
                        assert {a1,b1}<=d.BOARD-xx-oo
                        assert any({a1,b1}<=line<=oo|{a1,b1} for line in lines)
                        bind_quiet(a1,xx|{a1},canon['left']);bind_quiet(b1,xx|{b1},canon['right'])
                        if (len(dual_fixtures)<3 or any(p['remaining'] for p in (canon['left'],canon['right']))) and all(s.encoded(z)!=stamp for z in dual_fixtures):
                            if len(dual_fixtures)<8:dual_fixtures.append(canon)
                    elif kind=='initial_guard':
                        qq,node=family.initial.start(xx)
                        assert canon==family._initial_wrap(qq,node)
                    else:assert kind=='setup7'
                if a%16==0:progress('physical_setup',fifth=a)
            assert calls==13455 and len(canonical_start)==113 and len(unique_entries)==6667
            # Independently enumerate every canonical first prefix, including
            # duplicate move orders, without inferring one from a bitmap.
            canonical_calls=0;distinct_kinds=Counter()
            for a,b in combinations(d.canonical_fifths(),2):
                x=d.F|{a,b};node=family.after_sixth(x);distinct_kinds[node['kind']]+=1
                canonical_calls+=2
            assert distinct_kinds=={'dual':6325,'initial_guard':3}
            canonical_calls+=339;assert canonical_calls==12995
            # Every ordinary one-sided interface is checked, including both
            # endpoint orders and every actual current-four guard.
            owned_calls=0;owned_routes=Counter()
            for marker in sorted(d.R):
                q6=max(d.R-{marker});mate=next(iter(d.R-{marker,q6}))
                for a in d.canonical_fifths():
                    x6=d.F|{marker,a};state=family.after_sixth(x6)
                    assert state['kind']=='setup7' and state['reply']==q6
                    for xp in sorted(d.BOARD-x6-(d.D|{q6})):
                        xx=x6|{xp};child=family.advance(state,xp);transition(state,xp,child);owned_calls+=1
                        h=independent_holes(xx,d.D|{q6})
                        if xp==mate:
                            bm=81 if marker in (43,81) else 100
                            q,policy=family.guards.reply_both(bm,xx)
                            assert child==family.counter.adopt(q,policy)
                            both_entries.add((bm,d.BothFrame(bm).extra(xx)));owned_routes['both']+=1
                        elif h:
                            assert len(h)==1;hole=next(iter(h));assert child['reply']==hole
                            key=d.key(xx)
                            if key in forced_states:assert forced_states[key]==child
                            else:forced_states[key]=child
                            if independent_holes(xx-{marker},d.D):
                                hh,original=family.initial.start(xx-{marker});qq,node=family.initial.step(original,marker)
                                assert hh==hole and qq==q6 and child==family._initial_wrap(hole,node)
                                owned_routes['retimed_initial']+=1
                            else:
                                q,policy=family.guards.forced(xx)
                                assert q==hole and child==family.counter.adopt(q,policy)
                                owned_routes['endpoint_four']+=1
                        else:
                            assert child['kind'] in ('policy','OWIN') and child['reply']==mate
                            policy=family.quiet[marker].policy(xx);bind_quiet(marker,xx,policy)
                            assert child==family.counter.adopt(mate,policy);owned_routes['quiet_source']+=1
                progress('owned_endpoint',marker=marker,interfaces=owned_calls)
            assert owned_calls==38307 and len(both_entries)==226 and len(forced_states)==21
            assert owned_routes=={'both':339,'retimed_initial':18,'endpoint_four':24,'quiet_source':37926}
            assert {str(r):len(v) for r,v in source_entries.items()}=={'43':6322,'81':6322,'100':6319}
            # Every actual continuation of every distinct post-four state is
            # bound to the same completed opaque guard or checked finite node.
            eighth_calls=0;retimed=endpoint=0
            for key,state in sorted(forced_states.items()):
                spec=geometry['forced_sevenths'][key];x,o=d.cells(state['x']),d.cells(state['o'])
                assert len(d.BOARD-x-o)==111
                if spec['route']=='initial_guard':retimed+=1
                else:endpoint+=1
                for xp in sorted(d.BOARD-x-o):
                    child=family.advance(state,xp);transition(state,xp,child);eighth_calls+=1
                    if spec['route']=='initial_guard':
                        q,node=family.initial.step(state['inner'],xp)
                        assert child==family._initial_wrap(q,node)
                    else:
                        q,policy=family.guards.step(state['policy'],xp)
                        assert child==family.counter.adopt(q,policy)
                if len(fixtures)<12:fixtures.append(state)
            assert (eighth_calls,retimed,endpoint)==(2331,9,12)
            progress('all_required_setup_and_guards')
            # The universal dual continuation is the pinned two-LocalBook
            # theorem. These actual callbacks exercise the same dispatcher,
            # including a finite preview, without asserting Cartesian replay.
            dual_callbacks=pending_compliance=pending_declines=0;equal_previews=0
            for state in dual_fixtures:
                x,o=d.cells(state['x']),d.cells(state['o'])
                for xp in sorted(d.BOARD-x-o):
                    child=family.advance(state,xp);transition(state,xp,child);dual_callbacks+=1
                    check_state_payload(child,True)
                    if child['kind']=='dual':equal_previews+=1
                    if child['kind']=='pending':
                        p=child['forced_x'];follow=family.advance(child,p);transition(child,p,follow)
                        check_state_payload(follow,True);pending_compliance+=1
                        free=d.BOARD-d.cells(child['x'])-d.cells(child['o'])-{p}
                        if free:
                            decline=min(free);win=family.advance(child,decline);transition(child,decline,win)
                            assert win['kind']=='OWIN' and win['reply']==p;pending_declines+=1
            assert dual_callbacks>=339 and pending_compliance and pending_declines
            outcomes=Counter();play_reports=[]
            for number,start in enumerate(fixtures[:12]):
                state=deepcopy(start);moves=0
                while state['kind'] not in ('OWIN','DRAW'):
                    x,o=d.cells(state['x']),d.cells(state['o']);free=d.BOARD-x-o
                    normalized=state['inner'] if state['kind']=='xy' else state
                    if normalized['kind']=='pending':
                        xp=normalized['forced_x'];xp=d.xy(xp) if state['kind']=='xy' else xp
                    else:
                        threats=independent_holes(o,x)
                        preferred=threats&free
                        xp=min(preferred) if preferred else sorted(free,key=lambda p:((p*(37+2*number)+number*19)%127,p))[0]
                    child=family.advance(state,xp);transition(state,xp,child);check_state_payload(child,True)
                    moves+=1;assert moves<=62
                    state=child
                outcomes[state['kind']]+=1;play_reports.append({'start_x':start['x'],'start_o':start['o'],'moves':moves,'outcome':state['kind']})
            assert len(play_reports)==12
            progress('ordinary_fixtures_complete')
        assert s.runtime.state()==old
        class Probe(Exception):pass
        try:
            with s.runtime.bounded_runtime():
                middle=s.runtime.state()
                try:
                    with s.runtime.bounded_runtime():raise Probe()
                except Probe:pass
                assert s.runtime.state()==middle;raise Probe()
        except Probe:pass
        assert s.runtime.state()==old
    finally:assert s.runtime.state()==old
    family.pin_check();assert c.input_pins(root)==pins
    loaded=[]
    for module in list(sys.modules.values()):
        path=getattr(module,'__file__',None)
        if path:
            p=Path(path).resolve()
            if p.is_relative_to(d.ROOT) and p.suffix=='.py':
                name=str(p.relative_to(d.ROOT));assert name in pins,(name,'unbound loaded code');loaded.append(name)
    report={'format':c.VERIFIED,'complete_fourth':True,'fourth_x':sorted(d.F),'before_o4':sorted(d.O4),
            'physical_fifths':117,'canonical_fifths':113,'physical_sixth_interfaces':13455,
            'canonical_sixth_interfaces':canonical_calls,'distinct_dual_entries':6325,'distinct_initial_forced_entries':3,
            'owned_endpoint_seventh_interfaces':owned_calls,'both_endpoint_distinct_sevenths':226,
            'distinct_forced_seventh_entries':21,'retimed_initial_guard_entries':9,'endpoint_created_forced_guards':12,
            'postblock_actual_eighth_interfaces':eighth_calls,'bound_quiet_source_entries':{str(r):len(v) for r,v in source_entries.items()},
            'physical_setup_kinds':dict(sorted(physical.items())),'owned_endpoint_routes':dict(sorted(owned_routes.items())),
            'all_initial_dual_LocalBook_bindings_checked':True,'dual_continuation_cartesian_replay':False,
            'generic_two_LocalBook_nonloss':True,'generic_theorem':'FiveCube.CounterDefenseGeneral.two_endpoint_nonloss_of_books',
            'dual_fixture_states':len(dual_fixtures),'dual_fixture_callbacks':dual_callbacks,'equal_preview_fixtures':equal_previews,
            'pending_compliance_fixtures':pending_compliance,'pending_decline_actual_wins':pending_declines,
            'ordinary_full_play_fixtures':play_reports,'ordinary_fixture_outcomes':dict(outcomes),
            'actual_calls':calls,'fresh_continued_certificate_checks':checks,'actual_binding_sha256':digest.hexdigest(),
            'exact_opaque_initial_guard_states_preserved':True,'ordinary_handoff_round_bound':None,
            'actual_OWIN_only':True,'full_board_DRAW_only':True,'remaining_board_cells_strictly_decrease':True,
            'runtime_restored_after_normal_and_nested_exception':True,'loaded_repository_python_inputs_bound':True,
            'loaded_repository_python_modules':sorted(set(loaded)),'geometry':geometry,'unresolved':[],
            'third_or_second_claim':False,'concrete_sources_formalized_in_Lean':False,'proof_inputs':pins}
    s.atomic(report_path,report);c.completed_receipt(root)
    print(json.dumps({'phase':'verified','receipt':s.meta(report_path),'report':str(report_path),
                      'seconds':time.monotonic()-started,'observed_peak_rss_kib':rss_peak,'actual_calls':calls}),flush=True)
    return report


if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--root',type=Path,default=c.HERE/'complete');p.add_argument('--report',type=Path)
    a=p.parse_args();a.root=a.root.resolve();run(a.root,(a.report or a.root/'verified.json').resolve())
