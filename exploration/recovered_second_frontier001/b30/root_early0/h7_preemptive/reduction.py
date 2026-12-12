#!/usr/bin/env python3
"""Exact H6-to-H7 geometry. All complete source families remain obligations."""
if not __debug__:raise RuntimeError('Assertions required')
from collections import Counter,defaultdict
from itertools import combinations
import hashlib
import json
from pathlib import Path
import sys
import domains as d
sys.path.insert(0,str(d.ROOT))
from exploration.recovered_second_frontier001.b30.root_early0 import reduction as prior


def sixth(name,x):
    base,before=prior.SPECS[name]
    assert base<=x and len(x)==6 and not x&before and not d.won(x)
    hs=d.holes(x,before)
    assert len(hs)<=1
    if name=='main120':
        return (90,'force90') if 60 in x else (60,'main60')
    if name in ('early33','early91'):
        assert not hs
        if 93 in x:return (100,name+'_owned93_24') if 24 in x else (24,name+'_owned93')
        return 93,('early91_union' if name=='early91' else 'early33_93')
    if name in ('forced60','forced90'):
        assert not hs
        if 91 in x:return 124,'force'+name.removeprefix('forced')+'_owned91'
        return 91,('main60' if name=='forced60' else 'force90')
    assert name in ('both33_120','both91_120')
    return (90,name+'_force90') if 60 in x else (60,name+'_preempt60')


def bits(x):return sum(1<<p for p in x)


def run():
    arrivals=defaultdict(set);counts=Counter();bindings=hashlib.sha256()
    for name,(base,before) in prior.SPECS.items():
        for extra in combinations(sorted(d.BOARD-base-before),6-len(base)):
            x=base|frozenset(extra)
            if d.won(x):continue
            q,route=sixth(name,x);f=d.frame(route);o=before|{q}
            assert q in d.BOARD-x-before and not d.won(o),(name,sorted(x),q,route)
            assert f.before==o and f.base<=x and not d.holes(x,o)
            counts[route+'_H6_entries']+=1
            mask=bits(x)
            for xp in sorted(d.BOARD-x-o):
                arrivals[route].add(mask|(1<<xp))
            bindings.update(d.encoded([name,sorted(x),q,route]))
    assert sum(counts.values())==20469
    reports={}
    for name in sorted(d.SPECS):
        f=d.frame(name);flags,report=d.classify(f)
        required=set()
        double_fours=0
        for index,flag in enumerate(flags):
            if flag==1:continue
            x=f.decode(index);required.add(bits(x))
            if flag==2:double_fours+=len(d.holes(x,f.before))>1
        assert not double_fours,(name,double_fours)
        assert required==arrivals[name],(name,len(required),len(arrivals[name]),len(required-arrivals[name]))
        reports[name]={k:v for k,v in report.items() if k not in ('winning_indices','forced_indices')}
        reports[name]['actual_H6_entries']=counts[name+'_H6_entries']
        reports[name]['double_fours']=double_fours
        reports[name]['source_kind']='existing ordinary union requires adapter' if name=='early91_union' else 'new reply source required'
        print(json.dumps({'frame':name,'required':len(required),'counts':report['counts'],'entries':counts[name+'_H6_entries']},sort_keys=True),flush=True)
        del required
    out={'format':'B30-EARLY0-PREEMPTIVE-H6-H7-REDUCTION-V1','conditional_geometry_only':True,
         'source_completeness_claimed':False,'complete_third_position_claimed':False,
         'frames':reports,'H6_source_bindings':sum(counts.values()),
         'all_actual_O6_replies_legal':True,'all_post_O6_X6_fours_blocked':True,
         'all_H7_domains_exactly_reached':True,'source_binding_sha256':bindings.hexdigest(),
         'inputs':{str(p.relative_to(d.ROOT)):d.meta(p) for p in (Path(__file__),Path(d.__file__),Path(prior.__file__))}}
    path=d.HERE/'reduction.json';raw=d.encoded(out)
    if path.exists():assert path.read_bytes()==raw
    else:path.write_bytes(raw)
    print(json.dumps({'receipt':str(path.relative_to(d.ROOT)),'sha256':hashlib.sha256(raw).hexdigest(),'source_frames':len(reports),'required_H7':sum(r['required'] for r in reports.values())},sort_keys=True),flush=True)


if __name__=='__main__':run()
