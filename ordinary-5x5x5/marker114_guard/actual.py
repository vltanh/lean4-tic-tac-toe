"""Actual entry/forced-branch replay and exhaustive counter horizon geometry.

Complete source receipts are explicit premises. Quiet counter replies use
the pure two-completion theorem for every source-valid insertion; all their
physical boards are checked geometrically, and one callback is exercised
per counter state. This is not a claim to replay every quiet callback.
"""
if not __debug__:
    raise RuntimeError('Assertions are required.')

from collections import Counter,deque
from pathlib import Path
from time import monotonic
import hashlib
import json
import resource
from . import controller as strategy
from early81_guard.proof import response_runtime, deterministic

s=strategy.s
BOARD,F,O5,R=strategy.BOARD,strategy.F,strategy.O5,strategy.R
HERE=Path(__file__).resolve().parent


def verify():
    begun=monotonic();counts=Counter();digest=hashlib.sha256()
    lm=[sum(1<<p for p in line) for line in s.lines()]
    def mask(ps):return sum(1<<p for p in ps)
    def won(x):return any(x&e==e for e in lm)
    def holes(x,o):return {e&~x for e in lm if not e&o and (e&x).bit_count()==4}
    def live(x,o):return max(((e&x).bit_count() for e in lm if not e&o),default=0)
    old=(s.v.defender,s.v.cache,s.v.verified_nodes,s.v.nodes,s.v.terminals,s.v.max_round,
         resource.getrlimit(resource.RLIMIT_AS),s.response.defender,s.response.setup)
    with response_runtime():
        family=strategy._Engine();inputs=dict(family.inputs)
        source_seen=set();counter_seen=set();queue=deque();maximum=0

        def step(node,p):
            nonlocal maximum
            x,o=strategy.cells(node['x']),strategy.cells(node['o'])
            answer=family.advance(node,p);xx,oo=strategy.cells(answer['x']),strategy.cells(answer['o'])
            q=answer['reply']
            assert p in BOARD-x-o and xx==x|{p} and not won(mask(xx))
            assert type(q)is int and q in BOARD-xx-o and oo==o|{q}
            assert len(xx)==len(oo)<=9
            maximum=max(maximum,len(oo));counts['actual_calls']+=1
            counts['actual_O'+str(len(oo))]+=1
            digest.update(json.dumps([sorted(xx),sorted(oo),q,answer['kind']],separators=(',',':')).encode())
            if counts['actual_calls']%1000==0 and s.v.local_setup.cache_info().currsize>5000:
                s.v.local_setup.cache_clear();s.response.setup.cache_clear();s.v.defender.cache_clear()
            return answer

        def finish(node):
            nonlocal maximum
            x,o=strategy.cells(node['x']),strategy.cells(node['o'])
            if node['kind']=='OWIN':
                assert won(mask(o));counts['actual_terminal_O_wins']+=1;return
            if node['kind']=='handoff':
                assert isinstance(node['certificate'],list)
                counts['actual_permanent_handoffs']+=1;return
            assert node['kind']=='source' and len(x)==len(o)==7
            policy=node['policy'];assert policy['x']==node['x'] and policy['o']==node['o']
            key=(tuple(node['x']),tuple(node['o']),policy['mode'])
            counts['actual_later_source_entries']+=1
            if key in source_seen:return
            source_seen.add(key);maximum=max(maximum,8)
            if policy['mode']=='book':
                assert policy['node']['x']==node['x'] and policy['node']['o']==node['o']
                assert set(s.v.indexed_book(policy['node']['book']))==BOARD-x-o
                for p in sorted(BOARD-x-o):
                    answer=step(node,p);assert answer['kind'] in ('handoff','OWIN')
                    finish(answer);counts['actual_literal_H8_replies']+=1
            else:
                assert policy['mode']=='extension83' and x>=family.base83 and o==family.o83
                assert not holes(mask(x),mask(o))
                # The full extension gate checked every nonwinning X8 here.
                # A winning next move would require a current four in X7.
                for p in BOARD-x-o:
                    assert not won(mask(x|{p}))
                    counts['extension_reply_domain_bindings']+=1
                p=min(BOARD-x-o);answer=step(node,p)
                assert answer['kind'] in ('handoff','OWIN');finish(answer)
                counts['actual_extension_interface_calls']+=1

        def enqueue(node,origin):
            assert node['kind'] in ('dual','finite_dual')
            if node['kind']=='dual':ends=(node['policy']['r'],node['policy']['s'])
            else:ends=tuple(node['endpoints'])
            key=(tuple(node['x']),tuple(node['o']),tuple(sorted(ends)))
            counts['counter_entries_'+origin]+=1
            if key not in counter_seen:
                counter_seen.add(key);queue.append((node,ends))

        frontier={};multiplicity=Counter()
        for a in sorted(strategy.A):
            root=F|{a};first=family.start(sorted(root))
            assert first['reply']==20 and strategy.cells(first['x'])==root
            assert strategy.cells(first['o'])==O5
            counts['actual_fifth_roots']+=1
            for p in sorted(BOARD-root-O5):
                node=step(first,p);counts['actual_X5_X6_histories']+=1
                key=(node['kind'],tuple(node['x']),tuple(node['o']))
                multiplicity[key]+=1
                if key not in frontier:frontier[key]=node
                else:assert node==frontier[key]
            if counts['actual_fifth_roots']%16==0:
                print('FIFTH ROOTS',counts['actual_fifth_roots'],
                      'actual calls',counts['actual_calls'],flush=True)
        assert counts['actual_fifth_roots']==116 and counts['actual_X5_X6_histories']==13340
        assert len(frontier)==6670
        split=Counter(node['kind'] for node in frontier.values())
        assert split['forced']==3 and split['interception_pair']==227 and split['interception104']==115
        assert split['dual']+split['finite_dual']==6325
        for n,node in enumerate(frontier.values()):
            if node['kind'] in ('dual','finite_dual'):
                enqueue(node,'normal');continue
            x,o=strategy.cells(node['x']),strategy.cells(node['o'])
            key=(node['kind'],tuple(node['x']),tuple(node['o']))
            counts['ordered_guard_X5_X6_X7_histories']+=multiplicity[key]*len(BOARD-x-o)
            for p in sorted(BOARD-x-o):
                child=step(node,p);counts['actual_guard_X7_replies']+=1
                if child['kind'] in ('dual','finite_dual'):enqueue(child,'postblock')
                else:finish(child)
            if n%128==0:print('GUARD PREFIX',n,'actual calls',counts['actual_calls'],flush=True)
        assert counts['actual_guard_X7_replies']==345*113
        assert counts['ordered_guard_X5_X6_X7_histories']==77970

        while queue:
            node,ends=queue.popleft();x,o=strategy.cells(node['x']),strategy.cells(node['o'])
            r,t=ends;xm,om=mask(x),mask(o)
            assert len(x)==len(o)<=7 and not won(xm) and not won(om)
            assert {r,t}<=BOARD-x-o and not holes(xm,om)
            assert any({r,t}<=line<=o|{r,t} for line in family.lines)
            counts['counter_states_O'+str(len(o))]+=1;quiet=[]
            for p in sorted(BOARD-x-o):
                xx=x|{p};xxm=mask(xx);assert not won(xxm)
                if p in ends:
                    child=step(node,p);assert child['reply']==(t if p==r else r)
                    finish(child);counts['actual_counter_endpoint_replies']+=1;continue
                hs=holes(xxm,om);assert len(hs)<=1 and not any(h&(1<<r|1<<t) for h in hs)
                if hs:
                    hole,=hs;h=hole.bit_length()-1
                    child=step(node,p);assert child['reply']==h
                    counts['actual_common_block_replies']+=1
                    if child['kind']=='OWIN':finish(child)
                    else:enqueue(child,'common_block')
                else:
                    # A quiet real arrival can take t and threaten r. Both
                    # virtual source policies have a pure legal response to p.
                    # On the forced r move its saved response has identical
                    # occupied sets; every other X move permits actual O win.
                    oo=o|{t};assert t in BOARD-xx-o and r in BOARD-xx-oo
                    assert won(mask(oo|{r})) and live(xxm,mask(oo))<=3
                    for u in ends:assert not won(mask(xx|{u}))
                    quiet.append(p);counts['quiet_counter_histories_bound_geometrically']+=1
            if quiet:
                child=step(node,quiet[0])
                if child['kind']=='OWIN':finish(child)
                else:
                    assert child['kind']=='counter' and child['policy']['forced_x']==r
                    answer=step(child,r);assert answer['kind'] in ('handoff','OWIN');finish(answer)
                    cx,co=strategy.cells(child['x']),strategy.cells(child['o'])
                    outside=sorted(BOARD-cx-co-{r})
                    assert live(mask(cx),mask(co))<=3
                    if outside:
                        answer=step(child,outside[0]);assert answer['kind']=='OWIN' and answer['reply']==r
                        finish(answer)
                    counts['actual_counter_interface_settlements']+=1
            if sum(counts['counter_states_O'+str(k)] for k in (6,7,8))%256==0:
                print('COUNTERS',len(counter_seen)-len(queue),'remaining',len(queue),flush=True)
        assert maximum<=9
        assert len(counter_seen)==6691
        assert counts['counter_states_O6']==6325 and counts['counter_states_O7']==366
        assert counts['actual_common_block_replies']==768
        assert counts['quiet_counter_histories_bound_geometrically']==741201
        family.pin_check();assert all(s.meta(s.ROOT/rel)==pin for rel,pin in inputs.items())
        assert resource.getrusage(resource.RUSAGE_SELF).ru_maxrss<=240*1024
    now=(s.v.defender,s.v.cache,s.v.verified_nodes,s.v.nodes,s.v.terminals,s.v.max_round,
         resource.getrlimit(resource.RLIMIT_AS),s.response.defender,s.response.setup)
    assert all(a is b for a,b in zip(old[:3],now[:3])) and old[3:]==now[3:]
    report={'format':'MARKER114-ACTUAL-VERIFIED-V1','complete':True,
            'scope':'Exactly116 X5={0,1,91,114,a} roots against O4={4,33,43,62}, actual O5=20. No broader opening claim.',
            'maximum_round':9,'counts':dict(counts),'unique_X6_partition':dict(split),
            'counter_boards':len(counter_seen),'actual_binding_sha256':digest.hexdigest(),
            'all_initial_and_guard_actual_replies_replayed':True,
            'repeated_guard_histories_have_identical_full_controller_states':True,
            'all_counter_endpoint_and_forced_replies_replayed':True,
            'quiet_counter_replies_bound_by_pure_source_theorem_and_exhaustive_geometry':True,
            'all_quiet_counter_callbacks_replayed':False,
            'source_premises':'Both pure ghost sources and all literal/take31 components require complete byte-bound fresh gates.',
            'proof_inputs':inputs,'runtime_state_restored':True,
            'seconds':round(monotonic()-begun,3),'peak_rss_kib':resource.getrusage(resource.RUSAGE_SELF).ru_maxrss}
    print(json.dumps({k:z for k,z in report.items() if k!='proof_inputs'},sort_keys=True),flush=True)

    return deterministic(report)
