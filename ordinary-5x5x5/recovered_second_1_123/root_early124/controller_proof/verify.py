"""Independent finite setup, source-domain and actual retiming composition gate."""
if not __debug__:raise RuntimeError('Assertions required')
from collections import Counter,defaultdict
from itertools import combinations
from pathlib import Path
import argparse,hashlib,json,os,resource,subprocess,sys,tempfile,time
if __package__:from . import controller as c
else:import controller as c
d=c.d

def progress(phase,**more):
    print(json.dumps({'phase':phase,**more,**c.runtime.collect_and_check()},sort_keys=True),flush=True)

def native_geometry():
    with tempfile.TemporaryDirectory(prefix='early124-controller-')as tmp:
        tmp=Path(tmp);exe=tmp/'routing';report=tmp/'geometry.json'
        subprocess.run(['g++','-O3','-std=c++20',str(c.HERE/'routing.cpp'),'-o',str(exe)],check=True)
        subprocess.run([str(exe),str(report)],check=True,capture_output=True,text=True)
        return c.tables.read(report)

def loaded_bound(pins):
    result=set()
    for module in tuple(sys.modules.values()):
        filename=getattr(module,'__file__',None)
        if not filename:continue
        p=Path(filename).resolve()
        if p.suffix=='.py'and p.is_relative_to(c.ROOT):
            key=str(p.relative_to(c.ROOT));assert key in pins,('Unpinned loaded Python',key)
            assert d.meta(p)==pins[key];result.add(key)
    return sorted(result)

def actual_result(x,before,q,node):
    assert type(q)is int and q in d.BOARD-x-before
    assert node['x']==sorted(x)and node['o']==sorted(before|{q})and not d.won(x)
    if node['mode']=='OWIN':assert d.won(before|{q})
    else:assert not d.won(before|{q})
    hs=d.holes(x,before);assert len(hs)<=1 and (not hs or hs=={q}or node['mode']=='OWIN')

def fresh_pure(node):
    if node['mode']!='source' or node['payload']['mode']!='pure':return False
    payload=node['payload'];cert=payload['certificate']
    if node['corner']:cert=c.large.transport_certificate(cert,d.CORNER_MOTION)
    assert payload['remaining']==0
    c.v.check_cert(set(node['x']),set(node['o']),cert)
    return True

def run():
    started=time.monotonic();pins=c.input_pins();contracts=c.source_contracts();native=native_geometry();saved=c.runtime.state()
    counts=Counter();arrivals=defaultdict(set);pending={};carriers={};first={};late={};fixtures={};binding=hashlib.sha256();source_calls=0
    def signature(node):return d.encoded(node)
    def keep(node,label):
        if node['mode']=='source':
            p=node['payload'];tag=(label,node['provider'],node.get('frame'),node.get('corner'),p['mode'],p.get('remaining'))
            if p['mode']=='dispatch':tag+= (p.get('payload',{}).get('mode'),)
        else:tag=(label,node['mode'])
        fixtures.setdefault(tag,node)
    def record_result(label,x,before,q,node):
        nonlocal source_calls
        actual_result(x,before,q,node)
        binding.update(d.encoded([label,sorted(x),sorted(before),q,node]))
        if node['mode']in('source','OWIN'):source_calls+=1
        keep(node,label)
    def record_pending(node):
        assert node['mode']=='table';name=node['frame'];motion=d.CORNER_MOTION if node.get('corner')else d.IDENTITY
        x,o=d.image(d.cells(node['x']),motion),d.image(d.cells(node['o']),motion);f=d.frame(name)
        assert f.base<=x and o==f.before and len(x)==len(o)==f.nx-1
        assert not d.won(x)and not d.won(o)and not d.holes(x,o)
        if name=='early91_main':assert f.base==c.inner.BASE and f.before==c.inner.BEFORE
        else:assert f.spec()==c.tables.d.frame(name).spec()
        # No current four implies every next legal X insertion is nonwinning.
        # Each resulting board is in this already-completed full frame source.
        arrivals[name].add(tuple(sorted(x)));pending.setdefault(signature(node),node)
    def record_leaf(name,x,before):
        f=d.frame(name);assert len(x)==f.nx and f.base<=x and before==f.before and not x&before and not d.won(x)
        arrivals[name].add(tuple(sorted(x)))
    with c.runtime.bounded_runtime():
        family=c._SourceBoundFamily();assert family.inputs==pins
        fifths={}
        for x5 in d.fifths():
            q,node=family.start(x5);actual_result(x5,d.O4,q,node)
            expected=(34 if 64 in x5 else 64)if 4 in x5 else 4
            assert q==expected and node['mode']=='await_six';fifths[tuple(sorted(x5))]=(q,node)
        assert len(fifths)==6903
        for p4 in sorted(d.BOARD-d.B-d.O4):
            x4=d.B|{p4};node=family.after_four(x4);counts['initial_x4_roots']+=1
            for p5 in sorted(d.BOARD-x4-d.O4):
                actual=family.step(node,p5);assert actual==fifths[tuple(sorted(x4|{p5}))]
                counts['ordered_x4_x5_histories']+=1
        for key,(q5,node)in sorted(fifths.items()):
            x5=frozenset(key);o5=d.O4|{q5};counts['unordered_x5_roots']+=1
            for p6 in sorted(d.BOARD-x5-o5):
                x6=x5|{p6};q,child=family.step(node,p6);actual_result(x6,o5,q,child)
                assert not d.holes(x6,o5|{q})
                counts['x5_x6_histories']+=1
                if child['mode']=='normal_counter':
                    assert q==91 and child['o']==sorted(d.N6)and d.B<=x6
                    assert 33 in x6 or d.won(d.N6|{33})
                    counts['normal_o6_histories']+=1
                elif child['mode']=='first_block':
                    h=child['hole'];assert q==h and d.first_blocks()[tuple(sorted(x6))]==h
                    first[tuple(sorted(x6)),h]=child
                elif child['mode']=='table':record_pending(child)
                else:
                    assert child['mode']in('carrier_main','carrier63','carrier4','corner4')
                    carriers.setdefault(signature(child),child)
            if counts['unordered_x5_roots']%1000==0:progress('actual_prefix',fifths=counts['unordered_x5_roots'],sixths=counts['x5_x6_histories'])
        assert {x:h for x,h in first}==d.first_blocks()
        counts['first_guard_roots']=len(first);counts['ordered_x4_x5_x6_histories']=2*counts['x5_x6_histories']
        del fifths
        for node in carriers.values():
            x,o=d.cells(node['x']),d.cells(node['o'])
            for xp in sorted(d.BOARD-x-o):
                q,child=family.step(node,xp);actual_result(x|{xp},o,q,child);assert child['mode']=='table'
                record_pending(child);counts['carrier_x7_continuations']+=1
        progress('actual_prefix_complete',sixths=counts['x5_x6_histories'],pending=len(pending),carriers=len(carriers))
        # Stronger-than-reachable normal H7 envelope, with its one genuine win
        # excluded by four explicit forced O6 predecessors.
        f=d.Frame('normal',d.A,d.N6)
        for _,x7 in ((i,f.decode(i))for i in range(f.total)):
            counts['normal_x7_roots']+=1
            if d.won(x7):
                assert x7==d.A|{3,63,93};counts['normal_unreachable_X_wins']+=1
                for erased in x7-d.B:
                    prior=x7-{erased};assert d.holes(prior,d.O5)=={erased}and erased!=91
                    assert d.first_blocks()[tuple(sorted(prior))]==erased;counts['winning_predecessors_prevented']+=1
                continue
            counts['normal_nonwinning_x7_roots']+=1
            hs=d.holes(x7,d.N6);assert len(hs)<=1
            if hs:counts['normal_x7_fours']+=1
            q,node=family.normal_seven(x7);actual_result(x7,d.N6,q,node)
            if 93 in x7:
                record_leaf('late93',x7,d.N6);record_result('late93',x7,d.N6,q,node)
            elif node['mode']=='normal_wait':
                assert q==93 and not d.holes(x7,d.Q)and d.A<=x7
                # Insertion can neither create a pre-existing X win nor remove
                # the fixed transformed universal base. All111 H8 arrivals bind.
                assert {1,93,120}<=d.image(x7,d.NORMAL_MOTION)
                counts['normal_default93']+=1
            else:
                assert node['mode']=='late_wait'and d.late_blocks()[tuple(sorted(x7))]==q
                late[tuple(sorted(x7)),q]=node
            if counts['normal_x7_roots']%50000==0:progress('normal_H7_envelope',roots=counts['normal_x7_roots'])
        assert {x:h for x,h in late}==d.late_blocks();counts['late_guard_roots']=len(late)
        for (key,h),node in sorted(first.items()):
            x,o=frozenset(key),d.O5|{h}
            for xp in sorted(d.BOARD-x-o):
                xx=x|{xp};q,child=family.step(node,xp);record_result('first_guard',xx,o,q,child)
                counts['first_guard_x7_continuations']+=1
                if h in(3,33,63,93):
                    if xp!=91:
                        if h==33:assert child['mode']=='OWIN'and q==91;counts['carrier_first_O7_wins']+=1
                        elif h==93:assert child['mode']=='normal_wait'and q==91 and not d.holes(xx,d.Q);counts['carrier_first_normal_waits']+=1
                        else:
                            assert q==91 and d.holes(xx,d.N6)=={h};record_leaf('late93',xx,d.N6)
                            counts['carrier_first_late93_retimings']+=1
                    elif h==93:record_leaf('early91_main',xx,o);counts['carrier_first_inner_adoptions']+=1
                    elif h==3:record_leaf('first_h3_collision',xx,o);counts['carrier_first_literal_adoptions']+=1
                    else:assert q==92;record_pending(child);counts['carrier_first_axis_waits']+=1
                    continue
                if xp==91:
                    assert q==93 and d.holes(xx,d.O5|{93})=={h}
                    record_leaf('early91_main',xx,d.O5|{93});counts['first_guard_h7_retimings']+=1
                elif xp==33:
                    assert child['mode']=='late_wait'and q==91 and (tuple(sorted(xx)),h)in late
                    counts['first_guard_late_routes']+=1
                else:
                    assert child['mode']=='first_counter'and q==91
                    actual_o=o|{q};assert 33 not in xx and d.won(actual_o|{33})and not d.holes(xx,actual_o)
                    q2,end=family.step(child,33);record_result('first_counter_compliance',xx|{33},actual_o,q2,end)
                    if xp==93:
                        assert (tuple(sorted((xx|{33})-{93})),h)in late;counts['first_guard_collision_bindings']+=1
                    else:
                        assert q2==93 and d.holes(xx|{33},d.Q)=={h};counts['first_guard_normal_retimings']+=1
        progress('first_guard_bindings',calls=counts['first_guard_x7_continuations'])
        for (key,h),node in sorted(late.items()):
            x,o=frozenset(key),d.N6|{h}
            for xp in sorted(d.BOARD-x-o):
                xx=x|{xp};q,end=family.step(node,xp);record_result('late_guard',xx,o,q,end)
                if xp==93:counts['late_collision_bindings']+=1
                else:assert q==93 and d.holes(xx,d.Q)=={h};counts['late_normal_retimings']+=1
        progress('all_actual_retimings',calls=source_calls)
        py={k:counts[k]for k in native if k!='frame_arrivals'}
        py['frame_arrivals']={name:len(values)for name,values in sorted(arrivals.items())}
        assert py==native,('Python/native routing mismatch',py,native)
        assert counts['ordered_x4_x5_histories']==13806
        # Bind the table wrapper itself on a representative of every exact
        # incoming frame and its finite/XY alternatives; full source runtime
        # lookup exhaustion is already an explicit completed source premise.
        checked_routes=set();pending_future=0
        for node in pending.values():
            x,o=d.cells(node['x']),d.cells(node['o']);name=node['frame'];corner=node.get('corner',False)
            pending_future+=len(d.BOARD-x-o)
            tag=name,corner
            if tag not in checked_routes:
                xp=min(d.BOARD-x-o);q,end=family.step(node,xp);record_result('table_'+name,x|{xp},o,q,end)
                checked_routes.add(tag)
        for name in('early4_main','early91_axis_main'):
            provider=family.provider('frame',name)
            if not provider.late:continue
            found=False
            for key in sorted(provider.late,key=int):
                target=provider.frame.decode(int(key))
                for node in pending.values():
                    if node['frame']!=name or node.get('corner'):continue
                    x,o=d.cells(node['x']),d.cells(node['o'])
                    if x<target and len(target-x)==1:
                        xp,=target-x;q,end=family.step(node,xp);record_result('finite_'+name,target,o,q,end)
                        assert end['mode']=='source'and end['payload']['mode']=='book';found=True;break
                if found:break
            assert found,('Missing finite wrapper fixture',name)
        for x5 in (d.B|{2,3},d.B|{4,2},d.B|{4,64}):keep(family.start(x5)[1],'fifth_fixture')
        pure_checks=0;plays=[]
        for tag,start in sorted(fixtures.items(),key=lambda item:str(item[0])):
            node=start;calls=0;finite_steps=0
            while node['mode']not in('OWIN','DRAW'):
                pure_checks+=int(fresh_pure(node));x,o=d.cells(node['x']),d.cells(node['o'])
                if node['mode']=='source'and node['payload']['mode']in('book','dispatch'):finite_steps+=1
                xp=min(d.BOARD-x-o);q,end=family.step(node,xp)
                if q is None:assert end['mode']=='DRAW'and set(end['x'])|set(end['o'])==set(d.BOARD)
                else:actual_result(x|{xp},o,q,end)
                node=end;calls+=1;assert calls<=60
            assert node['mode']=='DRAW'or d.won(d.cells(node['o']))
            plays.append({'fixture':list(tag),'calls':calls,'finite_steps':finite_steps,'result':node['mode']})
            progress('full_fixture',completed=len(plays),total=len(fixtures),calls=calls)
        assert {name for name,corner in checked_routes}==set(p['frame']for p in pending.values())
        assert any(p['finite_steps']for p in plays)
        family.pin_check();loaded=loaded_bound(pins);family.close();del family
        performance=c.runtime.collect_and_check()
    assert c.runtime.state()==saved and c.input_pins()==pins
    class Exit(Exception):pass
    try:
        with c.runtime.bounded_runtime():
            with c.runtime.bounded_runtime():raise Exit()
    except Exit:pass
    assert c.runtime.state()==saved
    report={'format':c.FORMAT,'complete_ordinary_family':True,**native,
            'ordered_x4_x5_histories':counts['ordered_x4_x5_histories'],
            'independent_native_geometry_matches':True,'all_source_bindings_checked':True,
            'pending_table_actual_boards':len(pending),'pending_table_X_arrival_bindings':pending_future,
            'pending_source_domain_complete_premises_used':True,'normal_wait_H8_arrival_bindings':111*counts['normal_default93'],
            'normal_wait_X_win_exclusion_by_no_current_four':True,
            'concrete_source_callbacks_checked':source_calls,'actual_binding_sha256':binding.hexdigest(),
            'runtime_restored':True,'loaded_repository_python_inputs_bound':True,'loaded_repository_python_modules':loaded,
            'actual_terminal_only':True,'opaque_finite_payloads_preserved':True,'full_ordinary_plays':plays,
            'fresh_fixture_pure_certificates':pure_checks,'table_fixture_routes':[list(t)for t in sorted(checked_routes)],
            'source_contracts':contracts,'proof_inputs':pins,'second_opening_claim':False}
    return report,{'seconds':time.monotonic()-started,'peak_rss_kib':resource.getrusage(resource.RUSAGE_SELF).ru_maxrss,**performance}

def write(path,report):
    path=Path(path);raw=d.encoded(report)
    assert str(path.resolve().relative_to(c.ROOT))not in report['proof_inputs']
    if path.exists():assert path.read_bytes()==raw
    else:
        path.parent.mkdir(parents=True,exist_ok=True);tmp=path.with_name(path.name+'.next')
        with tmp.open('wb')as stream:assert stream.write(raw)==len(raw);stream.flush();os.fsync(stream.fileno())
        tmp.replace(path)
    return hashlib.sha256(raw).hexdigest()

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--report',type=Path);p.add_argument('--geometry-only',action='store_true');a=p.parse_args()
    if a.geometry_only:
        report={'complete_ordinary_family':False,'conditional_geometry':True,**native_geometry(),'proof_inputs':c.code_inputs()};performance={}
        assert a.report is None or a.report.name!='verified.json'
    else:report,performance=run()
    path=a.report or c.HERE/('geometry_verified.json'if a.geometry_only else'verified.json')
    sha=write(path,report)
    if not a.geometry_only and path.resolve()==(c.HERE/'verified.json').resolve():c.completed_receipt()
    print(json.dumps({'report':str(path),'sha256':sha,'complete_ordinary_family':report['complete_ordinary_family'],**performance},sort_keys=True),flush=True)
