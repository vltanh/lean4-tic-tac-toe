"""Exhaust actual early0 setup, interception and forced-block bindings."""
if not __debug__:raise RuntimeError('Assertions required')
from collections import Counter
from copy import deepcopy
from itertools import combinations,product
from pathlib import Path
import argparse,hashlib,json,sys,time
if __package__:from . import source as s
else:import source as s
d=s.d
def independent_lines():
    result=set()
    for start in product(range(5),repeat=3):
        for delta in product((-1,0,1),repeat=3):
            if delta==(0,0,0) or next(t for t in delta if t)!=1:continue
            if all(0<=start[k]+4*delta[k]<5 for k in range(3)):
                result.add(frozenset(sum((25,5,1)[k]*(start[k]+t*delta[k]) for k in range(3)) for t in range(5)))
    assert len(result)==109 and result==set(d.LINES);return result
def run(root=None):
    started=time.monotonic();pins=s.input_pins();lines=independent_lines();geometry=d.geometry()
    family=s._SourceBoundFamily();old=s.runtime.state();digest=hashlib.sha256();counts=Counter();rss_peak=0
    quiet_entries={r:set() for r in (43,81)};special_entries=set();early_entries=set();both_entries=set();mate_entries=set()
    unique={};forced={};finite={};fixtures=[];dual_fixtures=[]
    def progress(phase,**extra):
        nonlocal rss_peak
        info=s.runtime.collect_and_check();rss_peak=max(rss_peak,info['current_rss_kib'])
        print(json.dumps({'phase':phase,'actual_calls':counts['actual_calls'],**extra,**info}),flush=True)
    def won(x):return any(line<=x for line in lines)
    def holes(x,o):return {next(iter(e-x)) for e in lines if not e&o and len(e&x)==4}
    def transition(parent,xp,child):
        x,o=d.cells(parent['x']),d.cells(parent['o']);xx=x|{xp};q=child['reply']
        assert xp in d.BOARD-x-o and not won(xx) and child['x']==sorted(xx)
        if q is None:assert child['kind']=='DRAW' and child['o']==sorted(o) and xx|o==d.BOARD
        else:
            assert type(q) is int and q in d.BOARD-xx-o and child['o']==sorted(o|{q})
            assert (child['kind']=='OWIN')==won(o|{q})
            if not won(o|{q}):assert not holes(xx,o|{q})
        counts['actual_calls']+=1;digest.update(s.encoded([parent,xp,child]))
    def check_policy(policy,fresh):
        x,o=d.cells(policy['x']),d.cells(policy['o']);assert not x&o and not won(x)
        assert type(policy['remaining']) is int and policy['remaining']>=0
        if policy['mode']=='pure':
            assert policy['remaining']==0 and len(x)==len(o)
            if fresh:s.v.check_cert(set(x),set(o),policy['certificate']);counts['continued_checks']+=int(fresh)
        elif policy['mode']=='DRAW':assert policy['remaining']==0 and x|o==d.BOARD and len(x)==63 and len(o)==62
        else:assert policy['mode']=='book' and 0<policy['remaining']<=62-len(o) and len(x)==len(o)
    def check_payload(state,fresh=False):
        kind=state['kind']
        if kind=='xy':check_payload(state['inner'],fresh);return
        if kind=='early100_policy':check_policy(state['inner'],fresh);return
        if kind=='initial_guard':
            assert state['inner']['x']==state['x'] and state['inner']['o']==state['o'];return
        policies=[state['policy']] if kind=='policy' else [state['child']] if kind=='pending' else [state['left'],state['right']] if kind=='dual' else []
        for policy in policies:check_policy(policy,fresh);assert policy['remaining']<=8
    def bind_virtual(marker,x,policy):
        assert policy==family.virtual(marker,x) and policy['x']==sorted(x) and policy['o']==sorted(d.D|(d.R-{marker}))
        if marker==100:special_entries.add(family.special.indices[x])
        else:
            provider=family.quiet[marker];index=provider.frame.index_of(x);assert not provider.flags[index]
            quiet_entries[marker].add(index)
    def collect_finite(state):
        if state['kind']=='early100_policy' and state['inner']['mode']=='book':
            p=state['inner'];key=(p['source_index'],tuple(p['path']))
            if key in finite:assert finite[key]==state
            else:finite[key]=deepcopy(state)
    try:
        with s.runtime.bounded_runtime():
            canonical_starts=set();physical_kinds=Counter()
            for a in d.physical_fifths():
                x5=d.F|{a};q,state=family.start(x5);swapped=a in d.R|{24}
                assert q==(104 if swapped else 24) and state['x']==sorted(x5) and state['o']==sorted(d.O4|{q})
                normalized=state['inner'] if swapped else state;canonical_starts.add(tuple(normalized['x']))
                assert normalized['kind']=='setup6' and normalized['o']==sorted(d.D)
                if a in (2,12,24,43,81,100):fixtures.append(state)
                for xp in sorted(d.BOARD-x5-d.cells(state['o'])):
                    child=family.advance(state,xp);transition(state,xp,child)
                    canon=child['inner'] if child['kind']=='xy' else child
                    if swapped:assert canon['x']==sorted(d.transform(x5|{xp})) and canon['o']==sorted(d.transform(d.cells(child['o'])))
                    key=(tuple(canon['x']),tuple(canon['o']));stamp=s.encoded(canon)
                    if key in unique:assert unique[key]==stamp
                    else:unique[key]=stamp
                    physical_kinds[canon['kind']]+=1
                    if canon['kind']=='dual':
                        aa,bb=canon['endpoints'];xx=d.cells(canon['x']);oo=d.cells(canon['o'])
                        assert {aa,bb}<=d.BOARD-xx-oo and any({aa,bb}<=line<=oo|{aa,bb} for line in lines)
                        bind_virtual(aa,xx|{aa},canon['left']);bind_virtual(bb,xx|{bb},canon['right'])
                        if len(dual_fixtures)<8 and (len(dual_fixtures)<3 or any(p['remaining'] for p in (canon['left'],canon['right']))) and all(s.encoded(v)!=stamp for v in dual_fixtures):dual_fixtures.append(canon)
                    elif canon['kind']=='initial_guard':
                        h,node=family.initial.start(d.cells(canon['x']));assert canon==family._initial_wrap(h,node)
                    else:assert canon['kind']=='setup7'
                if a%16==0:progress('physical_setup',fifth=a)
            assert counts['actual_calls']==13455 and len(unique)==6667 and len(canonical_starts)==113
            distinct=Counter();canonical_calls=339
            for a,b in combinations(d.canonical_fifths(),2):
                state=family.after_sixth(d.F|{a,b});distinct[state['kind']]+=1;canonical_calls+=2
            assert distinct=={'dual':6322,'initial_guard':6} and canonical_calls==12995
            owned=Counter();owned_calls=0
            for marker in sorted(d.R):
                q6=81 if marker==100 else 100;mate=81 if marker==43 else 43
                for a in d.canonical_fifths():
                    x6=d.F|{marker,a};state=family.after_sixth(x6)
                    assert state['kind']=='setup7' and state['reply']==q6
                    for xp in sorted(d.BOARD-x6-(d.D|{q6})):
                        xx=x6|{xp};child=family.advance(state,xp);transition(state,xp,child);owned_calls+=1
                        if marker==100:
                            q,policy=family.early.reply(xx);assert child==family._early_wrap(q,policy)
                            early_entries.add(family.early.frame.index_of(xx));owned['ordinary100']+=1;collect_finite(child)
                            if len(fixtures)<8:fixtures.append(child)
                            continue
                        h=holes(xx,d.D|{q6})
                        if xp==mate:
                            q,policy=family.small.reply_both(xx);assert child==family.counter.adopt(q,policy)
                            both_entries.add(tuple(sorted(xx)));owned['both']+=1
                        elif h:
                            assert len(h)==1 and child['reply']==next(iter(h));key=d.key(xx)
                            if key in forced:assert forced[key]==child
                            else:forced[key]=child
                            if holes(xx-{marker},d.D):
                                hh,node=family.initial.start(xx-{marker});qq,inner=family.initial.step(node,marker)
                                assert h=={hh} and qq==q6 and child==family._initial_wrap(hh,inner);owned['retimed_initial']+=1
                            else:
                                assert child==family._postblock(xx,marker,next(iter(h)));owned['endpoint_four']+=1
                        else:
                            policy=family.virtual(marker,xx);bind_virtual(marker,xx,policy)
                            assert child==family.counter.adopt(mate,policy);owned['quiet_source']+=1
                progress('owned_endpoint',marker=marker,bindings=owned_calls)
            assert owned_calls==38307 and owned=={'ordinary100':12769,'both':226,'retimed_initial':24,'endpoint_four':12,'quiet_source':25276}
            assert len(early_entries)==6441 and early_entries==set(range(6441))
            assert len(both_entries)==113 and len(forced)==18 and len(special_entries)==6
            assert {str(r):len(v) for r,v in quiet_entries.items()}=={'43':6319,'81':6319}
            eighth=retimed=postblock=0
            for key,state in sorted(forced.items()):
                spec=geometry['forced_sevenths'][key];x,o=d.cells(state['x']),d.cells(state['o'])
                assert len(d.BOARD-x-o)==111
                if spec['route']=='initial_guard':retimed+=1
                else:postblock+=1
                for xp in sorted(d.BOARD-x-o):
                    child=family.advance(state,xp);transition(state,xp,child);eighth+=1
                    if spec['route']=='initial_guard':
                        q,inner=family.initial.step(state['inner'],xp);assert child==family._initial_wrap(q,inner)
                    elif xp==spec['mate']:
                        q,policy=family.small.reply_mate(x|{xp});assert child==family.counter.adopt(q,policy)
                        mate_entries.add(tuple(sorted(x|{xp})))
                    else:
                        assert child['reply']==spec['mate'];check_payload(child,True);counts['postblock_shadow_bindings']+=1
                if len(fixtures)<14:fixtures.append(state)
            assert (eighth,retimed,postblock)==(1998,12,6) and len(mate_entries)==6 and counts['postblock_shadow_bindings']==660
            # Complete finite ordinary100 source policies are re-bound to this
            # actual wrapper without flattening or assuming an eight-turn cap.
            queue=list(finite.values());done=set()
            while queue:
                state=queue.pop();p=state['inner'];key=(p['source_index'],tuple(p['path']))
                if key in done:continue
                done.add(key);x,o=d.cells(state['x']),d.cells(state['o'])
                for xp in sorted(d.BOARD-x-o):
                    q,policy=family.early.step(p,xp);child=family.advance(state,xp)
                    assert child==family._early_wrap(q,policy);transition(state,xp,child)
                    counts['ordinary100_finite_callbacks']+=1
                    if child['kind']=='early100_policy' and policy['mode']=='book':queue.append(child)
            progress('all_initial_and_guard_bindings')
            # Universal continuation of every dual is the pinned two-LocalBook
            # theorem. These fixtures exercise the implementation, not a claim
            # of replaying all permanent-policy continuations.
            for state in dual_fixtures:
                x,o=d.cells(state['x']),d.cells(state['o'])
                for xp in sorted(d.BOARD-x-o):
                    child=family.advance(state,xp);transition(state,xp,child);check_payload(child,True)
                    counts['dual_fixture_callbacks']+=1
                    if child['kind']=='dual':counts['equal_preview_fixtures']+=1
                    if child['kind']=='pending':
                        p=child['forced_x'];follow=family.advance(child,p);transition(child,p,follow);check_payload(follow,True)
                        counts['pending_compliance']+=1
                        free=d.BOARD-d.cells(child['x'])-d.cells(child['o'])-{p}
                        if free:
                            decline=min(free);win=family.advance(child,decline);transition(child,decline,win)
                            assert win['kind']=='OWIN' and win['reply']==p;counts['pending_decline_actual_wins']+=1
            assert counts['dual_fixture_callbacks']>=339 and counts['pending_compliance'] and counts['pending_decline_actual_wins']
            plays=[]
            for number,start in enumerate(fixtures[:14]):
                state=deepcopy(start);moves=0
                while state['kind'] not in ('OWIN','DRAW'):
                    x,o=d.cells(state['x']),d.cells(state['o']);free=d.BOARD-x-o
                    canon=state['inner'] if state['kind']=='xy' else state
                    if canon['kind']=='pending':
                        xp=canon['forced_x'];xp=d.xy(xp) if state['kind']=='xy' else xp
                    else:
                        threats=holes(o,x)&free;xp=min(threats) if threats else sorted(free,key=lambda p:((p*(37+2*number)+19*number)%127,p))[0]
                    child=family.advance(state,xp);transition(state,xp,child);check_payload(child,True)
                    moves+=1;assert moves<=62;state=child
                plays.append({'start_x':start['x'],'start_o':start['o'],'moves':moves,'outcome':state['kind']})
            assert len(plays)>=12;progress('ordinary_fixtures')
    finally:assert s.runtime.state()==old
    class Deliberate(Exception):pass
    try:
        with s.runtime.bounded_runtime():
            with s.runtime.bounded_runtime():raise Deliberate()
    except Deliberate:pass
    assert s.runtime.state()==old;family.pin_check();assert pins==s.input_pins()
    loaded=[]
    for module in list(sys.modules.values()):
        path=getattr(module,'__file__',None)
        if path:
            p=Path(path).resolve()
            if p.is_relative_to(d.ROOT) and p.suffix=='.py':
                name=str(p.relative_to(d.ROOT));assert name in pins,(name,'unbound loaded module');loaded.append(name)
    report={'format':s.VERIFIED,'complete_fourth':True,'third_or_second_claim':False,
            'fourth_x':sorted(d.F),'before_o4':sorted(d.O4),'physical_fifths':117,'physical_sixth_interfaces':13455,
            'canonical_sixth_interfaces':canonical_calls,'distinct_dual_entries':6322,'distinct_initial_forced_entries':6,
            'owned_endpoint_seventh_interfaces':owned_calls,'ordinary100_unique_entries':len(early_entries),
            'forced_seventh_entries':len(forced),'retimed_initial_entries':retimed,'postblock_entries':postblock,
            'postblock_actual_eighth_interfaces':eighth,'mate_interception_entries':len(mate_entries),
            'both_endpoint_seventh_entries':len(both_entries),'special100_entries':len(special_entries),
            'quiet_source_entries':{str(r):len(v) for r,v in quiet_entries.items()},'geometry':geometry,'unresolved':[],
            'generic_two_LocalBook_nonloss':True,'generic_theorem':'FiveCube.CounterDefenseGeneral.two_endpoint_nonloss_of_books',
            'all_initial_dual_LocalBook_bindings_checked':True,'dual_continuation_cartesian_replay':False,
            'ordinary_handoff_round_bound':None,'exact_opaque_children_preserved':True,'actual_OWIN_only':True,
            'full_board_DRAW_only':True,'runtime_restored':True,'loaded_repository_python_inputs_bound':True,
            'loaded_repository_python_modules':sorted(set(loaded)),'ordinary_fullplay_fixtures':plays,
            'owned_routes':dict(owned),'counts':dict(counts),'actual_binding_sha256':digest.hexdigest(),'proof_inputs':pins}
    return report,{'seconds':time.monotonic()-started,'observed_peak_rss_kib':rss_peak}
if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--root',type=Path);a=p.parse_args()
    report,performance=run(a.root);out=s.folder(a.root)/'verified.json';s.atomic(out,report)
    assert s.completed_receipt(a.root)==report
    print(json.dumps({'phase':'complete','receipt':s.meta(out),**performance,'actual_calls':report['counts']['actual_calls']},sort_keys=True),flush=True)
