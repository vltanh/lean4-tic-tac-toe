"""Fresh certificate replay, all actual branches, and continued pure play."""
if not __debug__:
    raise RuntimeError('Assertions are required.')

from collections import Counter
from contextlib import contextmanager
from itertools import product
from pathlib import Path
from time import monotonic
import argparse, hashlib, json, resource, sys

HERE=Path(__file__).resolve().parent;sys.path.insert(0,str(HERE))
import guard43_strategy as s
from endpoint0_120.proof import bounded_runtime
from three_round import lift_response as lift


@contextmanager
def runtime():
    old=(lift.defender,s.response.defender)
    with bounded_runtime() as exact:
        lift.defender=s.response.defender=exact
        try:
            lift.setup.cache_clear();yield exact
        finally:
            lift.setup.cache_clear();lift.defender,s.response.defender=old


def verify(report_path=None):
    started=monotonic();pins=s.proof_inputs();ls=set();counts=Counter();digest=hashlib.sha256()
    for direction in product((-1,0,1),repeat=3):
        if next((p for p in direction if p),0)!=1:continue
        for a in product(range(5),repeat=3):
            if all(0<=p+4*q<5 for p,q in zip(a,direction)):
                ls.add(frozenset(sum((a[j]+i*direction[j])*(25,5,1)[j] for j in range(3)) for i in range(5)))
    assert len(ls)==109 and ls==set(map(frozenset,s.v.LINES))
    assert frozenset({20,41,62,83,104}) in ls
    assert max(len(e&s.BASE) for e in ls if not e&s.O5)<=2
    old=(s.v.defender,lift.defender,s.response.defender,resource.getrlimit(resource.RLIMIT_AS))
    with runtime() as exact:
        family=s.Family(require_complete=False)
        for ghost in sorted(s.ENDS):
            mate,=s.ENDS-{ghost};x=s.BASE|{ghost};o=s.O5|{mate}
            assert max(len(e&x) for e in ls if not e&o)<=2
            for xp in sorted(s.BOARD-x-o):
                q,cert=family.books[ghost]['book'][str(xp)]
                assert q in s.BOARD-x-o-{xp}
                s.v.check_cert(set(x|{xp}),set(o|{q}),cert)
                counts['fresh_pure_certificates']+=1
            exact.cache_clear();s.v.local_setup.cache_clear()

        def step(parent,xp,child):
            x,o=s.cells(parent['x']),s.cells(parent['o']);xx,oo=s.cells(child['x']),s.cells(child['o']);q=child['reply']
            assert xp in s.BOARD-x-o and xx==x|{xp} and not s.v.won(xx)
            assert type(q)is int and q in s.BOARD-xx-o and oo==o|{q}
            assert len(xx)==len(oo) and not xx&oo
            if parent['kind']!='handoff':assert len(oo)<=7
            if child['kind']=='OWIN':assert s.v.won(oo)
            counts['actual_calls']+=1
            digest.update(json.dumps([sorted(xx),sorted(oo),q,child['kind']],separators=(',',':')).encode())
            return child

        first=family.start(sorted(s.BASE));assert s.cells(first['o'])==s.O4|{first['reply']}
        witnesses={}
        for a in sorted(s.BOARD-s.BASE-s.O5):
            middle=step(first,a,family.advance(first,a));counts['sixth_prefixes']+=1
            for b in sorted(s.BOARD-s.cells(middle['x'])-s.cells(middle['o'])):
                leaf=step(middle,b,family.advance(middle,b))
                assert leaf['kind'] in ('handoff','OWIN') and len(leaf['o'])==7
                counts['seventh_histories']+=1;counts['terminal_'+leaf['kind']]+=1
                if leaf['kind']=='handoff':
                    key=83 if a==83 else 41;witnesses.setdefault(key,leaf)
        assert set(witnesses)==set(s.ENDS)
        for ghost,node in sorted(witnesses.items()):
            for _ in range(3):
                xp=min(s.BOARD-s.cells(node['x'])-s.cells(node['o']))
                node=step(node,xp,family.advance(node,xp));counts['continued_responses']+=1
                assert node['kind'] in ('handoff','OWIN')
                if node['kind']=='OWIN':break
        assert counts['fresh_pure_certificates']==226
        assert counts['sixth_prefixes']==115 and counts['seventh_histories']==12995
        assert counts['terminal_handoff']==339 and counts['terminal_OWIN']==12656
    assert old==(s.v.defender,lift.defender,s.response.defender,resource.getrlimit(resource.RLIMIT_AS))
    assert pins==s.proof_inputs()
    receipt={'format':'early81-swapped-guard43-verified-v1','complete':True,
        'scope':'Only X5={0,1,43,81,91}, O4={4,20,33,62}; no complete earlier opening.',
        'maximum_handoff_round':7,'freshly_regenerated_lines':109,'counts':dict(sorted(counts.items())),
        'actual_trace_sha256':digest.hexdigest(),'fresh_local_games_and_actual_matching':True,
        'runtime_and_AS_restored':True,'proof_inputs':pins}
    (HERE/'guard43_verified.json').write_text(json.dumps(receipt,indent=2,sort_keys=True)+'\n')
    metrics={'seconds':round(monotonic()-started,3),'peak_rss_kib':resource.getrusage(resource.RUSAGE_SELF).ru_maxrss,
             'receipt_sha256':s.meta(HERE/'guard43_verified.json')['sha256']}
    if report_path:Path(report_path).write_text(json.dumps(metrics,indent=2)+'\n')
    print(json.dumps({'complete':True,'counts':receipt['counts'],**metrics},sort_keys=True),flush=True)
    return receipt


if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--report');a=p.parse_args();verify(a.report)
