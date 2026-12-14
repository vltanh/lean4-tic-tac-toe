"""Exhaust actual prefix bindings after completed source gates."""
if not __debug__:
    raise RuntimeError('Assertions required')
from collections import Counter
from itertools import combinations,product
from pathlib import Path
import argparse
import hashlib
import json
import resource
import sys
import time
if __package__:
    from . import strategy as s
else:
    import strategy as s
d=s.d

def independent_geometry():
    lines=set()
    for start,end in combinations(product(range(5),repeat=3),2):
        delta=tuple(end[j]-start[j] for j in range(3))
        if not any(delta) or any(v not in (-4,0,4) for v in delta):continue
        lines.add(frozenset(sum((start[j]+k*delta[j]//4)*(25,5,1)[j] for j in range(3))
                            for k in range(5)))
    assert len(lines) == 109 and lines == set(d.LINES)
    assert d.BASE == {1,91,120} and d.BEFORE == {0,31,33,62}
    return d.geometry()

def loaded_inputs_bound(pins):
    found=[]
    for module in tuple(sys.modules.values()):
        filename=getattr(module,'__file__',None)
        if not filename:continue
        path=Path(filename).resolve()
        if path.suffix != '.py' or not path.is_relative_to(s.ROOT):continue
        key=str(path.relative_to(s.ROOT))
        assert key in pins and s.meta(path) == pins[key],('Unbound imported Python',key)
        found.append(key)
    return sorted(set(found))

def run():
    started=time.monotonic();geometry=independent_geometry()
    family=s.SourceBoundFamily();pins=family.proof_inputs();loaded_inputs_bound(pins)
    prior=s.runtime.state();counts=Counter();digest=hashlib.sha256()
    continuing={};seen={name:set() for name in d.PROVIDERS};finite={};fixtures={}
    def record(value):digest.update(d.encoded(value))
    def state_ok(state):
        x,o=d.cells(state['x']),d.cells(state['o'])
        assert not x&o and not d.won(x)
        if state['kind'] == 'DRAW':
            assert state['reply'] is None and x|o == d.BOARD
            assert len(x) == 63 and len(o) == 62 and not d.won(o)
        else:
            assert len(x) == len(o)
            assert (state['kind'] == 'OWIN') == d.won(o)
        if state['kind'] == 'policy':
            inner=state['policy']
            assert inner['x'] == sorted(x) and inner['o'] == sorted(o)
            assert inner['remaining'] == state['remaining'] and inner['mode'] in ('pure','book')
        return x,o
    def finite_walk(state):
        x,o=state_ok(state)
        assert state['kind'] == 'policy' and state['remaining'] > 0
        for xp in sorted(d.BOARD-x-o):
            q,child=family.step(state,xp);xx,oo=state_ok(child)
            assert xx == x|{xp} and q in d.BOARD-xx-o and oo == o|{q}
            counts['actual_finite_callbacks'] += 1
            if child['kind'] == 'policy':
                assert child['remaining'] < state['remaining']
                if child['remaining']:finite_walk(child)
            record(['finite',state['provider'],state['policy'].get('source_index'),
                    state['policy'].get('path'),xp,q,child['kind'],child.get('remaining')])
    try:
        with s.runtime.bounded_runtime():
            for x5 in d.fifths():
                q,initial=family.start(x5);assert q == 124 and initial['o'] == sorted(d.O5)
                state_ok(initial);counts['fifth_roots'] += 1
                for xp in sorted(d.BOARD-x5-d.O5):
                    q,child=family.step(initial,xp);x,o=state_ok(child)
                    assert x == x5|{xp} and o == d.O5|{q}
                    counts['actual_X6_calls'] += 1
                    if child['kind'] == 'OWIN':
                        assert q == 93 and 93 not in x;counts['actual_O6_wins'] += 1
                    else:
                        assert child['kind'] == 'after6' and d.B93 <= x
                        key=tuple(sorted(x));old=continuing.setdefault(key,[child,0])
                        assert old[0] == child;old[1] += 1
                    record(['setup',sorted(x5),xp,q,child['kind']])
                if counts['fifth_roots']%512 == 0:
                    print(json.dumps({'phase':'fifths','through':counts['fifth_roots'],
                                      **s.runtime.collect_and_check()},sort_keys=True),flush=True)
            assert counts['fifth_roots'] == 6786 and counts['actual_X6_calls'] == 780390
            assert counts['actual_O6_wins'] == 760380
            assert len(continuing) == 6670 and all(value[1] == 3 for value in continuing.values())
            for number,(key,(parent,multiplicity)) in enumerate(sorted(continuing.items()),1):
                x,o=d.cells(parent['x']),d.cells(parent['o']);name=parent['provider']
                provider=family.providers[name]
                for xp in sorted(d.BOARD-x-o):
                    q,child=family.step(parent,xp);xx,oo=state_ok(child)
                    assert xx == x|{xp} and q in d.BOARD-xx-o and oo == o|{q}
                    qq,policy=provider.reply(xx)
                    assert qq == q and policy['x'] == sorted(xx) and policy['o'] == sorted(oo)
                    if child['kind'] == 'policy':
                        assert child['policy'] == policy
                        if child['remaining']:
                            fkey=(name,policy['source_index'],tuple(policy['path']))
                            if fkey in finite:assert finite[fkey] == child
                            else:finite[fkey]=child
                        fixtures.setdefault(name,child)
                    else:assert child['kind'] == 'OWIN'
                    index=(s.main.d.index_of(xx) if name == 'main' else provider.frame.index_of(xx))
                    seen[name].add(index);counts['actual_X7_bindings'] += 1
                    counts['binding_'+name] += 1
                    record(['source',name,key,xp,q,policy['remaining'],child['kind']])
                if number%256 == 0:
                    print(json.dumps({'phase':'sixths','through':number,
                                      'X7':counts['actual_X7_bindings'],**s.runtime.collect_and_check()},sort_keys=True),flush=True)
            expected={'main':246905,'early90':6441,'owned94':113}
            assert {name:len(indices) for name,indices in seen.items()} == expected
            assert counts['actual_X7_bindings'] == 753710
            assert {name:counts['binding_'+name] for name in d.PROVIDERS} == geometry['source_bindings']
            for name,indices in seen.items():assert indices == set(range(expected[name]))
            seen.clear();continuing.clear();s.runtime.collect_and_check()
            for state in finite.values():finite_walk(state)
            assert set(fixtures) == set(d.PROVIDERS)
            for name,initial in fixtures.items():
                for order in ('low','high'):
                    state=initial;moves=0
                    while state['kind'] not in ('OWIN','DRAW'):
                        x,o=state_ok(state);free=d.BOARD-x-o
                        xp=(min if order == 'low' else max)(free)
                        _,state=family.step(state,xp);state_ok(state);moves += 1
                        assert moves <= 56
                    counts['ordinary_fullplay_'+state['kind']] += 1
                    record(['fullplay',name,order,moves,state])
            s.runtime.collect_and_check()
    finally:
        assert s.runtime.state() == prior
    class Deliberate(Exception):pass
    try:
        with s.runtime.bounded_runtime():
            with s.runtime.bounded_runtime():raise Deliberate()
    except Deliberate:pass
    assert s.runtime.state() == prior
    family.pin_check();assert pins == s.input_pins();loaded=loaded_inputs_bound(pins)
    report={'format':s.FORMAT,'complete_normal_fifth_family':True,'whole_third_claim':False,
            'fifth_roots':6786,'actual_X6_calls':780390,'distinct_continuing_X6':6670,
            'actual_X7_bindings':753710,'source_counts':expected,'geometry':geometry,
            'all_source_contracts_complete':True,'source_certificates_replayed_here':False,
            'actual_OWIN_only':True,'opaque_finite_children_preserved':True,'runtime_restored':True,
            'max_handoff_round':family.max_handoff_round,'distinct_finite_handoffs':len(finite),
            'counts':dict(sorted(counts.items())),'binding_sha256':digest.hexdigest(),
            'loaded_repository_python_inputs':loaded,'proof_inputs':pins}
    return report,{'seconds':time.monotonic()-started,'peak_rss_kib':resource.getrusage(resource.RUSAGE_SELF).ru_maxrss}

if __name__ == '__main__':
    p=argparse.ArgumentParser();p.add_argument('--geometry-only',action='store_true');p.add_argument('--report',type=Path)
    a=p.parse_args()
    if a.geometry_only:
        report={'format':'THIRD31-NORMAL-PREFIX-CONDITIONAL-GEOMETRY-V1',
                'complete_normal_fifth_family':False,'conditional_on_completed_sources':True,
                'geometry':independent_geometry()}
        if a.report:s.atomic(a.report,report)
        print(json.dumps(report,sort_keys=True),flush=True)
    else:
        report,performance=run();out=a.report or s.HERE/'verified.json';s.atomic(out,report)
        if out.resolve() == s.HERE/'verified.json':assert s.completed_receipt() == report
        print(json.dumps({'passed':True,'report':str(out),**performance},sort_keys=True),flush=True)
