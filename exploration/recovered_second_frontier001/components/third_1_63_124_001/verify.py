"""Fresh actual third/fourth transport gate; complete public source is a premise."""
if not __debug__:
    raise RuntimeError('Assertions required')
from collections import Counter
from copy import deepcopy
from itertools import product
from pathlib import Path
import argparse,gc,hashlib,json,resource,sys,time
if __package__:from . import source as s
else:import source as s
from last4_early104_guards import runtime
d=s.d

def independent_lines():
    result=set()
    for start in product(range(5),repeat=3):
        for step in product((-1,0,1),repeat=3):
            if any(step) and all(0<=start[j]+4*step[j]<5 for j in range(3)):
                result.add(frozenset(sum((start[j]+t*step[j])*(25,5,1)[j]
                    for j in range(3)) for t in range(5)))
    assert len(result)==109 and result==set(d.lines())
    return result
LINES=independent_lines()
def won(x):return any(line<=x for line in LINES)
def holes(x,o):return {next(iter(line-x)) for line in LINES if not line&o and len(line&x)==4}

def progress(stage,**counts):
    gc.collect();current=runtime.current_rss();peak=resource.getrusage(resource.RUSAGE_SELF).ru_maxrss
    assert current<=384*1024 and peak<=384*1024,(stage,current,peak)
    print(json.dumps({'stage':stage,'rss_kib':current,**counts},sort_keys=True),flush=True)

def loaded_inputs(pins):
    paths=set()
    for module in tuple(sys.modules.values()):
        name=getattr(module,'__file__',None)
        if not name:continue
        p=Path(name).resolve()
        if p.suffix=='.py' and p.is_relative_to(s.ROOT):
            key=str(p.relative_to(s.ROOT));assert key in pins and pins[key]==d.meta(p),key
            paths.add(key)
    assert paths
    return sorted(paths)

def validate(old,xp,q,new):
    x,o=d.cells(old['x']),d.cells(old['o']);xx=x|{xp}
    assert type(xp)is int and xp in s.BOARD-x-o
    assert not won(xx) and d.cells(new['x'])==xx
    assert new==s.wrap(new['payload'],False)
    if q is None:
        assert new['kind']=='DRAW' and xx|o==s.BOARD and len(xx)==63 and len(o)==62
        assert d.cells(new['o'])==o and not won(o)
    else:
        assert q in s.BOARD-xx-o and d.cells(new['o'])==o|{q}
        assert (new['kind']=='OWIN')==won(o|{q})
        if new['kind']!='OWIN':
            forced=holes(xx,o);assert len(forced)<=1 and (not forced or forced=={q})

def rejects(call):
    try:call()
    except (AssertionError,ValueError,TypeError,KeyError):return
    raise AssertionError('Invalid ordinary entry was accepted')

def run(bindings_only=False):
    started=time.monotonic();pins=s.input_pins();old=runtime.state()
    assert s.BASE==frozenset((1,63,124)) and s.BEFORE==frozenset((31,62))
    assert s.SOURCE_X==frozenset((1,63,120)) and s.SOURCE_BEFORE==frozenset((33,62))
    assert {s.image(line) for line in LINES}==LINES
    assert set(s.M)==s.BOARD and all(s.M[s.M[p]]==p for p in s.BOARD)
    assert s.image(s.SOURCE_X)==s.BASE and s.image(s.SOURCE_BEFORE|{91})==s.BEFORE|{93}
    assert s.M[91]==31 and s.M[33]==93 and s.M[120]==124 and s.M[1]==1 and s.M[63]==63
    missing_default_checked=False
    if not (s.HERE/'verified.json').is_file():
        try:s.Family()
        except s.MissingPriorContract:missing_default_checked=True
        else:raise AssertionError('Missing own receipt accepted')
    with runtime.bounded_runtime():
        f=s._SourceBoundFamily()
        try:
            loaded_inputs(pins)
            q,node=f.start(s.BASE,s.BEFORE)
            assert q==93 and node['payload']==f.family.start(s.SOURCE_X)
            assert node['payload']['reply']==91 and s.M[91]==31 and node['reply']==93
            assert d.cells(node['x'])==s.BASE and d.cells(node['o'])==s.BEFORE|{93}
            digest=hashlib.sha256();calls=0;counts=Counter();zero=[];bindings=[]
            for xp in sorted(s.BOARD-s.BASE-s.BEFORE-{q}):
                saved=deepcopy(node)
                cq,child=f.step(node,xp);validate(node,xp,cq,child)
                expected=f.family.advance(deepcopy(node['payload']),s.M[xp])
                assert child['payload']==expected and node==saved
                assert child['reply']==s.M[expected['reply']]
                counts[str(cq)]+=1
                if cq==0:zero.append(xp)
                row=[xp,cq,child['kind'],child['x'],child['o']]
                digest.update(d.encoded(row));bindings.append(row);calls+=1
            assert calls==119 and dict(counts)=={'4':118,'0':1} and zero==[4]
            progress('all_actual_X4_bindings',calls=calls,reply_counts=dict(counts))
            wrong=deepcopy(node);wrong['reply']=31
            tests=[
                lambda:f.start((1,63,120),s.BEFORE),
                lambda:f.start(s.BASE,(33,62)),
                lambda:f.start([1,63,124,124],s.BEFORE),
                lambda:f.step(node,63),lambda:f.step(node,93),
                lambda:f.step(node,True),lambda:f.step(wrong,4)]
            for test in tests:rejects(test)
            plays=[]
            if not bindings_only:
                fixtures=[('minimum',None,False),('maximum',None,True),
                          ('legacy_fourth',4,False),('owned124_child',120,True)]
                for label,first,descending in fixtures:
                    f.close();q,state=f.start();steps=0;used=[]
                    while state['kind'] not in ('OWIN','DRAW'):
                        x,o=d.cells(state['x']),d.cells(state['o'])
                        available=sorted(s.BOARD-x-o)
                        xp=first if steps==0 and first is not None else available[-1] if descending else available[0]
                        assert xp in available
                        q,child=f.step(state,xp);validate(state,xp,q,child)
                        used.append(xp);state=child;steps+=1;assert steps<=60
                    assert state['kind'] in ('OWIN','DRAW')
                    plays.append({'fixture':label,'x_moves':used,'plies_after_O3':steps,
                        'terminal':state['kind'],'x':state['x'],'o':state['o']})
                    progress('full_ordinary_play',fixture=label,plies=steps,terminal=state['kind'])
            f.pin_check();modules=loaded_inputs(pins)
        finally:f.close()
        del f;progress('all_checks_finished')
    assert runtime.state()==old and s.input_pins()==pins
    report={'format':s.FORMAT,'complete_actual_third':not bindings_only,
        'base_x':sorted(s.BASE),'before_o2':sorted(s.BEFORE),'actual_O3':s.REPLY,
        'source_x3':sorted(s.SOURCE_X),'source_before_o2':sorted(s.SOURCE_BEFORE),'source_O3':91,
        'motion':list(s.M),'independent_lines':109,'actual_X4_bindings':calls,
        'binding_sha256':digest.hexdigest(),'fourth_reply_counts':dict(counts),
        'zero_fourth_reply_arrivals':zero,'source_payloads_preserved':True,
        'full_ordinary_plays':len(plays),'ordinary_playouts':plays,'actual_only_OWIN':True,
        'rejection_cases':len(tests),'loaded_repository_python_inputs_bound':True,
        'loaded_repository_python_modules':modules,'runtime_restored':True,
        'prior_complete_ordinary_source_is_explicit_premise':True,'prior_source_replayed':False,
        'whole_second_claimed':False,'whole_first_claimed':False,'empty_board_claimed':False,
        'lean_formalization_claimed':False,'proof_inputs':pins}
    return report,{'seconds':time.monotonic()-started,
        'peak_rss_kib':resource.getrusage(resource.RUSAGE_SELF).ru_maxrss,
        'missing_default_checked':missing_default_checked}

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--bindings-only',action='store_true')
    p.add_argument('--report',type=Path);a=p.parse_args()
    report,performance=run(a.bindings_only)
    output=a.report or s.HERE/('bindings_verified.json' if a.bindings_only else 'verified.json')
    assert output.resolve() not in {(s.ROOT/n).resolve() for n in report['proof_inputs']}
    raw=d.encoded(report)
    if output.exists():assert output.read_bytes()==raw
    else:
        temporary=output.with_name(output.name+'.tmp')
        assert not temporary.exists()
        with temporary.open('xb') as stream:
            stream.write(raw);stream.flush()
            import os
            os.fsync(stream.fileno())
        temporary.replace(output)
    if not a.bindings_only and output.resolve()==s.HERE/'verified.json':s.completed_receipt()
    print(json.dumps({'report':str(output),'sha256':hashlib.sha256(raw).hexdigest(),
        **performance},sort_keys=True),flush=True)
