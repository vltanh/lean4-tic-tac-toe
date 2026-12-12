#!/usr/bin/env python3
"""Exact existing H7 domain inclusions, not new source or controller proofs."""
if not __debug__:
    raise RuntimeError('Assertions required')
from collections import defaultdict
from itertools import combinations
from pathlib import Path
import hashlib
import json
import sys
import reduction as d

sys.path.insert(0,str(d.ROOT/'exploration/recovered_second_frontier001/adversarial/next_inventory001'))
import parameterized as p


def main():
    catalog=p.catalog()+[
        {'name':'public/both_inner','base':frozenset((1,31,93,120)),'before':frozenset((0,4,33,62,91,124)),'ordinary':False},
        {'name':'b30/early33/main','base':frozenset((1,30,33,93)),'before':frozenset((0,4,31,62,63,124)),'ordinary':False},
    ]
    reports={}
    for name,(base,before) in d.SPECS.items():
        candidates=[]
        for source in catalog:
            if len(source['before'])!=6:continue
            for mi,m in enumerate(p.M):
                o=p.image(source['before'],m);x=p.image(source['base'],m)
                if not before<o or o&base or len(base|x)>6:continue
                candidates.append((x,next(iter(o-before)),source['name'],mi,source['ordinary']))
        full=[];counts=defaultdict(int);covered=0;total=0
        for x,q,source,mi,ordinary in candidates:
            if x<=base:full.append({'source':source,'motion':mi,'O6':q,'ordinary':ordinary})
        for extra in combinations(sorted(d.BOARD-base-before),6-len(base)):
            x=base|frozenset(extra)
            if d.won(x):continue
            total+=1
            choices=[(bb,q,s,mi,o) for bb,q,s,mi,o in candidates if bb<=x and q not in x and not d.holes(x,before|{q})]
            if choices:
                covered+=1
                for source in {s for bb,q,s,mi,o in choices}:counts[source]+=1
        reports[name]={'required':total,'geometrically_covered':covered,'uncovered_UNKNOWN':total-covered,
                       'full_frame_inclusions':full,'source_counts':dict(sorted(counts.items()))}
    paths=[Path(__file__),Path(d.__file__),Path(p.__file__),Path(p.g.__file__),Path(p.e.__file__)]
    out={'format':'B30-EARLY0-H7-DOMAIN-REUSE-V1','conditional_geometry_only':True,
         'new_source_or_controller_claim':False,'catalog_entries':len(catalog),'motions':len(p.M),'frames':reports,
         'scope':'All surviving proposals require completed actual source APIs and their tactical exclusions to be checked. Uncovered positions are UNKNOWN.',
         'inputs':{str(q.relative_to(d.ROOT)):{'bytes':q.stat().st_size,'sha256':hashlib.sha256(q.read_bytes()).hexdigest()}for q in paths}}
    raw=d.encoded(out);path=d.HERE/'reuse.json'
    if path.exists():assert path.read_bytes()==raw
    else:path.write_bytes(raw)
    print(json.dumps({'sha256':hashlib.sha256(raw).hexdigest(),'frames':reports},sort_keys=True))


if __name__=='__main__':main()
