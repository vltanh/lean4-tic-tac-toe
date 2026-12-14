"""Fresh source and exhaustive actual-setup gate for the special104 fifth."""
if not __debug__:
    raise RuntimeError('Assertions required.')
from array import array
from pathlib import Path
from time import monotonic
import json,resource,subprocess,sys,tempfile
sys.path.insert(0,str(Path(__file__).resolve().parent.parents[1]))
from general43_guard.special104_main import source104 as s
from endpoint0_120.proof import bounded_runtime,bulk,v,four,replay
from three_round import lift_response as lift
from delayed_counter import response

HERE=s.HERE;ROOT=s.ROOT;CASE=s.CASE;d=s.d

def flat_children(node,x,o):
    entries=s.exact_book(node,x,o)
    assert len(entries)==111 and len(x)==len(o)==7
    for xp,(q,cert) in entries.items():
        assert type(q)is int and q in d.BOARD-x-o-{xp}
        assert isinstance(cert,list) and len(cert)==2 and not d.won(o|{q})
        assert not d.won(x|{xp})
        hs=d.holes(x|{xp},o)
        if hs:assert hs=={q}
    return entries

def main():
    begun=monotonic();geometry=d.geometry();assert set(d.LINES)==set(map(frozenset,v.LINES))
    pins=s.proof_inputs();family=s.Family(require_complete=False)
    forced={r['index']:r['reply7'] for r in geometry['forced_positions']}
    used=set();main_later=early_later=early_direct=0
    source_calls=setup_bindings=later_calls=continued=max_round=0
    examples={}
    old=(v.defender,four.defender,replay.defender,lift.defender,response.defender,
         v.cache,v.verified_nodes,v.nodes,v.terminals,v.max_round,resource.getrlimit(resource.RLIMIT_AS))
    with bounded_runtime()as exact:
        lift.defender=response.defender=exact;lift.setup.cache_clear()
        try:
            for index,x in d.roots():
                token=family.tokens[index]
                if token:
                    final,axis,masks=family.table['supports'][token-1]
                    o=frozenset(v.cells(final));q,=o-d.BEFORE
                    assert o==d.BEFORE|{q} and q in d.BOARD-x-d.BEFORE and not d.won(o)
                    if index in forced:assert q==forced[index]
                    used.add(token)
                else:
                    row=family.late[index];assert set(row)=={'reply','node'}
                    q,node=row['reply'],row['node']
                    assert type(q)is int and q in d.BOARD-x-d.BEFORE
                    if index in forced:assert q==forced[index]
                    o=d.BEFORE|{q};assert not d.won(o)
                    flat_children(node,x,o);v.verify_node(node,(set(x),set(o)));main_later+=111
            assert used==set(range(1,len(family.table['supports'])+1))
            early_deferred=[]
            for xp,(q,result) in family.early_entries.items():
                x=d.EARLY_X|{xp};o=d.EARLY_O|{q}
                assert type(q)is int and q in d.BOARD-x-d.EARLY_O and not d.won(x) and not d.won(o)
                hs=d.holes(x,d.EARLY_O)
                if hs:assert hs=={q}
                if isinstance(result,list):
                    assert len(result)==2;early_direct+=1
                else:
                    flat_children(result,x,o);early_deferred.append(xp);early_later+=111
            assert early_direct==112 and early_deferred==[121]
            v.verify_node(family.early,(set(d.EARLY_X),set(d.EARLY_O)))
            assert v.nodes==len(family.late)+2
            assert v.terminals==main_later+early_direct+early_later and v.max_round==8
            with tempfile.TemporaryDirectory(prefix='fresh104-',dir=HERE)as temporary:
                tmp=Path(temporary);data,total=bulk.load_table(HERE/'table.json');assert total==6441
                bulk.write_normalized(data,tmp/'table.txt')
                tokens=array('I',(t if t else 0xfffffffe for t in family.tokens))
                if sys.byteorder!='little':tokens.byteswap()
                (tmp/'coverage.bin').write_bytes(tokens.tobytes())
                (tmp/'check.cpp').write_text('#define FIVECUBE_BULK_ALLOW_DEFERRED\n#include '+
                    json.dumps(str(CASE/'bulk_verify/check.cpp'))+'\n')
                subprocess.run(['c++','-O3','-std=c++20',str(tmp/'check.cpp'),'-o',str(tmp/'check')],check=True)
                subprocess.run([str(tmp/'check'),str(tmp/'table.txt'),str(tmp/'coverage.bin'),'--audit-hall'],check=True)
            first=family.start(sorted(d.BASE));source_calls+=1
            assert first=={'kind':'setup6','reply':41,'x':sorted(d.BASE),'o':sorted(d.O5)}
            seen_main=set();seen_early=set();prefixes=0
            for xp in sorted(d.BOARD-d.BASE-d.O5):
                sixth=family.advance(first,xp);source_calls+=1;prefixes+=1
                x=d.BASE|{xp};q6=83 if xp==31 else 31;o=d.O5|{q6}
                assert sixth['reply']==q6 and sixth['x']==sorted(x) and sixth['o']==sorted(o)
                assert sixth['kind']==('early7'if xp==31 else'main7')
                for yp in sorted(d.BOARD-x-o):
                    seventh=family.advance(sixth,yp);source_calls+=1;setup_bindings+=1
                    xx=x|{yp};q=seventh['reply'];oo=o|{q}
                    assert q in d.BOARD-xx-o and seventh['x']==sorted(xx) and seventh['o']==sorted(oo)
                    assert seventh['kind']in('handoff','reserve') and not d.won(xx) and not d.won(oo)
                    if xp==31:seen_early.add(yp);branch='early'
                    else:seen_main.add(d.index(xx));branch='main'
                    if seventh['kind']=='handoff':
                        max_round=max(max_round,7);examples.setdefault(branch+'_direct',seventh)
                    else:
                        legal=d.BOARD-xx-oo;assert len(legal)==111
                        for zp in sorted(legal):
                            eighth=family.advance(seventh,zp);source_calls+=1;later_calls+=1
                            assert eighth['kind']=='handoff' and eighth['x']==sorted(xx|{zp})
                            assert eighth['o']==sorted(oo|{eighth['reply']})
                            assert eighth['reply']in d.BOARD-xx-oo-{zp}
                            assert not d.won(frozenset(eighth['o']))
                            max_round=max(max_round,8);examples.setdefault(branch+'_reserve',eighth)
            assert prefixes==115 and setup_bindings==12995
            assert seen_main==set(range(6441)) and seen_early==set(d.BOARD-d.EARLY_X-d.EARLY_O)
            assert later_calls==2*main_later+early_later and max_round==8
            assert {'main_direct','early_direct','early_reserve'}<=set(examples)
            if family.late:assert 'main_reserve'in examples
            for key,node in sorted(examples.items()):
                for _ in range(2):
                    x,o=frozenset(node['x']),frozenset(node['o']);xp=min(d.BOARD-x-o)
                    node=family.advance(node,xp);source_calls+=1;continued+=1
                    assert node['kind']in('handoff','OWIN','DRAW') and node['x']==sorted(x|{xp})
                    if node['kind']=='DRAW':assert node['reply']is None and node['o']==sorted(o)
                    else:assert node['reply']in d.BOARD-x-o-{xp} and node['o']==sorted(o|{node['reply']})
                    if node['kind']!='handoff':break
        finally:
            lift.setup.cache_clear();lift.defender,response.defender=old[3:5]
    now=(v.defender,four.defender,replay.defender,lift.defender,response.defender,
         v.cache,v.verified_nodes,v.nodes,v.terminals,v.max_round,resource.getrlimit(resource.RLIMIT_AS))
    assert all(a is b for a,b in zip(old[:7],now[:7])) and old[7:]==now[7:]
    family.pin_check();assert s.proof_inputs()==pins
    assert resource.getrusage(resource.RUSAGE_SELF).ru_maxrss<=240*1024
    report={'format':'GENERAL-SWAPPED43-SPECIAL104-VERIFIED-V1','complete_fifth_controller':True,
        'complete_third_controller':False,'x5':sorted(d.BASE),'o4':sorted(d.O4),'reply5':41,
        'normal_reply6':31,'early31_reply6':83,'main_positions':6441,
        'main_direct_H7_positions':sum(bool(t)for t in family.tokens),'main_deferred_H7_positions':len(family.late),
        'main_pure_H8_replies':main_later,'early31_positions':113,'early31_direct_H7':early_direct,
        'early31_deferred_H7':1,'early31_pure_H8_replies':early_later,
        'maximum_handoff_round':max_round,'all_terminal_leaves_pure':True,'winning_X_exclusions':0,
        'ordinary_OWIN_shortcuts_in_sources':0,'all_local_games_fresh':True,'all_actual_matchings_fresh':True,
        'Hall_and_matching_agree':True,'actual_sixth_prefixes':prefixes,'actual_setup_bindings':setup_bindings,
        'actual_later_replies':later_calls,'actual_source_calls':source_calls,'continued_pure_handoffs':continued,
        'continued_branches':sorted(examples),'geometry':geometry,'discovery_code_imported':False,
        'saved_semantic_answers_used':False,'runtime_restored':True,'files':pins}
    out=HERE/'verified.json';tmp=HERE/'verified.json.tmp'
    tmp.write_text(json.dumps(report,indent=2,sort_keys=True)+'\n');tmp.replace(out)
    assert s.Family().pins==pins
    performance={'seconds':round(monotonic()-begun,3),'peak_rss_kib':resource.getrusage(resource.RUSAGE_SELF).ru_maxrss}
    print(json.dumps({**{k:z for k,z in report.items()if k not in('files','geometry')},**performance},sort_keys=True),flush=True)

if __name__=='__main__':main()
