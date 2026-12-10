"""Fresh pure source replay and every actual h24/h104 counter transition."""
if not __debug__:
    raise RuntimeError('Assertions required')

from collections import Counter
from itertools import combinations,product
from pathlib import Path
import json
import resource
from time import monotonic

import strategy as s
from endpoint0_120.proof import bounded_runtime

HERE=Path(__file__).resolve().parent


def geometry():
    lines=set()
    for d in product((-1,0,1),repeat=3):
        if next((q for q in d if q),0)!=1:continue
        for a in product(range(5),repeat=3):
            if all(0<=x+4*y<5 for x,y in zip(a,d)):
                lines.add(frozenset(sum((a[j]+t*d[j])*(25,5,1)[j] for j in range(3)) for t in range(5)))
    assert len(lines)==109 and lines==set(s.LINES)
    assert all(len(a&b)<=1 for a,b in combinations(lines,2))
    assert {s.image(e,True) for e in lines}==lines
    assert s.LINE in lines and s.LINE&s.O6=={24,62,100}
    assert len(s.BOARD-s.BASE-s.O6)==113
    assert all(e&s.BEFORE or len(e&s.BASE)<=2 for e in lines)
    for u in s.PAIR:
        mate,=s.PAIR-{u};x=s.BASE|{u};o=s.O6|{mate}
        assert all(e&o or len(e&x)<=2 for e in lines)
        assert len(s.BOARD-x-o)==111
    return lines


def main():
    start=monotonic();inputs=s.proof_inputs();geometry()
    before=(s.v.defender,s.replay.defender,s.v.cache,s.v.verified_nodes,
            s.v.nodes,s.v.terminals,s.v.max_round,resource.getrlimit(resource.RLIMIT_AS))
    counts=Counter();maximum=0
    with bounded_runtime():
        family=s.Family(require_complete=False)
        for u,data in family.books.items():
            mate,=s.PAIR-{u}
            s.v.verify_node(data,(set(s.BASE|{u}),set(s.O6|{mate})))
        assert s.v.nodes==2 and s.v.terminals==222 and s.v.max_round==8
        for swapped in (False,True):
            x6=s.image(s.BASE,swapped);o5=s.image(s.BEFORE,swapped)
            state=s.start(x6)
            assert state['reply']==(20 if swapped else 100)
            assert state['x']==sorted(x6) and state['o']==sorted(o5|{state['reply']})
            for a in sorted(s.BOARD-x6-set(state['o'])):
                x7=x6|{a};child=s.advance(state,a,family)
                assert child['x']==sorted(x7) and len(child['o'])==7
                counts['actual_O7_calls']+=1
                for b in sorted(s.BOARD-x7-set(child['o'])):
                    xx=x7|{b};leaf=s.advance(child,b,family)
                    assert leaf['x']==sorted(xx) and len(leaf['o'])==8
                    assert not s.v.won(xx)
                    assert leaf['kind'] in ('permanent','OWIN')
                    if leaf['kind']=='permanent':
                        s.replay.check_policy(leaf)
                        counts['actual_permanent_handoffs']+=1
                    else:
                        assert s.v.won(set(leaf['o']))
                        counts['actual_O8_wins']+=1
                    counts['actual_O8_calls']+=1
                    maximum=max(maximum,len(leaf['o']))
            s.v.local_setup.cache_clear();s.v.defender.cache_clear()
        assert counts=={'actual_O7_calls':226,'actual_permanent_handoffs':666,
                        'actual_O8_wins':24420,'actual_O8_calls':25086}
        assert s.proof_inputs()==inputs
    after=(s.v.defender,s.replay.defender,s.v.cache,s.v.verified_nodes,
           s.v.nodes,s.v.terminals,s.v.max_round,resource.getrlimit(resource.RLIMIT_AS))
    assert all(a is b for a,b in zip(before[:4],after[:4])) and before[4:]==after[4:]
    assert maximum==8 and resource.getrusage(resource.RUSAGE_SELF).ru_maxrss<240*1024
    report={'format':s.FORMAT,'complete':True,'canonical_hole':24,'XY_hole':104,
        'source_positions':222,'fresh_source_nodes':2,'fresh_local_and_matching_replay':True,
        'actual_sixth_roots':2,'actual_setup_replies':[100,20],**dict(counts),
        'maximum_handoff_round':maximum,'optimized_mode_required':True,
        'source_aliases_counters_and_AS_restored':True,'empty_board_claimed':False,
        'proof_inputs':inputs,'seconds':round(monotonic()-start,3),
        'peak_rss_kib':resource.getrusage(resource.RUSAGE_SELF).ru_maxrss}
    (HERE/'verified.json').write_text(json.dumps(report,indent=2,sort_keys=True)+'\n')
    print(json.dumps({k:v for k,v in report.items() if k!='proof_inputs'},sort_keys=True),flush=True)


if __name__=='__main__':main()
