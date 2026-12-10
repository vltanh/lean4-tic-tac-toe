"""Complete actual O5/O6 setup replay; no unproved outer completion assumed."""
if not __debug__:
    raise RuntimeError('Assertions are required.')
from collections import Counter
from pathlib import Path
import hashlib, json, time
from initial0_prefix import strategy as s
from initial0_corner_roots.verify import bounded_runtime

HERE=Path(__file__).resolve().parent


def run():
    started=time.monotonic();family=s.Family()
    initial=Counter();sixth=Counter();replies5=Counter();replies6=Counter();roots=histories=0
    with bounded_runtime():
        for x5 in sorted(s.d.roots(),key=lambda x:tuple(sorted(x))):
            q5,node5=s.start(x5,family)
            assert q5 in s.d.BOARD-x5-s.d.K
            assert s.cells(node5['x'])==x5 and s.cells(node5['o'])==s.d.K|{q5}
            assert not s.d.won(s.d.K|{q5})
            initial[node5['mode']]+=1;replies5[q5]+=1;roots+=1
            for p in s.d.BOARD-x5-s.d.K-{q5}:
                q6,node6=s.advance(node5,p,family)
                assert q6 in s.d.BOARD-x5-s.d.K-{q5,p}
                assert s.cells(node6['x'])==x5|{p} and s.cells(node6['o'])==s.d.K|{q5,q6}
                assert len(node6['x'])==len(node6['o'])==6
                mode=node6['canonical']['mode'] if node6['mode']=='prefix' else node6['mode']
                sixth[mode]+=1;replies6[q6]+=1;histories+=1
            if roots%1000==0:print('ROOTS',roots,'HISTORIES',histories,flush=True)
    assert roots==6783 and histories==780045
    assert initial=={'prefix':6779,'small_delegate':3,'startup_delegate':1}
    assert sixth['small_delegate']==345 and sixth['startup_delegate']==115
    report={'complete_setup_only':True,'complete_prefix_claimed':False,
            'initial_roots':roots,'actual_x5_x6_histories':histories,
            'initial_modes':dict(initial),'post_o6_modes':dict(sixth),
            'o5_replies':dict(replies5),'o6_replies':dict(replies6),
            'remaining_premise':'Complete fixed24 outer source, independently replayed.',
            'files':{p.name:hashlib.sha256(p.read_bytes()).hexdigest()
                     for p in (HERE/'domains.py',HERE/'strategy.py',Path(__file__))},
            'seconds':round(time.monotonic()-started,3)}
    print(json.dumps(report,indent=2),flush=True)
    return report


if __name__=='__main__':run()
