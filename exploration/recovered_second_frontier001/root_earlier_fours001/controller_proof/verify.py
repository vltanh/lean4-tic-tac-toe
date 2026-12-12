"""Fresh finite ordinary interfaces; completed child sources remain premises."""
if not __debug__:
    raise RuntimeError('Assertions required')
from collections import Counter
from copy import deepcopy
from itertools import combinations
from pathlib import Path
import argparse,hashlib,json,os,resource,subprocess,sys,tempfile,time
if __package__:
    from . import source as s
else:
    import source as s
d=s.d

def atomic(path,value):
    path=Path(path);path.parent.mkdir(parents=True,exist_ok=True);temp=path.with_name(path.name+'.next')
    with temp.open('wb')as stream:
        raw=d.encoded(value);assert stream.write(raw)==len(raw);stream.flush();os.fsync(stream.fileno())
    temp.replace(path)
def emit(phase,**info):print(d.encoded({'phase':phase,**info}).decode().strip(),flush=True)
def loaded():
    out=set()
    for module in tuple(sys.modules.values()):
        raw=getattr(module,'__file__',None)
        if raw:
            p=Path(raw).resolve()
            if p.suffix=='.py'and p.is_relative_to(d.ROOT):out.add(str(p.relative_to(d.ROOT)))
    return out

def geometry():
    # End-point construction is independent of the runtime's directions.
    lines=set()
    for a,b in combinations(range(125),2):
        aa=(a//25,a//5%5,a%5);bb=(b//25,b//5%5,b%5);delta=tuple(bb[j]-aa[j]for j in range(3))
        if all(t in(-4,0,4)for t in delta):
            lines.add(frozenset(sum((aa[j]+t*delta[j]//4)*(25,5,1)[j]for j in range(3))for t in range(5)))
    assert lines==set(d.LINES)and len(lines)==109
    with tempfile.TemporaryDirectory(prefix='earlier40-geometry-')as folder:
        exe=Path(folder)/'check'
        subprocess.run(['g++','-O3','-std=c++20',str(d.HERE/'geometry_check.cpp'),'-o',str(exe)],check=True)
        raw=subprocess.run([str(exe)],capture_output=True,text=True,check=True)
    native=json.loads(raw.stdout);assert native['lines']==109
    fourth={frozenset(r['x']):r['hole']for r in native['fourth']}
    fifth={frozenset(r['x']):r['hole']for r in native['fifth']}
    assert fourth==d.FOURTH and fifth==d.FIFTH
    frozen=d.retiming();counts=Counter();four_counts=Counter();shadows=[];examples={};frames=Counter()
    for name,m in d.MOTIONS.items():
        assert set(m)==d.BOARD and all(m[m[p]]==p for p in d.BOARD)
        assert{frozenset(m[p]for p in e)for e in lines}==lines
    for number,(x,h)in enumerate(fifth.items()):
        assert d.holes(x,d.O4)=={h};o=d.O4|{h}
        if 33 in x and h==123:
            assert x=={1,3,33,63,93};counts['literal_forced123_fifths']+=1
            examples['literal123']={'x':sorted(x),'before':sorted(d.O4),'prefix':[]};continue
        for xp in sorted(d.BOARD-x-o):
            xx=x|{xp};assert not d.won(xx)
            if 33 in x:
                if h==63:q,name,motion=(120,'intercept4','identity')if xp==4 else(4,'main','identity')
                else:
                    assert h==3;q,name,motion=(104,'midpoint','xy')if xp==24 else(24,'midpoint','identity')
                assert q in d.BOARD-xx-o
                base,before=d.FRAMES[name]
                assert base<=d.image(xx,motion)and d.image(o|{q},motion)==before
                assert max(len(e&x)for e in lines if not e&(o|{q}))<=1
                counts['owned33_direct_H7_source_entries']+=1;frames[name+'_'+motion]+=1
                label=name+'_'+motion
            elif h==33:
                name='early91'if 91 in xx else'normal';label='compatible33_'+name;counts[label]+=1
            elif xp!=33:
                assert d.holes(xx,d.O5)=={h}and not d.holes(d.O5,xx)
                assert o|{33}==d.O5|{h}
                name='early91'if 91 in xx else'normal';label='forced_h_then33_'+name;counts[label]+=1
            else:
                erased=min(x-{1,93});shadow=xx-{erased}
                assert {1,33,93}<=shadow and len(shadow)==5 and not d.holes(shadow,d.O4)
                assert 63 not in xx and d.holes(xx,d.O4|{63})=={h}
                assert o|{63}==d.O4|{63,h}and not d.holes(d.O4|{63},xx)
                row={'fifth_index':number,'shadow_X5':sorted(shadow),'shadow_O5':63,'inserted_X6':erased,
                     'mandatory_shadow_O6':h,'actual_X6':sorted(xx),'actual_O6':63}
                shadows.append(row);label='quiet_early33_shadow_swaps';counts[label]+=1
            examples.setdefault(label,{'x':sorted(x),'before':sorted(d.O4),'prefix':[xp]})
    assert dict(sorted(counts.items()))==frozen['fifth_counts']
    assert shadows==frozen['quiet_early33_shadows']
    first30=[]
    for number,(x,h)in enumerate(fourth.items()):
        o=d.O3|{h};shadow=x|{93};assert fifth[shadow]==h
        for xp in sorted(d.BOARD-x-o):
            xx=x|{xp};assert not d.won(xx)
            if xp==124:
                pulled=d.image(xx,'m52');hh=d.M52[h]
                assert {30,93}<=pulled
                assert d.image(o|{93},'m52')==d.O4|{hh}and d.holes(pulled,d.O4)=={hh}
                first30.append({'fourth_index':number,'actual_X5':sorted(xx),'actual_O5':93,
                    'transported_X5':sorted(pulled),'transported_before_O4':sorted(d.O4),'transported_forced_O5':hh})
                four_counts['first30_forced_fifth_transports']+=1;label='fourth_owned124'
            elif xp==93:
                assert o|{124}==d.O4|{h};four_counts['direct_first1_fifth_retimings']+=1;label='fourth_owned93'
            else:
                after=o|{124};assert xp in d.BOARD-shadow-after
                assert max(len(e&x)for e in lines if not e&after)<=1
                for p in sorted(d.BOARD-xx-after):
                    xxx=xx|{p};assert not d.won(xxx)
                    if p==93:four_counts['first1_fifth_policy_next_steps']+=1
                    else:assert d.won(after|{93});four_counts['actual_O6_wins']+=1
                label='fourth_delayed'
            examples.setdefault(label,{'x':sorted(x),'before':sorted(d.O3),'prefix':[xp]})
    assert dict(sorted(four_counts.items()))==frozen['fourth_counts']
    assert first30==frozen['needed_first30_fifths']
    examples['fourth_delayed']['prefix'].append(93)
    row=deepcopy(examples['fourth_delayed']);row['prefix'][1]=min(d.BOARD-set(row['x'])-d.O3-{fourth[frozenset(row['x'])],124,93,row['prefix'][0]})
    examples['fourth_actual_OWIN']=row
    return{'format':'EARLIER40-CONDITIONAL-GEOMETRY-V1','geometry_only':True,'complete_ordinary_guard_family':False,
           'lines':109,'fourth_roots':8,'fifth_roots':32,'native_exact_root_census':True,
           'fifth_counts':dict(sorted(counts.items())),'fourth_counts':dict(sorted(four_counts.items())),
           'owned33_source_frames':dict(sorted(frames.items())),'examples':dict(sorted(examples.items())),
           'frozen_retiming_pin':d.meta(d.RETIMING),'code_inputs':s.code_inputs()}

def bind(state,x,o,q,counts):
    assert s.shape(state)==(x,o)and state['reply']==q
    if q is None:assert state['kind']=='DRAW'and x|o==d.BOARD
    else:assert(state['kind']=='OWIN')==d.won(o)
    if 'payload'in state:
        assert d.image(state['payload']['x'],state['motion'])==x
        assert d.image(state['payload']['o'],state['motion'])==o
    counts['actual_state_bindings']+=1

def step(family,state,xp,counts):
    x,o=s.shape(state);saved=deepcopy(state)
    q,child=family.step(state,xp);assert state==saved
    assert q is None or q in d.BOARD-x-o-{xp}
    bind(child,x|{xp},o if q is None else o|{q},q,counts)
    return q,child

def reference_fifth(family,x,h,xp):
    xx=x|{xp};o=d.O4|{h}
    if 33 in x:
        assert h!=123
        if h==63:q,name,motion=(120,'intercept4','identity')if xp==4 else(4,'main','identity')
        else:q,name,motion=(104,'midpoint','xy')if xp==24 else(24,'midpoint','identity')
        return q,s.waiting('frame_wait',q,xx,o|{q},frame=name,motion=motion)
    if h==33 or xp!=33:
        name='early91'if 91 in xx else'normal';q,p=family._family(name).start(xx)
        actual=q if h==33 else 33
        if h!=33:assert q==h
        return actual,s.delegate(name,actual,p,x=xx,o=o|{actual})
    row=next(r for r in d.retiming()['quiet_early33_shadows']if r['actual_X6']==sorted(xx))
    q5,p5=family._family('early33').start(row['shadow_X5']);assert q5==63
    q6,p6=family._family('early33').step(p5,row['inserted_X6']);assert q6==h
    return 63,s.delegate('early33',63,p6,x=xx,o=o|{63})

def prefix_gate(family):
    counts=Counter();digest=hashlib.sha256()
    for number,(x,h)in enumerate(d.FIFTH.items()):
        q,p=family.start(x,d.O4);assert q==h;bind(p,x,d.O4|{h},q,counts)
        counts['fifth_starts']+=1
        for xp in sorted(d.BOARD-x-(d.O4|{h})):
            qq,child=step(family,p,xp,counts);counts['fifth_X6_bindings']+=1
            if 33 in x and h==123:
                root=family._family('literal123').start(x,d.O4)[1]
                q6,p6=family._family('literal123').step(root,xp)
                assert qq==q6 and child==s.delegate('literal123',q6,p6)
                # Exhaust the exact pure-source handoffs of the completed literal.
                cx,co=s.shape(child)
                for yp in sorted(d.BOARD-cx-co):
                    q7,p7=step(family,child,yp,counts)
                    eq,ep=family._family('literal123').step(p6,yp)
                    assert q7==eq and p7==s.delegate('literal123',eq,ep)
                    counts['literal_H7_bindings']+=1
            else:
                eq,ep=reference_fifth(family,x,h,xp);assert qq==eq and child==ep
                if child['kind']=='frame_wait':
                    cx,co=s.shape(child);name,motion=child['frame'],child['motion']
                    for yp in sorted(d.BOARD-cx-co):
                        q7,p7=step(family,child,yp,counts)
                        cq,policy=family._family(name).reply(d.image(cx|{yp},motion))
                        assert q7==d.MOTIONS[motion][cq]
                        assert p7==s.delegate(name,q7,policy,motion)
                        counts['direct_frame_H7_bindings']+=1
            digest.update(d.encoded(['fifth',number,xp,qq,child]))
        emit('fifth_bindings',root=number,checked=counts['fifth_X6_bindings'])
    for number,(x,h)in enumerate(d.FOURTH.items()):
        q,p=family.start(x,d.O3);assert q==h;bind(p,x,d.O3|{h},q,counts)
        counts['fourth_starts']+=1
        for xp in sorted(d.BOARD-x-(d.O3|{h})):
            qq,child=step(family,p,xp,counts);counts['fourth_X5_bindings']+=1
            cx,co=s.shape(child)
            if xp==124:
                cq,cp=family._family('first30').start(d.image(cx,'m52'),d.O4)
                assert cq==d.M52[h]and qq==93 and child==s.delegate('first30',93,cp,'m52')
            elif xp==93:
                cq,cp=family.start(cx,d.O4);assert cq==h and qq==124
                assert child==s.delegate('self',124,cp)
            else:assert qq==124 and child['kind']=='fourth_counter'
            for yp in sorted(d.BOARD-cx-co):
                q6,p6=step(family,child,yp,counts);counts['fourth_X6_bindings']+=1
                if xp not in(93,124):
                    if yp!=93:assert q6==93 and p6['kind']=='OWIN';counts['actual_O6_wins']+=1
                    else:
                        cq,cp=family.start(x|{93},d.O4);assert cq==h
                        cq,cp=family.step(cp,xp);assert q6==cq and p6==s.delegate('self',cq,cp)
                        counts['delayed_first1_fifth_steps']+=1
                else:
                    name=child['provider'];provider=family if name=='self'else family._family(name)
                    motion=child['motion'];cq,cp=provider.step(deepcopy(child['payload']),d.MOTIONS[motion][yp])
                    assert q6==d.MOTIONS[motion][cq]and p6==s.delegate(name,q6,cp,motion)
                digest.update(d.encoded(['fourth',number,xp,yp,q6,p6]))
        emit('fourth_bindings',root=number,checked=counts['fourth_X6_bindings'])
    assert counts['fifth_starts']==32 and counts['fourth_starts']==8
    assert counts['fifth_X6_bindings']==3680 and counts['direct_frame_H7_bindings']==25990
    assert counts['literal_H7_bindings']==12995
    assert counts['fourth_X5_bindings']==936 and counts['fourth_X6_bindings']==107640
    assert counts['actual_O6_wins']==104880 and counts['delayed_first1_fifth_steps']==920
    return dict(counts),digest.hexdigest()

def recommended(state):
    x,o=s.shape(state);free=d.BOARD-x-o
    current=state
    motion=tuple(range(125))
    while isinstance(current,dict):
        kind=current.get('kind',current.get('mode'))
        if kind=='fourth_counter':return 93
        if 'forced_x'in current:
            q=motion[current['forced_x']]
            if q in free:return q
        if kind=='dual'and 'endpoints'in current:
            q=motion[current['endpoints'][0]]
            if q in free:return q
        if 'payload'not in current:break
        tag=current.get('motion')
        if tag in d.MOTIONS:
            inner=d.MOTIONS[tag];motion=tuple(motion[inner[p]]for p in range(125))
        elif current.get('mode')=='transport'and current.get('payload',{}).get('hole')is not None:
            # The completed first30 adapter retains its old source orientation.
            mod=s.module('first30');inner=mod.d.MOTION
            motion=tuple(motion[inner[p]]for p in range(125))
        current=current['payload']
    # Blocking an immediate ordinary O win makes the fixture exercise its defense.
    blocks=d.holes(o,x)&free
    return min(blocks or free)

def fixtures(family,geo):
    jobs=dict(geo['examples'])
    for i,(x,h)in enumerate(d.FOURTH.items()):jobs.setdefault('fourth_root_'+str(i),{'x':sorted(x),'before':sorted(d.O3),'prefix':[124]})
    for i,(x,h)in enumerate(d.FIFTH.items()):jobs.setdefault('fifth_root_'+str(i),{'x':sorted(x),'before':sorted(d.O4),'prefix':[]})
    result=[]
    for label,job in sorted(jobs.items()):
        q,state=family.start(job['x'],job['before']);steps=0;trace=[];counts=Counter();kinds=Counter()
        while state['kind']not in('OWIN','DRAW'):
            xp=job['prefix'][steps]if steps<len(job['prefix'])else recommended(state)
            kinds[state['kind']]+=1;q,state=step(family,state,xp,counts)
            trace.append([xp,q]);steps+=1;assert steps<=62
        x,o=s.shape(state);assert steps>=len(job['prefix'])
        result.append({'name':label,'terminal':state['kind'],'calls':steps,'final_X':len(x),'final_O':len(o),
                       'kinds':dict(sorted(kinds.items())),'trace_sha256':hashlib.sha256(d.encoded(trace)).hexdigest()})
        emit('fullplay',name=label,terminal=state['kind'],calls=steps)
        s.runtime.collect_and_check()
    assert any(row['terminal']=='DRAW'for row in result)
    assert next(row for row in result if row['name']=='fourth_actual_OWIN')['terminal']=='OWIN'
    return result

def run():
    started=time.monotonic();geo=geometry()
    if not(d.HERE/'verified.json').exists():
        try:s.Family()
        except s.MissingSourceContract:pass
        else:raise AssertionError('Missing own completion accepted')
    family=s._SourceBoundFamily();pins=dict(family.inputs);old=s.runtime.state()
    try:
        with s.runtime.bounded_runtime():
            counts,digest=prefix_gate(family);plays=fixtures(family,geo)
            family.pin_check();family.close();s.runtime.collect_and_check()
            bound=loaded();assert bound<=pins.keys(),sorted(bound-pins.keys())
    finally:
        if not family.closed:family.close()
    assert s.runtime.state()==old and all(d.meta(d.ROOT/n)==pin for n,pin in pins.items())
    report={'format':s.FORMAT,'complete_ordinary_guard_family':True,'fourth_roots':8,'fifth_roots':32,
        **{key:counts[key]for key in('fourth_X5_bindings','fourth_X6_bindings','fifth_X6_bindings','direct_frame_H7_bindings','literal_H7_bindings')},
        'counts':counts,'geometry':{k:v for k,v in geo.items()if k not in('code_inputs','examples')},
        'binding_sha256':digest,'ordinary_fullplays':plays,'all_child_contracts_complete':True,
        'every_actual_prefix_binding_checked':True,'opaque_payloads_preserved':True,'exact_reply_retimings_checked':True,
        'actual_OWIN_only':True,'full_board_DRAW_only':True,'quiet_early33_dependency_is_acyclic':True,
        'runtime_restored':True,'loaded_repository_python_inputs_bound':True,'loaded_repository_python_modules':sorted(bound),
        'source_archives_replayed_here':False,'whole_first_opening_claimed':False,'empty_board_claimed':False,'proof_inputs':pins}
    return report,{'seconds':time.monotonic()-started,'peak_rss_kib':resource.getrusage(resource.RUSAGE_SELF).ru_maxrss}

if __name__=='__main__':
    parser=argparse.ArgumentParser(description=__doc__);parser.add_argument('--geometry',action='store_true');parser.add_argument('--report',type=Path)
    args=parser.parse_args()
    if args.geometry:
        report=geometry();target=args.report or d.HERE/'geometry.json';atomic(target,report)
        emit('conditional_geometry_passed',receipt=False,sha256=d.meta(target)['sha256'])
    else:
        report,metrics=run();target=args.report or d.HERE/'verified.json';atomic(target,report)
        emit('complete_ordinary_guard_gate_passed',receipt=d.meta(target),**metrics)
