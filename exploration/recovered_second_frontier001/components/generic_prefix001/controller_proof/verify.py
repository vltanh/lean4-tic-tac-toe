"""Independent source-inclusion geometry and actual finite composition gate.

Complete source theorems are explicit premises. Their coverage archives are
not replayed here. Every exceptional actual interface is freshly exercised.
"""
if not __debug__:
    raise RuntimeError('Assertions required')
from collections import Counter
from copy import deepcopy
from itertools import combinations
from pathlib import Path
import argparse,gc,hashlib,json,os,resource,subprocess,sys,tempfile,time
if __package__:
    from . import controller as c
else:
    import controller as c
from exploration.recovered_second_frontier001.components.generic_prefix001 import normal_geometry as g
d=c.d


def atomic(path,value):
    path=Path(path);path.parent.mkdir(parents=True,exist_ok=True)
    temp=path.with_name(path.name+'.next')
    with temp.open('wb')as stream:
        raw=d.encoded(value);assert stream.write(raw)==len(raw);stream.flush();os.fsync(stream.fileno())
    temp.replace(path)


def progress(phase,**info):
    print(json.dumps({'phase':phase,**info,**c.runtime.collect_and_check()},sort_keys=True),flush=True)


def native_geometry():
    with tempfile.TemporaryDirectory(prefix='generic-normal-geometry-')as folder:
        exe=Path(folder)/'check'
        subprocess.run(['g++','-O3','-std=c++20',str(c.HERE/'geometry_check.cpp'),'-o',str(exe)],check=True)
        done=subprocess.run([str(exe)],capture_output=True,text=True,check=True)
    r=json.loads(done.stdout)
    assert r['input_X6_raw']==d.RAW_H6==7413705 and r['excluded_X6_wins']==6
    assert r['independent_H7_raw']==d.RAW_H7==167549733 and r['excluded_X7_wins']==740
    assert r['initial_fours']==3140 and r['H7_fours']==186592
    assert r['forced_virtual_source_bindings']==1384644
    assert r['first_block_bindings']==341486 and r['first_regular_bindings']==338464
    assert sum(r['routes'].values())+r['excluded_X7_wins']==d.RAW_H7
    # Independent Python carrier enumeration and the two frozen finite sets.
    assert set(d.LINES)==set(g.LINES)and g.build()==c.read(g.HERE/'normal_guards270.json')
    report=c.read(g.HERE/'normal_guards270.json')
    first=g.four_roots(d.BASE,d.BEFORE,6,(91,))
    assert len(first)==r['initial_fours']
    assert {tuple(row['x8'])+(row['hole'],)for row in r['guards270']}=={
        tuple(row['x8'])+(row['blocked_hole'],)for row in report['entries']}
    assert r['first91_selector']==report['first91_selector_counts']
    wins={d.BASE|e for e in d.LINES if not e&d.O6 and len(d.BASE|e)==6}
    assert wins=={frozenset(x)for x in r['X6_wins']}and len(wins)==6
    # With at most one fixed X per live line, these winning-carrier and
    # four-carrier counts exhaust all cases; native separately excludes two
    # different finishing holes and checks every forced source inclusion.
    incidence=Counter(len(e&d.BASE)for e in d.LINES if not e&d.O6)
    assert incidence=={0:62,1:6}
    assert 6*113+62==r['excluded_X7_wins']
    assert 6*4*(113*112//2)+62*5*112==r['H7_fours']
    expected={'guard72_four':'guard72','guard72_quiet':'guard72','double_four':'double',
              'one4_forced':'occupied_block','one120_forced':'occupied_block',
              'one4_mate_hole':'one_endpoint','one120_mate_hole':'one_endpoint',
              'neither_hole4':'immediate_counter','neither_hole120':'immediate_counter',
              'dual_after_block':'dual_after_block'}
    for name,example in r['examples'].items():
        x,kind,q,_=d.seven(example['x']);assert kind==expected[name]
        if example['hole']>=0:assert d.holes(x,d.O6)=={example['hole']}
        if kind not in('guard72','double'):assert q==example['hole']
    for x in wins:
        try:d.entry(x)
        except AssertionError:pass
        else:raise AssertionError('Winning X6 admitted')
    return r,report,first


def inner_policy(policy):
    while isinstance(policy,dict)and 'payload'in policy:
        policy=policy['payload']
    return policy


def bind(state,x,o,q,counts):
    assert state['reply']==q and state['x']==sorted(x)and state['o']==sorted(o)
    assert not d.won(x)
    assert (state['kind']=='OWIN')==d.won(o)
    if q is None:assert state['kind']=='DRAW'and x|o==d.BOARD
    if state['kind']=='policy':
        p=state['policy'];assert c.counter.policy_shape(p)==(x,o)
        raw=inner_policy(p)
        if raw['mode']=='pure':
            assert raw['remaining']==0 and raw['x']==sorted(x)and raw['o']==sorted(o)
            c.v.check_cert(set(x),set(o),raw['certificate'])
            counts['fresh_actual_pure_checks']+=1
    elif state['kind']=='dual':
        a,b=state['endpoints']
        assert {a,b}<=d.BOARD-x-o and any({a,b}<=e<=o|{a,b}for e in d.LINES)
        assert c.counter.policy_shape(state['left'])==(x|{a},o|{b})
        assert c.counter.policy_shape(state['right'])==(x|{b},o|{a})
    counts['actual_state_bindings']+=1


def mate_targets():
    result={}
    for r,mate in ((4,120),(120,4)):
        for x,hs in g.four_roots(d.BASE|{r},d.O6,7,(mate,)).items():
            h=next(iter(hs))
            if h in d.ENDPOINTS or x in d.guard72():continue
            key=(x|{mate},h)
            result.setdefault(key,[]).append((x,r,mate))
    assert len(result)==6468 and sum(map(len,result.values()))==9384
    return sorted(result.items(),key=lambda row:(tuple(sorted(row[0][0])),row[0][1]))


def quiet_example(owned):
    core=d.BASE|frozenset(owned)
    variables=sorted(d.BOARD-core-d.O6-d.ENDPOINTS)
    for more in combinations(variables[:24],7-len(core)):
        x=core|frozenset(more)
        if not d.won(x)and not d.holes(x,d.O6)and x not in d.guard72():return x
    raise AssertionError('Missing quiet route example')


def fixtures(family,geometry,first,counts):
    jobs=[]
    def seven(label,x,style):
        q,state=family.seven_reply(x);jobs.append((label,state,style))
    seven('quiet_counter_comply',quiet_example(()),'comply')
    seven('quiet_counter_decline',quiet_example(()),'decline')
    for owned in ((4,),(120,),(4,120)):
        seven('quiet_'+('_'.join(map(str,owned))),quiet_example(owned),'comply')
    for name,row in sorted(geometry['examples'].items()):
        seven(name,frozenset(row['x']),'mate'if name.endswith('_forced')else'comply')
    row=geometry['examples']['dual_after_block']
    seven('dual_endpoint',frozenset(row['x']),'endpoint')
    # Force both finite-interception implementations and every early91
    # selected-reply equality/order case at their exact actual inputs.
    targets=mate_targets()
    for wanted in ('source_step','literal270'):
        item=next(item for item in targets if (d.double_shadow(item[0][0],item[0][1])is None)==(wanted=='literal270'))
        (xx,h),parents=item;x,r,mate=parents[0]
        q,state=family.seven_reply(x);assert q==h
        q,state=family.step(state,mate);jobs.append((wanted,state,'comply'))
    styles=set()
    for x,hs in sorted(first.items(),key=lambda row:tuple(sorted(row[0]))):
        h=next(iter(hs))
        if h==91:continue
        selected=d.first91_selector(x|{91});key=(selected,selected==h)
        if key not in styles:
            q,state=family.start(x);assert q==h
            q,state=family.step(state,91);jobs.append((f'first91_{selected}_{int(selected==h)}',state,'comply'));styles.add(key)
    assert len(styles)==5
    x,h=next((x,next(iter(hs)))for x,hs in first.items()if hs!={91})
    q,state=family.start(x)
    xp=min(d.BOARD-x-(d.BEFORE|{h})-{91})
    q,state=family.step(state,xp);assert q==91;jobs.append(('first_regular',state,'comply'))
    result=[]
    for label,state,style in jobs:
        calls=0;trace=[];kinds=Counter()
        while state['kind']not in('OWIN','DRAW'):
            x,o=d.cells(state['x']),d.cells(state['o']);free=d.BOARD-x-o;kind=state['kind'];kinds[kind]+=1
            if kind=='counter_to_large':xp=min(free-{state['forced_x']})if style=='decline'else state['forced_x']
            elif kind=='occupied_block':
                mate=next(iter(d.ENDPOINTS-{state['owned_endpoint']}));xp=mate if style=='mate'else min(free-{mate})
            elif kind=='dual':xp=state['endpoints'][0]if style=='endpoint'else min(free-set(state['endpoints']))
            elif kind=='pending':xp=state['forced_x']
            else:xp=min(free)
            q,child=family.step(state,xp);bind(child,x|{xp},o if q is None else o|{q},q,counts)
            trace.append([xp,q]);state=child;calls+=1;assert calls<=57
        assert state['kind']=='OWIN'or(len(state['x'])==63 and len(state['o'])==62)
        result.append({'name':label,'calls':calls,'result':state['kind'],'final_X':len(state['x']),
                       'final_O':len(state['o']),'kinds':dict(sorted(kinds.items())),
                       'trace_sha256':hashlib.sha256(d.encoded(trace)).hexdigest()})
        progress('ordinary_fixture',name=label,result=state['kind'])
    return result


def loaded_bound(pins):
    loaded=set()
    for module in tuple(sys.modules.values()):
        name=getattr(module,'__file__',None)
        if not name:continue
        p=Path(name).resolve()
        if p.suffix=='.py'and p.is_relative_to(c.ROOT):
            key=str(p.relative_to(c.ROOT));assert key in pins,('Unbound loaded Python',key)
            assert d.meta(p)==pins[key];loaded.add(key)
    return sorted(loaded)


def run(smoke=False):
    began=time.monotonic();geometry,finite,first=native_geometry();pins=c.input_pins()
    old=c.runtime.state();counts=Counter();digest=hashlib.sha256()
    with c.runtime.bounded_runtime():
        family=c._SourceBoundFamily();assert family.inputs==pins
        for x,hs in sorted(first.items(),key=lambda row:tuple(sorted(row[0]))):
            h=next(iter(hs));q,state=family.start(x);assert q==h
            bind(state,x,d.BEFORE|{q},q,counts);counts['initial_four_interfaces']+=1
            if smoke and counts['initial_four_interfaces']>=8:break
        for x in sorted(d.guard72(),key=lambda x:tuple(sorted(x))):
            q,state=family.seven_reply(x);bind(state,x,d.O6|{q},q,counts)
            counts['guard72_interfaces']+=1;digest.update(d.encoded([sorted(x),q]))
            if smoke and counts['guard72_interfaces']>=4:break
        for x,hs in sorted(g.four_roots(d.DOUBLE,d.O6,7).items(),key=lambda row:tuple(sorted(row[0]))):
            q,state=family.seven_reply(x);assert hs=={q};bind(state,x,d.O6|{q},q,counts)
            counts['double_forced_interfaces']+=1
            if smoke and counts['double_forced_interfaces']>=4:break
        progress('initial_and_exact_H7',counts=dict(counts))
        for (xx,h),parents in mate_targets():
            erased=d.double_shadow(xx,h)
            # A repeated ordinary order has the same exact arguments to _mate.
            # Exercise both orders for the270 literal guards; each distinct
            # forced-shadow target is checked once, with all orders geometric.
            selected=parents if erased is None else parents[:1]
            for x,r,mate in selected:
                q,state=family.seven_reply(x);assert q==h and state['kind']=='occupied_block'
                q,child=family.step(state,mate);bind(child,xx,d.O6|{h,q},q,counts)
                key='literal270_ordered_interfaces'if erased is None else'double_step_distinct_interfaces'
                counts[key]+=1;digest.update(d.encoded([sorted(x),mate,h,q]))
            if sum(counts[k]for k in ('literal270_ordered_interfaces','double_step_distinct_interfaces'))%256==0:
                progress('occupied_interceptions',counts=dict(counts))
            if smoke and counts['double_step_distinct_interfaces']>=4 and counts['literal270_ordered_interfaces']>=4:break
        progress('occupied_interceptions_done',counts=dict(counts))
        seen_selectors=set()
        for x,hs in sorted(first.items(),key=lambda row:tuple(sorted(row[0]))):
            h=next(iter(hs))
            if h==91:continue
            selector=d.first91_selector(x|{91});key=(selector,selector==h)
            if smoke and key in seen_selectors:continue
            q,state=family.start(x);assert q==h
            q,child=family.step(state,91);bind(child,x|{91},d.BEFORE|{h,q},q,counts)
            counts['first91_actual_interfaces']+=1;seen_selectors.add(key)
            digest.update(d.encoded([sorted(x),h,91,q]))
        assert len(seen_selectors)==5
        progress('first91_interfaces_done',counts=dict(counts))
        plays=fixtures(family,geometry,first,counts)
        family.pin_check();family.close();del family;gc.collect()
    assert c.runtime.state()==old and c.input_pins()==pins
    class Stop(Exception):pass
    try:
        with c.runtime.bounded_runtime():
            with c.runtime.bounded_runtime():raise Stop()
    except Stop:pass
    assert c.runtime.state()==old
    if not smoke:
        assert counts['initial_four_interfaces']==3140 and counts['guard72_interfaces']==72
        assert counts['double_forced_interfaces']==56 and counts['literal270_ordered_interfaces']==540
        assert counts['double_step_distinct_interfaces']==6198 and counts['first91_actual_interfaces']==3022
    loaded=loaded_bound(pins)
    slim={k:v for k,v in geometry.items()if k not in('examples','X6_wins','guards270')}
    report={'format':c.FORMAT if not smoke else'GENERIC-FIRST1-NORMAL-SMOKE-V1',
            'complete_normal_controller':not smoke,'complete_second_opening':False,'complete_first_opening':False,
            'input_X6_raw':d.RAW_H6,'excluded_X6_wins':6,'independent_H7_raw':d.RAW_H7,'excluded_X7_wins':740,
            'all_source_inclusions_checked':True,'all_finite_retimings_checked':not smoke,
            'actual_terminal_semantics_checked':True,'runtime_restored':True,
            'loaded_repository_python_inputs_bound':True,'loaded_repository_python_inputs':loaded,
            'geometry':slim,'actual_calls':dict(sorted(counts.items())),
            'binding_sha256':digest.hexdigest(),'fixtures':plays,
            'source_archives_replayed_here':False,
            'composition_boundary':'Every quiet domain and forced source inclusion follows from the independently exhaustive critical-line census and completed pure/finite source contracts. Actual finite exception interfaces are replayed separately; no candidate selector is a premise.',
            'counter_theorem':'FiveCube.CounterDefense.two_endpoint_nonloss_of_books',
            'counter_scope':'Ordinary finite-board nonloss. No uniform early-round handoff bound.',
            'proof_inputs':pins}
    return report,{'seconds':time.monotonic()-began,'peak_rss_kib':resource.getrusage(resource.RUSAGE_SELF).ru_maxrss}


if __name__=='__main__':
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--geometry-only',action='store_true');parser.add_argument('--smoke',action='store_true')
    parser.add_argument('--report',type=Path);a=parser.parse_args()
    if a.geometry_only:
        geometry,_,_=native_geometry()
        report={'format':'GENERIC-NORMAL-CONDITIONAL-GEOMETRY-V1','complete_normal_controller':False,
                'geometry':geometry,'proof_inputs':c.code_inputs()};performance={}
    else:report,performance=run(a.smoke)
    destination=a.report or(None if a.geometry_only or a.smoke else c.HERE/'verified.json')
    if destination is not None:
        destination=destination.resolve()
        assert destination not in {c.ROOT/name for name in report['proof_inputs']}
        if a.geometry_only or a.smoke:assert destination.name!='verified.json'
        atomic(destination,report)
    print(json.dumps({'passed':True,'complete_normal_controller':report['complete_normal_controller'],
                      'report':str(destination)if destination else None,**performance},sort_keys=True),flush=True)
