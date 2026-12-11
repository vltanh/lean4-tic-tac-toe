"""Fresh ordinary second-position composition and exact coordinate transports."""
if not __debug__:
    raise RuntimeError('Assertions required')
import argparse
from copy import deepcopy
import gc
import json
from pathlib import Path
import random
import resource
import subprocess
import sys
import tempfile
import time

HERE=Path(__file__).resolve().parent
sys.path.insert(0,str(HERE.parent))
from opening_lifts import second as s
d=s.d
sys.path.insert(0,str(d.CASE))
from last4_early104_guards import runtime

def atomic(path,value):
    path=Path(path);raw=d.encoded(value);tmp=path.with_name(path.name+'.next');tmp.write_bytes(raw);tmp.replace(path)

def collect(label):
    gc.collect();rss=runtime.current_rss();peak=resource.getrusage(resource.RUSAGE_SELF).ru_maxrss
    assert rss<=384*1024 and peak<=384*1024,(label,rss,peak)
    print(json.dumps({'phase':label,'current_rss_kib':rss,'peak_rss_kib':peak}),flush=True)

PREFIXES=((91,0),(91,124),(91,10),(0,4),(20,0),(10,8))

def loaded_bound(pins):
    loaded={str(Path(m.__file__).resolve().relative_to(d.ROOT)) for m in tuple(sys.modules.values())
            if getattr(m,'__file__',None) and Path(m.__file__).resolve().is_relative_to(d.ROOT)
            and Path(m.__file__).suffix=='.py'}
    assert loaded<=set(pins),('Unpinned repository modules',sorted(loaded-set(pins)))
    return loaded

def transported(left,right):
    m=s.MAPPINGS[1]
    assert right['x']==sorted(s.image(d.cells(left['x']),m))
    assert right['o']==sorted(s.image(d.cells(left['o']),m))
    assert right['reply']==(None if left['reply'] is None else m[left['reply']])
    assert right['kind']==left['kind']
    if 'inner' in left:assert right['inner']==left['inner'] and right['source']==left['source']

def fixture(index):
    before=runtime.state();started=time.monotonic();path=PREFIXES[index]
    with runtime.bounded_runtime():
        family=s._SourceBoundFamily();pins=family.proof_inputs()
        left,right=(family.start(root) for root in s.ROOTS);transported(left,right)
        for p in path:
            left=family.advance(left,p);right=family.advance(right,s.MAPPINGS[1][p]);transported(left,right)
        rng=random.Random(4901+index);steps=0
        while left['kind'] not in ('OWIN','DRAW'):
            x,o=s.shape(left);forced=sorted(d.holes(o,x))
            xp=forced[0] if forced else rng.choice(sorted(d.BOARD-x-o))
            left=family.advance(left,xp);right=family.advance(right,s.MAPPINGS[1][xp])
            transported(left,right);steps+=1;assert steps<=61
        family.pin_check();loaded=loaded_bound(pins);family.close();collect('paired_fixture:'+str(index))
    assert runtime.state()==before and all(d.meta(d.ROOT/n)==pin for n,pin in pins.items())
    return {'phase':'fresh_paired_fullplay','complete_second_positions':False,'fixture_index':index,
            'result':{'canonical_prefix':list(path),'terminal':left['kind'],'steps':steps,
                      'both_physical_orientations_checked':True},
            'proof_inputs':pins,'loaded_repository_modules':sorted(loaded),'runtime_restored':True},\
           {'seconds':time.monotonic()-started,'peak_rss_kib':resource.getrusage(resource.RUSAGE_SELF).ru_maxrss}

def verify():
    before=runtime.state();started=time.monotonic();geometry=s.geometry()
    assert s.third.read(HERE/'second_geometry.json')==geometry
    family=s._SourceBoundFamily();pins=family.proof_inputs();thirds=fourths=0
    groups={'old':[],'third31':[]};plays=[]
    with runtime.bounded_runtime():
        for i,root in enumerate(s.ROOTS):
            node=family.start(root);assert node['reply']==s.REPLIES[i]
            for xp in sorted(d.BOARD-root-d.cells(node['o'])):
                saved=deepcopy(node);child=family.advance(node,xp);assert node==saved
                x,o=s.shape(child);cx=s.image(x,s.INVERSES[i])
                expected='third31' if cx==d.P else 'old'
                assert child['source']==expected
                assert child['reply']==s.MAPPINGS[i][31 if expected=='third31' else 91]
                groups[expected].append(child);thirds+=1
        for name in ('old','third31'):
            provider=family.provider(name)
            for node in groups[name]:
                i=node['orientation'];x,o=s.shape(node)
                for xp in sorted(d.BOARD-x-o):
                    cx=s.image(x|{xp},s.INVERSES[i]);cp=s.INVERSES[i][xp]
                    expected=provider.start(cx) if name=='old' else provider.advance(deepcopy(node['inner']),cp)
                    child=family.advance(node,xp)
                    assert child['inner']==expected and child==family.wrap(name,expected,i)
                    fourths+=1
            family.close();collect('fourth_interfaces:'+name)
        family.pin_check()
        loaded=loaded_bound(pins)
    family.close();assert runtime.state()==before
    peaks=[]
    with tempfile.TemporaryDirectory(prefix='second120_fixtures_') as temp:
        for index in range(len(PREFIXES)):
            path=Path(temp)/f'phase{index}.json'
            call=subprocess.run([sys.executable,'-B',str(Path(__file__).resolve()),
                '--fixture',str(index),'--output',str(path)],capture_output=True,text=True,timeout=300)
            assert call.returncode==0,('Paired fixture failed',index,call.stdout,call.stderr)
            phase=s.third.read(path)
            assert phase['phase']=='fresh_paired_fullplay' and phase['fixture_index']==index
            assert phase['complete_second_positions'] is False and phase['runtime_restored'] is True
            assert phase['proof_inputs']==pins and phase['performance']['peak_rss_kib']<=384*1024
            peaks.append(phase['performance']['peak_rss_kib']);plays.append(phase['result'])
            loaded.update(phase['loaded_repository_modules']);collect('completed_paired_fixture:'+str(index))
    family.pin_check();assert runtime.state()==before
    assert thirds==242 and fourths==28798
    assert all(d.meta(d.ROOT/n)==pin for n,pin in pins.items())
    report={'format':s.FORMAT,'complete_second_positions':True,'unresolved':[],
            'geometry':geometry,'third_entry_bindings':thirds,'fourth_interface_bindings':fourths,
            'all_third_sources_complete':True,'opaque_inner_policies_preserved':True,'fullplays':plays,
            'fresh_fixture_subprocesses':6,
            'actual_OWIN_only':True,'runtime_restored':True,'loaded_repository_python_inputs_bound':True,
            'loaded_repository_python_modules':len(loaded),'complete_first_position_claimed':False,
            'empty_board_claimed':False,'uniform_early_handoff_round_claimed':False,
            'known_second_choices':[0,4,37,57,67,87,120,121,124],'proof_inputs':pins}
    return report,{'seconds':time.monotonic()-started,
                   'peak_rss_kib':max([resource.getrusage(resource.RUSAGE_SELF).ru_maxrss,*peaks])}

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--geometry-only',action='store_true')
    p.add_argument('--output',type=Path,default=HERE/'second_verified.json')
    p.add_argument('--fixture',type=int,choices=range(6));a=p.parse_args()
    if a.geometry_only:
        data=s.geometry();atomic(HERE/'second_geometry.json',data);print(json.dumps(data),flush=True)
    else:
        assert not a.output.exists()
        if a.fixture is not None:
            report,performance=fixture(a.fixture);report['performance']=performance;atomic(a.output,report)
            raise SystemExit(0)
        report,performance=verify();atomic(a.output,report);atomic(HERE/'second_performance.json',performance)
        print(json.dumps({'complete_second_positions':True,'receipt':str(a.output),'performance':performance}),flush=True)
