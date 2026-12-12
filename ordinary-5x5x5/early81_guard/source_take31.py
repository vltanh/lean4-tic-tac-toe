"""Fresh full matching and flat-book replay of the take31 H7 source."""
if not __debug__:
    raise RuntimeError('Assertions are required.')

from array import array
from pathlib import Path
from time import monotonic
import hashlib
import json
import resource
import sys
from .proof import v,meta,ROOT,CASE,lines,holes,fork
from .proof import source_runtime

from . import data
from .proof import proof_inputs, deterministic

HERE=Path(__file__).resolve().parent
OUT = data.root()/'interception104_take31'
BOARD=frozenset(range(125))
BASE=frozenset({0,1,81,91,104})
BEFORE=frozenset({4,20,31,33,43,62})


def read(path):
    def reject(_):raise ValueError('Nonfinite JSON')
    return json.loads(path.read_bytes(),object_pairs_hook=v.unique_object,parse_constant=reject)


def verify():
    start=monotonic();ls=lines();table=read(OUT/'table.json')
    assert set(table)=={'base_x','base_o','degree','variables','total','covered','supports'}
    assert table['base_x']==sorted(BASE) and table['base_o']==sorted(BEFORE)
    variables=tuple(sorted(BOARD-BASE-BEFORE));assert len(variables)==114
    assert table['variables']==list(variables) and table['degree']==2 and table['total']==6441
    raw=(OUT/'table.coverage').read_bytes();assert len(raw)==4*6441
    cov=array('I');cov.frombytes(raw);assert cov.itemsize==4
    if sys.byteorder!='little':cov.byteswap()
    assert all(t==0 or 1<=t<=len(table['supports']) for t in cov)
    late=v.indexed_book(read(OUT/'late.json'))
    assert set(late)=={i for i,t in enumerate(cov) if not t}
    assert table['covered']==sum(bool(t) for t in cov)
    inputs = proof_inputs()
    pins=proof_inputs()
    old=(v.defender,v.cache,v.verified_nodes,v.nodes,v.terminals,v.max_round,
         resource.getrlimit(resource.RLIMIT_AS))
    direct=later=forced=0;used=set();binding=hashlib.sha256()
    with source_runtime():
        for j in range(1,114):
            for i in range(j):
                index=i+j*(j-1)//2;x=BASE|{variables[i],variables[j]}
                assert len(x)==7 and not v.won(x)
                hs=holes(x,BEFORE,ls);assert len(hs)<=1
                if hs:forced+=1
                else:assert not fork(x,BEFORE,ls)
                token=cov[index]
                if token:
                    row=table['supports'][token-1]
                    assert isinstance(row,list) and len(row)==3
                    o=v.cells(row[0]);assert BEFORE<o and len(o)==7
                    q,=o-BEFORE;assert q in BOARD-x-BEFORE
                    v.check_cert(x,o,row[1:]);direct+=1;used.add(token)
                else:
                    record=late[index];assert set(record)=={'reply','node'}
                    q,node=record['reply'],record['node']
                    assert type(q)is int and q in BOARD-x-BEFORE
                    if hs:assert hs=={q}
                    assert set(node)=={'x','o','book','unknown'} and node['unknown']==[]
                    o=BEFORE|{q}
                    assert node['x']==sorted(x) and node['o']==sorted(o)
                    entries=v.indexed_book(node['book'])
                    assert set(entries)==BOARD-x-o and len(entries)==111
                    for xp,entry in entries.items():
                        assert isinstance(entry,list) and len(entry)==2
                        reply,cert=entry
                        assert type(reply)is int and reply in BOARD-x-o-{xp}
                        assert isinstance(cert,list) and len(cert)==2
                    v.verify_node(node,(set(x),set(o)));later+=1
                binding.update(json.dumps([index,q,sorted(x),sorted(o)],separators=(',',':')).encode())
            if j%16==0:print('PREFIX',j,'direct',direct,'late',later,flush=True)
        assert direct+later==6441 and forced==6
        assert used==set(range(1,len(table['supports'])+1))
        assert v.nodes==later and v.terminals==111*later and v.max_round<=8
    now=(v.defender,v.cache,v.verified_nodes,v.nodes,v.terminals,v.max_round,
         resource.getrlimit(resource.RLIMIT_AS))
    assert all(a is b for a,b in zip(old[:3],now[:3])) and old[3:]==now[3:]
    assert proof_inputs()==pins
    report={'format':'EARLY0-TAKE31-SOURCE-VERIFIED-V1','complete':True,
            'scope':'All6441 actual X7 states of the fixed take31 O6 frame; no earlier opening claim.',
            'source_positions':6441,'direct_H7_replies':direct,'full_H8_books':later,
            'actual_H8_replies':111*later,'current_four_roots':forced,
            'maximum_source_round':8 if later else 7,'fresh_actual_matching_every_position':True,
            'all_local_games_replayed':True,'source_state_and_AS_restored':True,
            'binding_sha256':binding.hexdigest(),'proof_inputs':pins,
            'seconds':round(monotonic()-start,3),'peak_rss_kib':resource.getrusage(resource.RUSAGE_SELF).ru_maxrss}
    print(json.dumps({k:z for k,z in report.items() if k!='proof_inputs'},sort_keys=True),flush=True)

    return deterministic(report)
