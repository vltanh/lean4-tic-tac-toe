"""Fresh pure-source replay and all nonterminal ordinary fiber branches."""
if not __debug__:
    raise RuntimeError('Assertions required.')

from collections import Counter
from pathlib import Path
import argparse
import hashlib
import json
import resource
import sys
import time

HERE=Path(__file__).resolve().parent
sys.path.insert(0,str(HERE))
import strategy as s
import pair24_domains as d
from pair24_proof import bounded_runtime,v,lift,response
from four_round import verify as four
import threat_closure_replay as replay


def verify(report_path=None):
    begun=time.monotonic();pins=s.proof_inputs();counts=Counter();digest=hashlib.sha256()
    old=(v.defender,four.defender,replay.defender,lift.defender,response.defender,
         v.cache,v.verified_nodes,v.nodes,v.terminals,v.max_round,resource.getrlimit(resource.RLIMIT_AS))
    with bounded_runtime() as exact:
        geometry=[d.forced_geometry(pair) for pair in d.PAIRS]
        assert all(z['counts']['maximum_blocks']<=1 for z in geometry)
        f=s.Family(require_complete=False)
        for pair in d.PAIRS:
            pairset=frozenset(pair);source=f.data[pair]
            for e in d.ENDPOINTS:
                mate,=d.ENDPOINTS-{e}
                for p in d.variables(pair):
                    x=d.BASE|pairset|{e,p};o=d.NORMAL|{mate}
                    assert not d.won(x) and not d.holes(x,d.NORMAL)
                    v.check_cert(set(x),set(o),source['normal'][str(e)][str(p)])
                    counts['fresh_virtual_permanent_leaves']+=1
            double=source['double'];x=d.BASE|pairset|d.ENDPOINTS
            v.check_cert(set(x),set(d.NORMAL)|{double['reply']},double['certificate'])
            counts['fresh_double_leaves']+=1
            before=v.terminals
            v.verify_node(f.collisions[pair],(set(d.BASE|pairset|{104}),set(d.O5|{4})))
            counts['fresh_collision_permanent_leaves']+=v.terminals-before
            assert v.max_round<=8
            print('SOURCE',list(pair),'224 pure ghost leaves; collision replay complete',flush=True)
            exact.cache_clear();v.local_setup.cache_clear();v.cache.clear();lift.setup.cache_clear()

        def step(before,xp,after):
            x,o=d.cells(before['x']),d.cells(before['o'])
            xx,oo=d.cells(after['x']),d.cells(after['o']);q=after['reply']
            assert type(xp) is int and xp in d.BOARD-x-o and xx==x|{xp}
            assert not d.won(xx)
            if q is None:
                assert after['kind']=='DRAW' and oo==o and xx|oo==d.BOARD
            else:
                assert type(q) is int and q in d.BOARD-xx-o and oo==o|{q}
                assert len(xx)==len(oo)
                if before['kind']!='handoff':assert len(oo)<=9
            if after['kind']=='OWIN':assert d.won(oo)
            counts['actual_calls']+=1;counts['actual_O'+str(len(oo))]+=1
            digest.update(json.dumps([sorted(xx),sorted(oo),q,after['kind']],separators=(',',':')).encode())
            if counts['actual_calls']%500==0 and v.local_setup.cache_info().currsize>5000:
                exact.cache_clear();v.local_setup.cache_clear();lift.setup.cache_clear()
            return after

        def terminal(node):
            assert node['kind'] in ('handoff','OWIN','DRAW')
            assert len(node['o'])<=9
            counts['terminal_'+node['kind']]+=1
            if node['kind']=='handoff':s.flat(node['certificate'])

        def walk(node):
            x,o=d.cells(node['x']),d.cells(node['o'])
            assert node['kind'] in ('dual','one','collision')
            if node['kind']=='dual':assert len(o)<=7
            for xp in sorted(d.BOARD-x-o):
                child=step(node,xp,f.advance(node,xp))
                if child['kind'] in ('handoff','OWIN','DRAW'):
                    terminal(child)
                elif child['kind']=='dual':
                    assert len(child['o'])==7 and len(o)==6
                    assert d.holes(d.cells(child['x']),o)=={child['reply']}
                    counts['actual_common_blocks']+=1
                    walk(child)
                elif child['kind']=='collision':
                    assert len(child['o'])==7
                    walk(child)
                else:
                    assert child['kind']=='counter' and len(child['o'])<=8
                    cx,co=d.cells(child['x']),d.cells(child['o'])
                    image=d.xy if child['swap'] else lambda p:p
                    forced=image(child['source']['forced_x'])
                    assert forced in d.BOARD-cx-co and d.won(co|{forced})
                    assert not d.holes(cx,co) and d.bound(cx,co)<=3
                    # Every nonforced X move leaves the same real O win;
                    # the live<=3 check excludes an intervening X win.
                    outside=sorted(d.BOARD-cx-co-{forced})
                    counts['counter_nonforced_histories_bound_geometrically']+=len(outside)
                    result=step(child,forced,f.advance(child,forced));terminal(result)
                    assert result['kind'] in ('handoff','OWIN')
                    if outside:
                        result=step(child,outside[0],f.advance(child,outside[0]));terminal(result)
                        assert result['kind']=='OWIN' and result['reply']==forced
                    counts['actual_counter_settlements']+=1

        for root in sorted(d.physical_roots(),key=lambda x:sorted(x)):
            first=f.start(root)
            assert d.cells(first['x'])==root and d.cells(first['o'])==d.BEFORE|{first['reply']}
            assert d.bound(root,d.cells(first['o']))<=2
            counts['actual_fifth_roots']+=1
            for xp in sorted(d.BOARD-root-d.cells(first['o'])):
                child=step(first,xp,f.advance(first,xp))
                counts['actual_sixth_prefixes']+=1
                walk(child)
            # Exercise continued pure play after one actual terminal cut.
            pair,swap=d.identify(root);image=d.xy if swap else lambda p:p
            node=step(first,image(41),f.advance(first,image(41)))
            p=image(min(d.variables(pair)))
            node=step(node,p,f.advance(node,p))
            assert node['kind']=='handoff'
            p=min(d.BOARD-d.cells(node['x'])-d.cells(node['o']))
            step(node,p,f.advance(node,p));counts['continued_handoffs']+=1
            assert resource.getrusage(resource.RUSAGE_SELF).ru_maxrss<=240*1024
            print('ACTUAL',sorted(root),'calls',counts['actual_calls'],flush=True)
            exact.cache_clear();v.local_setup.cache_clear();v.cache.clear();lift.setup.cache_clear()
        assert counts['fresh_virtual_permanent_leaves']==224*len(d.PAIRS)
        assert counts['fresh_double_leaves']==len(d.PAIRS)
        assert counts['actual_fifth_roots']==len(d.physical_roots())==4
        assert counts['actual_sixth_prefixes']==115*4
        assert counts['continued_handoffs']==4
        f.pin_check();assert s.proof_inputs()==pins
    now=(v.defender,four.defender,replay.defender,lift.defender,response.defender,
         v.cache,v.verified_nodes,v.nodes,v.terminals,v.max_round,resource.getrlimit(resource.RLIMIT_AS))
    assert all(a is b for a,b in zip(old[:7],now[:7])) and old[7:]==now[7:]
    report={'format':'OWNED124-PAIR24-FIBERS-VERIFIED-V1','complete':True,
            'roots':[sorted(x) for x in sorted(d.physical_roots(),key=lambda x:sorted(x))],
            'before_o4':sorted(d.BEFORE),'maximum_round':9,'counts':dict(counts),
            'forced_geometry':geometry,'actual_binding_sha256':digest.hexdigest(),
            'all_nonterminal_actual_branches_replayed':True,
            'nonforced_counter_moves_bound_by_live_incidence_and_actual_O_win':True,
            'discovery_coverage_used':False,'all_source_leaves_replayed_from_original_certificates':True,
            'runtime_state_restored':True,'proof_inputs':pins}
    text=json.dumps(report,indent=2,sort_keys=True)+'\n'
    (HERE/'verified.json').write_text(text)
    run={'complete':True,'seconds':round(time.monotonic()-begun,3),
         'peak_rss_kib':resource.getrusage(resource.RUSAGE_SELF).ru_maxrss,
         'receipt':s.meta(HERE/'verified.json'),'counts':dict(counts)}
    if report_path:
        assert report_path.resolve() not in {s.ROOT/name for name in pins}|{HERE/'verified.json'}
        report_path.write_text(json.dumps(run,indent=2,sort_keys=True)+'\n')
    print(json.dumps(run,sort_keys=True),flush=True)
    return report


if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--report',type=Path)
    args=p.parse_args();verify(args.report)
