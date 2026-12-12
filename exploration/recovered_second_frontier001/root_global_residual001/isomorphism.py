"""Exact residual-line isomorphism experiment; no source or opening claim."""
if not __debug__:raise RuntimeError('Assertions required')
from collections import Counter,defaultdict
from itertools import product
from pathlib import Path
import hashlib
import json
import time

HERE=Path(__file__).resolve().parent
BOARD=frozenset(range(125))
Q=frozenset((0,4,31,33,62,91,124))
LINES=set()
for delta in product((-1,0,1),repeat=3):
    if not any(delta):continue
    for start in product(*(range(5) if t==0 else (0,) if t==1 else (4,) for t in delta)):
        LINES.add(frozenset(sum((start[j]+i*delta[j])*(25,5,1)[j] for j in range(3)) for i in range(5)))
assert len(LINES)==109


def graph(base,before):
    live=sorted((line for line in LINES if not line&before),key=lambda x:tuple(sorted(x)))
    nodes=sorted(BOARD-before);edges={p:set() for p in nodes}
    colors={p:int(p in base) for p in nodes}
    for i,line in enumerate(live,125):
        edges[i]=set(line);colors[i]=2
        for p in line:edges[p].add(i)
    return edges,colors


def refine(a,b,ca,cb):
    while True:
        sa={p:(ca[p],tuple(sorted(Counter(ca[q] for q in a[p]).items()))) for p in a}
        sb={p:(cb[p],tuple(sorted(Counter(cb[q] for q in b[p]).items()))) for p in b}
        palette={value:i for i,value in enumerate(sorted(set(sa.values())|set(sb.values())))}
        aa={p:palette[value] for p,value in sa.items()};bb={p:palette[value] for p,value in sb.items()}
        if Counter(aa.values())!=Counter(bb.values()):return None
        if len(set(aa.values()))==len(set(ca.values())):return aa,bb
        ca,cb=aa,bb


def compare(base,before,target,tbefore,seconds=40):
    started=time.monotonic();a,ca=graph(base,before);b,cb=graph(target,tbefore)
    stats={'search_nodes':0,'refinement_rejections':0}
    initial=refine(a,b,ca,cb)
    if initial is None:return {'status':'PROVED_NOT_ISOMORPHIC','reason':'Exact joint color-refinement multiplicities differ',**stats}
    class Timeout(Exception):pass
    def search(ca,cb):
        if time.monotonic()-started>seconds or stats['search_nodes']>=200000:raise Timeout()
        stats['search_nodes']+=1
        answer=refine(a,b,ca,cb)
        if answer is None:stats['refinement_rejections']+=1;return None
        ca,cb=answer;left=defaultdict(list);right=defaultdict(list)
        for p,c in ca.items():left[c].append(p)
        for p,c in cb.items():right[c].append(p)
        classes=[v for v in left.values() if len(v)>1 and any(a[p] for p in v)]
        if not classes:
            mapping={p:q for c,ps in left.items() for p,q in zip(sorted(ps),sorted(right[c]))}
            assert all({mapping[q] for q in a[p]}==b[mapping[p]] for p in a)
            return mapping
        candidates=min(classes,key=lambda ps:(len(ps),-len(a[ps[0]]),ps[0]));p=candidates[0]
        fresh=max(ca.values())+1
        for q in sorted(right[ca[p]]):
            na=dict(ca);nb=dict(cb);na[p]=nb[q]=fresh
            mapping=search(na,nb)
            if mapping is not None:return mapping
        return None
    try:mapping=search(*initial)
    except Timeout:return {'status':'UNKNOWN','reason':'Bounded isomorphism search exhausted its budget',**stats}
    if mapping is None:return {'status':'PROVED_NOT_ISOMORPHIC','reason':'Exact individualization/refinement tree exhausted',**stats}
    motion={p:mapping[p] for p in BOARD-before}
    motion.update(zip(sorted(before),sorted(tbefore)))
    assert set(motion)==set(motion.values())==BOARD
    assert {motion[p] for p in base}==target and {motion[p] for p in before}==tbefore
    assert {frozenset(motion[p] for p in line) for line in LINES if not line&before}=={line for line in LINES if not line&tbefore}
    return {'status':'EXACT_RESIDUAL_ISOMORPHISM','motion':[motion[p] for p in range(125)],
            'live_lines':len([line for line in LINES if not line&before]),**stats}


if __name__=='__main__':
    cases={'universal':(frozenset((1,93,120)),Q),'companion':(frozenset((3,93,120)),Q)}
    target=frozenset((1,4,93));before=frozenset((0,31,33,62,91,120,124))
    rows={name:compare(base,o,target,before) for name,(base,o) in cases.items()}
    raw=Path(__file__).read_bytes()
    result={'format':'COMMON-LEFT-RESIDUAL-ISOMORPHISM-EXPERIMENT-V1','new_source_claim':False,
            'target_base':sorted(target),'target_before':sorted(before),'comparisons':rows,
            'code':{'bytes':len(raw),'sha256':hashlib.sha256(raw).hexdigest()},'empty_board_claimed':False}
    path=HERE/'result001.json';data=(json.dumps(result,sort_keys=True,indent=2)+'\n').encode()
    if path.exists():assert path.read_bytes()==data
    else:path.write_bytes(data)
    print(json.dumps(rows,sort_keys=True))
