"""Fresh exact old-fourth API bindings; completed source archives are premises."""
if not __debug__:
    raise RuntimeError('Assertions required')
import argparse
from copy import deepcopy
from pathlib import Path
import gc
import json
import random
import resource
import subprocess
import sys
import tempfile
import time

HERE=Path(__file__).resolve().parent
sys.path.insert(0,str(HERE.parent))
from opening_lifts import old_fourths as s
d=s.d
sys.path.insert(0,str(d.CASE))
from last4_early104_guards import runtime

def atomic(path,value):
    raw=d.encoded(value);path=Path(path);tmp=path.with_name(path.name+'.next');tmp.write_bytes(raw);tmp.replace(path)

def collect(label):
    # Match the published opening adapter's aggregate 384 MiB RSS ceiling.
    gc.collect();current=runtime.current_rss();peak=resource.getrusage(resource.RUSAGE_SELF).ru_maxrss
    assert current<=384*1024 and peak<=384*1024,(label,current,peak)
    print(json.dumps({'phase':label,'current_rss_kib':current,'peak_rss_kib':peak}),flush=True)

def fixture_prefixes():
    answer=[]
    for x in sorted(s.BASELINES|{s.SPECIAL},key=lambda x:tuple(sorted(x))):
        o=s.O3|{3 if x==s.SPECIAL else 4}
        free=d.BOARD-x-o
        for p in sorted({min(free)}|({124} if 124 in free else set())):answer.append((x,p))
    assert len(answer)==11
    return answer

def loaded_bound(pins):
    loaded={str(Path(m.__file__).resolve().relative_to(d.ROOT)) for m in tuple(sys.modules.values())
            if getattr(m,'__file__',None) and Path(m.__file__).resolve().is_relative_to(d.ROOT)
            and Path(m.__file__).suffix=='.py'}
    assert loaded<=set(pins),('Unpinned repository modules',sorted(loaded-set(pins)))
    return loaded

def fixture(index):
    before=runtime.state();started=time.monotonic();x,p=fixture_prefixes()[index]
    with runtime.bounded_runtime():
        family=s._SourceBoundFamily();pins=family.proof_inputs()
        node=family.advance(family.start(x),p);rng=random.Random(index+1701);steps=0
        while node['kind'] not in ('OWIN','DRAW'):
            xx,o=s.shape(node);force=sorted(d.holes(o,xx))
            xp=force[0] if force else rng.choice(sorted(d.BOARD-xx-o))
            node=family.advance(node,xp);steps+=1;assert steps<=60
        family.pin_check();loaded=loaded_bound(pins);family.close();collect('fixture:'+str(index))
    assert runtime.state()==before and all(d.meta(d.ROOT/n)==pin for n,pin in pins.items())
    return {'phase':'fresh_fullplay','complete_fourth_interfaces':False,'fixture_index':index,
            'result':{'seed':index+1701,'terminal':node['kind'],'steps':steps},
            'loaded_repository_modules':sorted(loaded),'proof_inputs':pins,'runtime_restored':True},\
           {'seconds':time.monotonic()-started,'peak_rss_kib':resource.getrusage(resource.RUSAGE_SELF).ru_maxrss}

def verify():
    before=runtime.state();started=time.monotonic();geometry=s.geometry()
    assert s.read(HERE/'old_fourths_geometry.json')==geometry
    family=s._SourceBoundFamily();pins=family.proof_inputs();starts=fifths=continuations=0
    with runtime.bounded_runtime():
        for x in sorted(s.routes(),key=lambda x:tuple(sorted(x))):
            node=family.start(x);xx,o=s.shape(node)
            assert xx==x and o==s.O3|{node['reply']};starts+=1
        for x in sorted(s.BASELINES|{s.SPECIAL},key=lambda x:tuple(sorted(x))):
            node=family.start(x)
            for xp in sorted(d.BOARD-x-d.cells(node['o'])):
                old=deepcopy(node);child=family.advance(node,xp);assert node==old
                xx,o=s.shape(child);assert xx==x|{xp}
                assert o==d.cells(node['o'])|{child['reply']};fifths+=1
                if child['kind'] not in ('OWIN','DRAW'):
                    p=min(d.BOARD-xx-o);following=family.advance(child,p)
                    assert d.cells(following['x'])==xx|{p};continuations+=1
            family.close();collect('extra_fourth:'+','.join(map(str,sorted(x))))
        family.pin_check()
        loaded=loaded_bound(pins)
    family.close();assert runtime.state()==before
    plays=[];peaks=[]
    # Each large continuing source runs in a fresh process. Every result is
    # generated in this invocation and bound to the same complete input map.
    with tempfile.TemporaryDirectory(prefix='old_fourth_fixtures_') as temp:
        for index in range(len(fixture_prefixes())):
            path=Path(temp)/f'phase{index}.json'
            call=subprocess.run([sys.executable,'-B',str(Path(__file__).resolve()),
                '--fixture',str(index),'--output',str(path)],capture_output=True,text=True,timeout=300)
            assert call.returncode==0,('Fixture failed',index,call.stdout,call.stderr)
            phase=s.read(path)
            assert phase['phase']=='fresh_fullplay' and phase['fixture_index']==index
            assert phase['complete_fourth_interfaces'] is False and phase['runtime_restored'] is True
            assert phase['proof_inputs']==pins
            assert phase['performance']['peak_rss_kib']<=384*1024
            peaks.append(phase['performance']['peak_rss_kib']);plays.append(phase['result'])
            loaded.update(phase['loaded_repository_modules']);collect('completed_fixture:'+str(index))
    family.pin_check();assert runtime.state()==before
    assert starts==7140 and fifths==702
    assert all(d.meta(d.ROOT/n)==pin for n,pin in pins.items())
    report={'format':s.FORMAT,'complete_fourth_interfaces':True,'unresolved':[],
            'geometry':geometry,'actual_fourth_starts':starts,'extra_fifth_calls':fifths,
            'immediate_continuing_calls':continuations,'fullplays':plays,'fresh_fixture_subprocesses':11,
            'complete_existing_source_theorems_are_explicit_premises':True,
            'source_archives_replayed_here':False,'runtime_restored':True,
            'loaded_repository_python_inputs_bound':True,'loaded_repository_python_modules':len(loaded),
            'complete_second_claimed':False,'empty_board_claimed':False,'proof_inputs':pins}
    return report,{'seconds':time.monotonic()-started,
                   'peak_rss_kib':max([resource.getrusage(resource.RUSAGE_SELF).ru_maxrss,*peaks])}

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--geometry-only',action='store_true')
    p.add_argument('--output',type=Path,default=HERE/'old_fourths_verified.json')
    p.add_argument('--fixture',type=int,choices=range(11));a=p.parse_args()
    if a.geometry_only:
        data=s.geometry();atomic(HERE/'old_fourths_geometry.json',data);print(json.dumps(data),flush=True)
    else:
        assert not a.output.exists()
        if a.fixture is not None:
            report,performance=fixture(a.fixture);report['performance']=performance;atomic(a.output,report)
            raise SystemExit(0)
        report,performance=verify();atomic(a.output,report);atomic(HERE/'old_fourths_performance.json',performance)
        print(json.dumps({'complete_fourth_interfaces':True,'receipt':str(a.output),'performance':performance}),flush=True)
