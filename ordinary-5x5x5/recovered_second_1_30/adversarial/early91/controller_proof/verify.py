"""Exhaustive ordinary early91 dispatch; completed source games remain premises."""
if not __debug__:raise RuntimeError('Assertions required')
from collections import Counter
from itertools import combinations,product
from pathlib import Path
import argparse,hashlib,json,time,resource,sys
if __package__:from . import controller as c
else:import controller as c
s,d=c.s,c.d
def independent_lines():
    rows=set()
    for start in product(range(5),repeat=3):
        for step in product((-1,0,1),repeat=3):
            if not any(step):continue
            if all(0<=start[j]+4*step[j]<5 for j in range(3)):
                rows.add(frozenset(sum((start[j]+t*step[j])*(25,5,1)[j] for j in range(3)) for t in range(5)))
    assert len(rows)==109 and rows==set(d.LINES);return rows
LINES=independent_lines()
def won(x):return any(e<=x for e in LINES)
def holes(x,o):return {next(iter(e-x)) for e in LINES if not e&o and len(e&x)==4}
def progress(phase,**counts):print(json.dumps({'phase':phase,**counts,**s.runtime.collect_and_check()},sort_keys=True),flush=True)
def physical_certificate(state):
    p=state['policy'];cert=p['certificate']
    if not state['flip']:return cert
    axis,mm=cert;target={0:1,1:0,2:2}[axis];out=[0]*5
    for cell in d.BOARD:
        xyz=(cell//25,cell//5%5,cell%5);old=[xyz[j] for j in range(3) if j!=axis]
        if mm[xyz[axis]]&(1<<(5*old[0]+old[1])):
            q=c.motion(cell,True);xyz=(q//25,q//5%5,q%5);new=[xyz[j] for j in range(3) if j!=target]
            out[xyz[target]]|=1<<(5*new[0]+new[1])
    return [target,out]
def validate(old,xp,q,new):
    x,o=d.cells(old['x']),d.cells(old['o']);xx=x|{xp}
    assert not won(xx)
    if q is None:assert new['kind']=='DRAW' and xx|o==d.BOARD and new['o']==sorted(o)
    else:
        assert q in d.BOARD-xx-o and new['o']==sorted(o|{q})
        forced=holes(xx,o);assert len(forced)<=1 and (not forced or forced=={q})
        assert (new['kind']=='OWIN')==won(o|{q})
    assert new['x']==sorted(xx)
    if old['remaining']>0:assert new['remaining']<old['remaining']
def geometry():
    kinds=Counter();later=Counter();hist=0;digest=hashlib.sha256()
    variables=sorted(d.BOARD-c.BASE-c.BEFORE)
    for a,b in combinations(variables,2):
        x=c.BASE|{a,b};q,kind,flip,name=c.initial(x);o=c.BEFORE|{q}
        assert not won(x) and not won(o) and q in d.BOARD-x-c.BEFORE
        assert not holes(x,c.BEFORE) or holes(x,c.BEFORE)=={q}
        kinds[kind]+=1
        for xp in sorted(d.BOARD-x-o):
            xx=x|{xp};assert not won(xx);hist+=1;cx=c.image(xx,flip)
            if kind=='force_choice':route=name;later[route]+=1
            elif kind=='main' and len(cx&d.H)==2:route='force'+str(next(iter(d.H-cx)));later[route]+=1
            else:route=name
            digest.update(d.encoded([sorted(x),q,xp,route]))
    assert kinds=={'main':6666,'force_choice':3,'corner':1}
    assert hist==753710 and later=={'force90':339,'force92':339,'force94':339}
    return {'initial_X6':6670,'initial_partition':dict(kinds),'X7_histories':hist,
            'forced_prefix_histories':dict(later),'selector_sha256':digest.hexdigest()}
def play(f,x6,style):
    q,state=f.start(x6);calls=1;checked=0
    while state['kind'] not in ('OWIN','DRAW'):
        x,o=d.cells(state['x']),d.cells(state['o']);available=sorted(d.BOARD-x-o)
        xp=available[0] if style==0 else available[-1] if style==1 else available[(calls*17+style)%len(available)]
        q,new=f.step(state,xp);validate(state,xp,q,new)
        if new['kind']=='source' and new['policy']['mode']=='pure':
            s.v.check_cert(set(new['x']),set(new['o']),physical_certificate(new));checked+=1
        state=new;calls+=1;assert calls<=58
    if state['kind']=='DRAW':assert len(state['x'])==63 and len(state['o'])==62
    return {'root':sorted(x6),'style':style,'result':state['kind'],'actual_replies':calls,'fresh_continued_certificates':checked}
def loaded_inputs(pins):
    checked=0
    for module in tuple(sys.modules.values()):
        name=getattr(module,'__file__',None)
        if not name:continue
        path=Path(name).resolve()
        if path.suffix!='.py' or not path.is_relative_to(c.ROOT):continue
        key=str(path.relative_to(c.ROOT))
        assert key in pins and pins[key]==s.meta(path), ('Unpinned repository Python input',key)
        checked+=1
    assert checked>0
    return checked

def run():
    started=time.monotonic();pins=c.input_pins();old=s.runtime.state();g=geometry()
    with s.runtime.bounded_runtime():
        f=c._CheckingFamily();assert f.inputs==pins
        loaded_inputs(pins)
        calls=0;seen_sources=set();pending={};counts=Counter();digest=hashlib.sha256();fixtures={}
        variables=sorted(d.BOARD-c.BASE-c.BEFORE)
        for a,b in combinations(variables,2):
            x=c.BASE|{a,b};q,state=f.start(x);counts[state['kind']]+=1
            fixture_key=(state['kind'],state['flip'],state['frame'])
            if fixture_key not in fixtures:fixtures[fixture_key]=x
            for xp in sorted(d.BOARD-x-d.cells(state['o'])):
                cq,child=f.step(state,xp);validate(state,xp,cq,child);calls+=1
                if child['kind']=='force':
                    key=d.encoded(child);pending.setdefault(key,child)
                elif child['kind']=='source':
                    p=child['policy'];frame=f.families[child['frame']].frame
                    seen_sources.add((child['frame'],frame.index_of(p['x'])))
                    assert p['o']==sorted(frame.before|{c.motion(cq,child['flip'])})
                else:assert child['kind']=='OWIN'
                digest.update(d.encoded([sorted(x),xp,cq,child['kind'],child['remaining']]))
            if sum(counts.values())%512==0:progress('X7_binding',roots=sum(counts.values()),calls=calls)
        assert calls==753710 and counts==g['initial_partition']
        next_calls=0;force_frames=Counter()
        for state in pending.values():
            x,o=d.cells(state['x']),d.cells(state['o'])
            for xp in sorted(d.BOARD-x-o):
                q,child=f.step(state,xp);validate(state,xp,q,child);next_calls+=1
                force_frames[state['frame']]+=1
                if child['kind']=='source':
                    p=child['policy'];frame=f.families[child['frame']].frame
                    seen_sources.add((child['frame'],frame.index_of(p['x'])))
                else:assert child['kind']=='OWIN'
                digest.update(d.encoded([state['frame'],state['flip'],sorted(x),xp,q,child['kind'],child['remaining']]))
        assert len(pending)==339 and next_calls==37629
        assert force_frames=={'force90':12543,'force92':12543,'force94':12543}
        pending_count=len(pending)
        source_counts=Counter(name for name,index in seen_sources)
        pending.clear();seen_sources.clear()
        progress('all_setup_bindings',X7=calls,X8=next_calls)
        plays=[play(f,x,i%3) for i,x in enumerate(fixtures.values())]
        # Explicit pure source continuation through actual full-board filling,
        # ignoring virtual O wins only inside the already proved source.
        corner=f.families['corner'];cx=corner.frame.decode(0);_,p=corner.reply(cx)
        while p['mode']!='DRAW':
            xp=min(d.BOARD-d.cells(p['x'])-d.cells(p['o']));q,p=corner.step(p,xp)
        assert len(p['x'])==63 and len(p['o'])==62
        f.pin_check();maximum=f.maximum_handoff_round
        loaded_count=loaded_inputs(pins)
        del f,corner
        progress('ordinary_fixtures',plays=len(plays))
    assert s.runtime.state()==old and c.input_pins()==pins
    class Exit(Exception):pass
    try:
        with s.runtime.bounded_runtime():
            with s.runtime.bounded_runtime():raise Exit()
    except Exit:pass
    assert s.runtime.state()==old and c.input_pins()==pins
    report={'format':c.FORMAT,'complete_ordinary_family':True,'base_x':sorted(c.BASE),'before_o5':sorted(c.BEFORE),
            **g,'actual_X7_calls':calls,'distinct_pending_X7':pending_count,'actual_X8_calls':next_calls,
            'X8_calls_by_source':dict(force_frames),'distinct_source_entries_observed':dict(source_counts),
            'runtime_binding_sha256':digest.hexdigest(),'maximum_pure_handoff_round':maximum,
            'all_source_handoffs_bound':True,'all_forced_arrivals_blocked':True,'XY_preserves_all_lines':True,
            'actual_only_OWIN':True,'full_board_DRAW_tested':True,'ordinary_playouts':plays,
            'source_and_runtime_pins_restored':True,'loaded_repository_python_inputs_bound':True,
            'nested_exception_runtime_restored':True,'no_whole_second_claim':True,'proof_inputs':pins}
    return report,{'seconds':time.monotonic()-started,'peak_rss_kib':resource.getrusage(resource.RUSAGE_SELF).ru_maxrss}
if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--geometry-only',action='store_true');p.add_argument('--report',type=Path);a=p.parse_args()
    if a.geometry_only:
        report={'complete_ordinary_family':False,**geometry(),'proof_inputs':c.code_inputs()};performance={}
        output=a.report
    else:report,performance=run();output=a.report or c.HERE/'verified.json'
    if output is not None:
        raw=d.encoded(report);assert output.resolve() not in {(c.ROOT/n).resolve() for n in report['proof_inputs']}
        if output.exists():assert output.read_bytes()==raw
        else:s.atomic(output,report)
        print(json.dumps({'report':str(output),'sha256':hashlib.sha256(raw).hexdigest(),**performance}),flush=True)
    else:print(json.dumps(report,sort_keys=True),flush=True)
