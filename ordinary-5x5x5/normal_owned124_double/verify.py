"""Self-contained fresh source and actual-prefix gate for two fifth roots."""
if not __debug__:
    raise RuntimeError('Assertions are required.')

from argparse import ArgumentParser
from collections import Counter
import hashlib
import json
from pathlib import Path
import resource
import sys
from time import monotonic

HERE=Path(__file__).resolve().parent
CASE=next((p if (p/'FiveCube/Board.lean').is_file() else p/'ordinary-5x5x5')
          for p in HERE.parents if (p/'FiveCube/Board.lean').is_file()
          or (p/'ordinary-5x5x5/FiveCube/Board.lean').is_file())
ROOT=CASE.parent
sys.path[:0]=[str(CASE),str(HERE)]
from endpoint0_120.proof import bounded_runtime
from bulk_verify import verify as bulk
from three_round import verify as v
from three_round import lift_response as lift
from delayed_counter import response
from strategy import (BASE,BEFORE,O5,NORMAL,COLLISION_X,COLLISION_O,
                      Family,proof_inputs,metadata,xy,image_certificate)


def verify(report_path=None):
    began=monotonic();pins=proof_inputs()
    before=(v.defender,v.cache,v.verified_nodes,v.nodes,v.terminals,v.max_round,
            lift.defender,response.defender,resource.getrlimit(resource.RLIMIT_AS))
    roots=[sorted(BASE),sorted(map(xy,BASE))]
    assert {frozenset(xy(p) for p in line) for line in v.LINES}==set(map(frozenset,v.LINES))
    assert all(xy(xy(p))==p for p in v.BOARD) and set(map(xy,BEFORE))==BEFORE
    # Every possible sixth mark remains below a four. Both possible O6
    # replies therefore leave every actual X7 nonwinning.
    assert max(len(BASE&set(line)) for line in v.LINES if not O5&set(line))<=2
    assert max(len(COLLISION_X&set(line)) for line in v.LINES if not COLLISION_O&set(line))<=2
    transport_cells=0
    for axis in range(3):
        for p in v.BOARD:
            z=v.ORIENTED[axis][p];masks=[0]*5;masks[z%5]=1<<(z//5)
            target,out=image_certificate([axis,masks],True)
            actual={q for q in v.BOARD if out[v.ORIENTED[target][q]%5]>>(v.ORIENTED[target][q]//5)&1}
            assert actual=={xy(p)};transport_cells+=1
    counts=Counter();routes=Counter();maximum=0
    with bounded_runtime() as exact:
        saved_aliases=(lift.defender,response.defender)
        lift.defender=response.defender=exact
        lift.setup.cache_clear()
        try:
            # All new source games and assigned matchings are replayed from
            # original data, without discovery modules or a prior receipt.
            bulk.verify(HERE/'double.json',HERE/'double.coverage',audit_hall=True)
            family=Family(require_complete=False)
            v.verify_node(family.collision,(set(COLLISION_X),set(COLLISION_O)))
            assert v.nodes==1 and v.terminals==113 and v.max_round==7
            assert all(isinstance(entry[1],list) for entry in family.collision['book'].values())
            for raw in roots:
                root=frozenset(raw);initial=family.start(root)
                assert initial['x']==raw and initial['o']==sorted(BEFORE|{initial['reply']})
                assert initial['reply'] in v.BOARD-root-BEFORE
                counts['fifth_roots']+=1
                sixths=sorted(v.BOARD-root-set(initial['o']))
                assert len(sixths)==115
                for xp in sixths:
                    sixth=family.advance(initial,xp);x6=root|{xp};o6=frozenset(sixth['o'])
                    assert sixth['x']==sorted(x6) and sixth['reply'] in v.BOARD-x6-set(initial['o'])
                    assert o6==set(initial['o'])|{sixth['reply']} and len(o6)==6
                    assert not v.won(x6) and not v.won(o6)
                    routes[sixth['branch']]+=1;counts['sixth_replies']+=1
                    sevenths=sorted(v.BOARD-x6-o6);assert len(sevenths)==113
                    for xpp in sevenths:
                        leaf=family.advance(sixth,xpp)
                        x7=x6|{xpp};q=leaf['reply'];o7=o6|{q}
                        assert leaf['x']==sorted(x7) and leaf['o']==sorted(o7)
                        assert q in v.BOARD-x7-o6 and leaf['kind'] in ('handoff','OWIN')
                        assert not v.won(x7)
                        if leaf['kind']=='OWIN':assert v.won(o7)
                        counts['seventh_replies']+=1;counts['fresh_actual_handoffs']+=leaf['kind']=='handoff'
                        maximum=max(maximum,len(o7))
                    # One actual permanent continuation per sixth history
                    # checks the supplied callback beyond the handoff cut.
                    leaf=family.advance(sixth,sevenths[0])
                    if leaf['kind']=='handoff':
                        yp=min(v.BOARD-set(leaf['x'])-set(leaf['o']))
                        final=family.advance(leaf,yp)
                        assert final['x']==sorted(set(leaf['x'])|{yp})
                        assert final['o']==sorted(set(leaf['o'])|{final['reply']})
                        counts['post_handoff_calls']+=1
                if resource.getrusage(resource.RUSAGE_SELF).ru_maxrss>=240*1024:
                    raise RuntimeError('240 MiB RSS ceiling exceeded')
            assert counts['fifth_roots']==2 and counts['sixth_replies']==230
            assert counts['seventh_replies']==25990 and maximum==7
            assert routes=={'normal':228,'collision':2}
            family.pin_check()
        finally:
            lift.defender,response.defender=saved_aliases
            lift.setup.cache_clear()
    after=(v.defender,v.cache,v.verified_nodes,v.nodes,v.terminals,v.max_round,
           lift.defender,response.defender,resource.getrlimit(resource.RLIMIT_AS))
    assert all(before[i] is after[i] for i in (0,1,2,6,7)) and before[3:6]==after[3:6] and before[8]==after[8]
    assert pins==proof_inputs()
    # Deliberately deterministic: rerunning a gate at the same location
    # preserves the authoritative receipt, including its byte hash.
    receipt={'format':'OWNED124-DOUBLE-FIFTH-VERIFIED-V1','complete':True,
             'roots':roots,'before_o4':sorted(BEFORE),'maximum_round':7,
             'normal_source_positions':6441,'normal_source_originals':len(family.rows),
             'normal_fresh_matchings':6441,'normal_hall_comparisons':6441,
             'collision_source_positions':113,'collision_flat_leaves':113,
             'winning_exclusions':0,'deferred_nodes':0,
             'source_coverage_replayed':True,'runtime_restored':True,
             'transport_basis_cells':transport_cells,'counts':dict(counts),
             'sixth_routes':dict(routes),'proof_inputs':pins}
    (HERE/'verified.json').write_text(json.dumps(receipt,indent=2,sort_keys=True)+'\n')
    report={**receipt,'seconds':round(monotonic()-began,3),
            'peak_rss_kib':resource.getrusage(resource.RUSAGE_SELF).ru_maxrss,
            'verified_receipt':metadata(HERE/'verified.json')}
    if report_path is not None:
        report_path=Path(report_path)
        assert report_path.resolve() not in {(ROOT/p).resolve() for p in pins}
        assert report_path.resolve()!=(HERE/'verified.json').resolve()
        report_path.write_text(json.dumps(report,indent=2,sort_keys=True)+'\n')
    print(json.dumps({k:value for k,value in report.items() if k!='proof_inputs'},sort_keys=True),flush=True)
    return report


if __name__=='__main__':
    parser=ArgumentParser();parser.add_argument('--report',type=Path)
    verify(parser.parse_args().report)
