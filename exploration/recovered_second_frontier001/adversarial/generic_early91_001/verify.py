"""Complete pure-selector composition gate; completed sources are premises."""
if not __debug__:
    raise RuntimeError('Assertions required')
from collections import Counter
from itertools import combinations,product
from math import comb
from pathlib import Path
import argparse,hashlib,json,resource,subprocess,sys,tempfile,time
if __package__:
    from . import source as s
else:
    import source as s
d,p=s.d,s.p

def code_inputs():
    pins=p.code_inputs();paths={s.HERE/n for n in('domains.py','source.py','verify.py','facade_geometry.cpp')}
    for path in tuple(paths):
        for parent in path.parents:
            if parent==s.ROOT:break
            init=parent/'__init__.py'
            if init.is_file():paths.add(init)
    pins.update({str(path.relative_to(s.ROOT)):p.meta(path)for path in paths})
    return dict(sorted(pins.items()))

def loaded(pins):
    names=set()
    for module in tuple(sys.modules.values()):
        raw=getattr(module,'__file__',None)
        if not raw:continue
        path=Path(raw).resolve()
        if path.suffix=='.py'and path.is_relative_to(s.ROOT):
            name=str(path.relative_to(s.ROOT));assert name in pins and p.meta(path)==pins[name],name;names.add(name)
    assert names;return sorted(names)

def independent_lines():
    out=set()
    for a,b in combinations(range(125),2):
        aa=(a//25,a//5%5,a%5);bb=(b//25,b//5%5,b%5);delta=tuple(bb[j]-aa[j]for j in range(3))
        if all(v in(-4,0,4)for v in delta):
            out.add(frozenset(sum((aa[j]+k*delta[j]//4)*(25,5,1)[j]for j in range(3))for k in range(5)))
    assert len(out)==109 and out==set(d.LINES)
    assert set(d.XY)==d.BOARD and all(d.XY[d.XY[q]]==q for q in d.BOARD)
    assert {d.image(e,1)for e in out}==out
    return tuple(out)

LINES=independent_lines()
def holes(x,o):return {next(iter(e-x))for e in LINES if not e&o and len(e&x)==4}
def won(x):return any(e<=x for e in LINES)
def progress(phase,**counts):print(json.dumps({'phase':phase,**counts,**p.runtime.collect_and_check()},sort_keys=True),flush=True)

def native_geometry(folder,prefix=False):
    exe=folder/'geometry';out=folder/'native';out.mkdir()
    subprocess.run(['g++','-O3','-mpopcnt','-std=c++20',str(s.HERE/'facade_geometry.cpp'),'-o',str(exe)],check=True)
    command=[str(exe),str(out)]+(['prefix']if prefix else[])
    result=subprocess.run(command,capture_output=True,text=True,check=True)
    report=json.loads(result.stdout);assert report['lines']==109
    return report,out

def selector_shape(q):
    base=d.BASE if q==24 else d.BASE|{24}if q==104 else d.BASE|{24,104}
    variables=sorted(d.BOARD-base-d.BEFORE-{q});order={v:i for i,v in enumerate(variables)}
    return base,order,comb(len(variables),7-len(base))

def index_of(x,base,order):return sum(comb(order[v],k)for k,v in enumerate(sorted(x-base),1))

def geometry(folder):
    report,out=native_geometry(folder);assert report['format']=='SHARED-EARLY91-FACADE-NATIVE-V1'
    assert report['all_pending_multiplicities_checked']is True
    frames={name:p.d.Frame(name)for name in d.PURE_NAMES};native_flags={}
    groups=[]
    for row in report['selector_groups']:
        q=row['q6'];base,order,total=selector_shape(q);flags=(out/f'selector{q}.flags').read_bytes()
        assert len(flags)==total==row['raw'] and [flags.count(k)for k in range(5)]==row['flags']
        if q==24:assert flags==frames['main24'].flags()
        elif q==20:assert flags==frames['corner20'].flags()
        else:
            frame=frames['main24'];canonical_flags=frame.flags()
            for x in d.selector_positions(q):
                i=index_of(x,base,order);cx=d.image(x,1)
                assert d.select(x)==q and frame.base<=cx and not cx&frame.before
                assert flags[i]==canonical_flags[frame.index_of(cx)]
        assert row['pending_H7']==flags.count(4) and row['pending_X8_bindings']==111*flags.count(4)
        native_flags[q]=flags;groups.append({**row,'classification_sha256':hashlib.sha256(flags).hexdigest()})
    counts={};pins={}
    for flip in(0,1):
        for h in sorted(d.H):
            frame=frames['force'+str(h)];raw=(out/f'pending{flip}_{h}.counts').read_bytes();assert len(raw)==frame.total
            if not flip:assert raw==bytes([3])*frame.total
            else:
                expected=bytearray(frame.total)
                for i,x in frame.positions():
                    if 104 in x:expected[i]=2
                assert raw==expected
            assert sum(raw)==(702408 if not flip else 12432)
            counts[(flip,h)]=raw;pins[f'flip{flip}_force{h}']=hashlib.sha256(raw).hexdigest()
    result={'lines':109,'selector_groups':groups,'all_selected_raw_H7':sum(r['raw']for r in groups),
            'excluded_actual_X_wins':sum(r['flags'][1]for r in groups),
            'selected_nonwinning_H7':sum(r['raw']-r['flags'][1]for r in groups),
            'pending_H7':sum(r['pending_H7']for r in groups),
            'ordered_pending_X8_bindings':sum(r['pending_X8_bindings']for r in groups),
            'pending_multiplicity_sha256':pins,'native_and_independent_python_geometry_agree':True,
            'all_three_owned_H7_outside_selector':114}
    assert result['all_selected_raw_H7']==7413591 and result['pending_H7']==19320
    assert result['ordered_pending_X8_bindings']==2144520
    return result,native_flags,counts

def bind_payload(family,node,canonical_x,q7,flip,name):
    provider=family.sources[name];frame=provider.frame;index=frame.index_of(canonical_x)
    assert provider.flags[index]not in(1,4)
    token=provider.tokens[index]
    if token:
        oo,axis,masks=provider.rows[token-1];expected=p.pure_policy(canonical_x,frozenset(oo),[axis,masks])
        expected_q=provider.replies[token-1]
    else:expected=provider._policy(index,[]);expected_q=provider.late[str(index)]['reply']
    assert node['payload']==expected and node==s.wrap(name,flip,node['payload'])
    assert q7==(d.XY[expected_q]if flip else expected_q)
    assert node['x']==sorted(d.image(canonical_x,flip))
    assert node['o']==sorted(d.image(frame.before|{expected_q},flip))
    return index

def transition(before,xp,q,after):
    x,o=d.cells(before['x']),d.cells(before['o']);xx=x|{xp}
    assert xp in d.BOARD-x-o and not won(xx)and after['x']==sorted(xx)
    if q is None:assert after['mode']=='DRAW'and after['o']==sorted(o)and xx|o==d.BOARD
    else:
        assert type(q)is int and q in d.BOARD-xx-o and after['o']==sorted(o|{q})
        hs=holes(xx,o);assert len(hs)<=1 and(not hs or hs=={q})
    assert after['mode']!='OWIN'
    if before['remaining']:assert after['remaining']<before['remaining']
    else:assert after['remaining']==0

def play(family,node,label):
    calls=finite=virtual=checked=0;digest=hashlib.sha256()
    while node['mode']!='DRAW':
        x,o=d.cells(node['x']),d.cells(node['o']);free=d.BOARD-x-o
        xp=min(free)
        if node['phase']=='source'and node['mode']=='book':
            provider=family.sources[node['provider']];payload=node['payload'];stored=provider._node(payload['source_index'],payload['path'])
            def depth(actual):
                key=str(d.XY[actual]if node['flip']else actual);child=stored['book'][key][1]
                return provider.depths[id(child)]if isinstance(child,dict)else 0
            xp=min(free,key=lambda p:(-depth(p),p))
        q,child=family.step(node,xp);transition(node,xp,q,child)
        if child['mode']=='pure':p.v.check_cert(set(child['x']),set(child['o']),child['certificate']);checked+=1
        finite+=bool(node['remaining']);virtual+=won(d.cells(child['o']));calls+=1;assert calls<=56
        digest.update(d.encoded([xp,q,child]));node=child
    assert len(node['x'])==63 and len(node['o'])==62
    return {'route':list(label),'calls':calls,'finite_steps':finite,'fresh_actual_certificates':checked,
            'virtual_O_win_steps':virtual,'result':'DRAW','trace_sha256':digest.hexdigest()}

def run():
    began=time.monotonic();pins=s.input_pins();saved=p.runtime.state();family=None
    try:
        with p.runtime.bounded_runtime(),tempfile.TemporaryDirectory(prefix='shared91-selector-')as tmp:
            g,flags,expected_counts=geometry(Path(tmp));family=s._SourceBoundFamily();assert family.inputs==pins;loaded(pins)
            observed={key:bytearray(len(value))for key,value in expected_counts.items()}
            starts=callbacks=rejected=forced=0;by_q=Counter();by_source=Counter();fixtures={};digest=hashlib.sha256()
            for q6 in(24,104,20):
                base,order,total=selector_shape(q6);seen=bytearray(total)
                for x in d.selector_positions(q6):
                    index=index_of(x,base,order);assert not seen[index];seen[index]=1;kind=flags[q6][index]
                    if kind==1:
                        try:family.reply_after_selector(x)
                        except AssertionError:rejected+=1
                        else:raise AssertionError('Actual winning root accepted')
                        continue
                    q,q7,node=family.reply_after_selector(x);assert q==q6
                    assert q7 in d.BOARD-x-d.BEFORE-{q6}and node['x']==sorted(x)and node['o']==sorted(d.BEFORE|{q6,q7})
                    name,flip=node['provider'],node['flip'];canonical=d.image(x,flip)
                    assert flip==int(q6==104)and 0<=node['remaining']<=family.max_reply_remaining
                    if kind in(2,4):assert holes(x,d.BEFORE|{q6})=={q7};forced+=1
                    label=(q6,name,flip,node['phase'],node['mode']);fixtures.setdefault(label,node)
                    if kind==4:
                        h,=d.H-canonical;assert name=='force'+str(h)and q7==h
                        assert node==family.pending(x,q6,h,flip)
                        for xp in sorted(d.BOARD-x-d.cells(node['o'])):
                            q8,child=family.step(node,xp)
                            assert q8 in d.BOARD-x-d.cells(node['o'])-{xp}
                            assert child['x']==sorted(x|{xp})and child['o']==sorted(d.cells(node['o'])|{q8})
                            assert child['remaining']<node['remaining']and child['mode']!='OWIN'
                            source_index=bind_payload(family,child,d.image(x|{xp},flip),q8,flip,name)
                            observed[(flip,h)][source_index]+=1;callbacks+=1;by_source[name]+=1
                            if child['remaining']:fixtures.setdefault((q6,name,flip,'finite_child',child['mode']),child)
                            digest.update(d.encoded([q6,index,xp,q8,name,source_index,child['remaining']]))
                    else:
                        source_index=bind_payload(family,node,canonical,q7,flip,name);by_source[name]+=1
                    starts+=1;by_q[q6]+=1
                    digest.update(d.encoded([q6,index,q7,name,node['remaining']]))
                    if starts%100000==0:progress('selector_bindings',H7=starts,H8=callbacks)
                assert all(seen)
            assert starts==g['selected_nonwinning_H7']and rejected==g['excluded_actual_X_wins']
            assert callbacks==g['ordered_pending_X8_bindings']and observed==expected_counts
            assert forced==sum(r['flags'][2]+r['flags'][4]for r in g['selector_groups'])
            observed.clear();flags.clear();expected_counts.clear();progress('complete_selector_bindings',H7=starts,H8=callbacks)
            plays=[]
            for label,node in sorted(fixtures.items()):
                plays.append(play(family,node,label));progress('pure_fixture',route=list(label),count=len(plays))
            assert {row['route'][0]for row in plays}=={24,104,20}
            assert any(row['finite_steps']for row in plays)and all(row['result']=='DRAW'for row in plays)
            family.pin_check();maximum=family.max_reply_remaining;loaded_names=loaded(pins);family.close();family=None
            progress('selector_complete',fixtures=len(plays))
    finally:
        if family is not None:family.close()
        assert p.runtime.state()==saved
    class Exit(Exception):pass
    try:
        with p.runtime.bounded_runtime():
            with p.runtime.bounded_runtime():raise Exit()
    except Exit:pass
    assert p.runtime.state()==saved and s.input_pins()==pins
    record={'format':s.FORMAT,'complete_pure_selector':True,'completed_source_frames':list(d.PURE_NAMES),
            'geometry':g,'actual_H7_calls':starts,'actual_pending_H8_calls':callbacks,'rejected_actual_wins':rejected,
            'forced_H7_replies_checked':forced,'H7_calls_by_selector':{str(k):v for k,v in sorted(by_q.items())},
            'source_interface_calls':dict(sorted(by_source.items())),'max_reply_remaining':maximum,
            'fresh_independent_geometry':True,'all_selected_H7_interfaces_bound':True,'all_pending_H8_interfaces_bound':True,
            'opaque_source_policies_preserved':True,'no_virtual_OWIN':True,'full_board_DRAW_only':True,
            'pure_fixtures':plays,'runtime_binding_sha256':digest.hexdigest(),'runtime_restored':True,
            'loaded_repository_inputs_bound':True,'loaded_repository_python_inputs':loaded_names,
            'source_archives_replayed_here':False,'complete_ordinary_family_claimed':False,'proof_inputs':pins}
    return record,{'seconds':time.monotonic()-began,'peak_rss_kib':resource.getrusage(resource.RUSAGE_SELF).ru_maxrss}

def install(path,record):
    raw=d.encoded(record);path=Path(path).resolve()
    assert path not in {(s.ROOT/n).resolve()for n in record['proof_inputs']}
    if path.exists():assert path.read_bytes()==raw
    else:p.atomic(path,record)
    return hashlib.sha256(raw).hexdigest()

if __name__=='__main__':
    a=argparse.ArgumentParser();a.add_argument('--geometry-only',action='store_true');a.add_argument('--report',type=Path);args=a.parse_args()
    if args.geometry_only:
        pins=code_inputs()
        with tempfile.TemporaryDirectory(prefix='shared91-selector-geometry-')as tmp:g,_,_=geometry(Path(tmp))
        assert code_inputs()==pins
        record={'format':'SHARED-EARLY91-SELECTOR-GEOMETRY-V1','complete_pure_selector':False,'geometry':g,'proof_inputs':pins}
        performance={};path=args.report or s.HERE/'facade_geometry.json';assert path.name!='verified.json'
    else:record,performance=run();path=args.report or s.HERE/'verified.json'
    print(json.dumps({'report':str(path),'sha256':install(path,record),**performance},sort_keys=True),flush=True)
