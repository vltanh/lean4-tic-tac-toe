"""Exact finite delta for the four additional early81 fifth starts."""
if not __debug__:
    raise RuntimeError('Assertions are required.')

from collections import Counter
from pathlib import Path
from time import monotonic
import hashlib,json,resource
from . import strategy as e
from .proof import response_runtime, deterministic

HERE=Path(__file__).resolve().parent
b,s=e.base,e.s


def verify():
    begun=monotonic();counts=Counter();digest=hashlib.sha256()
    old=(s.v.defender,s.v.cache,s.v.verified_nodes,s.v.nodes,s.v.terminals,s.v.max_round,
         resource.getrlimit(resource.RLIMIT_AS),s.response.defender,s.response.setup)
    with response_runtime():
        family=e._Engine();inputs=dict(family.inputs)
        def step(node,p):
            x,o=b.cells(node['x']),b.cells(node['o'])
            answer=family.advance(node,p);xx,oo=b.cells(answer['x']),b.cells(answer['o'])
            q=answer['reply']
            assert p in b.BOARD-x-o and xx==x|{p} and not s.v.won(xx)
            assert type(q)is int and q in b.BOARD-xx-o and oo==o|{q}
            assert len(xx)==len(oo)<=8
            counts['actual_calls']+=1;counts['actual_O'+str(len(oo))]+=1
            digest.update(json.dumps([sorted(xx),sorted(oo),q,answer['kind']],
                                     separators=(',',':')).encode())
            return answer
        seen_sources=set()
        def finish(node):
            x,o=b.cells(node['x']),b.cells(node['o'])
            if node['kind']=='OWIN':
                assert s.v.won(o);counts['O_wins']+=1;return
            if node['kind']=='handoff':
                s.v.check_cert(x,o,node['certificate']);counts['handoffs']+=1;return
            assert node['kind']=='source' and len(x)==len(o)==7
            policy=node['policy'];assert policy['x']==node['x'] and policy['o']==node['o']
            key=(tuple(node['x']),tuple(node['o']),policy['mode'])
            counts['bound_later_source_entries']+=1
            if key in seen_sources:return
            seen_sources.add(key)
            if policy['mode']=='book':
                assert set(s.v.indexed_book(policy['node']['book']))==b.BOARD-x-o
                for p in sorted(b.BOARD-x-o):
                    child=step(node,p);assert child['kind'] in ('handoff','OWIN');finish(child)
                    counts['actual_literal_H8_replies']+=1
            else:
                assert policy['mode']=='extension83' and x>=family.base83 and o==family.o83
                assert not s.holes(x,o,family.lines)
                for p in b.BOARD-x-o:
                    assert not s.v.won(x|{p})
                    counts['extension_source_reply_bindings']+=1
                child=step(node,min(b.BOARD-x-o))
                assert child['kind'] in ('handoff','OWIN');finish(child)
                counts['actual_extension_interface_calls']+=1

        new_frontiers={}
        for a in sorted(e.EXTRA):
            x5=b.F|{a};first=family.start(sorted(x5))
            assert first['reply']==20 and b.cells(first['x'])==x5 and b.cells(first['o'])==b.O5
            counts['additional_fifth_roots']+=1
            for p in sorted(b.BOARD-x5-b.O5):
                child=step(first,p);counts['additional_setup_histories']+=1
                xx=x5|{p};variables=xx-b.F;old_a=sorted(variables&b.A)
                if old_a:
                    inserted,=variables-{old_a[0]}
                    parent=b._Engine.start(family,sorted(b.F|{old_a[0]}))
                    prior=b._Engine.advance(family,parent,inserted)
                    assert prior==child
                    counts['unchanged_prior_post_O6_states']+=1
                else:
                    key=(tuple(child['x']),tuple(child['o']))
                    if key in new_frontiers:assert new_frontiers[key]==child
                    else:new_frontiers[key]=child
                    counts['new_frontier_ordered_histories']+=1
        assert counts['additional_setup_histories']==460
        assert counts['unchanged_prior_post_O6_states']==448
        assert counts['new_frontier_ordered_histories']==12 and len(new_frontiers)==6
        for node in new_frontiers.values():
            x,o=b.cells(node['x']),b.cells(node['o'])
            assert len(x)==len(o)==6 and not s.holes(x,o,family.lines)
            for p in sorted(b.BOARD-x-o):
                child=step(node,p);counts['new_frontier_X7_replies']+=1;finish(child)
        assert counts['new_frontier_X7_replies']==678
        free=b.BOARD-b.F-b.O4
        assert len(free)==117 and free-e.DOMAIN=={20}
        family.pin_check();assert all(s.meta(s.ROOT/rel)==pin for rel,pin in inputs.items())
        assert resource.getrusage(resource.RUSAGE_SELF).ru_maxrss<=240*1024
    now=(s.v.defender,s.v.cache,s.v.verified_nodes,s.v.nodes,s.v.terminals,s.v.max_round,
         resource.getrlimit(resource.RLIMIT_AS),s.response.defender,s.response.setup)
    assert all(a is z for a,z in zip(old[:3],now[:3])) and old[3:]==now[3:]
    report={'format':'EARLY0-EARLY81-FOUR-ROOT-DELTA-V1','complete':True,
            'scope':'Four additional X5=F+a starts for a in {41,83,104,112}; actual O5=20.',
            'combined_fifth_roots':116,'maximum_round':10,'new_frontier_maximum_round':8,
            'counts':dict(counts),'source_premises':'Fresh source replay and the preceding complete 112-root actual gate.',
            'prior_actual_gate_replayed':True,'fresh_source_archives_replayed':True,
            'actual_binding_sha256':digest.hexdigest(),'proof_inputs':inputs,
            'fourth_root':sorted(b.F),'before_fourth_o3':sorted(b.O4-{43}),
            'reply4':43,'covered_X5_children':116,'remaining_X5_moves':[20],
            'complete_fourth_or_third_claim':False,'runtime_state_restored':True,
            'seconds':round(monotonic()-begun,3),
            'peak_rss_kib':resource.getrusage(resource.RUSAGE_SELF).ru_maxrss}
    print(json.dumps({k:v for k,v in report.items() if k!='proof_inputs'},sort_keys=True),flush=True)

    return deterministic(report)
