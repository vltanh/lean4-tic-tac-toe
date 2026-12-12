"""Candidate-only residual X-hypergraph isomorphism probe, never an O-win proof."""
from collections import Counter
from pathlib import Path
import hashlib
import json
import signal
import sys
import time

HERE=Path(__file__).resolve().parent
ROOT=next(p for p in HERE.parents if (p/'ordinary-5x5x5/FiveCube/Board.lean').is_file())
CASE=ROOT/'ordinary-5x5x5'
sys.path.insert(0,str(CASE))
from early124_121 import domains as old

def graph(base,before):
    live=[line for line in old.LINES if not line&before]
    edges={p:set() for p in range(125+len(live))}
    colors={p:('X' if p in base else 'O:'+str(p) if p in before else 'free') for p in range(125)}
    for i,line in enumerate(live,125):
        colors[i]='line'
        for p in line:edges[i].add(p);edges[p].add(i)
    return edges,colors

def refine(left,right):
    graphs=[left,right];colors=[g[1].copy() for g in graphs]
    for round in range(256):
        signatures=[{p:(str(c[p]),tuple(sorted(str(c[q]) for q in e[p]))) for p in e} for (e,_),c in zip(graphs,colors)]
        ranks={v:i for i,v in enumerate(sorted(set(signatures[0].values())|set(signatures[1].values())))}
        updated=[{p:ranks[v] for p,v in s.items()} for s in signatures]
        if Counter(updated[0].values())!=Counter(updated[1].values()):return False,round+1,updated
        same=all(len(set(c.values()))==len(set(n.values())) for c,n in zip(colors,updated))
        colors=updated
        if same:return True,round+1,colors
    raise AssertionError('Refinement did not stabilize')

def timeout(*args):raise TimeoutError('Bounded isomorphism search')

report={'candidate_only':True,'complete_source':False,'ordinary_O_wins_preserved_claimed':False,
        'scope':'Only X-live incidence after fixed O marks. A positive alone cannot transport an ordinary O-win terminal.',
        'frames':{}}
for name,(base,before) in old.FRAMES.items():
    target=(base-{121})|{123};left,right=graph(base,before),graph(target,before)
    compatible,rounds,colors=refine(left,right)
    item={'raw_X_live_edges':sum(not line&before for line in old.LINES),
          'color_refinement_compatible':compatible,'rounds':rounds,'isomorphism':'NOT_TESTED'}
    if compatible:
        try:
            import networkx as nx
            graphs=[]
            for (adj,_),c in zip((left,right),colors):
                g=nx.Graph();g.add_nodes_from((p,{'color':c[p]}) for p in adj)
                g.add_edges_from((p,q) for p,qs in adj.items() for q in qs);graphs.append(g)
            saved=signal.getsignal(signal.SIGALRM);signal.signal(signal.SIGALRM,timeout);signal.alarm(20)
            try:
                matcher=nx.algorithms.isomorphism.GraphMatcher(*graphs,node_match=lambda a,b:a['color']==b['color'])
                result=matcher.is_isomorphic();item['isomorphism']='YES' if result else 'NO'
                if result:
                    motion=[matcher.mapping[p] for p in range(125)]
                    assert set(motion)==set(range(125))
                    assert {motion[p] for p in base}==target and {motion[p] for p in before}==set(before)
                    live={frozenset(e) for e in old.LINES if not e&before}
                    assert {frozenset(motion[p] for p in e) for e in live}==live
                    item['motion']=motion
            finally:signal.alarm(0);signal.signal(signal.SIGALRM,saved)
        except ImportError:item['isomorphism']='LIBRARY_UNAVAILABLE'
        except TimeoutError:item['isomorphism']='UNKNOWN'
    else:item['isomorphism']='EXCLUDED_BY_COLOR_REFINEMENT'
    report['frames'][name]=item
    print(json.dumps({'frame':name,**{k:v for k,v in item.items() if k!='motion'}}),flush=True)
source=Path(old.__file__);raw=source.read_bytes()
report['source']={'path':str(source.relative_to(ROOT)),'bytes':len(raw),'sha256':hashlib.sha256(raw).hexdigest()}
out=HERE/'residual_iso_probe.json';assert not out.exists();out.write_text(json.dumps(report,sort_keys=True,indent=2)+'\n')
