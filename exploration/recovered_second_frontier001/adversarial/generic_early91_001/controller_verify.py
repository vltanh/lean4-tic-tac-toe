"""Independent ordinary prefix composition over completed pure interfaces."""
if not __debug__:
    raise RuntimeError('Assertions required')
from collections import Counter
from pathlib import Path
import argparse,hashlib,json,resource,sys,tempfile,time
if __package__:
    from . import controller as c
    from . import verify as v
else:
    import controller as c
    import importlib.util
    _spec=importlib.util.spec_from_file_location('shared_early91_selector_verify',Path(__file__).with_name('verify.py'))
    v=importlib.util.module_from_spec(_spec);sys.modules[_spec.name]=v;_spec.loader.exec_module(v)
d,p,s=c.d,c.p,c.s

def prefix_geometry(folder):
    native,out=v.native_geometry(folder,prefix=True)
    assert native['format']=='SHARED-EARLY91-PREFIX-NATIVE-V1'
    raw=(out/'initial_choices.bin').read_bytes();assert len(raw)==520260
    counts=Counter();digest=hashlib.sha256();forced=[]
    for index,x in d.initial_positions():
        if v.won(x):assert raw[2*index:2*index+2]==bytes((255,255));counts['winning']+=1;continue
        hs=v.holes(x,d.BEFORE);assert len(hs)<=1
        if hs:q=next(iter(hs));phase='forced_wait';kind=1;forced.append((index,x,q))
        else:
            q=next((q for q in(24,104,20)if q not in x),4)
            phase='literal_wait'if q==4 else'selector_wait';kind=2 if q==4 else 0
        assert (q,phase)==d.initial_choice(x)and raw[2*index:2*index+2]==bytes((q,kind))
        counts[phase]+=1;counts['q'+str(q)]+=1;digest.update(d.encoded([index,sorted(x),q,phase]))
    assert counts['winning']==1 and counts['forced_wait']==382 and counts['literal_wait']==1
    assert counts['selector_wait']==259746 and native['ordered_X7_bindings']==29394577
    assert native['forced_X7_swaps']==43166 and native['literal_X7_bindings']==113
    return {'raw_X6':260130,'nonwinning_X6':260129,'winning_X6':1,
            'initial_routes':{key:counts[key]for key in('selector_wait','forced_wait','literal_wait')},
            'ordinary_initial_binding_sha256':digest.hexdigest(),
            'native_initial_choices_sha256':hashlib.sha256(raw).hexdigest(),
            'native_ordered_X6_X7_bindings':native['ordered_X7_bindings'],
            'native_selector_arrivals':native['selector_arrivals'],'forced_X7_swaps':43166,'literal_X7_bindings':113,
            'independent_native_and_Python_agree':True},forced

def transition(old,xp,q,new):
    x,o=d.cells(old['x']),d.cells(old['o']);xx=x|{xp}
    assert xp in d.BOARD-x-o and not v.won(xx)and new['x']==sorted(xx)
    if q is None:assert new['mode']=='DRAW'and new['o']==sorted(o)and xx|o==d.BOARD
    else:
        assert q in d.BOARD-xx-o and new['o']==sorted(o|{q})
        assert (new['mode']=='OWIN')==v.won(o|{q})
        if new['mode']!='OWIN':assert not v.holes(xx,o|{q})
    if old['remaining']:assert new['remaining']<old['remaining']
    else:assert new['remaining']==0

def play(family,x6,style):
    q,state=family.start(x6);calls=checked=0;phases=set();digest=hashlib.sha256()
    while state['mode']not in('OWIN','DRAW'):
        x,o=d.cells(state['x']),d.cells(state['o']);free=sorted(d.BOARD-x-o)
        # Block O's immediate line when possible so pure continuations can reach DRAW.
        stops=v.holes(o,x)&set(free)
        xp=min(stops)if stops else free[0]if style==0 else free[-1]if style==1 else free[(17*calls+style)%len(free)]
        q,child=family.step(state,xp);transition(state,xp,q,child)
        phases.add(state['phase'])
        if child['phase']=='source'and child['payload']['mode']=='pure':
            policy=child['payload'];cert=policy['certificate']
            p.v.check_cert(set(child['x']),set(child['o']),cert);checked+=1
        digest.update(d.encoded([xp,q,child]));state=child;calls+=1;assert calls<=57
    if state['mode']=='DRAW':assert len(state['x'])==63 and len(state['o'])==62
    return {'root':sorted(x6),'style':style,'calls':calls,'result':state['mode'],'phases':sorted(phases),
            'fresh_actual_certificates':checked,'trace_sha256':digest.hexdigest()}

def run():
    began=time.monotonic();pins=c.input_pins();saved=p.runtime.state();family=None
    try:
        with p.runtime.bounded_runtime(),tempfile.TemporaryDirectory(prefix='shared91-ordinary-')as tmp:
            g,_=prefix_geometry(Path(tmp));family=c._SourceBoundFamily();assert family.inputs==pins;v.loaded(pins)
            starts=rejected=forced_calls=literal_calls=preview_calls=0;routes=Counter();fixtures={};digest=hashlib.sha256()
            for index,x in d.initial_positions():
                if v.won(x):
                    try:family.start(x)
                    except AssertionError:rejected+=1
                    else:raise AssertionError('Actual winning X6 accepted')
                    continue
                q,state=family.start(x);assert (q,state['phase'])==d.initial_choice(x)
                assert state['x']==sorted(x)and state['o']==sorted(d.BEFORE|{q})and q in d.BOARD-x-d.BEFORE
                assert not v.won(d.cells(state['o']))and 1<=state['remaining']<=family.max_start_remaining
                starts+=1;routes[state['phase']]+=1
                label=(state['phase'],q if state['phase']=='selector_wait'else'forced'if state['phase']=='forced_wait'else'literal')
                fixtures.setdefault(label,x)
                if state['phase']=='selector_wait':
                    # The completed facade exhausts every H7 in this selected domain.
                    # The independent native prefix checks every ordered arrival.
                    if fixtures[label]!=x:continue
                for xp in sorted(d.BOARD-x-d.cells(state['o'])):
                    q7,child=family.step(state,xp);transition(state,xp,q7,child);xx=x|{xp}
                    if state['phase']=='literal_wait':
                        eq,payload=family.literal.reply(xx);expected_provider='literal';literal_calls+=1
                        assert eq==q7
                    else:
                        selected,virtual_q,payload=family.selector.reply_after_selector(xx);expected_provider='selector'
                        if state['phase']=='forced_wait':
                            forced_calls+=1;assert selected!=q and virtual_q==q and q7==selected
                            assert payload['o']==sorted(d.BEFORE|{q,q7})
                        else:preview_calls+=1;assert selected==q and virtual_q==q7
                    assert child==c.wrap(expected_provider,payload,q7)and child['payload']==payload
                    digest.update(d.encoded([index,xp,q7,child['remaining'],child['mode']]))
                if starts%10000==0:v.progress('ordinary_initial_bindings',X6=starts,forced_X7=forced_calls)
            assert starts==260129 and rejected==1 and routes==g['initial_routes']
            assert forced_calls==43166 and literal_calls==113 and preview_calls==339
            plays=[]
            for i,(_,x)in enumerate(sorted(fixtures.items())):
                plays.append(play(family,x,i%3));v.progress('ordinary_fixture',count=len(plays))
            assert any(row['result']=='DRAW'for row in plays)
            family.pin_check();maximum=family.max_start_remaining;loaded_names=v.loaded(pins);family.close();family=None
            v.progress('ordinary_complete',initial=starts,forced=forced_calls)
    finally:
        if family is not None:family.close()
        assert p.runtime.state()==saved
    class Exit(Exception):pass
    try:
        with p.runtime.bounded_runtime():
            with p.runtime.bounded_runtime():raise Exit()
    except Exit:pass
    assert p.runtime.state()==saved and c.input_pins()==pins
    record={'format':c.FORMAT,'complete_ordinary_X6_family':True,'base_X':sorted(d.BASE),'before_O5':sorted(d.BEFORE),
            'geometry':g,'actual_initial_calls':starts,'actual_winning_X6_rejections':rejected,
            'actual_forced_X7_calls':forced_calls,'actual_literal_X7_calls':literal_calls,
            'actual_selected_preview_calls':preview_calls,'native_ordered_X6_X7_bindings':29394577,
            'all_normal_X7_calls_covered_by_completed_pure_selector':True,'completed_pure_selector_H7_domain':7413467,
            'normal_ordered_callbacks_reexecuted_in_Python':False,
            'all_forced_exchanges_have_identical_final_sets':True,'all_provider_payloads_preserved':True,
            'ordinary_actual_OWIN_only':True,'full_board_DRAW_only':True,'ordinary_fixtures':plays,
            'max_start_remaining':maximum,'actual_exchange_binding_sha256':digest.hexdigest(),
            'runtime_and_inputs_restored':True,'loaded_repository_inputs_bound':True,
            'loaded_repository_python_inputs':loaded_names,'no_earlier_controller_dependency':True,
            'source_archives_replayed_here':False,'whole_opening_claimed':False,'proof_inputs':pins}
    return record,{'seconds':time.monotonic()-began,'peak_rss_kib':resource.getrusage(resource.RUSAGE_SELF).ru_maxrss}

if __name__=='__main__':
    a=argparse.ArgumentParser();a.add_argument('--geometry-only',action='store_true');a.add_argument('--report',type=Path);args=a.parse_args()
    if args.geometry_only:
        pins=c.code_inputs()
        with tempfile.TemporaryDirectory(prefix='shared91-prefix-geometry-')as tmp:g,_=prefix_geometry(Path(tmp))
        assert pins==c.code_inputs()
        record={'format':'SHARED-EARLY91-ORDINARY-GEOMETRY-V1','complete_ordinary_X6_family':False,'geometry':g,'proof_inputs':pins}
        performance={};path=args.report or c.HERE/'controller_geometry.json';assert path.name!='controller_verified.json'
    else:record,performance=run();path=args.report or c.HERE/'controller_verified.json'
    print(json.dumps({'report':str(path),'sha256':v.install(path,record),**performance},sort_keys=True),flush=True)
