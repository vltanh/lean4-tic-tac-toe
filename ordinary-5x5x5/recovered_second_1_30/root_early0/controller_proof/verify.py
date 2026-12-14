"""Independent actual prefix census and completed-source ordinary composition."""
if not __debug__:
    raise RuntimeError('Assertions required')
from array import array
from collections import Counter,defaultdict
from copy import deepcopy
from itertools import combinations,product
from pathlib import Path
import argparse
import gc
import hashlib
import json
import os
import resource
import subprocess
import sys
import tempfile
import time
if __package__:from . import source as s
else:import source as s
d=s.d


def emit(phase,**data):
    print(json.dumps({'phase':phase,**data},sort_keys=True),flush=True)


def bits(points):return sum(1<<p for p in points)


def independent_lines():
    result=set()
    for step in product((-1,0,1),repeat=3):
        if next((q for q in step if q),0)!=1:continue
        starts=[range(5) if q==0 else (0,) if q>0 else (4,) for q in step]
        for start in product(*starts):
            result.add(frozenset(25*(start[0]+k*step[0])+5*(start[1]+k*step[1])+start[2]+k*step[2] for k in range(5)))
    assert len(result)==109 and result==set(d.LINES)
    assert all(len(e&f)<=1 for e,f in combinations(result,2))
    return result


def fnv32(values):
    result=14695981039346656037
    for value in values:
        for shift in (0,8,16,24):
            result=((result^((value>>shift)&255))*1099511628211)&((1<<64)-1)
    return str(result)


def geometry():
    """Run the actual literal prefix functions; every dependency remains separate."""
    started=time.monotonic();lines=independent_lines();counts=Counter();routes=Counter()
    q3,start=s._prefix_start();assert q3==4 and start['x']==[0,1,30] and start['o']==[4,31,62]
    fifths={};fixtures={};prefix_digest=hashlib.sha256()
    for p4 in sorted(d.BOARD-d.BASE-d.O3):
        q4,state4=s._prefix_step(start,p4);x4,o4=s.shape(state4)
        assert q4==(91 if p4==33 else 33) and not d.holes(x4,o4)
        counts['X4_entries']+=1
        for p5 in sorted(d.BOARD-x4-o4):
            q5,state5=s._prefix_step(state4,p5);x5,o5=s.shape(state5)
            assert not d.holes(x5,o5) and not d.won(o5)
            counts['X4_X5_histories']+=1;routes[state5['route']]+=1
            key=d.encoded(state5)
            if key in fifths:fifths[key][1]+=1
            else:fifths[key]=[state5,1,(p4,p5)]
            fixtures.setdefault('fifth_'+state5['route'],(p4,p5))
            prefix_digest.update(d.encoded([p4,p5,q4,q5,state5['route']]))
    assert len(fifths)==7020
    entries={name:{} for name in d.H6}
    after6={};fifth_calls=0
    for state5,multiplicity,path in fifths.values():
        x5,o5=s.shape(state5)
        for p6 in sorted(d.BOARD-x5-o5):
            q6,state6=s._prefix_step(state5,p6);x6,o6=s.shape(state6)
            counts['X4_X5_X6_histories']+=multiplicity
            if state6['mode']=='OWIN':
                counts['actual_O6_win_histories']+=multiplicity
                fixtures.setdefault('win_'+state5['route'],path+(p6,))
            else:
                assert state6['mode']=='seventh'
                name=d.sixth_frame(state5['route'],x6)
                base,before=d.H6[name]
                assert base<=x6 and before==o5 and not d.holes(x6,o6)
                key=tuple(sorted(x6));value=(state6,path+(p6,))
                if key in entries[name]:assert entries[name][key][0]==state6
                else:entries[name][key]=value
                counts[name+'_H6_bindings']+=multiplicity
                fixtures.setdefault('source_'+state6['source'],path+(p6,))
                hs=d.holes(x6,o5)
                if hs:
                    assert hs=={q6}
                    fixtures.setdefault('forced6_'+name+'_'+str(q6),path+(p6,))
                after6[(name,key)]=state6
            prefix_digest.update(d.encoded([state5,p6,q6,state6,multiplicity]))
        fifth_calls+=1
        if fifth_calls%1024==0:emit('prefix_geometry',distinct_fifths=fifth_calls)
    assert dict(counts)==d.EXPECTED_PREFIX
    for name,(base,before) in d.H6.items():
        raw={base|frozenset(extra) for extra in combinations(sorted(d.BOARD-base-before),6-len(base))}
        wins={x for x in raw if any(e<=x for e in lines)}
        if name=='main120':assert wins=={frozenset((0,1,30,60,90,120))}
        else:assert not wins
        assert raw-wins=={frozenset(x) for x in entries[name]}
        assert len(entries[name])==d.H6_REQUIRED[name]
    assert sum(map(len,entries.values()))==20469
    frames={name:d.Frame(name) for name in d.FRAMES}
    arrived={name:array('I',[0])*f.total for name,f in frames.items()}
    representatives={name:array('I',[0])*f.total for name,f in frames.items()}
    source_h6=Counter();seventh_digest=hashlib.sha256()
    for name in sorted(entries):
        for key,(state6,path) in sorted(entries[name].items()):
            x6,o6=s.shape(state6);target=state6['source'];f=frames[target]
            assert f.base<=x6 and f.before==o6
            source_h6[target]+=1
            for p7 in sorted(d.BOARD-x6-o6):
                x7=x6|{p7};index=f.index(x7);arrived[target][index]+=1
                if representatives[target][index]==0:representatives[target][index]=1+p7+125*state6['reply']
            seventh_digest.update(d.encoded([name,key,state6,path]))
    reports={};flags={};required=0
    for name in sorted(frames):
        f=frames[name];seen=arrived[name];report_counts=Counter();fl=bytearray(f.total)
        live=[bits(e) for e in lines if not e&f.before]
        for index in range(f.total):
            assert seen[index]>0 and representatives[name][index]>0
            x=f.decode(index);assert f.index(x)==index
            xb=bits(x);hs=set();tails=[]
            for line in live:
                n=(line&xb).bit_count();assert n<5
                if n==4:hs.add((line&~xb).bit_length()-1)
                elif n==3:tails.append(line&~xb)
            assert len(hs)<=1
            fork=not hs and any(a!=b and a&b for i,a in enumerate(tails) for b in tails[:i])
            assert not fork
            fl[index]=2 if hs else 0;report_counts['current_fours' if hs else 'quiet']+=1
        assert report_counts['current_fours']==d.H7_FOURS[name]
        assert sum(seen)==113*source_h6[name]
        reports[name]={'base_x':sorted(f.base),'before_o':sorted(f.before),'degree':f.degree,'raw':f.total,
            'quiet':report_counts['quiet'],'current_fours':report_counts['current_fours'],
            'X_wins':0,'forks':0,'double_fours':0,'H6_interfaces':source_h6[name],
            'ordered_H7_arrivals':sum(seen),'arrival_multiplicities':{str(k):v for k,v in sorted(Counter(seen).items())},
            'arrival_fnv64':fnv32(seen)}
        flags[name]=bytes(fl);required+=f.total
        emit('source_geometry',frame=name,roots=f.total)
    assert required==773598 and sum(sum(v) for v in arrived.values())==2312997
    result={'prefix_counts':dict(sorted(counts.items())),'fifth_route_histories':dict(sorted(routes.items())),
            'distinct_post_O5_boards':len(fifths),'H6_required':{name:len(xs) for name,xs in sorted(entries.items())},
            'H6_interfaces':20469,'ordered_H7_arrivals':2312997,'H7_source_roots':773598,'H7_frames':reports}
    with tempfile.TemporaryDirectory(prefix='b30-early0-ordinary-geometry-') as tmp:
        exe=Path(tmp)/'geometry'
        subprocess.run(['g++','-O3','-std=c++20',str(d.HERE/'geometry_check.cpp'),'-o',str(exe)],check=True)
        native=json.loads(subprocess.check_output([str(exe)],timeout=180))
    assert native==result,(native,result)
    context={'entries':entries,'representatives':representatives,'flags':flags,'fixtures':fixtures,'frames':frames}
    report={'format':'B30-EARLY0-ORDINARY-CONDITIONAL-GEOMETRY-V1','conditional_geometry_only':True,
            'complete_third_position':False,**result,'independent_Python_native_equal':True,
            'prefix_binding_sha256':prefix_digest.hexdigest(),'H6_binding_sha256':seventh_digest.hexdigest()}
    emit('geometry_complete',seconds=time.monotonic()-started,H6=20469,H7=773598)
    return report,context


def install(path,report):
    path=Path(path).resolve();raw=d.encoded(report)
    if path.exists():assert path.read_bytes()==raw,'Existing receipt differs'
    else:
        path.parent.mkdir(parents=True,exist_ok=True)
        tmp=path.with_name(path.name+'.next')
        with tmp.open('xb') as stream:stream.write(raw);stream.flush();os.fsync(stream.fileno())
        tmp.replace(path)
    return raw


def loaded_inputs(pins):
    result=set()
    for module in tuple(sys.modules.values()):
        path=getattr(module,'__file__',None)
        if not path:continue
        path=Path(path).resolve()
        if path.suffix=='.py' and path.is_relative_to(d.ROOT):
            name=str(path.relative_to(d.ROOT));assert name in pins,('Unbound loaded repository file',name)
            assert pins[name]==d.meta(path);result.add(name)
    return sorted(result)


def child_binding(parent,xp,q,child):
    x,o=s.shape(parent);xx=x|{xp};xxx,ooo=s.shape(child)
    assert xp in d.BOARD-x-o and not d.won(xx) and xxx==xx
    if q is None:
        assert child['mode']=='DRAW' and ooo==o and xx|o==d.BOARD
    else:
        assert type(q)is int and q in d.BOARD-xx-o and ooo==o|{q}
        if child['mode']=='OWIN':assert d.won(ooo)
    assert len(d.BOARD-xxx-ooo)==len(d.BOARD-x-o)-(1 if q is None else 2)


def fresh_policy_check(state,primitive,counts):
    x,o=s.shape(state)
    if state['mode']=='delegate' and state['payload']['mode']=='pure':
        primitive.v.check_cert(set(x),set(o),state['payload']['certificate'])
        counts['fresh_actual_pure_checks']+=1


def fixture_path(context,name,index):
    f=context['frames'][name];code=context['representatives'][name][index]-1
    xp,q6=code%125,code//125;x7=f.decode(index);x6=x7-{xp}
    assert xp in x7 and q6 in f.before
    for parents in context['entries'].values():
        found=parents.get(tuple(sorted(x6)))
        if found is not None:
            state,path=found
            if state['source']==name and state['reply']==q6:return path+(xp,)
    raise AssertionError('No actual prefix for source representative')


def play(family,path,labels,primitive,counts):
    q,state=family.start();assert q==4
    moves=0;visited=set();digest=hashlib.sha256()
    for xp in path:
        assert state['mode'] not in ('OWIN','DRAW')
        if state['mode']=='seventh':visited.add(state['source'])
        q,child=family.step(state,xp);child_binding(state,xp,q,child)
        fresh_policy_check(child,primitive,counts)
        digest.update(d.encoded([xp,q,child]));state=child;moves+=1
    reverse=any(label.startswith('forced') for label in labels)
    while state['mode'] not in ('OWIN','DRAW'):
        x,o=s.shape(state);free=d.BOARD-x-o;assert free
        threats=d.holes(o,x)
        if len(threats)==1:xp=next(iter(threats))
        elif state['mode']=='delegate' and state['payload']['mode']=='book':
            payload=state['payload'];provider=family.provider(state['source'])
            node=provider._node(payload['source_index'],payload['path'])
            def depth(p):
                child=node['book'][str(p)][1]
                return provider.depths[id(child)] if isinstance(child,dict) else 0
            xp=min(free,key=lambda p:(-depth(p),-p if reverse else p))
        else:xp=max(free) if reverse else min(free)
        if state['mode']=='seventh':visited.add(state['source'])
        old_mode=state['mode'];old_remaining=state.get('remaining')
        q,child=family.step(state,xp);child_binding(state,xp,q,child)
        fresh_policy_check(child,primitive,counts)
        if old_mode=='delegate' and old_remaining:
            assert child['mode']=='OWIN' or child['remaining']<old_remaining
            counts['ordinary_finite_steps']+=1
        digest.update(d.encoded([xp,q,child]));state=child;moves+=1
        assert moves<=60
    x,o=s.shape(state)
    assert state['mode']=='OWIN' and d.won(o) or state['mode']=='DRAW' and x|o==d.BOARD
    return {'labels':sorted(labels),'X4_onward_prefix':list(path),'moves':moves,
            'result':state['mode'],'final_X':len(x),'final_O':len(o),
            'source_frames':sorted(visited),'actual_trace_sha256':digest.hexdigest()}


def draw_boundary(family,primitive):
    # This explicitly labelled final-board boundary fixture is not asserted
    # to be a generated play from the opening. Actual fullplays are separate.
    final_x=frozenset((0,1,8,14,15,17,18,20,21,22,23,26,28,30,32,34,35,36,38,40,41,42,
        49,51,52,53,54,55,57,58,61,66,67,70,72,74,76,77,78,81,82,83,84,88,89,90,95,97,
        98,100,102,105,106,109,110,112,113,116,118,119,120,122,123))
    o=d.BOARD-final_x;xp=123;x=final_x-{xp}
    assert len(final_x)==63 and len(o)==62 and not d.won(final_x) and not d.won(o)
    assert d.H7['main60'][0]<=x and d.H7['main60'][1]<=o
    certificate=[0,[0,0,0,0,0]]
    primitive.v.check_cert(set(x),set(o),certificate)
    policy=primitive.pure_policy(x,o,certificate)
    state=family._wrap('main60',max(o),policy)
    q,child=family.step(state,xp);child_binding(state,xp,q,child)
    assert q is None and child['mode']=='DRAW' and child['x']==sorted(final_x) and child['o']==sorted(o)
    return {'exact_legal_final_move':xp,'X_before':62,'O_before':62,'X_after':63,'O_after':62,
            'actual_X_and_O_nonwinning':True,'fresh_actual_certificate_checked':True,
            'result':'DRAW','opening_reachability_claimed':False}


def full_gate():
    started=time.monotonic()
    # Authenticate every child before spending time on the full composition.
    pins=s.input_pins();contracts=s.source_contracts()
    geometry_report,context=geometry()
    primitive=s.module('main60');runtime=primitive.runtime
    family=s._SourceBoundFamily();assert family.inputs==pins
    saved=runtime.state();counts=Counter();binding=hashlib.sha256();fixtures=defaultdict(set)
    for label,path in context['fixtures'].items():fixtures[tuple(path)].add(label)
    complete_names=set();fullplays=[]
    try:
        with runtime.bounded_runtime():
            q,start=family.start();assert (q,start)==s._prefix_start()
            # Execute all physical X4/X5 histories through the public family.
            for p4 in sorted(d.BOARD-d.BASE-d.O3):
                q4,state4=family.step(start,p4);assert (q4,state4)==s._prefix_step(start,p4)
                child_binding(start,p4,q4,state4);counts['actual_X4_interfaces']+=1
                x4,o4=s.shape(state4)
                for p5 in sorted(d.BOARD-x4-o4):
                    q5,state5=family.step(state4,p5);assert (q5,state5)==s._prefix_step(state4,p5)
                    child_binding(state4,p5,q5,state5);counts['actual_X4_X5_interfaces']+=1
            # Every distinct nonterminal H6 entry is linked back to a real
            # physical prefix; the independent prefix census covers all wins.
            for route,parents in sorted(context['entries'].items()):
                for key,(expected,path) in sorted(parents.items()):
                    state=start
                    for xp in path:
                        q,child=family.step(state,xp);child_binding(state,xp,q,child);state=child
                    assert state==expected and tuple(state['x'])==key
                    counts['actual_H6_interfaces']+=1
                    binding.update(d.encoded(['H6',route,path,state]))
            assert counts['actual_H6_interfaces']==20469
            for name in sorted(d.FRAMES):
                f=context['frames'][name];provider=family.provider(name)
                if name!='early91_union':
                    assert provider.frame.spec()==f.spec()
                    if provider.late:
                        key=min(provider.late,key=lambda k:(-provider.depths[id(provider.late[k]['node'])],int(k)))
                        fixtures[fixture_path(context,name,int(key))].add('deepest_finite_'+name)
                forced=[i for i,kind in enumerate(context['flags'][name]) if kind==2]
                if forced:fixtures[fixture_path(context,name,forced[0])].add('forced7_'+name)
                for index in range(f.total):
                    x7=f.decode(index);code=context['representatives'][name][index]-1
                    xp,q6=code%125,code//125;x6=x7-{xp}
                    before=family._state('seventh',x6,f.before,q6,source=name)
                    q,child=family.step(before,xp);child_binding(before,xp,q,child)
                    assert d.cells(child['x'])==x7 and d.cells(child['o'])==f.before|{q}
                    if context['flags'][name][index]==2:
                        assert d.holes(x7,f.before)=={q};counts['actual_forced_O7_replies']+=1
                    if child['mode']=='delegate':
                        assert child['source']==name and child['remaining']==child['payload']['remaining']
                        payload=child['payload']
                        if name!='early91_union':
                            token=provider.tokens[index]
                            if token:
                                oo,axis,masks=provider.rows[token-1]
                                assert payload==primitive.pure_policy(x7,frozenset(oo),[axis,masks])
                            else:assert payload==provider._policy(index,[])
                            assert payload['remaining']<=provider.receipt['max_reply_remaining']
                        else:
                            assert payload['mode'] in ('pure','dispatch') and payload['remaining']<=1
                        if payload['remaining']>0 and (name!='early91_union' or index in forced):
                            # Actual finite first-response bindings are cheap for
                            # the small exceptional trees. Their full source
                            # theorem already covers every deeper response.
                            for p in sorted(d.BOARD-x7-frozenset(child['o'])):
                                actual_q,actual_child=family.step(child,p)
                                child_binding(child,p,actual_q,actual_child)
                                q2,node2=provider.step(deepcopy(payload),p)
                                assert actual_q==q2 and actual_child==family._wrap(name,q2,node2)
                                fresh_policy_check(actual_child,primitive,counts)
                                counts['actual_finite_first_response_bindings']+=1
                        elif index%max(1,f.total//16)==0:
                            p=min(d.BOARD-x7-frozenset(child['o']))
                            qq,continued=family.step(child,p);child_binding(child,p,qq,continued)
                            fresh_policy_check(continued,primitive,counts)
                            counts['sampled_source_continuations']+=1
                    else:assert child['mode']=='OWIN' and d.won(f.before|{q})
                    counts['actual_H7_source_roots']+=1
                    binding.update(d.encoded(['H7',name,index,xp,q,child]))
                    if index and index%32768==0:
                        emit('actual_H7_bindings',frame=name,checked=index,**runtime.collect_and_check())
                provider.pin_check();complete_names.add(name)
                emit('source_bound',frame=name,roots=f.total,**runtime.collect_and_check())
            assert counts['actual_H7_source_roots']==773598 and counts['actual_forced_O7_replies']==154
            # One real opening play per source route, all occupied-reply
            # corners, forced setup replies, and every finite source mode.
            for path,labels in sorted(fixtures.items()):
                record=play(family,path,labels,primitive,counts)
                fullplays.append(record)
                emit('ordinary_fullplay',labels=record['labels'],result=record['result'],moves=record['moves'],
                     **runtime.collect_and_check())
            assert set().union(*(set(p['source_frames']) for p in fullplays))==set(d.FRAMES)
            draw=draw_boundary(family,primitive)
            family.pin_check();assert s.input_pins()==pins
            loaded=loaded_inputs(pins)
            family.close();gc.collect();runtime.collect_and_check()
    finally:
        family.close()
        assert runtime.state()==saved
    class Deliberate(Exception):pass
    try:
        with runtime.bounded_runtime():
            with runtime.bounded_runtime():raise Deliberate()
    except Deliberate:pass
    assert runtime.state()==saved and s.input_pins()==pins
    assert counts['actual_X4_interfaces']==119 and counts['actual_X4_X5_interfaces']==13923
    report={'format':s.FORMAT,'complete_third_position':True,'root_X3':sorted(d.BASE),
        'before_O2':sorted(d.BEFORE),'actual_O3':4,'geometry':geometry_report,
        'actual_H6_interfaces':counts['actual_H6_interfaces'],'actual_H7_source_roots':counts['actual_H7_source_roots'],
        'all_H6_and_H7_domains_exactly_reached':True,'all_source_contracts_complete':True,
        'source_contracts':contracts,'ordinary_union_retains_dispatch_until_actual_handoff':True,
        'opaque_inner_policies_preserved':True,'actual_OWIN_only':True,'full_board_DRAW_only':True,
        'full_board_DRAW_branch_tested':True,'final_board_boundary_fixture':draw,
        'full_ordinary_plays':len(fullplays),'fullplay_source_frames':sorted(complete_names),'fullplays':fullplays,
        'fullplay_terminal_counts':dict(sorted(Counter(p['result'] for p in fullplays).items())),
        'runtime_restored':True,'loaded_repository_python_inputs_bound':True,
        'loaded_repository_python_modules':loaded,'counts':dict(sorted(counts.items())),
        'actual_binding_sha256':binding.hexdigest(),'unresolved':[],
        'uniform_early_handoff_round_claimed':False,'complete_second_position_claimed':False,
        'empty_board_claimed':False,'proof_inputs':pins}
    performance={'seconds':time.monotonic()-started,
        'peak_rss_kib':max(resource.getrusage(resource.RUSAGE_SELF).ru_maxrss,resource.getrusage(resource.RUSAGE_CHILDREN).ru_maxrss)}
    return report,performance


if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--geometry-only',action='store_true');p.add_argument('--report',type=Path)
    args=p.parse_args();resource.setrlimit(resource.RLIMIT_AS,(512<<20,512<<20))
    if args.geometry_only:
        report,context=geometry();del context
        report['proof_inputs']=s.code_inputs()
        if not (d.HERE/'verified.json').exists():
            try:s.Family()
            except s.MissingSourceContract:report['missing_own_receipt_rejected']=True
            else:raise AssertionError('Missing own receipt accepted')
        target=args.report or d.HERE/'conditional_geometry.json'
        assert target.name!='verified.json'
        raw=install(target,report)
        emit('conditional_geometry_installed',path=str(target),sha256=hashlib.sha256(raw).hexdigest())
    else:
        report,performance=full_gate();target=args.report or d.HERE/'verified.json'
        raw=install(target,report)
        if target.resolve()==(d.HERE/'verified.json').resolve():assert s.completed_receipt()==report
        emit('complete',path=str(target),sha256=hashlib.sha256(raw).hexdigest(),**performance)
