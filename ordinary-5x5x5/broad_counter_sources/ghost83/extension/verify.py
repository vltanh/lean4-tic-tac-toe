"""Fresh finite H8 proof and every unique one-response projection callback.

The completed pure core and the published fixed81 policy remain explicit,
byte-bound premises. This gate proves the extension; it does not claim to
replay those two completed premises again. All actual eight-X sets receive
one deterministic response, shared by every ordering that reaches that set.
"""
if not __debug__:raise RuntimeError('Assertions required')
from array import array
from collections import Counter
from pathlib import Path
import hashlib,json,resource,struct,subprocess,sys,tempfile,time
if __package__:
    from . import source as s
else:
    import source as s

def runtime_state():
    runtime=sys.modules[s.proof.bounded_runtime.__module__];v=s.v
    return (v.defender,runtime.four.defender,runtime.replay.defender,
            s.proof.lift_response.defender,s.response.defender,
            s.proof.lift_response.setup,s.response.setup,v.local_setup,
            v.cache,v.verified_nodes,v.nodes,v.terminals,v.max_round,
            resource.getrlimit(resource.RLIMIT_AS))
def restored(before):
    after=runtime_state()
    assert all(before[i] is after[i] for i in range(10))
    assert before[10:]==after[10:]
def progress(phase,started,**values):
    rss=resource.getrusage(resource.RUSAGE_SELF).ru_maxrss
    assert rss<=240*1024,('RSS target exceeded',rss)
    print(json.dumps({'phase':phase,'seconds':time.monotonic()-started,'peak_rss_kib':rss,**values},sort_keys=True),flush=True)
def normalized(family):
    rows=[f'{len(family.rows)} {len(family.indices)}']
    rows+=[' '.join(map(str,[q,axis,*masks])) for q,axis,masks in family.rows]
    rows+=list(map(str,family.indices));return '\n'.join(rows)+'\n'
def flat(cert):
    assert isinstance(cert,list) and len(cert)==2
    axis,masks=cert;assert type(axis)is int and axis in range(3)
    assert isinstance(masks,list) and len(masks)==5
    assert all(type(m)is int and 0<=m<1<<25 for m in masks)

def verify():
    started=time.monotonic();family=s.Family(_gate=True);pins=s.proof_inputs()
    flags,geometry=s.d.classify(83);core=family.core.tokens
    assert all(not flag or not token for flag,token in zip(flags,core))
    pure=sum(bool(t) for t in core)
    known=[i for i,t in enumerate(core) if not t and not flags[i] and 81 in s.d.decode(83,i)]
    pending=[i for i,t in enumerate(core) if not t and not flags[i] and 81 not in s.d.decode(83,i)]
    assert (pure,len(known),len(pending))==(221827,736,17187)
    first={}
    for pos,token in enumerate(family.tokens):first.setdefault(token,pos)
    assert set(first)==set(range(1,len(family.rows)+1))
    last=time.monotonic();before=runtime_state()
    with s.bounded_runtime():
        for done,(token,pos) in enumerate(sorted(first.items()),1):
            x=s.decode4(family.indices[pos]);q,axis,masks=family.rows[token-1]
            assert s.index4(x)==family.indices[pos] and not s.v.won(x)
            assert q in s.BOARD-x-s.BEFORE
            s.v.check_cert(x,s.BEFORE|{q},[axis,masks])
            if time.monotonic()-last>=10:
                progress('fresh_H8_originals',started,checked=done,required=len(first));last=time.monotonic()
    restored(before)
    progress('fresh_H8_originals_passed',started,originals=len(first))
    counts=Counter();digest=hashlib.sha256();examples={}
    with tempfile.TemporaryDirectory(prefix='broad83-extension-') as raw:
        directory=Path(raw);exe=directory/'check';text=directory/'h8.txt';callbacks=directory/'callbacks.bin'
        subprocess.run(['g++','-std=c++20','-O3','-DNDEBUG',str(s.HERE/'extension_check.cpp'),'-o',str(exe)],check=True)
        text.write_text(normalized(family))
        result=subprocess.run([str(exe),str(s.HERE/'core.coverage'),str(text),str(s.HERE/'h8.coverage'),str(callbacks)],
                              check=True,capture_output=True,text=True)
        native=json.loads(result.stdout)
        assert native['binding_complete'] is True and native['safe_roots']==239750
        assert native['pure_core_roots']==pure and native['published_fixed81_roots']==len(known)
        assert native['new_projection_roots']==len(pending)
        assert native['ordered_projection_child_bindings']==111*len(pending)
        assert native['fresh_H8_matchings']==len(family.indices)==17178
        assert native['used_H8_originals']==len(first)
        assert callbacks.stat().st_size==12*native['callback_records']
        progress('native_H8_matching_and_complete_geometry_passed',started,**native)

        # One compact byte flag per quartet, plus exact counts per parent.
        # Callback records are grouped by existing pure token and streamed.
        seen=bytearray(s.C4[114]);arrivals=array('I',[0])*s.d.TOTAL
        def bind(quartet,xx):
            assert not seen[quartet];seen[quartet]=1
            assert s.index4(xx)==quartet and not s.v.won(xx)
            parents=[]
            for removed in xx-s.BASE:
                y=xx-{removed};i=s.index7(y)
                if not flags[i] and not core[i] and 81 not in y:
                    arrivals[i]+=1;parents.append((i,removed))
            assert parents
            counts['ordered_bindings']+=len(parents)
            return min(parents)

        before=runtime_state()
        with s.bounded_runtime():
            # Literal states have already received a fresh native matching;
            # execute their actual adapter once as well.
            for quartet in family.indices:
                xx=s.decode4(quartet);parent,xp=bind(quartet,xx)
                assert family.projection_seed(xx)==('H8',quartet,None)
                q,node=family.reply8(xx);flat(node['certificate'])
                assert node['mode']=='pure' and node['remaining']==0
                assert node['x']==sorted(xx) and node['o']==sorted(s.BEFORE|{q})
                assert q in s.BOARD-xx-s.BEFORE
                examples.setdefault('literal_H8',(parent,xp,node))
                digest.update(json.dumps([quartet,q,node['certificate']],separators=(',',':')).encode())
                counts['literal_callbacks']+=1
                if time.monotonic()-last>=10:
                    progress('fresh_literal_callbacks',started,checked=counts['literal_callbacks'],required=len(family.indices));last=time.monotonic()
            with callbacks.open('rb') as stream:
                for _ in range(native['callback_records']):
                    raw=stream.read(12);assert len(raw)==12
                    token,seed,quartet=struct.unpack('<III',raw);xx=s.decode4(quartet)
                    parent,xp=bind(quartet,xx)
                    kind,index,erased=family.projection_seed(xx)
                    assert index==seed and xx-{erased}==s.d.decode(83,seed)
                    if token==0xffffffff:
                        assert kind=='published81' and not core[seed] and not flags[seed]
                        assert 81 in xx-{erased};label='published_projection'
                    else:
                        assert kind=='core' and core[seed]==token and not flags[seed]
                        label='pure_projection'
                    q,node=family.reply8(xx);flat(node['certificate'])
                    assert type(q)is int and q in s.BOARD-xx-s.BEFORE
                    assert node['mode']=='pure' and node['remaining']==0
                    assert node['x']==sorted(xx) and node['o']==sorted(s.BEFORE|{q})
                    # reply8 selects only the actual X8 and fixed O7. The
                    # same result therefore binds every recorded parent.
                    examples.setdefault(label,(parent,xp,node))
                    digest.update(json.dumps([quartet,q,node['certificate']],separators=(',',':')).encode())
                    counts[label]+=1;counts['projected_callbacks']+=1
                    if time.monotonic()-last>=10:
                        progress('fresh_projected_callbacks',started,checked=counts['projected_callbacks'],
                                 required=native['callback_records'],ordered=counts['ordered_bindings']);last=time.monotonic()
        restored(before)
        assert counts['projected_callbacks']==native['callback_records']
        assert counts['pure_projection']==native['pure_core_callback_quartets']
        assert counts['published_projection']==native['published_callback_quartets']
        assert counts['literal_callbacks']==native['fresh_H8_matchings']
        assert sum(seen)==native['unique_projection_quartets']
        assert counts['ordered_bindings']==native['ordered_projection_child_bindings']
        pending_set=set(pending)
        assert all(n==(111 if i in pending_set else 0) for i,n in enumerate(arrivals))

    # Every public entry is bound, including the separately completed fixed81
    # premise. The old source is never labelled as a new flat certificate.
    prior_safe=0;before=runtime_state()
    with s.bounded_runtime():
        for i,flag in enumerate(flags):
            x=s.d.decode(83,i);assert s.index7(x)==i
            if flag:
                try:family.policy(x)
                except AssertionError:counts['excluded_rejections']+=1
                else:raise AssertionError('Unsafe source root accepted')
                continue
            node=family.policy(x);assert node['x']==sorted(x) and node['o']==sorted(s.BEFORE)
            counts['policy_entries']+=1
            if 81 in x:
                old=family.prior.ghost(83,x)
                assert old['x']==sorted(x) and old['o']==sorted(s.BEFORE)
                assert old['mode'] in ('pure','extension83');prior_safe+=1
            if core[i]:
                assert node['mode']=='pure' and node['remaining']==0
                assert node['certificate']==family.core.rows[core[i]-1]
                examples.setdefault('pure_core',(i,None,node))
            elif 81 in x:
                assert node['mode'] in ('pure','published81')
                examples.setdefault('old_fixed81',(i,None,node))
            else:
                assert node=={'mode':'projection','x':sorted(x),'o':sorted(s.BEFORE),'remaining':1}
        assert prior_safe==6316 and counts['policy_entries']==239750 and counts['excluded_rejections']==714

        # Check the wrapper and continue a representative from each source
        # kind to the full-board boundary. These finite plays supplement the
        # permanent pure-defense theorem, not an exhaustive future tree.
        for label,(parent,xp,terminal) in sorted(examples.items()):
            if xp is not None:
                start=family.policy(s.d.decode(83,parent));q,again=family.step(start,xp)
                assert again==terminal and q in s.BOARD-s.cells(start['x'])-s.BEFORE-{xp}
                counts['wrapper_fixtures']+=1
                node=again
            else:node=terminal
            while node['mode']!='DRAW':
                x,o=s.cells(node['x']),s.cells(node['o']);empty=s.BOARD-x-o
                assert empty
                xp=min(empty);q,child=family.step(node,xp)
                assert child['x']==sorted(x|{xp}) and not s.v.won(x|{xp})
                if q is None:
                    assert child['mode']=='DRAW' and child['o']==sorted(o)
                    assert len(child['x'])==63 and len(o)==62 and x|o|{xp}==s.BOARD
                else:
                    assert q in s.BOARD-x-o-{xp} and child['o']==sorted(o|{q})
                    assert child['mode']=='pure' and child['remaining']==0
                node=child;counts['continued_pure_responses']+=1
            counts['full_board_pure_fixtures']+=1
    restored(before)
    assert s.proof_inputs()==pins
    report={'format':s.FORMAT,'complete':True,'safe_roots':239750,'raw_roots':s.d.TOTAL,
            'scope':'Equal-turn X7/O7, fixed X={0,1,83,91}, O7={4,20,33,41,43,62,104}; wins/fours/forks excluded.',
            'pure_core_roots':pure,'published_fixed81_roots':len(known),'new_projection_roots':len(pending),
            'pure_core_is_independently_completed_premise':True,'published_fixed81_is_completed_premise':True,
            'prior_archives_replayed_by_this_extension_gate':False,
            'all_H8_originals_freshly_checked':True,'H8_originals':len(first),
            'fresh_H8_matchings':native['fresh_H8_matchings'],
            'all_unique_projected_callbacks_freshly_checked':True,
            'every_projection_root_has_all_111_children':True,'recursive_projected_seeds_used':False,
            'selector_depends_only_on_actual_X8_and_fixed_O7':True,'virtual_OWIN_accepted':False,
            'maximum_source_round':8,'pure_terminal_certificates_only':True,
            'counts':dict(counts),'native':native,'actual_response_digest':digest.hexdigest(),
            'verifier_state_and_address_limit_restored':True,'no_earlier_controller_claim':True,'proof_inputs':pins}
    target=s.HERE/'verified.json';raw=json.dumps(report,sort_keys=True,indent=2)+'\n'
    if target.exists():assert target.read_text()==raw
    else:
        temporary=target.with_name('verified.next.json');temporary.write_text(raw);temporary.replace(target)
    s.Family();assert s.proof_inputs()==pins
    metrics={'seconds':time.monotonic()-started,'peak_rss_kib':resource.getrusage(resource.RUSAGE_SELF).ru_maxrss,
             'verified':s.meta(target),'complete':True}
    (s.HERE/'verify_metrics.json').write_text(json.dumps(metrics,sort_keys=True,indent=2)+'\n')
    progress('complete',started,safe_roots=239750,verified=s.meta(target))
    return report

if __name__=='__main__':verify()
