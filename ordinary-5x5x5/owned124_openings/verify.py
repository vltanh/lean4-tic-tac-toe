"""Independent actual-interface and finite-inventory composition gate."""
if not __debug__:
    raise RuntimeError('Assertions required')
from array import array
from collections import Counter
from itertools import combinations
from math import comb
from pathlib import Path
import argparse
import gc
import hashlib
import json
import resource
import subprocess
import sys
import tempfile
import time
try:
    from . import source as s
except ImportError:
    import source as s
d=s.d
from last4_early104_guards import runtime
PHASE_PEAKS=[]

def progress(label,**extra):
    gc.collect()
    current=runtime.current_rss();peak=resource.getrusage(resource.RUSAGE_SELF).ru_maxrss
    assert current<=384*1024 and peak<=384*1024,(label,current,peak)
    print(json.dumps({'stage':label,'rss_kib':current,**extra},sort_keys=True),flush=True)

def node_check(x,before,node):
    # Provider payload kinds remain opaque. Only the outer runtime nodes use
    # this package's own kind enumeration.
    xx,o=s.legacy.shape(node);q=node['reply']
    assert xx==x and type(q) is int and q in d.BOARD-x-before
    assert o==before|{q}

def legacy_domain_check(family):
    import opening_known_sources as old
    earlier=old.Family()
    expected=[earlier.serialized_entry(old.mask(x)) for x in sorted(family.old_needed,key=lambda x:tuple(sorted(x)))]
    assert expected==d.read(d.HERE/'legacy_entries.json')['fourths']
    requested=set()
    for row in expected:
        if row['source']=='baseline':
            x=d.cells(row['source_x4'])
            requested.update(x|{p} for p in (d.BOARD-x-d.K if 120 in x else {120}))
    assert requested==set(family.legacy.fifths)
    import main_prefix_reuse_audit as quiet_audit
    good,_,_,record=quiet_audit.census()
    assert record['closed_whole_x5']==13461
    for row in family.legacy.fifths.values():
        sx=d.cells(row['source_x5']);mi=row['motion'];m=d.motions()[mi]
        assert d.image(sx,m)==d.cells(row['x5'])
        before=frozenset((0,31,62,124)) if row['source']=='two_round_121.normal_x5' else d.K
        assert d.image(before,m)==d.K
        if row['source']=='quiet':assert sx in good
    del earlier,good,requested
    progress('legacy_source_domains_bound')

def collect_entries(family,name):
    assert name in ('free','owned')
    variables=sorted(d.BOARD-d.C-d.A);rank={p:i for i,p in enumerate(variables)}
    assert len(variables)==119
    replies=bytearray([255])*comb(119,3)
    digest=hashlib.sha256();count=0;provider=family.provider(name)
    for triple in combinations(variables,3):
        x=d.C|frozenset(triple)
        if (124 in x)!=(name=='owned'):continue
        inner=provider.start(x);node_check(x,d.A,inner)
        assert inner['kind'] not in ('DRAW','OWIN')
        a,b,c=sorted(rank[p] for p in triple);i=a+comb(b,2)+comb(c,3)
        assert replies[i]==255;replies[i]=inner['reply'];count+=1
        digest.update(d.encoded([sorted(x),inner['reply'],inner['kind']]))
    assert count=={'free':266916,'owned':6903}[name]
    progress('canonical_fifth_entries',provider=name,count=count)
    return {'provider':name,'count':count,'binding_sha256':digest.hexdigest()},bytes(replies)

def canonical_entries(family,phases):
    variables=sorted(d.BOARD-d.C-d.A);rank={p:i for i,p in enumerate(variables)}
    count=comb(119,3);replies=bytearray([255])*count;seen=array('H',[0])*count
    def index(x):
        a,b,c=sorted(rank[p] for p in x-d.C)
        return a+comb(b,2)+comb(c,3)
    counts=Counter();digest=hashlib.sha256();phase_hashes={}
    for name in ('free','owned'):
        report,raw=phases[name]
        assert report['provider']==name and len(raw)==count
        counts[name]=report['count'];phase_hashes[name]=report['binding_sha256']
        for triple in combinations(variables,3):
            x=d.C|frozenset(triple)
            i=index(x)
            if (124 in x)!=(name=='owned'):
                assert raw[i]==255;continue
            assert replies[i]==255 and raw[i] in d.BOARD-x-d.A
            replies[i]=raw[i]
    assert dict(counts)=={'free':266916,'owned':6903} and 255 not in replies
    physical=0;transports=Counter()
    for x,row in sorted(family.fourths.items(),key=lambda item:tuple(sorted(item[0]))):
        node=family.start(x);before=d.cells(node['o'])
        for xp in sorted(d.BOARD-x-before):
            name,cx,mi=family.fourth_binding(node,xp)
            i=index(cx);seen[i]+=1;cq=replies[i];m=d.motions()[mi];q=m[cq]
            assert d.image(cx,m)==x|{xp} and d.image(d.A,m)==before
            assert q in d.BOARD-x-before-{xp}
            assert d.image(d.A|{cq},m)==before|{q}
            assert not d.won(x|{xp}) and not d.won(before|{q})
            digest.update(d.encoded([sorted(x),xp,name,mi,i,q]))
            physical+=1;transports[(name,mi)]+=1
    assert physical==902304 and all(seen)
    # Every mapped entry has just been bound to its actual, freshly called
    # canonical source entry. No callback is selected from a projected policy.
    result={'canonical_fifth_calls':dict(counts),'physical_fourth_X5_bindings':physical,
            'canonical_entry_binding_sha256':phase_hashes,
            'canonical_binding_multiplicity':{str(k):v for k,v in sorted(Counter(seen).items())},
            'transport_counts':{f'{name}:{mi}':n for (name,mi),n in sorted(transports.items())},
            'binding_sha256':digest.hexdigest()}
    progress('all_transported_fourth_bindings',count=physical)
    return result

def old_entries(family):
    counts=Counter();digest=hashlib.sha256()
    # One actual source call per exact fifth selector, grouped to bound memory.
    for x,row in sorted(family.legacy.fifths.items(),key=lambda item:(item[1]['source'],tuple(sorted(item[0])))):
        child=family.legacy.start_fifth(x);node_check(x,d.K,child)
        counts['fifth:'+row['source']]+=1
        digest.update(d.encoded([sorted(x),child['reply'],child['kind']]))
    family.close()
    for x,row in sorted(family.legacy.fourths.items(),key=lambda item:(item[1]['source'],tuple(sorted(item[0])))):
        node=family.start(x);before=d.cells(node['o'])
        for xp in sorted(d.BOARD-x-before):
            child=family.advance(node,xp);node_check(x|{xp},before,child)
            counts['fourth_X5']+=1;counts['fourth_X5:'+row['source']]+=1
            digest.update(d.encoded([sorted(x),xp,child['reply'],child['kind']]))
    assert counts['fourth_X5']==1940*117
    family.close();progress('old_fourth_interfaces',calls=counts['fourth_X5'])
    return {'calls':dict(sorted(counts.items())),'binding_sha256':digest.hexdigest()}

def generic_entries(family):
    roots={d.cells(r['source_x5']) for r in family.legacy.fifths.values() if r['source']=='generic_four'}
    assert len(roots)==10
    counts=Counter();digest=hashlib.sha256();fixtures={}
    for x in sorted(roots,key=lambda z:tuple(sorted(z))):
        initial=family.legacy.wrap('generic_four',0,0,{'mode':'generic_sixth','x':sorted(x),'o':sorted(d.K|{0})})
        for p in sorted(d.BOARD-x-d.K-{0}):
            child=family.legacy.advance(initial,p);node_check(x|{p},d.K|{0},child)
            counts['X6']+=1
            mode=child.get('child',{}).get('mode')
            forced=bool(d.holes(d.cells(child['x']),d.K|{0}))
            if p==124 or forced:
                if forced:counts['forced_X6']+=1
                for xp in sorted(d.BOARD-d.cells(child['x'])-d.cells(child['o'])):
                    following=family.legacy.advance(child,xp)
                    node_check(d.cells(child['x'])|{xp},d.cells(child['o']),following)
                    counts['X7']+=1
                    digest.update(d.encoded([sorted(x),p,xp,following['reply'],following['source']]))
                    if p==124 or (mode=='generic_postponed' and xp==124):
                        assert following['source']=='first_diagonal'
                        counts['first_diagonal_entries']+=1
                        key=('early' if p==124 else 'swap',following['child']['axis'],child['reply'])
                        fixtures.setdefault(key,following)
                    elif mode=='delegated':
                        assert child['source']=='quiet' and child['child']['source']=='forced_fifth_clean'
                        counts['completed_clean_entries']+=1
            else:
                assert child['source']=='quiet'
                assert child['child']['mode']=='normal_wait'
                assert d.cells(child['o'])==d.K|{0,124}
                assert not d.holes(d.cells(child['x']),d.cells(child['o']))
    assert counts['X6']==1150 and counts['forced_X6']==4 and counts['X7']==14*113
    family.close();progress('generic_first_diagonal_interfaces',**dict(counts))
    return {'calls':dict(counts),'binding_sha256':digest.hexdigest()},list(fixtures.values())

def fullplay(family,node,seed):
    count=0;seen=set()
    while node['kind'] not in ('OWIN','DRAW'):
        x,o=s.shape(node);free=sorted(d.BOARD-x-o)
        assert free and len(x) not in seen;seen.add(len(x))
        # Prefer prolonging the game by occupying any actual O winning hole.
        threats=d.holes(o,x); choices=sorted(threats) if threats else free
        xp=choices[seed%len(choices)]
        node=family.advance(node,xp);count+=1
        assert count<=60
    x,o=s.shape(node)
    assert not d.won(x)
    return {'calls':count,'terminal':node['kind'],'round':len(o),'x':sorted(x),'o':sorted(o)}

def main_fixtures(family):
    results=[]
    # Exercise both main providers and every exact transport frame; each play
    # remains in a single source family, so it can be released immediately.
    used=set()
    for x,row in sorted(family.fourths.items(),key=lambda item:tuple(sorted(item[0]))):
        mi=row['motion']; frame=(tuple(sorted(d.image(d.C,d.motions()[mi]))),row['reply'])
        if frame in used:continue
        used.add(frame);node=family.start(x)
        before=d.cells(node['o']);inv=family.inverses[mi]
        available=sorted(d.BOARD-x-before)
        p=next((p for p in available if inv[p]==124),available[0])
        node=family.advance(node,p);results.append(fullplay(family,node,len(results)))
        family.close();progress('transport_fixture',count=len(results))
    potential={(tuple(r['pair']),r['O4']) for r in d.census()[3]['transport_frames']}
    # The (3,120)/O4=0 frame's first1 images already contain (1,120), so
    # the deterministic selector uses identity there. Its whole physical
    # domain was included in the exhaustive fourth census above.
    assert len(used)==11 and potential-used=={((3,120),0)}
    return {'plays':results,'selected_frames':len(used),
            'redundant_unselected_frames':[{'pair':[3,120],'O4':0}]}

def loaded_bound(inputs):
    for module in tuple(sys.modules.values()):
        path=getattr(module,'__file__',None)
        if path:
            path=Path(path).resolve()
            if path.suffix=='.py' and path.is_relative_to(d.ROOT):
                key=str(path.relative_to(d.ROOT));assert key in inputs,('Unpinned loaded module',key)
                assert d.meta(path)==inputs[key]

def phase_run(name,output):
    """Fresh bounded execution; no saved phase result is accepted as a premise."""
    before=runtime.state();raw=b''
    with runtime.bounded_runtime():
        family=s._SourceBoundFamily();inputs=family.proof_inputs()
        if name in ('free','owned'):
            payload,raw=collect_entries(family,name)
        elif name=='legacy':
            legacy_domain_check(family)
            old=old_entries(family);generic,held=generic_entries(family)
            plays=[]
            for node in held:
                plays.append(fullplay(family,node,len(plays)));family.close()
            payload={'old':old,'generic':generic,'generic_fullplays':plays}
        elif name=='main_fixtures':payload=main_fixtures(family)
        elif name=='free_fixture':
            node=family.advance(family.start({1,2,3,120}),5)
            assert node['provider']=='free'
            payload=fullplay(family,node,0)
        else:
            assert name.startswith('legacy_fixture:')
            which=name.split(':',1)[1]
            names=sorted({r['source'] for r in family.legacy.fifths.values()})
            assert which in names
            x=next(x for x,r in family.legacy.fifths.items() if r['source']==which)
            payload=fullplay(family,family.legacy.start_fifth(x),names.index(which))
        family.pin_check();family.close();loaded_bound(inputs);del family
        progress('phase_complete',phase=name)
    assert runtime.state()==before
    output=Path(output);output.mkdir()
    (output/'replies.bin').write_bytes(raw)
    record={'phase':name,'complete_phase':True,'runtime_restored':True,
            'loaded_repository_python_inputs_bound':True,'payload':payload,
            'replies':d.meta(output/'replies.bin'),'proof_inputs':inputs,
            'peak_rss_kib':resource.getrusage(resource.RUSAGE_SELF).ru_maxrss}
    (output/'report.json').write_bytes(d.encoded(record))

def fresh_phase(name,inputs):
    # Large historical modules retain immutable derived caches. An exec'd
    # interpreter releases them between proof phases without changing any
    # callback, source contract, literal recurrence, or resource ceiling.
    with tempfile.TemporaryDirectory(prefix='owned124-lift-phase-') as directory:
        output=Path(directory)/'output'
        subprocess.run([sys.executable,'-B','-u',str(Path(__file__).resolve()),
                        '--phase',name,'--phase-output',str(output)],check=True)
        record=d.read(output/'report.json')
        assert record['phase']==name and record['complete_phase'] is True
        assert record['runtime_restored'] is True and record['loaded_repository_python_inputs_bound'] is True
        assert record['proof_inputs']==inputs
        assert d.meta(output/'replies.bin')==record['replies']
        assert type(record['peak_rss_kib']) is int and record['peak_rss_kib']<=384*1024
        PHASE_PEAKS.append(record['peak_rss_kib'])
        s.checked(inputs)
        return record['payload'],(output/'replies.bin').read_bytes()

def run():
    started=time.monotonic();before=runtime.state()
    geometry=d.census()[3]
    assert geometry==d.read(d.HERE/'geometry.json')
    with runtime.bounded_runtime():
        family=s._SourceBoundFamily();inputs=family.proof_inputs()
        progress('complete_source_contracts',proof_inputs=len(inputs))
        phases={name:fresh_phase(name,inputs) for name in ('free','owned')}
        fifth=canonical_entries(family,phases)
        legacy_result,raw=fresh_phase('legacy',inputs);assert not raw
        old,generic=legacy_result['old'],legacy_result['generic']
        bindings=0
        for x in sorted(family.thirds,key=lambda z:tuple(sorted(z))):
            node=family.start(x);assert node['reply']==91
            for p in sorted(d.BOARD-x-d.O3):
                child=family.advance(node,p);node_check(x|{p},d.O3,child)
                bindings+=1
        assert bindings==16065
        transport_fixtures,raw=fresh_phase('main_fixtures',inputs);assert not raw
        full=transport_fixtures.pop('plays');assert len(full)==11
        free,raw=fresh_phase('free_fixture',inputs);assert not raw
        full.append(free)
        for name in sorted({r['source'] for r in family.legacy.fifths.values()}):
            play,raw=fresh_phase('legacy_fixture:'+name,inputs);assert not raw
            full.append(play)
        full+=legacy_result['generic_fullplays']
        family.pin_check();family.close()
        loaded_bound(inputs)
        del family
        progress('complete')
    assert runtime.state()==before
    result={**{k:v for k,v in geometry.items() if k not in ('format','conditional_geometry_only','source_completeness_claimed')},
            'format':s.FORMAT,'complete':True,'unresolved':[],
            'new_second_first_or_empty_board_claimed':False,
            'all_source_contracts_completed':True,'older_source_archives_replayed_here':False,
            'fifth_bindings':fifth,'legacy_bindings':old,'generic_interfaces':generic,
            'actual_new_third_X4_bindings':bindings,'fullplay_fixtures':full,
            'transport_fixture_summary':transport_fixtures,
            'runtime_restored':True,'loaded_repository_python_inputs_bound':True,
            'all_proof_phases_fresh_and_input_bound':True,
            'resource_contract':{'per_process_address_space_mib':512,'per_process_rss_mib':384},'proof_inputs':inputs}
    performance={'seconds':time.monotonic()-started,
                 'peak_rss_kib':max([resource.getrusage(resource.RUSAGE_SELF).ru_maxrss,*PHASE_PEAKS])}
    return result,performance

def main():
    ap=argparse.ArgumentParser();ap.add_argument('--report',type=Path);ap.add_argument('--conditional',action='store_true')
    ap.add_argument('--phase');ap.add_argument('--phase-output',type=Path)
    args=ap.parse_args()
    if args.phase:
        assert args.phase_output is not None and not args.conditional and args.report is None
        phase_run(args.phase,args.phase_output);return
    if args.conditional:
        record=d.census()[3]
        if args.report:args.report.write_bytes(d.encoded(record))
        print(json.dumps(record,sort_keys=True));return
    record,performance=run()
    if args.report:args.report.write_bytes(d.encoded(record))
    else:assert record==d.read(d.HERE/'verified.json')
    print(json.dumps({'passed':True,**performance},sort_keys=True))

if __name__=='__main__':main()
