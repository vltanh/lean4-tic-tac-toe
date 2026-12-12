"""Fresh normal-route binding gate; old degree-five theorems stay premises."""
if not __debug__:
    raise RuntimeError('Assertions required')
from collections import Counter
from copy import deepcopy
from functools import lru_cache
from itertools import combinations
from pathlib import Path
import argparse,gc,hashlib,json,os,resource,subprocess,sys,tempfile,time
if __package__:from . import controller as c
else:import controller as c
d=c.d

def atomic(path,value):
    path=Path(path);path.parent.mkdir(parents=True,exist_ok=True)
    tmp=path.with_name(path.name+'.tmp')
    with tmp.open('wb')as f:
        raw=d.encoded(value);assert f.write(raw)==len(raw);f.flush();os.fsync(f.fileno())
    tmp.replace(path)

def progress(phase,**info):
    print(json.dumps({'phase':phase,**info,**c.runtime.collect_and_check()},sort_keys=True),flush=True)

def native_geometry():
    with tempfile.TemporaryDirectory(prefix='second123-normal-geometry-')as folder:
        exe=Path(folder)/'check'
        subprocess.run(['g++','-O3','-std=c++20',str(c.HERE/'geometry_check.cpp'),'-o',str(exe)],check=True)
        result=subprocess.run([str(exe)],capture_output=True,text=True,check=True)
    report=json.loads(result.stdout)
    assert report['entry_X6_positions']==253460 and report['H7_positions']==7160245
    assert report['forced_virtual_source_bindings']==18120
    assert len(report['first_forced'])==32 and len(report['forced_H7'])==3884
    assert len(report['X7_wins'])==8
    expected={'neither_outside_four':'dual_after_block','one4_forced':'occupied_block',
              'one120_forced':'occupied_block','neither_hole4':'immediate_counter',
              'neither_hole120':'immediate_counter'}
    for task in report['forced_H7']:
        x,kind,q,_=d.seven(task['x'])
        assert kind==expected[task['route']] and q==task['hole'] and d.holes(x,d.O6)=={q}
    for task in report['first_forced']:
        x,q=d.entry(task['x']);assert q==task['hole'] and q!=91
    for raw in report['X7_wins']:
        x=d.cells(raw);assert d.won(x)
        for xp in x-d.BASE:
            assert d.entry(x-{xp})[1]==xp
    return report

def bind_state(state,x,o,q):
    assert state['reply']==q and state['x']==sorted(x) and state['o']==sorted(o)
    assert not d.won(x)
    assert (state['kind']=='OWIN')==d.won(o)
    if state['kind']=='policy':
        policy=state['policy'];assert policy['mode']=='pure' and policy['remaining']==0
        assert policy['x']==state['x'] and policy['o']==state['o']
    if state['kind']=='dual':
        a,b=state['endpoints']
        assert {a,b}<=d.BOARD-x-o
        assert any({a,b}<=e<=o|{a,b} for e in d.LINES)
        assert c.counter.policy_shape(state['left'])==(x|{a},o|{b})
        assert c.counter.policy_shape(state['right'])==(x|{b},o|{a})

def examples(geometry):
    quiet={}
    for extras in combinations(sorted(d.BOARD-d.BASE-d.O6),4):
        x=d.BASE|frozenset(extras)
        if d.won(x):continue
        _,kind,_,r=d.seven(x)
        if kind=='immediate_counter' and not d.holes(x,d.O6):quiet.setdefault('counter',x)
        if kind=='one_endpoint':quiet.setdefault('one'+str(r),x)
        if kind=='double':quiet.setdefault('double',x)
        if len(quiet)==4:break
    assert set(quiet)=={'counter','one4','one120','double'}
    forced=geometry['forced_H7']
    quiet['dual']=d.cells(next(row['x']for row in forced if row['route']=='neither_outside_four'))
    quiet['occupied']=d.cells(next(row['x']for row in forced if row['route']=='one120_forced'))
    quiet['first']=d.cells(geometry['first_forced'][0]['x'])
    return quiet

def fixtures(family,geometry):
    xs=examples(geometry);out=[]
    jobs=[('counter_comply','counter','comply'),('counter_decline','counter','decline'),
          ('one4','one4','comply'),('one120','one120','comply'),('double','double','comply'),
          ('dual_endpoint','dual','endpoint'),('dual_preview','dual','preview'),
          ('occupied_mate','occupied','mate'),('occupied_exchange','occupied','exchange'),
          ('first91','first','first91'),('first_exchange','first','first_exchange')]
    for name,label,style in jobs:
        if label=='first':
            q,state=family.start(xs[label]);x,o=d.cells(state['x']),d.cells(state['o'])
            xp=91 if style=='first91' else min(d.BOARD-x-o-{91})
            q,state=family.step(state,xp)
        else:q,state=family.seven_reply(xs[label])
        calls=checks=0;kinds=Counter()
        while state['kind']not in('OWIN','DRAW'):
            x,o=d.cells(state['x']),d.cells(state['o']);kind=state['kind'];free=d.BOARD-x-o
            kinds[kind]+=1
            if kind=='counter_to_large':
                xp=min(free-{state['forced_x']})if style=='decline' else state['forced_x']
            elif kind=='occupied_block':
                mate=next(iter(d.ENDPOINTS-{state['owned_endpoint']}))
                xp=mate if style=='mate' else min(free-{mate})
            elif kind=='dual':
                xp=state['endpoints'][0] if style=='endpoint' else min(free-set(state['endpoints']))
            elif kind=='pending':xp=state['forced_x']
            else:xp=min(free)
            q,child=family.step(state,xp)
            bind_state(child,x|{xp},o if q is None else o|{q},q)
            if child['kind']=='policy':
                policy=child['policy'];c.v.check_cert(set(policy['x']),set(policy['o']),policy['certificate']);checks+=1
            state=child;calls+=1;assert calls<=56
        assert state['kind']=='OWIN' or (len(state['x'])==63 and len(state['o'])==62)
        out.append({'name':name,'calls':calls,'fresh_policy_checks':checks,'states':dict(sorted(kinds.items())),
                    'result':state['kind'],'final_round':len(state['o'])})
    return out

def loaded_inputs(pins):
    result={}
    for name,module in tuple(sys.modules.items()):
        value=getattr(module,'__file__',None)
        if not value:continue
        p=Path(value).resolve()
        if p.suffix=='.py' and p.is_relative_to(c.ROOT):
            rel=str(p.relative_to(c.ROOT));assert rel in pins,('Unbound loaded repository Python',rel)
            assert d.meta(p)==pins[rel];result[rel]=pins[rel]
    return sorted(result)

def run(smoke=False):
    started=time.monotonic();pins=c.input_pins();saved=c.runtime.state()
    geometry=native_geometry();progress('independent_geometry',H7=geometry['H7_positions'])
    counts=Counter();digest=hashlib.sha256()
    with c.runtime.bounded_runtime():
        family=c._SourceBoundFamily();assert family.inputs==pins
        actual_large=family._large
        @lru_cache(maxsize=32768)
        def memo(r,x,required):
            q,policy=actual_large(r,frozenset(x),required)
            counts['distinct_actual_large_certificate_checks']+=1
            return q,deepcopy(policy)
        def lookup(r,x,required=None):return deepcopy(memo(r,tuple(sorted(x)),required))
        family._large=lookup
        # Every initial actual interface is evaluated. The separate native
        # gate classifies every H7, including the unreachable winning roots.
        vars=sorted(d.BOARD-d.BASE-d.O6)
        for extras in combinations(vars,3):
            x=d.BASE|frozenset(extras);q,state=family.start(x)
            bind_state(state,x,d.BEFORE|{q},q)
            assert state['kind']in('seventh','first_block')
            counts['entry_X6_positions']+=1;counts['start_'+state['kind']]+=1
            digest.update(bytes((*sorted(x),q)))
            if smoke and counts['entry_X6_positions']>=32:break
        if not smoke:
            assert counts['entry_X6_positions']==253460 and counts['start_first_block']==32
        progress('initial_interfaces',checked=counts['entry_X6_positions'])
        # The complete small double source is bound at every actual root.
        for extras in combinations(sorted(d.BOARD-d.DOUBLE-d.O6),2):
            x=d.DOUBLE|frozenset(extras);q,state=family.seven_reply(x)
            bind_state(state,x,d.O6|{q},q);assert state['kind']in('policy','OWIN')
            counts['double_interfaces']+=1;digest.update(bytes((*sorted(x),q)))
            if smoke and counts['double_interfaces']>=8:break
        if not smoke:assert counts['double_interfaces']==6441
        progress('double_interfaces',checked=counts['double_interfaces'])
        tasks=geometry['forced_H7']
        if smoke:
            tasks=[next(t for t in tasks if t['route']==r)for r in sorted({t['route']for t in tasks})]
        for task in tasks:
            x=d.cells(task['x']);h=task['hole'];q,state=family.seven_reply(x)
            assert q==h;bind_state(state,x,d.O6|{h},q)
            counts['forced_H7_interfaces']+=1
            digest.update(bytes((*sorted(x),q)))
            if state['kind']=='occupied_block':
                for xp in sorted(d.BOARD-x-(d.O6|{h})):
                    q,child=family.step(state,xp)
                    bind_state(child,x|{xp},d.O6|{h,q},q)
                    counts['occupied_block_X8_bindings']+=1
                    digest.update(bytes((*sorted(x),xp,q)))
                    if smoke and counts['occupied_block_X8_bindings']%4==0:break
            if counts['forced_H7_interfaces']%128==0:
                progress('forced_interfaces',checked=counts['forced_H7_interfaces'],unique_large=memo.cache_info().currsize)
        if not smoke:
            assert counts['forced_H7_interfaces']==3884 and counts['occupied_block_X8_bindings']==10656
        progress('forced_interfaces_complete',checked=counts['forced_H7_interfaces'],unique_large=memo.cache_info().currsize)
        first=geometry['first_forced'][:2]if smoke else geometry['first_forced']
        for task in first:
            x=d.cells(task['x']);h=task['hole'];q,state=family.start(x);assert q==h
            for xp in sorted(d.BOARD-x-(d.BEFORE|{h})):
                q,child=family.step(state,xp)
                bind_state(child,x|{xp},d.BEFORE|{h,q},q)
                if xp!=91:assert q==91
                counts['first_block_X7_bindings']+=1;digest.update(bytes((*sorted(x),xp,q)))
                if smoke and counts['first_block_X7_bindings']%4==0:break
        if not smoke:assert counts['first_block_X7_bindings']==3616
        progress('first_block_interfaces',checked=counts['first_block_X7_bindings'])
        plays=fixtures(family,geometry)
        family._large=actual_large;memo.clear_cache() if hasattr(memo,'clear_cache') else memo.cache_clear()
        family.pin_check();family.close();del family;gc.collect()
        progress('fixtures_complete',count=len(plays))
    assert c.runtime.state()==saved and c.input_pins()==pins
    class Exit(Exception):pass
    try:
        with c.runtime.bounded_runtime():
            with c.runtime.bounded_runtime():raise Exit()
    except Exit:pass
    assert c.runtime.state()==saved
    loaded=loaded_inputs(pins)
    slim={k:v for k,v in geometry.items() if k not in('first_forced','forced_H7','X7_wins')}
    report={'format':c.FORMAT if not smoke else 'SECOND123-NORMAL-CONTROLLER-SMOKE-V1',
        'complete_normal_controller':not smoke,'complete_second_opening':False,
        'entry_X6_positions':counts['entry_X6_positions'],'independent_H7_positions':geometry['H7_positions'],
        'source_domain_inclusions_checked':True,'all_finite_exception_bindings_checked':not smoke,
        'actual_terminal_semantics_checked':True,'runtime_restored':True,
        'loaded_repository_python_inputs_bound':True,'loaded_repository_python_inputs':loaded,
        'geometry':slim,'runtime_calls':dict(sorted(counts.items())),
        'binding_sha256':digest.hexdigest(),'fixtures':plays,
        'large_sources':c.large.source_contracts(),
        'large_source_archives_replayed_here':False,
        'quiet_route_coverage':'The complete native H7 census and the explicit fixed-four incidence argument bind quiet next-arrival domains to completed universal/companion theorems. Their large coverage archives are premises, not replayed here.',
        'counter_theorem':'FiveCube.CounterDefense.two_endpoint_nonloss_of_books',
        'counter_scope':'Finite-board nonloss; no earlier handoff or round bound is claimed.',
        'proof_inputs':pins}
    return report,{'seconds':time.monotonic()-started,'peak_rss_KiB':resource.getrusage(resource.RUSAGE_SELF).ru_maxrss}

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--smoke',action='store_true');p.add_argument('--geometry-only',action='store_true');p.add_argument('--report',type=Path)
    a=p.parse_args()
    if a.geometry_only:
        report={'format':'SECOND123-NORMAL-CONDITIONAL-GEOMETRY-V1','complete_normal_controller':False,
                'geometry':native_geometry(),'proof_inputs':c.input_pins()};performance={}
    else:report,performance=run(a.smoke)
    destination=a.report or (c.HERE/'verified.json' if not(a.smoke or a.geometry_only) else None)
    if destination is not None:
        destination=destination.resolve();assert destination not in {c.ROOT/n for n in report['proof_inputs']}
        if a.smoke or a.geometry_only:assert destination.name!='verified.json'
        atomic(destination,report)
    print(json.dumps({'passed':True,'complete_normal_controller':report['complete_normal_controller'],
                      'report':str(destination)if destination else None,**performance},sort_keys=True),flush=True)
