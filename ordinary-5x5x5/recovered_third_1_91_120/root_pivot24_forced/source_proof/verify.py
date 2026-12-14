"""Cold source proof and exhaustive actual setup binding for forced H6 guards."""
if not __debug__:
    raise RuntimeError('Assertions required')
from collections import Counter
from itertools import combinations, product
import argparse
import hashlib
import json
from pathlib import Path
import resource
import sys
import time
if __package__:
    from . import source as s
else:
    import source as s
d = s.d


def independent_geometry(branch):
    # Independently construct every straight length-five line from endpoints.
    lines = set()
    for start,end in combinations(product(range(5),repeat=3),2):
        delta = tuple(end[j]-start[j] for j in range(3))
        if any(value not in (-4,0,4) for value in delta):continue
        if not any(delta):continue
        line = frozenset(25*(start[0]+t*(delta[0]//4))+
                         5*(start[1]+t*(delta[1]//4))+
                         start[2]+t*(delta[2]//4) for t in range(5))
        lines.add(line)
    assert len(lines) == 109 and lines == set(d.LINES)
    base = frozenset((1,91,120,124) if branch == 'owned124' else (0,1,91,120))
    before = frozenset((0,24,31,33,62) if branch == 'owned124' else (24,31,33,62,124))
    roots = {}
    for a,b in combinations(sorted(set(range(125))-base-before),2):
        x = base|{a,b};assert not any(line <= x for line in lines)
        forced = {next(iter(line-x)) for line in lines if not line&before and len(line&x) == 4}
        if forced:
            assert len(forced) == 1
            h = next(iter(forced));roots[branch+'_'+str(h)] = (x,before,h)
    assert roots == d.roots(branch)
    for name,(x,before,h) in roots.items():
        assert not {43,81,100}&(x|before|{h})
        for marker in d.virtual_markers(branch):
            base7 = x|{marker};o8 = before|{h}|({43,81,100}-{marker})
            variables = tuple(sorted(set(range(125))-base7-o8))
            assert (base7,o8,variables) == d.frame(branch,name,marker)
            assert len(variables) == 110
            for p in variables:
                xx = base7|{p};live = [line for line in lines if not line&o8]
                assert not any(len(line&xx) >= 4 for line in live)
                tails = [line-xx for line in live if len(line&xx) == 3]
                assert not any(a != b and a&b for a,b in combinations(tails,2))
        if branch == 'early0':
            base7,o7 = x|{100},before|{h,81}
            variables = tuple(sorted(set(range(125))-base7-o7))
            assert d.actual100_frame(branch,name) == (base7,o7,variables) and len(variables) == 111
    return lines,roots,d.census(branch)


def loaded_inputs_bound(pins):
    found = set()
    for module in tuple(sys.modules.values()):
        file = getattr(module,'__file__',None)
        if not file:continue
        path = Path(file).resolve()
        if path.suffix != '.py' or not path.is_relative_to(s.ROOT):continue
        key = str(path.relative_to(s.ROOT))
        assert key in pins and s.meta(path) == pins[key],('Unbound loaded Python input',key)
        found.add(key)
    return sorted(found)


def run(branch,root=None):
    started = time.monotonic();root = s.folder(branch,root)
    pins = s.input_pins(branch,root);lines,roots,geometry = independent_geometry(branch)
    before_runtime = s.runtime.state();counts,rounds = Counter(),Counter();digest = hashlib.sha256()
    family = s._CandidateFamily(branch,root);assert family.inputs == pins
    loaded_inputs_bound(pins)
    def record(value):digest.update(s.encoded(value))
    def check_flat(x,o,cert,terminal=True):
        assert len(x) == len(o) and not x&o and not any(line <= x for line in lines)
        s.flat(cert);s.v.check_cert(set(x),set(o),cert)
        counts['fresh_pure_checks'] += 1
        if terminal:
            counts['source_terminal_occurrences'] += 1;rounds[len(o)] += 1
    def walk(policy,node):
        x,o = frozenset(policy['x']),frozenset(policy['o'])
        assert policy['mode'] == 'book' and node['x'] == sorted(x) and node['o'] == sorted(o)
        assert node['unknown'] == [] and set(node['book']) == {str(p) for p in d.BOARD-x-o}
        counts['finite_source_nodes'] += 1;maximum = 1
        for xp in sorted(d.BOARD-x-o):
            q,child = family.policy_step(policy,xp);expected,payload = node['book'][str(xp)]
            assert q == expected and q in d.BOARD-x-o-{xp}
            xx,oo = x|{xp},o|{q}
            assert child['x'] == sorted(xx) and child['o'] == sorted(oo)
            assert not any(line <= xx for line in lines)
            holes = {next(iter(line-xx)) for line in lines if not line&o and len(line&xx) == 4}
            assert len(holes) <= 1 and (not holes or holes == {q})
            assert child['remaining'] < policy['remaining'];counts['finite_source_callbacks'] += 1
            record(['finite',policy['root_name'],policy['entry_kind'],policy['entry_key'],policy['path'],xp,q,child['remaining']])
            if isinstance(payload,dict):maximum = max(maximum,1+walk(child,payload))
            else:
                assert child == s.pure_policy(xx,oo,payload);check_flat(xx,oo,payload)
        assert policy['remaining'] == maximum
        return maximum
    def check_policy(policy,fresh=False):
        x,o = frozenset(policy['x']),frozenset(policy['o'])
        assert not x&o and not any(line <= x for line in lines)
        if policy['mode'] == 'pure':
            assert policy == s.pure_policy(x,o,policy['certificate'])
            if fresh:check_flat(x,o,policy['certificate'],False)
        elif policy['mode'] == 'book':
            assert policy == family._finite_policy(policy['root_name'],policy['entry_kind'],policy['entry_key'],policy['path'])
        else:
            assert policy['mode'] == 'DRAW' and policy['remaining'] == 0
            assert x|o == d.BOARD and len(x) == 63 and len(o) == 62
    def check_counter(inner,fresh=False):
        x,o = frozenset(inner['x']),frozenset(inner['o']);kind = inner['kind']
        assert len(x) == len(o) and not x&o and not d.won(x) and not d.won(o)
        counts['counter_'+kind] += 1
        if kind == 'policy':
            assert inner['policy']['x'] == sorted(x) and inner['policy']['o'] == sorted(o)
            check_policy(inner['policy'],fresh)
        elif kind == 'dual':
            a,b = inner['endpoints'];assert a != b and {a,b} <= d.BOARD-x-o
            assert any({a,b} <= line <= o|{a,b} for line in lines)
            assert inner['left']['x'] == sorted(x|{a}) and inner['left']['o'] == sorted(o|{b})
            assert inner['right']['x'] == sorted(x|{b}) and inner['right']['o'] == sorted(o|{a})
            check_policy(inner['left'],fresh);check_policy(inner['right'],fresh)
        else:
            assert kind == 'pending'
            f,q,child = inner['forced_x'],inner['saved_reply'],inner['child']
            assert f in d.BOARD-x-o and any(line <= o|{f} for line in lines) and not d.holes(x,o)
            assert child['x'] == sorted(x|{f})
            if q is None:assert child['mode'] == 'DRAW' and child['o'] == sorted(o) and x|o|{f} == d.BOARD
            else:assert q in d.BOARD-x-o-{f} and child['o'] == sorted(o|{q})
            check_policy(child,fresh)
    def check_state(state,fresh=False):
        x,o = frozenset(state['x']),frozenset(state['o']);kind = state['kind']
        assert not x&o and not any(line <= x for line in lines)
        counts['actual_kind_'+kind] += 1
        if kind == 'DRAW':
            assert state['reply'] is None and x|o == d.BOARD and len(x) == 63 and len(o) == 62
            assert not any(line <= o for line in lines)
        else:
            assert len(x) == len(o)
            assert (kind == 'OWIN') == any(line <= o for line in lines)
            if kind == 'counter':
                assert state == family._counter_wrap(state['root_name'],state['inner'])
                check_counter(state['inner'],fresh)
            elif kind == 'literal':
                assert state['policy']['x'] == sorted(x) and state['policy']['o'] == sorted(o)
                check_policy(state['policy'],fresh)
            else:assert kind in ('initial','intercept','OWIN')
    try:
        with s.runtime.bounded_runtime():
            for name in sorted(roots):
                for marker in d.virtual_markers(branch):
                    base,o,variables = d.frame(branch,name,marker)
                    for xp in variables:
                        x = base|{xp};policy = family.virtual(name,marker,x)
                        assert policy['x'] == sorted(x) and policy['o'] == sorted(o)
                        check_flat(x,o,policy['certificate']);counts['virtual_source_entries'] += 1
                        record(['virtual',name,marker,xp,policy['certificate']])
                for pair in d.literal_pairs(branch):
                    x,before = d.literal(branch,name,pair);q,policy = family.literal(name,pair)
                    entry = family.data['roots'][name]['literals'][d.pair_key(pair)];o = before|{q}
                    assert q == entry['reply'] and q in d.BOARD-x-before
                    if policy is None:
                        assert entry['payload'] == 'OWIN' and any(line <= o for line in lines)
                        counts['actual_source_OWIN_entries'] += 1
                    elif policy['mode'] == 'book':walk(policy,entry['payload'])
                    else:check_flat(x,o,policy['certificate'])
                    counts['literal_source_entries'] += 1
                    record(['literal',name,list(pair),q,None if policy is None else policy['remaining']])
                if branch == 'early0':
                    base,before,variables = d.actual100_frame(branch,name)
                    for xp in variables:
                        x = base|{xp};q,policy = family.actual100(name,x)
                        expected,payload = family.data['roots'][name]['actual100']['entries'][str(xp)]
                        assert q == expected and q in d.BOARD-x-before
                        if policy is None:
                            assert payload == 'OWIN' and any(line <= before|{q} for line in lines)
                            counts['actual_source_OWIN_entries'] += 1
                        elif policy['mode'] == 'book':walk(policy,payload)
                        else:check_flat(x,before|{q},policy['certificate'])
                        counts['actual100_source_entries'] += 1
                        record(['actual100',name,xp,q,None if policy is None else policy['remaining']])
                print(json.dumps({'phase':'source_root','name':name,'counts':dict(counts),**s.runtime.collect_and_check()},sort_keys=True),flush=True)
            n = len(roots)
            assert counts['virtual_source_entries'] == 110*len(d.virtual_markers(branch))*n
            assert counts['literal_source_entries'] == len(d.literal_pairs(branch))*n
            assert counts['actual100_source_entries'] == (0 if branch == 'owned124' else 111*n)
            # Every source leaf above is freshly proved. Subsequent pure previews
            # call the pinned defensive_response, which itself freshly check_cert
            # checks its updated actual allocation. No saved discovery truth is used.
            for name,(x6,before,h) in sorted(roots.items()):
                q,initial = family.start(x6);assert q == h and initial['o'] == sorted(before|{h})
                assert d.holes(x6,before) == {h};check_state(initial)
                o6 = before|{h};seen = {m:set() for m in d.virtual_markers(branch)}
                seen_literals,seen_actual100 = set(),set()
                pending_fixture = dual_fixture = False
                for p in sorted(d.BOARD-x6-o6):
                    q7,state = family.step(initial,p);check_state(state)
                    expected = max({43,81,100}-{p}) if p in (43,81,100) else 100
                    assert q7 == expected and state['x'] == sorted(x6|{p}) and state['o'] == sorted(o6|{q7})
                    if p not in d.R:
                        assert state['kind'] == 'counter' and state['inner']['kind'] == 'dual'
                        for m in (43,81):seen[m].add(p)
                        assert state['inner']['left'] == family.virtual(name,43,x6|{p,43})
                        assert state['inner']['right'] == family.virtual(name,81,x6|{p,81})
                    else:assert state['kind'] == 'intercept'
                    counts['actual_X7_bindings'] += 1
                    x7,o7 = x6|{p},o6|{q7}
                    for xp in sorted(d.BOARD-x7-o7):
                        q8,child = family.step(state,xp);check_state(child)
                        assert child['x'] == sorted(x7|{xp}) and child['o'] == sorted(o7|{q8})
                        if branch == 'early0' and p == 100:
                            qq,policy = family.actual100(name,x7|{xp});assert q8 == qq
                            if policy is not None and child['kind'] != 'OWIN':assert child['policy'] == policy
                            seen_actual100.add(xp)
                        elif p in d.R:
                            mate = next(iter(d.R-{p,q7}))
                            if xp == mate:
                                pair = tuple(sorted((p,xp)));qq,policy = family.literal(name,pair)
                                assert q8 == qq
                                if policy is not None and child['kind'] != 'OWIN':assert child['policy'] == policy
                                seen_literals.add(pair);counts['ordered_literal_callbacks'] += 1
                            else:
                                assert q8 == mate;seen[p].add(xp)
                                if child['kind'] != 'OWIN':assert child['inner']['policy'] == family.virtual(name,p,x7|{xp})
                        counts['actual_X8_bindings'] += 1
                        record(['actual',name,p,xp,child])
                        if child['kind'] == 'counter' and child['inner']['kind'] == 'pending' and not pending_fixture:
                            f = child['inner']['forced_x'];_,adopted = family.step(child,f);check_state(adopted,True)
                            free = d.BOARD-frozenset(child['x'])-frozenset(child['o'])-{f}
                            if free:
                                _,declined = family.step(child,min(free));check_state(declined,True)
                                assert declined['kind'] == 'OWIN' and declined['reply'] == f
                            pending_fixture = True;counts['pending_compliance_and_decline_fixtures'] += 1
                        if child['kind'] == 'counter' and child['inner']['kind'] == 'dual' and not dual_fixture:
                            for endpoint in child['inner']['endpoints']:
                                _,adopted = family.step(child,endpoint);check_state(adopted,True)
                            dual_fixture = True;counts['continued_dual_endpoint_fixtures'] += 1
                    if p%16 == 0:s.runtime.collect_and_check()
                for marker in seen:assert seen[marker] == set(d.frame(branch,name,marker)[2])
                assert seen_literals == set(d.literal_pairs(branch))
                assert seen_actual100 == (set(d.actual100_frame(branch,name)[2]) if branch == 'early0' else set())
                print(json.dumps({'phase':'actual_root','name':name,'X7':counts['actual_X7_bindings'],
                                  'X8':counts['actual_X8_bindings'],**s.runtime.collect_and_check()},sort_keys=True),flush=True)
            assert counts['actual_X7_bindings'] == 113*n and counts['actual_X8_bindings'] == 12543*n
            assert counts['ordered_literal_callbacks'] == (3 if branch == 'owned124' else 2)*n
            # Source games continue through virtual O lines to actual full-board
            # DRAW; ordinary fixtures stop only at an actual O line or full board.
            for name,(x6,before,h) in sorted(roots.items()):
                base,o,variables = d.frame(branch,name,43)
                policy = family.virtual(name,43,base|{variables[0]});steps = 0
                while policy['mode'] != 'DRAW':
                    x,o = frozenset(policy['x']),frozenset(policy['o']);xp = min(d.BOARD-x-o)
                    q,policy = s.pure_step(policy,xp);check_policy(policy,False);steps += 1
                    if q is not None:counts['continued_virtual_O_lines'] += int(d.won(frozenset(policy['o'])))
                    assert steps <= 55
                counts['full_board_DRAW_fixtures'] += 1
                for first in (min(d.BOARD-x6-before-{h}),43,81,100):
                    _,state = family.start(x6);_,state = family.step(state,first);moves = 0
                    while state['kind'] not in ('OWIN','DRAW'):
                        x,o = frozenset(state['x']),frozenset(state['o']);free = d.BOARD-x-o
                        if state['kind'] == 'counter' and state['inner']['kind'] == 'pending':xp = state['inner']['forced_x']
                        elif state['kind'] == 'intercept':xp = state['mate']
                        else:xp = min(free) if first%2 else max(free)
                        _,child = family.step(state,xp);check_state(child,True)
                        assert len(d.BOARD-frozenset(child['x'])-frozenset(child['o'])) == len(free)-(1 if child['reply'] is None else 2)
                        state = child;moves += 1;assert moves <= 56
                    counts['ordinary_fullplay_'+state['kind']] += 1
            assert counts['full_board_DRAW_fixtures'] == n and counts['continued_virtual_O_lines'] > 0
            s.runtime.collect_and_check()
    finally:
        assert s.runtime.state() == before_runtime
    class Deliberate(Exception):pass
    try:
        with s.runtime.bounded_runtime():
            with s.runtime.bounded_runtime():raise Deliberate()
    except Deliberate:pass
    assert s.runtime.state() == before_runtime
    absent = root/'_absent_fixture';assert not absent.exists()
    try:
        s.Family(branch,absent)
        raise AssertionError('Missing receipt accepted')
    except s.MissingSourceContract:pass
    family.pin_check();assert pins == s.input_pins(branch,root)
    loaded = loaded_inputs_bound(pins)
    report = {'format':s.VERIFIED,'branch':branch,'complete_guard':True,'complete_source':True,
              'unresolved':[],'root_names':sorted(roots),'geometry':geometry,
              'virtual_H8_positions':counts['virtual_source_entries'],
              'actual100_positions':counts['actual100_source_entries'],
              'distinct_literal_positions':counts['literal_source_entries'],
              'actual_X7_bindings':counts['actual_X7_bindings'],'actual_X8_bindings':counts['actual_X8_bindings'],
              'max_actual_policy_remaining':family.max_actual_policy_remaining,
              'terminal_round_counts':{str(k):v for k,v in sorted(rounds.items())},
              'fresh_every_source_terminal':True,'exact_actual_setup_exhausted':True,
              'pure_previews_use_fresh_public_defensive_response':True,
              'generic_two_LocalBook_nonloss':True,
              'generic_theorem':'FiveCube.CounterDefense.two_endpoint_nonloss_of_books',
              'ordinary_handoff_round_bound':None,'concrete_sources_formalized_in_Lean':False,
              'actual_OWIN_only':True,'virtual_OWIN_is_not_a_source_terminal':True,
              'full_board_DRAW_tested':True,'runtime_restored':True,
              'loaded_repository_python_inputs_bound':True,'loaded_repository_python_inputs':loaded,
              'default_missing_receipt_rejected':True,'earlier_opening_claim':False,
              'counts':dict(sorted(counts.items())),'binding_sha256':digest.hexdigest(),'proof_inputs':pins}
    return report,{'seconds':time.monotonic()-started,'peak_rss_kib':resource.getrusage(resource.RUSAGE_SELF).ru_maxrss}


if __name__ == '__main__':
    p = argparse.ArgumentParser();p.add_argument('--branch',choices=d.BRANCHES,required=True)
    p.add_argument('--root',type=Path);p.add_argument('--report',type=Path);p.add_argument('--geometry-only',action='store_true')
    a = p.parse_args()
    if a.geometry_only:
        _,_,geometry = independent_geometry(a.branch)
        report = {'format':'PIVOT24-FORCED-GUARD-CONDITIONAL-GEOMETRY-V1',
                  'complete_guard':False,'complete_source':False,'conditional_on_sources':True,
                  'geometry':geometry,'proof_inputs':s.code_inputs()}
        if a.report:s.atomic(a.report,report)
        print(json.dumps({k:v for k,v in report.items() if k != 'proof_inputs'},sort_keys=True))
    else:
        report,performance = run(a.branch,a.root)
        destination = a.report or s.folder(a.branch,a.root)/'verified.json';s.atomic(destination,report)
        if destination.resolve() == (s.folder(a.branch,a.root)/'verified.json').resolve():
            assert s.completed_receipt(a.branch,a.root) == report
        print(json.dumps({'phase':'complete','passed':True,'branch':a.branch,'report':str(destination),**performance},sort_keys=True),flush=True)
