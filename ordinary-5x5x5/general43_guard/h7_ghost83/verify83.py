"""Fresh mixed source proof: exact zeros, original games, and every actual matching."""
if not __debug__:
    raise RuntimeError('Assertions required.')
from array import array
from pathlib import Path
from time import monotonic
import json,resource,subprocess,sys,tempfile
sys.path.insert(0,str(Path(__file__).resolve().parent.parents[1]))
from general43_guard.h7_ghost83 import source83 as s
from endpoint0_120.proof import bounded_runtime,bulk,v,four,replay
from three_round import lift_response as lift
from delayed_counter import response

HERE=s.HERE;ROOT=s.ROOT;CASE=s.CASE;d=s.d

def main():
    begun=monotonic();geo=d.geometry();assert set(d.LINES)==set(map(frozenset,v.LINES))
    pins=s.proof_inputs();family=s.Family(require_complete=False)
    forced={row['index']:row['reply7'] for row in geo['forced_positions']}
    used=set();bindings=0;source_calls=continued=0
    old=(v.defender,four.defender,replay.defender,lift.defender,response.defender,
         v.cache,v.verified_nodes,v.nodes,v.terminals,v.max_round,resource.getrlimit(resource.RLIMIT_AS))
    with bounded_runtime() as exact:
        lift.defender=response.defender=exact;lift.setup.cache_clear()
        try:
            for index,x in d.roots():
                token=family.tokens[index]
                if token:
                    final,axis,masks=family.table['supports'][token-1]
                    o=frozenset(v.cells(final));q,=o-d.BEFORE
                    assert o==d.BEFORE|{q} and q in d.BOARD-x-d.BEFORE and not d.won(o)
                    if index in forced:assert q==forced[index]
                    used.add(token);continue
                row=family.late[index];assert set(row)=={'reply','node'}
                q,node=row['reply'],row['node']
                assert type(q)is int and q in d.BOARD-x-d.BEFORE
                if index in forced:assert q==forced[index]
                o=d.BEFORE|{q};assert not d.won(o)
                assert set(node)=={'x','o','book','unknown'} and node['unknown']==[]
                assert node['x']==sorted(x) and node['o']==sorted(o)
                entries=v.indexed_book(node['book']);assert set(entries)==d.BOARD-x-o and len(entries)==111
                for xp,entry in entries.items():
                    assert isinstance(entry,list) and len(entry)==2
                    r,cert=entry;assert type(r)is int and r in d.BOARD-x-o-{xp}
                    assert isinstance(cert,list) and len(cert)==2 and not d.won(o|{r})
                v.verify_node(node,(set(x),set(o)));bindings+=111
                actual=family.start(sorted(x));source_calls+=1
                assert actual['kind']=='reserve' and actual['reply']==q
                for xp in sorted(entries):
                    child=family.advance(actual,xp)
                    assert child['kind']=='handoff' and child['x']==sorted(x|{xp})
                    assert child['o']==sorted(o|{child['reply']});source_calls+=1
            assert used==set(range(1,len(family.table['supports'])+1))
            assert (v.nodes,v.terminals)==(len(family.late),bindings)
            assert v.max_round==(8 if family.late else 0)
            with tempfile.TemporaryDirectory(prefix='fresh83-',dir=HERE) as temporary:
                tmp=Path(temporary);data,total=bulk.load_table(HERE/'table.json');assert total==6441
                bulk.write_normalized(data,tmp/'table.txt')
                tokens=array('I',(t if t else 0xfffffffe for t in family.tokens))
                if sys.byteorder!='little':tokens.byteswap()
                (tmp/'coverage.bin').write_bytes(tokens.tobytes())
                cpp='#define FIVECUBE_BULK_ALLOW_DEFERRED\n#include '+json.dumps(str(CASE/'bulk_verify/check.cpp'))+'\n'
                (tmp/'check.cpp').write_text(cpp)
                subprocess.run(['c++','-O3','-std=c++20',str(tmp/'check.cpp'),'-o',str(tmp/'check')],check=True)
                subprocess.run([str(tmp/'check'),str(tmp/'table.txt'),str(tmp/'coverage.bin'),'--audit-hall'],check=True)
            samples=[(i,x) for i,x in d.roots() if family.tokens[i]][:8]
            for index,x in samples:
                node=family.start(sorted(x));assert node['kind']=='handoff';source_calls+=1
                xp=min(d.BOARD-x-frozenset(node['o']))
                child=family.advance(node,xp);assert child['kind'] in ('handoff','OWIN')
                assert child['x']==sorted(x|{xp});continued+=1;source_calls+=1
        finally:
            lift.setup.cache_clear();lift.defender,response.defender=old[3:5]
    now=(v.defender,four.defender,replay.defender,lift.defender,response.defender,
         v.cache,v.verified_nodes,v.nodes,v.terminals,v.max_round,resource.getrlimit(resource.RLIMIT_AS))
    assert all(a is b for a,b in zip(old[:7],now[:7])) and old[7:]==now[7:]
    family.pin_check();assert s.proof_inputs()==pins
    assert resource.getrusage(resource.RUSAGE_SELF).ru_maxrss<=240*1024
    report={'format':'GENERAL-SWAPPED43-GHOST83-VERIFIED-V1','complete_exact_source':True,
        'complete_fifth_controller':False,'complete_third_controller':False,'positions':6441,
        'direct_H7_positions':sum(bool(t) for t in family.tokens),'deferred_H7_positions':len(family.late),
        'pure_H8_replies':bindings,'maximum_source_round':8 if family.late else 7,
        'all_terminal_leaves_pure':True,'ordinary_OWIN_shortcuts_in_source':0,'winning_X_exclusions':0,
        'all_local_games_fresh':True,'all_actual_matchings_fresh':True,'Hall_and_matching_agree':True,
        'actual_source_calls':source_calls,'continued_pure_handoffs':continued,'geometry':geo,
        'discovery_code_imported':False,'saved_semantic_answers_used':False,'runtime_restored':True,
        'files':pins}
    out=HERE/'verified.json';tmp=HERE/'verified.json.tmp'
    tmp.write_text(json.dumps(report,indent=2,sort_keys=True)+'\n');tmp.replace(out)
    assert s.Family().pins==pins
    performance={'seconds':round(monotonic()-begun,3),
                 'peak_rss_kib':resource.getrusage(resource.RUSAGE_SELF).ru_maxrss}
    print(json.dumps({**{k:z for k,z in report.items() if k not in ('files','geometry')},
                      **performance},sort_keys=True),flush=True)

if __name__=='__main__':main()
