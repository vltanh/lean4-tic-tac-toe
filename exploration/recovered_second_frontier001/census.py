"""Rank remaining second positions using exact, conditional third transports."""
from collections import defaultdict
from pathlib import Path
import json
import sys

HERE=Path(__file__).resolve().parent
ROOT=HERE.parents[1]
sys.path.insert(0,str(ROOT/'exploration/recovered_next_global'))
from owned124_lifts import domains as d

def census(extra):
    _,old=d.old_inventory()
    _,new,_,_=d.census()
    thirds=old|new|extra
    assert len(thirds)==544+len(extra)
    routes=defaultdict(dict)
    for mi,m in enumerate(d.motions()):
        assert m[62]==62
        q=m[33]
        for root in thirds:
            x=d.image(root,m)
            if 1 in x and not x&{62,q}:
                routes[q].setdefault(x,{'motion':mi,'source':sorted(root)})
    rows=[]
    for xp in sorted(d.BOARD-{1,62}):
        candidates=[]
        for q,table in routes.items():
            if q in (1,xp,62):continue
            needed={frozenset((1,xp,p)) for p in d.BOARD-{1,xp,62,q}}
            assert len(needed)==121
            missing=needed-table.keys()
            candidates.append({'O2':q,'missing':len(missing),
                'missing_thirds':[sorted(x) for x in sorted(missing,key=lambda x:tuple(sorted(x)))]})
        candidates.sort(key=lambda r:(r['missing'],r['O2']))
        best=candidates[0]
        rows.append({'X2':xp,'best':best,'equally_good_O2':[r['O2'] for r in candidates if r['missing']==best['missing']]})
    rows.sort(key=lambda r:(r['best']['missing'],r['X2']))
    return {'third_count':len(thirds),'complete_from_this_inventory':[r['X2'] for r in rows if not r['best']['missing']],
            'rows':rows,'opponent_reply_choices':sorted(routes)}

if __name__=='__main__':
    before=census(set())
    after=census({frozenset((1,91,120))})
    report={'format':'SECOND-FRONTIER-TRANSPORT-CENSUS-V1','conditional_geometry_only':True,
            'new_source_or_opening_claim':False,'new_third_still_requires_completed_composition':True,
            'published_known_seconds':[0,4,37,57,67,87,121],
            'before':before,'after_one_additional_third':after}
    (HERE/'census.json').write_text(json.dumps(report,indent=2,sort_keys=True)+'\n')
    print(json.dumps({'before':before['complete_from_this_inventory'],
        'conditional_after':after['complete_from_this_inventory'],
        'next':[{'X2':r['X2'],'missing':r['best']['missing'],'O2':r['best']['O2']} for r in after['rows'][:25]]}))
