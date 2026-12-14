"""Independent M12 census and actual transport gate; no source archive replay."""
if not __debug__:
    raise RuntimeError('Assertions must remain enabled')
from collections import Counter
from copy import deepcopy
from itertools import combinations
from pathlib import Path
import argparse
import gc
import hashlib
import importlib
import os
import random
import resource
import subprocess
import sys
import tempfile
import time
if __package__:from . import source as s
else:import source as s
d=s.d

# These are explicit parent input sequences, transformed only at the boundary.
PARENT_FIXTURES=((93,10,11,12),(10,124,11,12),(124,10,4),(93,124,10),(124,93,43),
                (0,10),(0,33),(0,91),(93,33,10),(93,91,10))
BASE_FIXTURES=(0,1,3,5,6,7)


def emit(phase,**fields):print(d.encoded({'phase':phase,**fields}).decode().strip(),flush=True)


def independent_lines():
    lines=set();xyz=[(p//25,p//5%5,p%5) for p in range(125)]
    for a,b in combinations(range(125),2):
        delta=[xyz[b][j]-xyz[a][j] for j in range(3)]
        if all(q in (-4,0,4) for q in delta):
            lines.add(frozenset(sum((xyz[a][j]+k*delta[j]//4)*(25,5,1)[j]
                                    for j in range(3)) for k in range(5)))
    assert len(lines)==109 and lines==set(d.LINES)
    return lines


def geometry():
    lines=independent_lines();mapping=d.M
    assert len(set(mapping))==125 and all(mapping[mapping[p]]==p for p in range(125))
    assert {frozenset(mapping[p] for p in line) for line in lines}==lines
    assert mapping[1]==1 and mapping[62]==62 and mapping[30]==94 and mapping[31]==91
    assert d.image(d.PARENT_X2)==d.X2 and d.image(d.PARENT_O2)==d.O2
    rows=[];counts=Counter();thirds=[]
    for a in sorted(d.THIRDS):
        ca=mapping[a];cq3=4 if ca==0 else 0;q3=mapping[cq3]
        x3=d.X2|{a};o3=d.O2|{q3}
        assert q3 in d.BOARD-x3-d.O2 and d.image(x3)==d.PARENT_X2|{ca}
        assert d.image(o3)==d.PARENT_O2|{cq3}
        thirds.append([a,ca,q3,cq3])
        for b in sorted(d.BOARD-x3-o3):
            cb=mapping[b];qq,cq4,provider,motion=d.parent_prefix(ca,cb)
            assert qq==cq3;q4=mapping[cq4];x4=x3|{b};o4=o3|{q4}
            assert q4 in d.BOARD-x4-o3 and d.image(x4)==d.PARENT_X2|{ca,cb}
            assert d.image(o4)==d.PARENT_O2|{cq3,cq4}
            assert not any(line<=x4 or line<=o4 for line in lines)
            assert not d.holes(x4,o4)
            rows.append([a,b,q3,q4,ca,cb,provider,motion])
            counts[provider+'_'+motion]+=1
    assert len(thirds)==121 and len(rows)==14399
    assert dict(counts)=={'early0_identity':119,'normal_identity':14042,'normal_M52':236,'collision_identity':2}
    report={'format':'SECOND94-M12-CONDITIONAL-GEOMETRY-V1','conditional_geometry_only':True,
            'complete_second_position':False,'root_X2':sorted(d.X2),'root_O2':sorted(d.O2),
            'first_X_and_O_fixed':[1,62],'motion':list(mapping),'motion_involution':True,
            'all_109_lines_preserved':True,'thirds':121,'fourths':14399,
            'fourth_route_counts':dict(sorted(counts.items())),
            'third_binding_sha256':hashlib.sha256(d.encoded(thirds)).hexdigest(),
            'fourth_binding_sha256':hashlib.sha256(d.encoded(rows)).hexdigest(),
            'source_completion_inferred':False,'fixed_O2_33_62_third_inventory_enlarged':False,
            'proof_inputs':s.code_inputs()}
    return rows,report


def loaded_inputs():
    paths=set()
    for module in tuple(sys.modules.values()):
        name=getattr(module,'__file__',None)
        if not name:continue
        path=Path(name).resolve()
        if path.suffix=='.py' and path.is_relative_to(d.ROOT):paths.add(str(path.relative_to(d.ROOT)))
    return paths


def check_transition(before,xp,after):
    x,o=s.shape(before);xx,oo=s.shape(after)
    assert xp in d.BOARD-x-o and xx==x|{xp} and not d.won(xx)
    q=after['reply']
    if q is None:assert after['kind']=='DRAW' and oo==o and xx|oo==d.BOARD
    else:
        assert q in d.BOARD-xx-o and oo==o|{q}
        assert after['kind']=='OWIN' or not d.holes(xx,oo)


def bindings(family,rows):
    start=family.start();assert start==s.wrap(family.parent.start())
    third_nodes={};digest=hashlib.sha256()
    for a in sorted(d.THIRDS):
        before=deepcopy(start);expected=family.parent.advance(start['inner'],d.M[a])
        child=family.advance(start,a);check_transition(start,a,child)
        assert start==before and child==s.wrap(expected) and child['inner']==expected
        assert child['reply']==d.M[4 if d.M[a]==0 else 0]
        third_nodes[a]=child;digest.update(d.encoded(['third',a,child]))
    actual={}
    # Keep the three parent providers contiguous; this affects no policy.
    for row in sorted(rows,key=lambda r:(r[6],r[7],r[0],r[1])):
        a,b,q3,q4,ca,cb,name,motion=row;before=third_nodes[a]
        snapshot=deepcopy(before);expected=family.parent.advance(before['inner'],cb)
        child=family.advance(before,b);check_transition(before,b,child)
        assert before==snapshot and child==s.wrap(expected) and child['inner']==expected
        assert child['reply']==q4 and before['reply']==q3
        assert expected['kind']=='delegate' and expected['source']==name and expected['transport']==motion
        actual[a,b]=row;digest.update(d.encoded(['fourth',a,b,child]))
    assert [actual[k] for k in sorted(actual)]==rows and len(third_nodes)==121 and len(actual)==14399
    family.pin_check()
    return {'third_entry_bindings':121,'fourth_interface_bindings':14399,
            'all_parent_payloads_exactly_equal':True,'actual_binding_sha256':digest.hexdigest()}


def resources():
    collected=gc.collect();path=Path('/proc/self/status')
    if path.is_file():rss=next(int(line.split()[1]) for line in path.read_text().splitlines() if line.startswith('VmRSS:'))
    else:rss=resource.getrusage(resource.RUSAGE_SELF).ru_maxrss
    assert rss<=384*1024,('Combined transport RSS budget exceeded',rss)
    return {'current_rss_kib':rss,'cyclic_objects_collected':collected}


def paired_fullplay(index):
    family=s._ParentBoundFamily();pins=dict(family.inputs)
    sys.path.insert(0,str(d.CASE))
    runtime=importlib.import_module('last4_early104_guards.runtime')
    saved=runtime.state();digest=hashlib.sha256();providers=set();transports=set();steps=0
    parent_record=family.parent.receipt['fullplays'][index]
    assert parent_record['fixture']==index and tuple(parent_record['prefix'])==PARENT_FIXTURES[index]
    rng=random.Random(30031+index);prefix=PARENT_FIXTURES[index]
    try:
        with runtime.bounded_runtime():
            state=family.start();expected=family.parent.start();assert state==s.wrap(expected)
            while state['kind']=='transport':
                cx,co=s.parent.shape(expected);free=d.BOARD-cx-co;assert free
                if steps<len(prefix):cxp=prefix[steps];assert cxp in free
                else:cxp=rng.choice(sorted((d.holes(co,cx)&free) or free))
                xp=d.M[cxp];before=deepcopy(state)
                expected=family.parent.advance(expected,cxp)
                child=family.advance(state,xp);check_transition(state,xp,child)
                assert state==before and child==s.wrap(expected) and child['inner']==expected
                if expected['kind']=='delegate':providers.add(expected['source']);transports.add(expected['transport'])
                digest.update(d.encoded([xp,child['reply'],cxp,expected['reply'],child]))
                state=child;steps+=1;assert steps<=61
                if steps%16==0:resources()
            assert steps>=len(prefix)
            x,o=s.shape(state)
            assert state['kind']=='OWIN' and d.won(o) or state['kind']=='DRAW' and x|o==d.BOARD
            assert state['kind']==parent_record['terminal'] and steps==parent_record['steps']
            assert sorted(providers)==parent_record['providers'] and sorted(transports)==parent_record['transports']
            family.pin_check();loaded=loaded_inputs();assert loaded<=pins.keys(),sorted(loaded-pins.keys())
            family.close();resources()
    finally:
        family.close();assert runtime.state()==saved
    assert s.input_pins()==pins
    return {'fixture':index,'parent_prefix':list(prefix),'actual_prefix':[d.M[p] for p in prefix],
            'steps':steps,'terminal':state['kind'],'parent_and_actual_terminal_equal':True,
            'final_X':len(x),'final_O':len(o),'providers':sorted(providers),'transports':sorted(transports),
            'exact_paired_trace_sha256':digest.hexdigest(),'runtime_restored':True,
            'proof_inputs':pins,'loaded_repository_python_inputs':sorted(loaded)}


def full_gate():
    started=time.monotonic();family=s._ParentBoundFamily();pins=dict(family.inputs)
    rows,geom=geometry();counts=bindings(family,rows);parent_receipt=family.parent.receipt
    wanted=set(BASE_FIXTURES)
    wanted.add(next(i for i,p in enumerate(parent_receipt['fullplays']) if p['terminal']=='DRAW'))
    loaded=loaded_inputs();family.close();del family;resources()
    plays=[]
    with tempfile.TemporaryDirectory(prefix='second94-paired-') as work:
        for index in sorted(wanted):
            output=Path(work)/(str(index)+'.json')
            subprocess.run([sys.executable,'-B','-u',str(d.HERE/'verify.py'),'--fixture',str(index),
                            '--report',str(output)],cwd=d.ROOT,check=True,timeout=1200)
            result=d.read(output);assert result['proof_inputs']==pins
            loaded.update(result['loaded_repository_python_inputs'])
            plays.append({k:v for k,v in result.items() if k not in ('proof_inputs','loaded_repository_python_inputs')})
            emit('paired_fullplay',fixture=index,terminal=result['terminal'],steps=result['steps'])
    assert any(p['terminal']=='DRAW' for p in plays)
    assert {name for p in plays for name in p['providers']}=={'normal','collision','early0'}
    assert {name for p in plays for name in p['transports']}=={'identity','M52'}
    assert all(p['runtime_restored'] for p in plays) and s.input_pins()==pins
    assert loaded<=pins.keys(),sorted(loaded-pins.keys())
    report={'format':s.FORMAT,'complete_second_position':True,'root_X2':sorted(d.X2),
            'root_O2':sorted(d.O2),'actual_O2':91,'parent_root_X2':sorted(d.PARENT_X2),
            'parent_root_O2':sorted(d.PARENT_O2),'parent_complete_second_position':True,
            'geometry':{k:v for k,v in geom.items() if k!='proof_inputs'},**counts,
            'all_109_lines_preserved':True,'motion_involution':True,
            'opaque_parent_states_preserved':True,'actual_OWIN_only':True,
            'full_board_DRAW_only':True,'full_board_DRAW_played':True,
            'paired_fullplays':len(plays),'fullplays':plays,'runtime_restored':True,
            'loaded_repository_python_inputs_bound':True,'loaded_repository_python_inputs':sorted(loaded),
            'source_archives_replayed':False,'unresolved':[],
            'fixed_O2_33_62_third_inventory_enlarged':False,
            'complete_first_position_claimed':False,'empty_board_claimed':False,
            'uniform_early_handoff_round_claimed':False,'proof_inputs':pins}
    performance={'seconds':time.monotonic()-started,'peak_rss_kib':max(
        resource.getrusage(resource.RUSAGE_SELF).ru_maxrss,resource.getrusage(resource.RUSAGE_CHILDREN).ru_maxrss)}
    return report,performance


def install(path,report):
    path=Path(path).resolve();raw=d.encoded(report)
    assert path not in {(d.ROOT/name).resolve() for name in report.get('proof_inputs',{})}
    if path.exists():assert path.read_bytes()==raw,'Existing receipt differs'
    else:
        path.parent.mkdir(parents=True,exist_ok=True);tmp=path.with_name(path.name+'.next')
        with tmp.open('xb') as stream:assert stream.write(raw)==len(raw);stream.flush();os.fsync(stream.fileno())
        tmp.replace(path)
    return hashlib.sha256(raw).hexdigest()


if __name__=='__main__':
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument('--geometry-only',action='store_true')
    p.add_argument('--fixture',type=int,choices=range(len(PARENT_FIXTURES)))
    p.add_argument('--report',type=Path)
    args=p.parse_args();assert not (args.geometry_only and args.fixture is not None)
    resource.setrlimit(resource.RLIMIT_AS,(768<<20,768<<20))
    if args.geometry_only:
        _,report=geometry();target=args.report or d.HERE/'conditional_geometry.json'
        assert target.name!='verified.json'
        if not (d.HERE/'verified.json').exists():
            try:s.Family()
            except s.MissingSourceContract:report['missing_own_receipt_rejected']=True
            else:raise AssertionError('Incomplete default accepted')
        emit('conditional_geometry',sha256=install(target,report),thirds=121,fourths=14399)
    elif args.fixture is not None:
        assert args.report is not None and args.report.name!='verified.json'
        install(args.report,paired_fullplay(args.fixture))
    else:
        report,performance=full_gate();target=args.report or d.HERE/'verified.json'
        sha=install(target,report)
        if target.resolve()==(d.HERE/'verified.json').resolve():assert s.completed_receipt()==report
        emit('complete',receipt_sha256=sha,**performance)
