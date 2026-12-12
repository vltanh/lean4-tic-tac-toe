#!/usr/bin/env python3
"""Conditional early0 reduction to seven exactly specified H6 source frames."""
if not __debug__:
    raise RuntimeError('Assertions required')
from collections import Counter,defaultdict
from itertools import combinations
from pathlib import Path
import hashlib
import json
import sys

HERE=Path(__file__).resolve().parent
ROOT=next(p for p in HERE.parents if (p/'ordinary-5x5x5/FiveCube/Board.lean').is_file())
sys.path.insert(0,str(ROOT))
from exploration.recovered_second_frontier001.adversarial.next_inventory001 import geometry as g
BOARD,LINES=g.BOARD,g.LINES
B=frozenset((0,1,30));O2=frozenset((31,62));O3=O2|{4}
SPECS={
    'main120':(B|{120},frozenset((4,31,33,62,91))),
    'early33':(B|{33},frozenset((4,31,62,91,120))),
    'early91':(B|{91},frozenset((4,31,33,62,120))),
    'both33_120':(B|{33,120},frozenset((4,24,31,62,91))),
    'both91_120':(B|{91,120},frozenset((4,24,31,33,62))),
    'forced60':(B|{90,120},frozenset((4,31,33,60,62))),
    'forced90':(B|{60,120},frozenset((4,31,33,62,90))),
}


def won(x):return any(line<=x for line in LINES)
def holes(x,o):return {next(iter(line-x)) for line in LINES if not line&o and len(line&x)==4}
def encoded(value):return (json.dumps(value,sort_keys=True,separators=(',',':'))+'\n').encode()


def fifth(x,o):
    assert B<=x and len(x)==5 and len(o)==4 and not x&o and not won(x) and not won(o)
    hs=holes(x,o)
    if hs:
        h,=hs
        assert o==O3|{33} and h in (60,90,120)
        assert x==B|({60,90,120}-{h})
        return h,('counter91' if h==120 else 'forced'+str(h))
    if 33 in x:return (24,'both33_120') if 120 in x else (120,'early33')
    if 91 in x:return (24,'both91_120') if 120 in x else (120,'early91')
    return 91,'counter120'


def run():
    counts=Counter();arrivals=defaultdict(set);histories=Counter();fifths={};bindings=hashlib.sha256()
    for p4 in sorted(BOARD-B-O3):
        q4=91 if p4==33 else 33
        x4=B|{p4};o4=O3|{q4}
        assert q4 in BOARD-x4-O3 and not holes(x4,o4)
        counts['X4_entries']+=1
        for p5 in sorted(BOARD-x4-o4):
            x5=x4|{p5};q5,route=fifth(x5,o4);o5=o4|{q5}
            assert q5 in BOARD-x5-o4 and not won(x5) and not won(o5)
            assert not holes(x5,o5)
            counts['X4_X5_histories']+=1
            histories[route]+=1
            key=(tuple(sorted(x5)),tuple(sorted(o5)))
            if key in fifths:assert fifths[key]==route
            fifths[key]=route
            legal=BOARD-x5-o5
            assert len(legal)==115
            counts['X4_X5_X6_histories']+=len(legal)
            if route in ('counter120','counter91'):
                endpoint=120 if route=='counter120' else 91
                name='main120' if endpoint==120 else 'early91'
                if endpoint not in x5:
                    assert endpoint in legal and won(o5|{endpoint})
                    # Since x5 has no live four, no next X can win before
                    # this actual O counter reply. Only the endpoint survives.
                    counts['actual_O6_win_histories']+=len(legal)-1
                    moves=(endpoint,)
                else:moves=sorted(legal)
            else:name=route;moves=sorted(legal)
            for p6 in moves:
                x6=x5|{p6};base,before=SPECS[name]
                assert base<=x6 and before==o5 and len(x6)==6 and not x6&before
                assert not won(x6)
                arrivals[name].add(x6)
                counts[name+'_H6_bindings']+=1
                bindings.update(encoded([p4,p5,p6,name]))
    assert counts['X4_entries']==119 and counts['X4_X5_histories']==13923
    assert counts['X4_X5_X6_histories']==1601145
    assert counts['actual_O6_win_histories']==1520760
    assert counts['main120_H6_bindings']==39558 and counts['early91_H6_bindings']==26682
    assert counts['early33_H6_bindings']==13340
    assert counts['both33_120_H6_bindings']==115 and counts['both91_120_H6_bindings']==230
    assert counts['forced60_H6_bindings']==counts['forced90_H6_bindings']==230
    reports={};required_total=0
    for name,(base,before) in SPECS.items():
        degree=6-len(base);variables=tuple(sorted(BOARD-base-before))
        raw={base|frozenset(extra) for extra in combinations(variables,degree)}
        wins={x for x in raw if won(x)};required=raw-wins
        assert required==arrivals[name],(name,len(required),len(arrivals[name]))
        if name=='main120':
            assert wins=={B|{60,90,120}} and len(required)==6669
            for omitted in (60,90,120):
                prior=B|({60,90,120}-{omitted})
                assert holes(prior,O3|{33})=={omitted}
                q,_=fifth(prior,O3|{33});assert q==omitted and q!=91
        else:assert not wins
        four_count=sum(bool(holes(x,before)) for x in required)
        required_total+=len(required)
        reports[name]={'base_X':sorted(base),'before_O5':sorted(before),'X_size':6,
                       'degree':degree,'raw':len(raw),'required':len(required),
                       'genuine_X_wins_excluded':[sorted(x) for x in sorted(wins,key=lambda x:tuple(sorted(x)))],
                       'current_four_roots':four_count,
                       'required_sha256':hashlib.sha256(encoded([sorted(x) for x in sorted(required,key=lambda x:tuple(sorted(x)))])).hexdigest()}
    assert required_total==20469
    report={'format':'B30-EARLY0-SEVEN-H6-FRAME-REDUCTION-V1',
            'conditional_geometry_only':True,'source_completeness_claimed':False,
            'complete_third_position_claimed':False,'X3':sorted(B),'before_O2':sorted(O2),'actual_O3':4,
            'actual_O4_rule':'91 when X4=33, otherwise33',
            'source_frames':reports,'total_required_H6_sources':required_total,
            'distinct_post_O5_boards':len(fifths),'fifth_route_histories':dict(sorted(histories.items())),
            'counts':dict(sorted(counts.items())),'source_binding_sha256':bindings.hexdigest(),
            'all_actual_X6_arrivals_nonwinning':True,
            'sole_main_X_win_excluded_by_all_three_forced_predecessors':True,
            'scope':'Seven complete ordinary O6-reply source families are still required. Geometry is not a strategy certificate.',
            'inputs':{str(Path(__file__).relative_to(ROOT)):g.json.loads(json.dumps({'bytes':Path(__file__).stat().st_size,'sha256':hashlib.sha256(Path(__file__).read_bytes()).hexdigest()})),
                      str(Path(g.__file__).relative_to(ROOT)):{'bytes':Path(g.__file__).stat().st_size,'sha256':hashlib.sha256(Path(g.__file__).read_bytes()).hexdigest()}}}
    out=HERE/'reduction.json';raw=encoded(report)
    if out.exists():assert out.read_bytes()==raw
    else:out.write_bytes(raw)
    print(json.dumps({'path':str(out.relative_to(ROOT)),'sha256':hashlib.sha256(raw).hexdigest(),
                      'sources_required':required_total,'source_frames':{name:{k:v for k,v in r.items() if k in ('required','current_four_roots')} for name,r in reports.items()},
                      'counts':dict(sorted(counts.items()))},sort_keys=True))


if __name__=='__main__':run()
