"""Fresh exact replay of all seven pure small books and their actual adapters."""
if not __debug__:
    raise RuntimeError('Assertions required.')
from time import monotonic
import json,resource
from pathlib import Path
import sys
sys.path.insert(0,str(Path(__file__).resolve().parent.parent))
from general43_guard import literal_source as s
from endpoint0_120.proof import bounded_runtime,v,four,replay
from three_round import lift_response as lift
from delayed_counter import response

def main():
    began=monotonic();pins=s.proof_inputs();family=s.Family(require_complete=False)
    assert set(s.d.LINES)==set(map(frozenset,v.LINES))
    old=(v.defender,four.defender,replay.defender,lift.defender,response.defender,
         v.cache,v.verified_nodes,v.nodes,v.terminals,v.max_round,resource.getrlimit(resource.RLIMIT_AS))
    calls=continued=0
    with bounded_runtime() as exact:
        lift.defender=response.defender=exact;lift.setup.cache_clear()
        try:
            for name in s.NAMES:
                x,o=s.d.CASES[name];node=family.books[name]
                assert max(len(e&x) for e in s.d.LINES if not e&o)<=2
                v.verify_node(node,(set(x),set(o)))
                parent=family.start(name);calls+=1
                assert parent['x']==sorted(x) and parent['o']==sorted(o)
                sample=None
                for xp in sorted(s.d.BOARD-x-o):
                    child=family.advance(parent,xp);calls+=1
                    assert child['kind']=='handoff' and child['x']==sorted(x|{xp})
                    assert child['o']==sorted(o|{child['reply']})
                    if sample is None:sample=child
                xp=min(s.d.BOARD-frozenset(sample['x'])-frozenset(sample['o']))
                nxt=family.advance(sample,xp);calls+=1;continued+=1
                assert nxt['kind']in ('handoff','OWIN')
                assert nxt['x']==sorted(set(sample['x'])|{xp})
            assert (v.nodes,v.terminals,v.max_round)==(7,791,7)
        finally:lift.setup.cache_clear();lift.defender,response.defender=old[3:5]
    now=(v.defender,four.defender,replay.defender,lift.defender,response.defender,
         v.cache,v.verified_nodes,v.nodes,v.terminals,v.max_round,resource.getrlimit(resource.RLIMIT_AS))
    assert all(a is b for a,b in zip(old[:7],now[:7])) and old[7:]==now[7:]
    family.pin_check();assert s.proof_inputs()==pins
    assert resource.getrusage(resource.RUSAGE_SELF).ru_maxrss<=240*1024
    report={'format':'GENERAL-SWAPPED43-LITERALS-VERIFIED-V1','complete_exact_books':True,
        'complete_fifth_controller':False,'books':7,'pure_H7_leaves':791,'maximum_source_round':7,
        'all_local_games_fresh':True,'all_actual_bindings_fresh':True,'all_terminal_leaves_pure':True,
        'actual_source_calls':calls,'continued_pure_handoffs':continued,
        'ordinary_OWIN_shortcuts_in_source':0,'winning_X_exclusions':0,
        'saved_semantic_answers_used':False,'discovery_code_imported':False,'runtime_restored':True,'files':pins}
    out=s.HERE/'literal_verified.json';tmp=out.with_suffix('.json.tmp')
    tmp.write_text(json.dumps(report,indent=2,sort_keys=True)+'\n');tmp.replace(out)
    assert s.Family().pins==pins
    print(json.dumps({**{k:z for k,z in report.items() if k!='files'},
        'seconds':round(monotonic()-began,3),'peak_rss_kib':resource.getrusage(resource.RUSAGE_SELF).ru_maxrss},sort_keys=True),flush=True)

if __name__=='__main__':main()
