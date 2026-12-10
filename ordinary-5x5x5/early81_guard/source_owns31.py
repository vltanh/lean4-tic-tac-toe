"""Fresh standalone pure replay of the exact owned31 fallback source."""
if not __debug__:
    raise RuntimeError('Assertions are required.')

from pathlib import Path
from time import monotonic
import json
import resource
from .proof import v, meta, ROOT, CASE
from .proof import source_runtime

from . import data
from .proof import proof_inputs, deterministic

HERE=Path(__file__).resolve().parent
OUT = data.root()/'interception104_owns31'
BOARD=frozenset(range(125))
X6=frozenset({0,1,31,81,91,104})
O6=frozenset({4,20,33,43,62,78})
LATE=frozenset({13,18,30,32,60,61,63,107})


def read(path):
    def reject(_):raise ValueError('Nonfinite JSON')
    return json.loads(path.read_bytes(),object_pairs_hook=v.unique_object,parse_constant=reject)


def shape(node,x,o,depth=0):
    assert set(node)=={'x','o','book','unknown'} and node['unknown']==[]
    assert node['x']==sorted(x) and node['o']==sorted(o) and depth<=1
    entries=v.indexed_book(node['book'])
    assert set(entries)==BOARD-x-o
    nested=set()
    for xp,entry in entries.items():
        assert isinstance(entry,list) and len(entry)==2
        q,cert=entry
        assert type(q)is int and q in BOARD-x-o-{xp}
        assert not v.won(x|{xp})
        if isinstance(cert,dict):
            assert depth==0
            assert xp in LATE and q==(121 if xp==61 else 120)
            shape(cert,x|{xp},o|{q},1);nested.add(xp)
        else:
            assert isinstance(cert,list) and len(cert)==2
            assert type(cert[0])is int and cert[0]in range(3)
            assert isinstance(cert[1],list) and len(cert[1])==5
            assert all(type(m)is int and 0<=m<1<<25 for m in cert[1])
    assert nested==(LATE if depth==0 else set())


def verify():
    start=monotonic();node=read(OUT/'proof.json');shape(node,X6,O6)
    inputs = proof_inputs()
    pins=proof_inputs()
    old=(v.defender,v.cache,v.verified_nodes,v.nodes,v.terminals,v.max_round,
         resource.getrlimit(resource.RLIMIT_AS))
    with source_runtime():
        v.verify_node(node,(set(X6),set(O6)))
        assert v.nodes==9 and v.terminals==993 and v.max_round==8
    now=(v.defender,v.cache,v.verified_nodes,v.nodes,v.terminals,v.max_round,
         resource.getrlimit(resource.RLIMIT_AS))
    assert all(a is b for a,b in zip(old[:3],now[:3])) and old[3:]==now[3:]
    assert proof_inputs()==pins
    report={'format':'EARLY0-OWNS31-FALLBACK-VERIFIED-V1','complete':True,
            'scope':'The single exact equal-turn X6/O6 state; no earlier opening claim.',
            'x6':sorted(X6),'o6':sorted(O6),'actual_X7_replies':113,
            'direct_H7_replies':105,'full_H8_books':8,'actual_H8_replies':888,
            'fresh_pure_terminal_certificates':993,'maximum_source_round':8,
            'all_actual_local_games_and_matchings_fresh':True,
            'source_state_and_AS_restored':True,'proof_inputs':pins,
            'seconds':round(monotonic()-start,3),
            'peak_rss_kib':resource.getrusage(resource.RUSAGE_SELF).ru_maxrss}
    print(json.dumps({k:z for k,z in report.items() if k!='proof_inputs'},sort_keys=True),flush=True)

    return deterministic(report)
