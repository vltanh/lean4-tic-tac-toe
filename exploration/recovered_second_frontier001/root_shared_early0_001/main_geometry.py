"""Exact conditional H6 retiming into three shared early0 source frames.

This checks geometry and interface domains only. No source completeness or
third/second/first-position conclusion follows from this report.
"""
if not __debug__:
    raise RuntimeError('Assertions required')
from collections import Counter
from itertools import combinations
from math import comb
from pathlib import Path
import hashlib
import importlib.util
import json
import sys

HERE=Path(__file__).resolve().parent
ROOT=next(p for p in HERE.parents if (p/'ordinary-5x5x5/FiveCube/Board.lean').is_file())
spec=importlib.util.spec_from_file_location('shared_early0_main_geometry_domain',HERE/'main60/domains.py')
d=importlib.util.module_from_spec(spec)
sys.modules[spec.name]=d
spec.loader.exec_module(d)
BOARD,LINES=d.BOARD,d.LINES
BASE=frozenset((0,1,120))
BEFORE=frozenset((4,31,33,62,91))
FRAMES={
    'main60':(BASE,BEFORE|{60}),
    'force90':(BASE|{60},BEFORE|{90}),
    'force30':(BASE|{60,90},BEFORE|{30}),
}


def meta(path):
    raw=path.read_bytes()
    return {'bytes':len(raw),'sha256':hashlib.sha256(raw).hexdigest()}


def reply(x):
    assert len(x)==6 and BASE<=x and not x&BEFORE and not d.won(x)
    hs=d.holes(x,BEFORE)
    assert len(hs)<=1
    if hs:
        h,=hs
        return h,('main60' if h==60 else 'force90' if h==90 else 'force30' if h==30 else 'retime')
    return (90,'force90') if 60 in x else (60,'main60')


def build():
    variables=tuple(sorted(BOARD-BASE-BEFORE))
    assert len(variables)==117 and comb(117,3)==260130
    live=[d.bits(e) for e in LINES if not e&BEFORE]
    base=d.bits(BASE)
    counts=Counter()
    forced={}
    wins=[]
    binding=hashlib.sha256()
    for triple in combinations(variables,3):
        x=BASE|frozenset(triple)
        xb=base|d.bits(triple)
        if any(e&xb==e for e in live):
            wins.append(sorted(x))
            continue
        hs={next(iter(e-x)) for e in LINES if not e&BEFORE and len(e&x)==4}
        assert len(hs)<=1
        q,name=reply(x)
        assert q in BOARD-x-BEFORE and not d.holes(x,BEFORE|{q})
        assert not d.won(BEFORE|{q})
        counts['accepted_H6']+=1
        counts['route_'+name]+=1
        if hs:
            forced[x]=q
        if name!='retime':
            target,before=FRAMES[name]
            assert target<=x and before==BEFORE|{q}
        else:
            assert q not in (30,60,90) and not x&{60,90}
        binding.update(d.encoded([sorted(x),q,name]))
    assert wins==[[0,1,30,60,90,120]]
    assert counts['accepted_H6']==260129
    retimings=Counter()
    retiming_rows=[]
    for x,h in sorted(forced.items(),key=lambda item:tuple(sorted(item[0]))):
        actual=BEFORE|{h}
        for p in sorted(BOARD-x-actual):
            xx=x|{p}
            assert not d.won(xx)
            if h in (30,60,90):
                name={30:'force30',60:'main60',90:'force90'}[h]
                target,before=FRAMES[name]
                assert target<=xx and before==actual
                retimings['compatible_'+name]+=1
            else:
                name='force90' if p==60 else 'main60'
                q=90 if p==60 else 60
                target,before=FRAMES[name]
                assert target<=xx and not xx&before
                assert d.holes(xx,before)=={h}
                assert q in BOARD-xx-actual and actual|{q}==before|{h}
                retimings['forced_swap_'+name]+=1
                retiming_rows.append([sorted(x),h,p,q,name])
    # Four live lines cannot be created by placing O. All genuinely winning
    # auxiliary H7 states are therefore unreachable from these guarded H6s.
    report={'format':'SHARED-EARLY0-MAIN-H6-GEOMETRY-V1','geometry_only':True,
            'complete_ordinary_controller':False,'complete_earlier_prefix':False,
            'base_X6':sorted(BASE),'before_O5':sorted(BEFORE),'raw_H6':260130,
            'excluded_genuine_X6_wins':wins,'accepted_H6':260129,
            'single_four_H6':len(forced),'route_counts':dict(sorted(counts.items())),
            'forced_seventh_counts':dict(sorted(retimings.items())),
            'binding_sha256':binding.hexdigest(),
            'forced_retiming_sha256':hashlib.sha256(d.encoded(retiming_rows)).hexdigest(),
            'forced_H6_roots':[{'x6':sorted(x),'forced_O6':h} for x,h in sorted(forced.items(),key=lambda row:tuple(sorted(row[0])))],
            'required_sources':{name:{'base_X7':sorted(b),'before_O6':sorted(o),
                'raw_H7':comb(125-len(b)-len(o),7-len(b))}
                for name,(b,o) in FRAMES.items()},
            'all_sources_remain_explicit_premises':True,
            'proof_inputs':{str(p.relative_to(ROOT)):meta(p) for p in (Path(__file__),Path(d.__file__))}}
    return report


if __name__=='__main__':
    report=build()
    path=HERE/'main_geometry001.json'
    with path.open('xb') as stream:
        stream.write(d.encoded(report))
    print(json.dumps({k:v for k,v in report.items() if k not in ('forced_H6_roots','proof_inputs')},sort_keys=True))
