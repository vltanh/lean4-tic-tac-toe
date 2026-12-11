"""Fresh actual source replay with independent geometry and no discovery imports."""
if not __debug__:
    raise RuntimeError('Assertions required')
from collections import Counter
from itertools import product
import argparse
import hashlib
import json
from pathlib import Path
import resource
import time
if __package__:
    from . import source as s
else:
    import source as s
d = s.d


def independent_geometry():
    lines = set()
    directions = [z for z in product((-1,0,1),repeat=3)
                  if z != (0,0,0) and next(v for v in z if v) == 1]
    assert len(directions) == 13
    for a,b,c in product(range(5),repeat=3):
        for dx,dy,dz in directions:
            if all(0 <= value < 5 for value in (a+4*dx,b+4*dy,c+4*dz)):
                lines.add(frozenset(25*(a+t*dx)+5*(b+t*dy)+c+t*dz for t in range(5)))
    assert len(lines) == 109 and lines == set(d.LINES)
    base5 = frozenset((1,32,91,120,124));initial = frozenset((0,24,31,33,62))
    assert base5 == d.X5 and initial == d.D
    frames = {}
    for marker in (43,81,100):
        base = base5|{marker}
        before = initial|{81} if marker == 100 else initial|({43,81,100}-{marker})
        variables = tuple(sorted(set(range(125))-base-before))
        assert len(variables) == (113 if marker == 100 else 112)
        assert d.frame(marker) == (base,before,variables)
        for p in variables:
            x = base|{p};live = [line for line in lines if not line&before]
            assert not any(len(line&x) >= 4 for line in live)
            tails = [line-x for line in live if len(line&x) == 3]
            assert not any(a != b and a&b for i,a in enumerate(tails) for b in tails[:i])
        frames[marker] = base,before,variables
    assert d.literal() == (base5|{43,81},initial|{100},67)
    return lines,frames


def run(root=None):
    started = time.monotonic();root = s.folder(root);pins = s.input_pins(root)
    lines,frames = independent_geometry();before_runtime = s.runtime.state()
    families = {r:s._CandidateFamily(r,root) for r in (43,81,100)}
    counts,rounds = Counter(),Counter();digest = hashlib.sha256()
    def record(value):
        digest.update(s.encoded(value))
    def check_flat(x,o,cert,source_terminal=True):
        assert len(x) == len(o) and not x&o and not any(line <= x for line in lines)
        s.flat(cert);s.v.check_cert(set(x),set(o),cert)
        counts['fresh_pure_checks'] += 1
        if source_terminal:
            rounds[len(o)] += 1;counts['source_terminal_occurrences'] += 1
    def walk(family,policy,node):
        counts['finite_nodes'] += 1
        x,o = frozenset(policy['x']),frozenset(policy['o'])
        assert node['x'] == sorted(x) and node['o'] == sorted(o) and node['unknown'] == []
        assert policy['mode'] == 'book' and set(node['book']) == {str(p) for p in d.BOARD-x-o}
        maximum = 1
        for xp in sorted(d.BOARD-x-o):
            q,child = family.step(policy,xp);qq,payload = node['book'][str(xp)]
            assert q == qq and q in d.BOARD-x-o-{xp}
            xx,oo = x|{xp},o|{q}
            assert child['x'] == sorted(xx) and child['o'] == sorted(oo)
            assert not any(line <= xx for line in lines)
            holes = {next(iter(line-xx)) for line in lines if not line&o and len(line&xx) == 4}
            assert len(holes) <= 1 and (not holes or holes == {q})
            counts['finite_callbacks'] += 1
            record(['finite',family.marker,policy['source_cell'],policy['path'],xp,q,child['remaining']])
            if isinstance(payload,dict):
                assert child['mode'] == 'book'
                maximum = max(maximum,1+walk(family,child,payload))
            else:
                assert child == s.pure_policy(xx,oo,payload)
                check_flat(xx,oo,payload)
        assert maximum == policy['remaining']
        return maximum
    try:
        with s.runtime.bounded_runtime():
            for marker,family in families.items():
                base,before,variables = frames[marker]
                for p in variables:
                    x = base|{p}
                    if marker == 100:
                        q,policy = family.reply(x);o = before|{q}
                        assert q in d.BOARD-x-before;counts['early100_bindings'] += 1
                    else:
                        policy = family.lookup(x);q = None;o = before
                        counts['virtual_bindings'] += 1
                    assert policy['x'] == sorted(x) and policy['o'] == sorted(o)
                    record(['root',marker,p,q,policy['mode'],policy['remaining']])
                    payload = family._payload(p)
                    if isinstance(payload,dict):
                        walk(family,policy,payload);counts['finite_roots'] += 1
                    else:
                        assert policy == s.pure_policy(x,o,payload)
                        check_flat(x,o,payload);counts['pure_roots'] += 1
                s.runtime.collect_and_check()
                print(json.dumps({'phase':'source_frame','marker':marker,'entries':len(variables)},sort_keys=True),flush=True)
            x,before,q = d.literal();qq,policy = families[43].literal_reply(x,before)
            assert q == qq and policy['x'] == sorted(x) and policy['o'] == sorted(before|{q})
            check_flat(x,before|{q},policy['certificate']);counts['literal_bindings'] += 1
            record(['literal',sorted(x),sorted(before),q])
            # The source API continues through virtual O wins. Exhausted boards
            # alone return None/DRAW; these actual fixture leaves are rechecked.
            for marker,family in families.items():
                base,before,variables = frames[marker]
                fixtures = sorted({variables[0],variables[-1],
                                   *[p for p in variables if isinstance(family._payload(p),dict)][:1]})
                for number,p in enumerate(fixtures):
                    policy = family.reply(base|{p})[1] if marker == 100 else family.lookup(base|{p})
                    steps = 0
                    while policy['mode'] != 'DRAW':
                        x,o = frozenset(policy['x']),frozenset(policy['o'])
                        free = sorted(d.BOARD-x-o);xp = free[0] if number%2 == 0 else free[-1]
                        q,child = family.step(policy,xp);steps += 1
                        assert child['x'] == sorted(x|{xp})
                        if q is None:
                            assert child == {'mode':'DRAW','remaining':0,'x':sorted(x|{xp}),'o':sorted(o)}
                            assert x|o|{xp} == d.BOARD
                        else:
                            assert q in d.BOARD-x-o-{xp} and child['o'] == sorted(o|{q})
                            if child['mode'] == 'pure':
                                check_flat(x|{xp},o|{q},child['certificate'],False)
                                counts['continued_pure_checks'] += 1
                            else:
                                assert child['mode'] == 'book' and child['remaining'] < policy['remaining']
                            counts['continued_virtual_O_wins'] += int(any(line <= o|{q} for line in lines))
                        policy = child;assert steps <= 56
                    counts['full_board_DRAW_fixtures'] += 1
            assert counts['continued_virtual_O_wins'] > 0 and counts['full_board_DRAW_fixtures'] >= 6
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
    missing = root/'_absent_fixture';assert not missing.exists()
    try:
        s.Family(43,missing)
        raise AssertionError('Incomplete constructor accepted')
    except s.MissingSourceContract:
        pass
    for family in families.values():
        family.pin_check()
    assert pins == s.input_pins(root)
    assert counts['virtual_bindings'] == 224 and counts['early100_bindings'] == 113 and counts['literal_bindings'] == 1
    report = {'format':s.VERIFIED,'complete_source':True,'x5':sorted(d.X5),'o4':sorted(d.O4),
              'first_reply':24,'virtual_positions':{'43':112,'81':112},'early100_positions':113,
              'literal_positions':1,'all_initial_positions_quiet':True,'excluded_positions':[],
              'max_remaining_by_marker':families[43].maximum,'maximum_source_handoff_round':max(rounds),
              'terminal_round_counts':{str(k):v for k,v in sorted(rounds.items())},
              'fresh_every_actual_pure_terminal':True,'all_runtime_bindings_checked':True,
              'runtime_restored_after_normal_and_nested_exception':True,'default_missing_receipt_rejected':True,
              'no_virtual_OWIN':True,'full_board_DRAW_tested':True,'counts':dict(sorted(counts.items())),
              'binding_sha256':digest.hexdigest(),'proof_inputs':pins}
    return report,{'seconds':time.monotonic()-started,'peak_rss_kib':resource.getrusage(resource.RUSAGE_SELF).ru_maxrss}


if __name__ == '__main__':
    p = argparse.ArgumentParser();p.add_argument('--root',type=Path);p.add_argument('--report',type=Path);a = p.parse_args()
    report,performance = run(a.root)
    destination = a.report or s.folder(a.root)/'verified.json';s.atomic(destination,report)
    if destination.resolve() == (s.folder(a.root)/'verified.json').resolve():
        assert s.completed_receipt(a.root) == report
    print(json.dumps({'phase':'complete','report':str(destination),**performance,
                      **{k:v for k,v in report.items() if k != 'proof_inputs'}},sort_keys=True),flush=True)
