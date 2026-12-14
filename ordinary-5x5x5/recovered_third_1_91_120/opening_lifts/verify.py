"""Fresh actual opening-interface proof, with completed fifth sources as premises."""
if not __debug__:
    raise RuntimeError('Assertions required')
import argparse
from collections import Counter
from copy import deepcopy
import gc
import json
from pathlib import Path
import random
import resource
import sys
import time

HERE=Path(__file__).resolve().parent
sys.path.insert(0,str(HERE.parent))
from opening_lifts import strategy as s
d=s.d
sys.path.insert(0,str(d.CASE))
from last4_early104_guards import runtime

def atomic(path,value):
    path=Path(path);path.parent.mkdir(parents=True,exist_ok=True)
    raw=d.encoded(value);tmp=path.with_name(path.name+'.next');tmp.write_bytes(raw);tmp.replace(path)

def verify():
    before=runtime.state();started=time.monotonic();geometry=d.geometry()
    assert s.read(HERE/'geometry.json')==geometry
    groups={name:[] for name in d.PROVIDERS};calls=0;continuations=0;plays=[]
    family=s._SourceBoundFamily();pins=family.proof_inputs();root=family.start()
    for p in sorted(d.BOARD-d.P-d.O3):
        node=family.advance(root,p);x,o=s.shape(node)
        assert x==d.P|{p} and node['reply']==(124 if p==0 else 0)
        for xp in sorted(d.BOARD-x-o):
            name,_,_=d.binding(x,xp);groups[name].append((node,xp))
    with runtime.bounded_runtime():
        for name in d.PROVIDERS:
            provider=family.provider(name);seen={}
            for node,xp in groups[name]:
                old=deepcopy(node);child=family.advance(node,xp)
                assert node==old and child['provider']==name
                x,o=s.shape(child);q=child['reply']
                assert x==d.cells(node['x'])|{xp} and o==d.cells(node['o'])|{q}
                key=tuple(child['x']);previous=seen.setdefault(key,child)
                assert child==previous
                calls+=1
            assert {frozenset(x) for x in seen}==d.fifth_domain(name)
            # Exercise each distinct source-entry wrapper once beyond O5.
            for node in seen.values():
                x,o=s.shape(node);xp=min(d.BOARD-x-o)
                q,inner=provider.step(deepcopy(node['inner']),xp)
                actual=family.advance(node,xp)
                assert actual==family.adopt(name,q,inner)
                continuations+=1
            samples=list(seen.values())
            for seed in (11,38,97):
                rng=random.Random(seed);node=deepcopy(samples[rng.randrange(len(samples))]);steps=0
                while node['kind'] not in ('OWIN','DRAW'):
                    x,o=s.shape(node);free=sorted(d.BOARD-x-o)
                    forcing=sorted(d.holes(o,x));xp=forcing[0] if forcing else rng.choice(free)
                    node=family.advance(node,xp);steps+=1;assert steps<=60
                plays.append({'provider':name,'seed':seed,'terminal':node['kind'],'steps':steps})
            family.close()
            # Loop locals otherwise retain the preceding family's large tables
            # while the next source provider is constructed.
            del provider,seen,samples,node,child,actual,inner,previous
            gc.collect();runtime.collect_and_check()
        family.pin_check()
        loaded={str(Path(m.__file__).resolve().relative_to(d.ROOT)) for m in tuple(sys.modules.values())
                if getattr(m,'__file__',None) and Path(m.__file__).resolve().is_relative_to(d.ROOT)
                and Path(m.__file__).suffix=='.py'}
        assert loaded<=set(pins),('Unpinned loaded repository modules',sorted(loaded-set(pins)))
    family.close();assert runtime.state()==before
    assert calls==13923 and continuations==7020
    assert all(d.meta(d.ROOT/n)==pin for n,pin in pins.items())
    report={'format':s.FORMAT,'complete_third':True,'unresolved':[],
            'root_x3':sorted(d.P),'before_o2':sorted(d.O2),'actual_O3':31,'geometry':geometry,
            'actual_fifth_entry_calls':calls,'distinct_source_next_reply_wrappers':continuations,
            'fullplays':plays,'all_fifth_sources_complete':True,'source_archives_replayed_here':False,
            'opaque_source_states_preserved':True,'actual_OWIN_only':True,'runtime_restored':True,
            'loaded_repository_python_inputs_bound':True,'loaded_repository_python_modules':len(loaded),
            'empty_board_claimed':False,'uniform_early_handoff_round_claimed':False,
            'concrete_sources_formalized_in_Lean':False,'proof_inputs':pins}
    return report,{'seconds':time.monotonic()-started,'peak_rss_kib':resource.getrusage(resource.RUSAGE_SELF).ru_maxrss}

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--output',type=Path,default=HERE/'verified.json')
    p.add_argument('--performance',type=Path,default=HERE/'performance.json');a=p.parse_args()
    assert not a.output.exists()
    report,performance=verify();atomic(a.output,report);atomic(a.performance,performance)
    print(json.dumps({'complete_third':True,'receipt':str(a.output),'performance':performance}),flush=True)
