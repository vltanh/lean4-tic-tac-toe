"""Complete finite setup binding plus the generic ordinary counter invariant."""
if not __debug__:
    raise RuntimeError('Assertions required')
from collections import Counter
import argparse
import hashlib
import json
from pathlib import Path
import resource
import time
if __package__:
    from . import controller as c, verify as source_verify
else:
    import controller as c
    import importlib.util
    import sys
    spec = importlib.util.spec_from_file_location('_owned32_source_verify',c.HERE/'verify.py')
    source_verify = importlib.util.module_from_spec(spec)
    sys.modules[spec.name] = source_verify
    spec.loader.exec_module(source_verify)
s,d = c.s,c.d


def geometry():
    lines,frames = source_verify.independent_geometry()
    report = d.setup_census()
    assert d.COUNTER_LINE in lines and d.COUNTER_LINE <= d.D|d.R
    bindings = hashlib.sha256()
    base,d5 = frozenset((1,32,91,120,124)),frozenset((0,24,31,33,62))
    for p in sorted(set(range(125))-base-d5):
        q6 = max({43,81,100}-{p}) if p in (43,81,100) else 100
        x,o = base|{p},d5|{q6}
        for xp in sorted(set(range(125))-x-o):
            if p not in (43,81,100):
                route = 'counter_endpoint' if xp in (43,81) else 'counter_preview'
            elif p == 100:
                route = 'early100'
            else:
                route = 'literal43_81' if xp in (43,81) else 'single_virtual'
            bindings.update(s.encoded([p,q6,xp,route]))
    return report,bindings.hexdigest()


def run(root=None):
    started = time.monotonic();root = s.folder(root)
    geometry_report,geometry_sha = geometry();pins = c.input_pins(root)
    family = c._SourceBoundFamily(root)
    assert family.inputs == pins
    before_runtime = s.runtime.state();counts = Counter();digest = hashlib.sha256()
    observed_virtual = {43:set(),81:set()};observed_early = set()
    def checked_policy(policy):
        x,o = frozenset(policy['x']),frozenset(policy['o'])
        assert not x&o and not d.won(x)
        mode = policy['mode'];assert mode != 'OWIN'
        if mode == 'pure':
            assert policy == s.pure_policy(x,o,policy['certificate'])
            s.v.check_cert(set(x),set(o),policy['certificate']);counts['fresh_actual_pure_policy_checks'] += 1
        elif mode == 'book':
            marker = policy['source_marker'];provider = family.sources[marker]
            assert policy == provider._policy(policy['source_cell'],policy['path'])
            counts['completed_finite_policy_bindings'] += 1
        else:
            assert mode == 'DRAW' and policy['remaining'] == 0 and x|o == d.BOARD
            assert len(x) == 63 and len(o) == 62
    def checked_state(state):
        x,o = frozenset(state['x']),frozenset(state['o'])
        assert not x&o and not d.won(x)
        kind = state['kind'];counts['observed_'+kind] += 1
        if kind == 'OWIN':
            assert len(x) == len(o) and d.won(o)
        elif kind == 'DRAW':
            assert state['reply'] is None and x|o == d.BOARD and len(x) == 63 and len(o) == 62
        else:
            assert len(x) == len(o) and not d.won(o)
            if kind == 'policy':
                assert state['policy']['x'] == sorted(x) and state['policy']['o'] == sorted(o)
                checked_policy(state['policy'])
            elif kind == 'dual':
                a,b = state['endpoints']
                assert {a,b} <= d.BOARD-x-o and a != b
                assert any({a,b} <= line <= o|{a,b} for line in d.LINES)
                assert state['left']['x'] == sorted(x|{a}) and state['left']['o'] == sorted(o|{b})
                assert state['right']['x'] == sorted(x|{b}) and state['right']['o'] == sorted(o|{a})
                checked_policy(state['left']);checked_policy(state['right'])
            elif kind == 'pending':
                forced,q,child = state['forced_x'],state['saved_reply'],state['child']
                assert forced in d.BOARD-x-o and d.won(o|{forced}) and not d.holes(x,o)
                assert child['x'] == sorted(x|{forced})
                if q is None:
                    assert child['mode'] == 'DRAW' and child['o'] == sorted(o) and x|o|{forced} == d.BOARD
                else:
                    assert q in d.BOARD-x-o-{forced} and child['o'] == sorted(o|{q})
                checked_policy(child)
            else:
                assert kind in ('setup6','setup7','early100')
    try:
        with s.runtime.bounded_runtime():
            initial = family.start(d.X5);assert initial['reply'] == 24
            checked_state(initial)
            for number,p in enumerate(sorted(d.BOARD-d.X5-d.D),1):
                state = family.advance(initial,p)
                assert state == family.after_sixth(d.X5|{p})
                x,o = frozenset(state['x']),frozenset(state['o']);checked_state(state)
                counts['sixth_interfaces'] += 1
                if p not in d.R:
                    observed_virtual[43].add(p);observed_virtual[81].add(p)
                for xp in sorted(d.BOARD-x-o):
                    child = family.advance(state,xp);checked_state(child)
                    counts['seventh_interfaces'] += 1
                    digest.update(s.encoded([p,xp,child]))
                    if p == 100:
                        observed_early.add(xp)
                    elif p in (43,81) and xp not in (43,81):
                        observed_virtual[p].add(xp)
                    if child['kind'] == 'pending':
                        forced = child['forced_x']
                        continued = family.advance(child,forced);checked_state(continued)
                        assert continued['x'] == sorted(frozenset(child['x'])|{forced})
                        counts['pending_compliance_callbacks'] += 1
                        legal = d.BOARD-frozenset(child['x'])-frozenset(child['o'])-{forced}
                        if legal:
                            declined = family.advance(child,min(legal));checked_state(declined)
                            assert declined['kind'] == 'OWIN' and declined['reply'] == forced
                            counts['pending_decline_callbacks'] += 1
                    elif child['kind'] == 'dual':
                        # Both endpoint arrivals materialize the exact retained
                        # LocalBooks, including finite children after previews.
                        for endpoint in child['endpoints']:
                            adopted = family.advance(child,endpoint);checked_state(adopted)
                            counts['continued_dual_endpoint_callbacks'] += 1
                if number%8 == 0:
                    print(json.dumps({'phase':'sixth_bound','sixths':number,
                                      'seventh_calls':counts['seventh_interfaces'],**s.runtime.collect_and_check()},sort_keys=True),flush=True)
            for marker in (43,81):
                assert observed_virtual[marker] == set(d.frame(marker)[2])
            assert observed_early == set(d.frame(100)[2])
            # Ordinary game fixtures stop on actual O wins and preserve every
            # opaque finite child. The source gate separately tests full-board
            # pure continuation, including after virtual O lines.
            sixths = sorted(d.BOARD-d.X5-d.D)
            fixture_sixths = sorted({sixths[0],sixths[-1],18,43,81,100})
            for p in fixture_sixths:
                for variant in (0,1):
                    state = family.advance(initial,p);moves = 0
                    while state['kind'] not in ('OWIN','DRAW'):
                        x,o = frozenset(state['x']),frozenset(state['o'])
                        free = sorted(d.BOARD-x-o)
                        if state['kind'] == 'pending':
                            xp = state['forced_x']
                        else:
                            xp = free[0] if variant == 0 else free[-1]
                        child = family.advance(state,xp);checked_state(child)
                        old_free = len(free);new_free = len(d.BOARD-frozenset(child['x'])-frozenset(child['o']))
                        assert new_free == old_free-(1 if child['reply'] is None else 2)
                        state = child;moves += 1;assert moves <= 57
                    counts['ordinary_fixture_'+state['kind']] += 1
            s.runtime.collect_and_check()
    finally:
        assert s.runtime.state() == before_runtime
    class Deliberate(Exception):
        pass
    try:
        with s.runtime.bounded_runtime():
            with s.runtime.bounded_runtime():
                raise Deliberate()
    except Deliberate:
        pass
    assert s.runtime.state() == before_runtime
    family.pin_check();assert pins == c.input_pins(root)
    assert counts['sixth_interfaces'] == 115 and counts['seventh_interfaces'] == 12995
    report = {'format':c.VERIFIED,'complete_fifth':True,'earlier_third_claim':False,
              'x5':sorted(d.X5),'before_o4':sorted(d.O4),'reply_o5':24,
              'geometry':geometry_report,'geometry_binding_sha256':geometry_sha,
              'actual_sixth_interfaces':115,'actual_seventh_interfaces':12995,
              'all_completed_source_entries_bound':True,'generic_two_LocalBook_nonloss':True,
              'generic_theorem':'FiveCube.CounterDefense.two_endpoint_nonloss_of_books',
              'ordinary_handoff_round_bound':None,'lean_checked_concrete_sources':False,
              'remaining_board_cells_strictly_decrease':True,
              'actual_OWIN_only':True,'full_board_DRAW_only':True,
              'runtime_restored_after_normal_and_nested_exception':True,
              'counts':dict(sorted(counts.items())),'binding_sha256':digest.hexdigest(),'proof_inputs':pins}
    return report,{'seconds':time.monotonic()-started,'peak_rss_kib':resource.getrusage(resource.RUSAGE_SELF).ru_maxrss}


if __name__ == '__main__':
    p = argparse.ArgumentParser();p.add_argument('--root',type=Path);p.add_argument('--report',type=Path)
    p.add_argument('--geometry-only',action='store_true');a = p.parse_args()
    if a.geometry_only:
        census,digest = geometry()
        report = {'format':'OWN32-CONDITIONAL-GEOMETRY-V1','complete_fifth':False,'conditional_on_sources':True,
                  'geometry':census,'geometry_binding_sha256':digest,
                  'proof_inputs':{**s.code_inputs(),**c.code_inputs()}}
        s.atomic(a.report or d.HERE/'conditional_geometry.json',report)
        print(json.dumps({k:v for k,v in report.items() if k != 'proof_inputs'},sort_keys=True))
    else:
        report,performance = run(a.root)
        destination = a.report or s.folder(a.root)/'controller_verified.json';s.atomic(destination,report)
        if destination.resolve() == (s.folder(a.root)/'controller_verified.json').resolve():
            assert c.completed_receipt(a.root) == report
        print(json.dumps({'phase':'complete','report':str(destination),**performance,
                          **{k:v for k,v in report.items() if k != 'proof_inputs'}},sort_keys=True),flush=True)
