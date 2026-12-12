#!/usr/bin/env python3
"""Exhaustive outer bindings to complete ordinary children, plus full plays."""
if not __debug__:
    raise RuntimeError('Assertions must remain enabled')
from collections import Counter
import argparse
import gc
import hashlib
from pathlib import Path
import random
import resource
import subprocess
import sys
import tempfile
import time
HERE=Path(__file__).resolve().parent
ROOT=next(p for p in HERE.parents if (p/'ordinary-5x5x5/FiveCube/Board.lean').is_file())
sys.path.insert(0,str(ROOT))
from exploration.recovered_second_frontier001.b30.root_opening30 import strategy as s
d=s.d

# Prefixes cover each ordinary provider and both orientations of the collision.
FIXTURES=((93,10,11,12),(10,124,11,12),(124,10,4),(93,124,10),(124,93,43),
          (0,10),(0,33),(0,91),
          (93,33,10),(93,91,10))


def loaded_inputs():
    result=set()
    for module in tuple(sys.modules.values()):
        name=getattr(module,'__file__',None)
        if not name:continue
        p=Path(name).resolve()
        if p.suffix=='.py' and p.is_relative_to(ROOT):result.add(str(p.relative_to(ROOT)))
    return result


def geometry():
    rows=[];counts=Counter();distinct={1:set(),2:set(),3:set()}
    for a in sorted(d.THIRDS):
        x3=d.X2|{a};q3=4 if a==0 else 0;o3=d.O2|{q3}
        assert q3 not in x3|d.O2
        for b in sorted(d.BOARD-x3-o3):
            x=x3|{b}
            if a==0:q4,code,canonical=(91 if b==33 else 33),4,x
            else:
                name,motion,q4=d.fourth_route(x)
                code=3 if name=='collision' else 1 if motion=='identity' else 2
                canonical=d.image(x,motion);distinct[code].add(tuple(sorted(x)))
                if name=='normal':
                    assert d.X2<=canonical and not canonical&d.NORMAL_O4
                    assert d.image(o3|{q4},motion)==d.NORMAL_O4
            assert q4 in d.BOARD-x-o3 and not d.won(x) and not d.holes(x,o3|{q4})
            rows.append([a,b,q3,q4,code,*sorted(canonical)]);counts[code]+=1
    assert dict(counts)=={4:119,1:14042,2:236,3:2}
    assert {k:len(v) for k,v in distinct.items()}=={1:7021,2:118,3:1}
    with tempfile.TemporaryDirectory(prefix='second30-geometry-') as work:
        binary=Path(work)/'geometry';output=Path(work)/'native.json'
        subprocess.run(['g++','-O2','-std=c++17',str(HERE/'geometry_check.cpp'),'-o',str(binary)],
                       check=True,timeout=60,cwd=ROOT)
        with output.open('w') as stream:subprocess.run([str(binary)],stdout=stream,check=True,timeout=60)
        native=d.read(output)
    assert native=={'lines':109,'thirds':121,'fourths':14399,'rows':rows}
    report={'format':'SECOND30-PREFIX-GEOMETRY-V1','conditional_geometry_only':True,
            'complete_second_position':False,'thirds':121,'fourths':14399,
            'history_counts':{'normal':14042,'normal_transported':236,'collision':2,'early0':119},
            'distinct_nonzero_fourths':{'normal':7021,'normal_transported':118,'collision':1},
            'all_109_lines_preserved':True,'native_python_rows_equal':True,
            'row_sha256':hashlib.sha256(d.encoded(rows)).hexdigest(),
            'proof_inputs':s.code_inputs()}
    return rows,report


def census(family,rows):
    root=family.start();thirds={};actual={};third_count=0
    for a in sorted(d.THIRDS-{0}):
        node=family.advance(root,a)
        assert s.shape(node)==(d.X2|{a},d.O3) and node['kind']=='fourth' and node['reply']==0
        thirds[a]=node;third_count+=1
    for code,name,motion in ((1,'normal','identity'),(2,'normal','M52'),(3,'collision','identity')):
        for row in rows:
            a,b,q3,q4,route,*canonical=row
            if route!=code:continue
            node=family.advance(thirds[a],b)
            x,o=s.shape(node)
            assert x==d.X2|{a,b} and o==d.O3|{q4} and node['reply']==q4
            assert node['kind']=='delegate' and node['source']==name and node['transport']==motion
            assert node['inner']['x']==canonical
            if name=='normal':
                assert node['inner']==family.provider(name).after_four(canonical)
            else:assert node['inner']==family.provider(name).start(x)[1]
            actual[a,b]=[a,b,q3,node['reply'],route,*node['inner']['x']]
        print(d.encoded({'phase':'fourth_bindings','route':code,'actual_calls':sum(r[4]==code for r in rows)}).decode().strip(),flush=True)
    early=family.advance(root,0);third_count+=1
    assert early['source']=='early0' and early['transport']=='identity' and early['reply']==4
    assert s.shape(early)==(d.X2|{0},d.O2|{4})
    for row in rows:
        a,b,q3,q4,route,*canonical=row
        if route!=4:continue
        node=family.advance(early,b);x,o=s.shape(node)
        assert node['source']=='early0' and node['transport']=='identity' and node['reply']==q4
        assert x==d.X2|{0,b} and o==d.O2|{4,q4} and node['inner']['x']==canonical
        actual[a,b]=[a,b,q3,node['reply'],route,*node['inner']['x']]
    actual_rows=[actual[key] for key in sorted(actual)]
    assert actual_rows==rows and third_count==121
    family.pin_check();family.close()
    return {'third_entry_bindings':121,'fourth_interface_bindings':14399,
            'distinct_normal_fourths':7021,'distinct_transported_fourths':118,
            'distinct_collision_fourths':1,'early0_fourth_bindings':119,
            'actual_binding_sha256':hashlib.sha256(d.encoded(actual_rows)).hexdigest()}


def fullplay(index):
    family=s._SourceBoundFamily();pins=dict(family.inputs);node=family.start()
    rng=random.Random(30031+index);prefix=FIXTURES[index]
    providers=set();transports=set();steps=0
    while node['kind'] not in ('OWIN','DRAW'):
        x,o=s.shape(node);legal=d.BOARD-x-o;assert legal
        if steps<len(prefix):
            xp=prefix[steps];assert xp in legal,('Illegal fixture',index,steps,xp,node)
        else:
            threats=d.holes(o,x)&legal
            xp=rng.choice(sorted(threats or legal))
        node=family.advance(node,xp)
        if node['kind']=='delegate':providers.add(node['source']);transports.add(node['transport'])
        steps+=1;assert steps<=61
    assert steps>=len(prefix)
    family.pin_check();loaded=loaded_inputs();assert loaded<=pins.keys(),sorted(loaded-pins.keys())
    family.close()
    return {'fixture':index,'prefix':list(prefix),'steps':steps,'terminal':node['kind'],
            'providers':sorted(providers),'transports':sorted(transports),
            'proof_inputs':pins,'loaded_modules':sorted(loaded)}


def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--geometry-only',action='store_true')
    parser.add_argument('--fixture',type=int,choices=range(len(FIXTURES)))
    parser.add_argument('--report',type=Path)
    args=parser.parse_args();started=time.monotonic()
    resource.setrlimit(resource.RLIMIT_AS,(768<<20,768<<20))
    if args.fixture is not None:
        assert args.report is not None
        args.report.write_bytes(d.encoded(fullplay(args.fixture)));return
    rows,geom=geometry()
    if args.geometry_only:
        assert args.report is not None
        args.report.write_bytes(d.encoded(geom))
        print(d.encoded({'geometry_only':True,'seconds':time.monotonic()-started}).decode().strip());return
    family=s._SourceBoundFamily();pins=dict(family.inputs)
    counts=census(family,rows);loaded=loaded_inputs();del family;gc.collect()
    plays=[]
    with tempfile.TemporaryDirectory(prefix='second30-full-') as work:
        for i in range(len(FIXTURES)):
            output=Path(work)/(str(i)+'.json')
            with (Path(work)/(str(i)+'.log')).open('w') as log:
                subprocess.run([sys.executable,'-B','-u',str(HERE/'verify.py'),'--fixture',str(i),'--report',str(output)],
                               stdout=log,check=True,timeout=1200,cwd=ROOT)
            phase=d.read(output);assert phase['proof_inputs']==pins;loaded.update(phase['loaded_modules'])
            plays.append({k:v for k,v in phase.items() if k not in ('proof_inputs','loaded_modules')})
            print(d.encoded({'phase':'fresh_fullplay','result':plays[-1]}).decode().strip(),flush=True)
    assert {p for play in plays for p in play['providers']}==set(s.MODULES)
    assert {m for play in plays for m in play['transports']}==set(d.TRANSPORTS)
    assert any(play['terminal']=='DRAW' for play in plays)
    assert loaded<=pins.keys(),sorted(loaded-pins.keys())
    assert pins==s.input_pins()
    report={'format':s.FORMAT,'complete_second_position':True,
            'root_X2':sorted(d.X2),'root_O2':sorted(d.O2),**counts,
            'geometry':{k:v for k,v in geom.items() if k!='proof_inputs'},
            'all_source_contracts_complete':True,'source_contracts':s.source_contracts(),'unresolved':[],
            'all_ordered_entry_bindings_checked':True,'opaque_inner_policies_preserved':True,
            'actual_OWIN_only':True,'full_board_DRAW_only':True,'full_board_DRAW_branch_tested':True,
            'fresh_fixture_subprocesses':len(plays),'fullplays':plays,
            'loaded_repository_python_inputs_bound':True,'loaded_repository_python_modules':len(loaded),
            'complete_first_position_claimed':False,'empty_board_claimed':False,
            'uniform_early_handoff_round_claimed':False,'proof_inputs':pins}
    target=args.report or HERE/'verified.json';target.write_bytes(d.encoded(report))
    peak=max(resource.getrusage(resource.RUSAGE_SELF).ru_maxrss,resource.getrusage(resource.RUSAGE_CHILDREN).ru_maxrss)
    print(d.encoded({'complete_second_position':True,'receipt':str(target),'seconds':time.monotonic()-started,
                    'peak_rss_kib':peak}).decode().strip(),flush=True)


if __name__=='__main__':main()
