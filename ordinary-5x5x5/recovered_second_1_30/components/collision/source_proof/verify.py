"""Cold all-position replay, independent of every discovery selector claim."""
if not __debug__:
    raise RuntimeError('Assertions required')
from collections import Counter
from itertools import combinations,product
from math import comb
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


def independent_geometry(name):
    board = frozenset(range(125));lines = set()
    directions = [direction for direction in product((-1,0,1),repeat=3)
                  if direction != (0,0,0) and next(v for v in direction if v) == 1]
    assert len(directions) == 13
    for a,b,c in product(range(5),repeat=3):
        for dx,dy,dz in directions:
            if all(0 <= value <= 4 for value in (a+4*dx,b+4*dy,c+4*dz)):
                lines.add(frozenset(25*(a+t*dx)+5*(b+t*dy)+c+t*dz for t in range(5)))
    assert len(lines) == 109 and lines == set(d.LINES)
    exact = {
        'ghost43':({1,30,43,93,124},{0,24,31,62,81,100},2,6441),
        'ghost81':({1,30,81,93,124},{0,24,31,43,62,100},2,6441),
        'ghost100':({1,30,93,100,124},{0,24,31,43,62,81},2,6441),
        'both43_81':({1,30,43,81,93,124},{0,24,31,33,62,100},1,113),
        'both43_100':({1,30,43,93,100,124},{0,24,31,33,62,81},1,113),
    }
    assert name in exact
    base,before,degree,total=exact[name]
    base,before = frozenset(base),frozenset(before)
    variables = tuple(sorted(board-base-before));positions = {};counts = Counter()
    for selected in combinations(range(len(variables)),degree):
        index = sum(comb(value,k+1) for k,value in enumerate(selected))
        x = base|{variables[i] for i in selected}
        assert len(x) == 7 and not x & before and index not in positions
        live = [line for line in lines if not line & before]
        assert not any(line <= x for line in live)
        forced = {next(iter(line-x)) for line in live if len(line & x) == 4}
        assert len(forced) <= 1
        if forced:
            counts['four'] += 1
        else:
            triples = [line-x for line in live if len(line & x) == 3]
            assert not any(u != v and u & v for i,u in enumerate(triples) for v in triples[:i])
            counts['quiet'] += 1
        positions[index] = x
    assert set(positions) == set(range(total))
    frame = d.Frame(name)
    assert frame.base == base and frame.before == before and frame.total == total
    assert frame.degree == degree and frame.variables == variables
    for index,x in positions.items():
        assert frame.decode(index) == x and frame.index_of(x) == index
    expected = {'quiet':6438,'four':3} if name.startswith('ghost') else {'quiet':113,'four':0}
    assert counts['quiet'] == expected['quiet'] and counts['four'] == expected['four']
    return positions,lines,expected


def run(name,root=None):
    started = time.monotonic();frame = d.Frame(name);root = s.folder(name,root)
    pins = s.input_pins(name,root);before_runtime = s.runtime.state()
    positions,lines,initial_geometry = independent_geometry(name)
    family = s._CandidateFamily(name,root)
    assert family.inputs == pins
    counts = Counter();depths = Counter();digest = hashlib.sha256()
    maximum_round = 7
    def add(value):
        digest.update(s.encoded(value))
    def check_flat(x,o,cert):
        nonlocal maximum_round
        assert len(x) == len(o) and not x & o
        assert not any(line <= x for line in lines)
        s.flat(cert);s.v.check_cert(set(x),set(o),cert)
        maximum_round = max(maximum_round,len(o));counts['fresh_certificate_checks'] += 1
    def walk(index,policy,node):
        counts['finite_nodes'] += 1
        x,o = frozenset(policy['x']),frozenset(policy['o'])
        assert node['x'] == sorted(x) and node['o'] == sorted(o) and node['unknown'] == []
        assert policy['mode'] == 'book' and policy['remaining'] > 0
        free = d.BOARD-x-o
        assert set(node['book']) == {str(p) for p in free}
        best = 1
        for xp in sorted(free):
            q,child = family.step(policy,xp);qq,payload = node['book'][str(xp)]
            assert q == qq and q in d.BOARD-x-o-{xp}
            xx,oo = x|{xp},o|{q}
            assert child['x'] == sorted(xx) and child['o'] == sorted(oo)
            assert not any(line <= xx for line in lines)
            holes = {next(iter(line-xx)) for line in lines if not line & o and len(line & xx) == 4}
            assert len(holes) <= 1 and (not holes or holes == {q})
            counts['finite_actual_callbacks'] += 1
            add(['finite',index,policy['path'],xp,q,child['mode'],child['remaining']])
            if isinstance(payload,dict):
                assert child['mode'] == 'book'
                best = max(best,1+walk(index,child,payload))
            else:
                assert child == s.pure_policy(xx,oo,payload)
                check_flat(xx,oo,payload);counts['finite_terminal_occurrences'] += 1
                depths[len(oo)] += 1
        assert policy['remaining'] == best
        return best
    try:
        with s.runtime.bounded_runtime():
            for index in range(frame.total):
                x = positions[index];q,policy = family.reply(sorted(x))
                assert q in d.BOARD-x-frame.before
                forced = {next(iter(line-x)) for line in lines if not line & frame.before and len(line & x) == 4}
                assert len(forced) <= 1 and (not forced or forced == {q})
                counts['initial_forced_replies_checked'] += bool(forced)
                assert policy['x'] == sorted(x) and policy['o'] == sorted(frame.before|{q})
                counts['runtime_replies'] += 1
                add(['root',index,q,policy['mode'],policy['remaining']])
                if family.tokens[index]:
                    assert policy['mode'] == 'pure' and policy['remaining'] == 0
                    check_flat(x,frame.before|{q},policy['certificate'])
                    counts['direct_positions'] += 1
                else:
                    assert policy['mode'] == 'book'
                    walk(index,policy,family.late[str(index)]['node'])
                    counts['finite_positions'] += 1
                if (index+1)%256 == 0:
                    print(json.dumps({'phase':'source','checked':index+1,**s.runtime.collect_and_check()},sort_keys=True),flush=True)
            # Complete actual play checks permanent continuation and the final
            # odd-cell DRAW, including ordinary O wins treated as virtual here.
            fixture_indices = sorted({0,frame.total-1,*([int(next(iter(family.late)))] if family.late else [])})
            for selector,index in enumerate(fixture_indices):
                _,policy = family.reply(positions[index]);steps = 0
                while policy['mode'] != 'DRAW':
                    x,o = frozenset(policy['x']),frozenset(policy['o'])
                    free = sorted(d.BOARD-x-o)
                    xp = free[0] if selector%2 == 0 else free[-1]
                    q,child = family.step(policy,xp);steps += 1
                    assert child['x'] == sorted(x|{xp})
                    if q is None:
                        assert child == {'mode':'DRAW','remaining':0,'x':sorted(x|{xp}),'o':sorted(o)}
                        assert x|o|{xp} == d.BOARD
                    else:
                        assert q in d.BOARD-x-o-{xp} and child['o'] == sorted(o|{q})
                        if child['mode'] == 'pure':
                            check_flat(x|{xp},o|{q},child['certificate'])
                            counts['pure_continuation_checks'] += 1
                        else:
                            assert child['mode'] == 'book' and child['remaining'] < policy['remaining']
                        if any(line <= o|{q} for line in lines):
                            counts['continued_virtual_O_win_positions'] += 1
                    policy = child
                    assert steps <= 56
                counts['full_board_DRAW_fixtures'] += 1
            assert counts['full_board_DRAW_fixtures'] >= 2
            assert counts['continued_virtual_O_win_positions'] > 0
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
    absent = root/'_missing_receipt_fixture'
    assert not absent.exists()
    try:
        s.Family(name,absent)
        raise AssertionError('Incomplete default constructor accepted')
    except s.MissingSourceContract:
        pass
    family.pin_check();assert pins == s.input_pins(name,root)
    assert counts['direct_positions']+counts['finite_positions'] == frame.total
    assert counts['runtime_replies'] == frame.total
    report = {'format':s.VERIFIED,'complete_source':True,'frame':frame.record(),
              'positions':frame.total,'excluded_positions':[],
              'direct_positions':counts['direct_positions'],'finite_positions':counts['finite_positions'],
              'retained_originals':len(family.rows),'initial_geometry':initial_geometry,
              'initial_forced_replies_checked':counts['initial_forced_replies_checked'],
              'fresh_every_actual_direct_certificate':True,'fresh_every_finite_terminal':True,
              'independent_geometry_matches_source':True,'runtime_replies':counts['runtime_replies'],
              'max_reply_remaining':family.max_reply_remaining,
              'maximum_initial_handoff_round':max([7,*depths]),
              'finite_terminal_round_counts':{str(k):v for k,v in sorted(depths.items())},
              'finite_nodes':counts['finite_nodes'],'finite_actual_callbacks':counts['finite_actual_callbacks'],
              'finite_terminal_occurrences':counts['finite_terminal_occurrences'],
              'fresh_certificate_checks':counts['fresh_certificate_checks'],
              'pure_continuation_checks':counts['pure_continuation_checks'],
              'full_board_DRAW_fixtures':counts['full_board_DRAW_fixtures'],
              'continued_virtual_O_win_positions':counts['continued_virtual_O_win_positions'],
              'runtime_restored_after_normal_and_nested_exception':True,
              'no_virtual_OWIN':True,'full_board_DRAW_tested':True,'default_missing_receipt_rejected':True,
              'binding_sha256':digest.hexdigest(),'proof_inputs':pins}
    performance = {'seconds':time.monotonic()-started,
                   'peak_rss_kib':resource.getrusage(resource.RUSAGE_SELF).ru_maxrss}
    return report,performance


if __name__ == '__main__':
    p = argparse.ArgumentParser();p.add_argument('--frame',required=True,choices=tuple(d.SPECS))
    p.add_argument('--root',type=Path);p.add_argument('--report',type=Path);a = p.parse_args()
    report,performance = run(a.frame,a.root)
    destination = a.report or s.folder(a.frame,a.root)/'verified.json'
    s.atomic(destination,report)
    if destination.resolve() == (s.folder(a.frame,a.root)/'verified.json').resolve():
        assert s.completed_receipt(a.frame,a.root) == report
    print(json.dumps({'phase':'complete','report':str(destination),**performance,
                      **{k:v for k,v in report.items() if k not in ('frame','proof_inputs')}},sort_keys=True),flush=True)
