"""Independent quiet-fifth composition gate; completed source receipts are premises.

The native census binds every physical history to its exact canonical source
board. Python exercises every fifth/sixth interface and every canonical H7
callback, with separate complete forced and XY exchanges. No source archive
is replayed, and no saved discovery selector participates in this gate.
"""
if not __debug__:
    raise RuntimeError('Assertions required')
from collections import Counter
from itertools import combinations, product
from math import comb
from pathlib import Path
import argparse
import gc
import hashlib
import json
import random
import resource
import struct
import subprocess
import sys
import tempfile
import time

if __package__:
    from . import controller as s
else:
    import controller as s
d = s.d
ORDER = tuple(d.FRAMES)
ROUTES = {'endpoint_identity':342, 'endpoint_xy':3, 'forced':132,
          'intercepted4_identity':19664, 'main_identity':760134,
          'midpoint_collision_identity':2, 'midpoint_identity':12996,
          'midpoint_xy':227}
SIXTH_FNV = '1482829974405131590'
BINDING_FNV = '14997289144727459724'
MASK64 = (1 << 64)-1

def independent_lines():
    edges = set()
    for a in product(range(5), repeat=3):
        for b in product(range(5), repeat=3):
            if a >= b:
                continue
            delta = tuple(v-u for u,v in zip(a,b))
            if not all(v in (-4,0,4) for v in delta):
                continue
            edges.add(frozenset(sum((a[j]+t*delta[j]//4)*(25,5,1)[j]
                                    for j in range(3)) for t in range(5)))
    assert len(edges) == 109 and edges == set(d.LINES)
    assert {frozenset(d.XY[p] for p in e) for e in edges} == edges
    return edges

def independent_guards(edges):
    fifth, sixth = {}, {}
    for e in edges:
        if e & d.BEFORE:
            continue
        for h in e-d.BASE:
            x = d.BASE | (e-{h})
            if len(x) == 5:
                assert x not in fifth or fifth[x] == h
                fifth[x] = h
            if not e & {63} and len(x) == 6:
                assert x not in sixth or sixth[x] == h
                sixth[x] = h
    assert fifth == d.FIFTH_FOURS and len(fifth) == 3
    assert sixth == d.SIXTH_FOURS and len(sixth) == 44
    return fifth, sixth

def prefixes(fifth, sixth):
    variables = sorted(d.BOARD-d.BASE-d.BEFORE)
    assert len(variables) == 118
    for a,b in combinations(variables,2):
        x5 = d.BASE | {a,b}
        if x5 in fifth:
            continue
        q5 = 3 if 63 in x5 else 63
        o5 = d.BEFORE | {q5}
        for xp in sorted(d.BOARD-x5-o5):
            x6 = x5 | {xp}
            if q5 == 63 and x6 in sixth:
                q6,label,motion = sixth[x6], 'forced', 0
            elif q5 == 3:
                if 24 not in x6:
                    q6,label,motion = 24,'midpoint',0
                elif 104 not in x6:
                    q6,label,motion = 104,'midpoint',1
                else:
                    q6,label,motion = 4,'midpoint_collision',0
            elif 4 not in x6:
                q6,label,motion = 4,'main',0
            elif 120 not in x6:
                q6,label,motion = 120,'intercepted4',0
            elif 24 not in x6:
                q6,label,motion = 24,'endpoint',0
            else:
                q6,label,motion = 104,'endpoint',1
            yield a,b,xp,x5,o5,x6,o5|{q6},q5,q6,label,motion

def fnv(h, values):
    for byte in struct.pack('<'+'Q'*len(values), *values):
        h = ((h ^ byte)*1099511628211) & MASK64
    return h

def native_geometry():
    with tempfile.TemporaryDirectory(prefix='shared-quiet-early33-geometry-') as tmp:
        exe = Path(tmp)/'geometry'
        subprocess.run(['g++','-std=c++20','-O3',str(d.HERE/'geometry_check.cpp'),'-o',str(exe)],check=True)
        result = subprocess.run([str(exe)],check=True,capture_output=True,text=True)
    report = json.loads(result.stdout,object_pairs_hook=s.v.unique_object)
    expected = {'lines':109, 'quiet_fifth_roots':6900, 'physical_four_fifths_excluded':3,
                'sixth_histories':793500, 'seventh_bindings':89665500,
                'forced_sixth_states':44, 'forced_sixth_histories':132,
                'forced_seventh_bindings':14916, 'normal_distinct_X6':260130,
                'midpoint_distinct_X6':6670, 'initial_reply_counts':{'63':6785,'3':115},
                'sixth_fnv64':SIXTH_FNV, 'binding_fnv64':BINDING_FNV,
                'routes':ROUTES, 'source_roots_reached':{n:spec[3] for n,spec in d.FRAMES.items()},
                'source_callbacks':7660598, 'source_completeness_claimed':False}
    assert report == expected
    return report

def python_prefixes(fifth, sixth, family=None):
    counts = Counter()
    h = 1469598103934665603
    starts, fixtures, xy = {}, {}, {}
    for a,b,p,x5,o5,x6,o6,q5,q6,label,k in prefixes(fifth,sixth):
        key = (a,b)
        if key not in starts:
            assert d.initial(x5) == q5
            state = None
            if family is not None:
                actual,state = family.start(x5)
                assert actual == q5 and state['kind'] == 'await_sixth'
                assert state['x'] == sorted(x5) and state['o'] == sorted(o5)
                assert state['remaining'] == family.max_initial_remaining
            starts[key] = state
            counts['fifths'] += 1
            counts['q5_'+str(q5)] += 1
        motion = d.XY if k else d.IDENTITY
        assert d.sixth(x5,p) == (q6,label,motion)
        assert q6 in d.BOARD-x6-o5
        route = label if label == 'forced' else label+('_xy' if k else '_identity')
        counts[route] += 1
        counts['sixths'] += 1
        h = fnv(h,(a,b,p,q5,q6,0 if label == 'forced' else ORDER.index(label)+1,k))
        if family is not None:
            actual,state = family.step(starts[key],p)
            assert actual == q6 and state['x'] == sorted(x6) and state['o'] == sorted(o6)
            assert state['reply'] == q6 and state['remaining'] < starts[key]['remaining']
            assert state['kind'] == ('forced_sixth' if label == 'forced' else 'await_seventh')
            if label != 'forced':
                assert (state['frame'],state['motion']) == (label,k)
            fixtures.setdefault(route,state)
            if k:
                xy.setdefault((label,tuple(state['x']),tuple(state['o'])),state)
        if counts['sixths'] % 32768 == 0:
            print(json.dumps({'phase':'physical_sixth_interfaces','checked':counts['sixths']},sort_keys=True),flush=True)
    assert counts['fifths'] == 6900 and counts['sixths'] == 793500
    assert counts['q5_63'] == 6785 and counts['q5_3'] == 115
    assert {name:counts[name] for name in ROUTES} == ROUTES and str(h) == SIXTH_FNV
    starts.clear()
    return {'fifths':6900,'sixths':793500,'sixth_fnv64':str(h)}, fixtures, xy

def actual_child(family, state, xp, label, motion, expected=None):
    x,o = d.cells(state['x']),d.cells(state['o'])
    q,child = family.step(state,xp)
    xx = x | {xp}
    assert q in d.BOARD-xx-o and child['x'] == sorted(xx) and child['o'] == sorted(o|{q})
    assert child['reply'] == q and child['remaining'] < state['remaining']
    canonical = d.image(xx,motion)
    cq,policy = expected if expected is not None else family.families[label].reply(canonical)
    assert q == motion[cq]
    assert policy['x'] == sorted(canonical) and policy['o'] == sorted(d.FRAMES[label][1]|{cq})
    if d.won(o|{q}):
        assert child == s.terminal('OWIN',q,xx,o|{q})
    else:
        assert child['kind'] == 'source' and child['policy'] == policy
        assert child['remaining'] == policy['remaining']
        assert (child['frame'],child['motion']) == (label,int(motion == d.XY))
    return q,child,policy

def source_callbacks(family, sixth):
    counts = Counter()
    digest = hashlib.sha256()
    finite_fixtures = {}
    pending_fixtures = {}
    q6s = {'main':4,'midpoint':24,'intercepted4':120,'endpoint':24,'midpoint_collision':4}
    for label,(base,before,total,required) in d.FRAMES.items():
        variables = sorted(d.BOARD-base-before)
        degree = 7-len(base)
        assert comb(len(variables),degree) == total
        # Independent exact win construction; the native census separately
        # checks every one of the physical bindings and its canonical index.
        wins = set()
        rank = {p:i for i,p in enumerate(variables)}
        for line in d.LINES:
            if line & before:
                continue
            seed = base | line
            left = 7-len(seed)
            if left < 0:
                continue
            for extra in combinations(sorted(d.BOARD-seed-before),left):
                x = seed | frozenset(extra)
                wins.add(sum(comb(rank[p],j) for j,p in enumerate(sorted(x-base),1)))
        assert len(wins) == total-required
        checked,raw = 0,0
        for ranks in combinations(range(len(variables)),degree):
            index = sum(comb(r,j+1) for j,r in enumerate(ranks))
            raw += 1
            if index in wins:
                continue
            xx = base | frozenset(variables[r] for r in ranks)
            # Removing a nonfixed mark gives a representative actual pending
            # board. For normal routes, avoid the separately handled X6 four.
            for xp in sorted(xx-base):
                x6 = xx-{xp}
                if label not in ('main','intercepted4') or x6 not in sixth:
                    break
            else:
                raise AssertionError(('No quiet canonical predecessor',label,index))
            state = family.pending(label,d.IDENTITY,x6,before,q6s[label])
            q,child,policy = actual_child(family,state,xp,label,d.IDENTITY)
            checked += 1
            counts['source_'+policy['mode']] += 1
            counts['callbacks'] += 1
            if child['kind'] == 'source' and policy['mode'] == 'book':
                finite_fixtures.setdefault(label,child)
            pending_fixtures.setdefault(label,state)
            digest.update(struct.pack('<QBBB',index,q,ORDER.index(label),policy['remaining']))
            if checked % 32768 == 0:
                print(json.dumps({'phase':'canonical_source_callbacks','frame':label,
                                  'checked':checked,'required':required,**s.runtime.collect_and_check()},sort_keys=True),flush=True)
        assert raw == total and checked == required
        counts[label+'_callbacks'] = checked
    assert counts['callbacks'] == 7660598
    return counts,digest.hexdigest(),finite_fixtures,pending_fixtures

def forced_exchanges(family, sixth):
    count = 0
    digest = hashlib.sha256()
    for x,h in sorted(sixth.items(),key=lambda item:tuple(sorted(item[0]))):
        state = family.forced_pending(x,h)
        for xp in sorted(d.BOARD-x-d.O5-{h}):
            actual,label = (120,'intercepted4') if xp == 4 else (4,'main')
            xx = x | {xp}
            cq,policy = family.families[label].reply(xx)
            assert cq == h and policy['o'] == sorted(d.O5|{h,actual})
            q,child = family.step(state,xp)
            assert q == actual and child['x'] == sorted(xx) and child['o'] == policy['o']
            assert child['remaining'] < state['remaining']
            if child['kind'] == 'source':
                assert child['policy'] == policy and child['motion'] == 0 and child['frame'] == label
            else:
                assert child == s.terminal('OWIN',q,xx,d.O5|{h,q})
            count += 1
            digest.update(bytes((*sorted(x),h,xp,q)))
    assert count == 44*113
    return count,digest.hexdigest()

def continuations(family, fixtures, xy, finite):
    counts = Counter()
    for state in xy.values():
        x,o = d.cells(state['x']),d.cells(state['o'])
        for xp in sorted(d.BOARD-x-o):
            actual_child(family,state,xp,state['frame'],d.XY)
            counts['XY_actual_callbacks'] += 1
    for state in finite.values():
        x,o = d.cells(state['x']),d.cells(state['o'])
        provider = family.families[state['frame']]
        for xp in sorted(d.BOARD-x-o):
            q,child = family.step(state,xp)
            cq,policy = provider.step(state['policy'],xp)
            assert q == cq and child['remaining'] < state['remaining']
            expected = family.adopt(state['frame'],d.IDENTITY,policy,q,x|{xp},o|{q})
            assert child == expected
            counts['finite_actual_callbacks'] += 1
    for route,initial in sorted(fixtures.items()):
        for last in (False,True):
            state,calls = initial,0
            while state['kind'] not in ('OWIN','DRAW'):
                x,o = d.cells(state['x']),d.cells(state['o'])
                free = sorted(d.BOARD-x-o)
                threats = sorted(d.holes(o,x))
                xp = threats[0] if len(threats) == 1 else free[-1 if last else 0]
                q,child = family.step(state,xp)
                assert child['x'] == sorted(x|{xp})
                if q is None:
                    assert child == s.terminal('DRAW',None,x|{xp},o)
                else:
                    assert q in d.BOARD-x-o-{xp} and child['o'] == sorted(o|{q})
                    if child['kind'] == 'source' and child['policy']['mode'] == 'pure':
                        p = child['policy']
                        s.v.check_cert(set(p['x']),set(p['o']),p['certificate'])
                        counts['continued_pure_certificates'] += 1
                state = child
                calls += 1
                assert calls <= 57
            counts['full_ordinary_fixtures'] += 1
            counts['terminal_'+state['kind']] += 1
            print(json.dumps({'phase':'full_ordinary_fixture','route':route,'last':last,
                              'calls':calls,'terminal':state['kind']},sort_keys=True),flush=True)
    assert counts['full_ordinary_fixtures'] == 2*len(ROUTES)
    base,before,_,_ = d.FRAMES['main']
    available = sorted(d.BOARD-base-before)
    rng = random.Random(633001)
    for _ in range(100000):
        full = base | frozenset(rng.sample(available,63-len(base)))
        oo = d.BOARD-full
        if not d.won(full) and not d.won(oo):
            break
    else:
        raise AssertionError('No deterministic full-board DRAW boundary')
    xp = min(full-base)
    xx = full-{xp}
    cert = [0,[0,0,0,0,0]]
    s.v.check_cert(set(xx),set(oo),cert)
    policy = s.module('main').pure_policy(xx,oo,cert)
    state = family.adopt('main',d.IDENTITY,policy,min(oo),xx,oo)
    q,child = family.step(state,xp)
    assert q is None and child == s.terminal('DRAW',None,full,oo)
    counts['exact_actual_full_board_DRAW_boundary'] = 1
    return counts

def loaded_inputs(pins):
    loaded = set()
    for module in tuple(sys.modules.values()):
        raw = getattr(module,'__file__',None)
        if raw:
            path = Path(raw).resolve()
            if path.is_file() and path.is_relative_to(d.ROOT):
                loaded.add(str(path.relative_to(d.ROOT)))
    assert loaded <= set(pins), sorted(loaded-set(pins))
    return len(loaded)

def run(args):
    started = time.monotonic()
    edges = independent_lines()
    fifth,sixth = independent_guards(edges)
    geometry = native_geometry()
    if args.geometry_only:
        prefix,_,_ = python_prefixes(fifth,sixth)
        report = {'conditional_geometry_only':True,'complete_source_claimed':False,
                  'native':geometry,'python':prefix,'proof_inputs':s.code_inputs()}
        target = args.report or d.HERE/'geometry.json'
        s.atomic(target,report)
        print(json.dumps({'geometry_only':True,'seconds':time.monotonic()-started,
                          'report':str(target)},sort_keys=True),flush=True)
        return
    family = s._SourceBoundFamily()
    pins = family.proof_inputs()
    old = s.runtime.state()
    try:
        with s.runtime.bounded_runtime():
            prefix,fixtures,xy = python_prefixes(fifth,sixth,family)
            assert len(fixtures) == len(ROUTES)
            callbacks,callback_hash,finite,_ = source_callbacks(family,sixth)
            forced,forced_hash = forced_exchanges(family,sixth)
            continued = continuations(family,fixtures,xy,finite)
            s.runtime.collect_and_check()
        assert s.runtime.state() == old
        class Exit(Exception):
            pass
        try:
            with s.runtime.bounded_runtime():
                with s.runtime.bounded_runtime():
                    raise Exit()
        except Exit:
            pass
        assert s.runtime.state() == old
        family.pin_check()
        assert pins == s.source_inputs()
        modules = loaded_inputs(pins)
        report = {'format':s.FORMAT,'complete_quiet_ordinary_fifth_family':True,
                  'complete_opening_claimed':False,'base_X':sorted(d.BASE),'before_O4':sorted(d.BEFORE),
                  'quiet_fifth_roots':6900,'physical_four_fifths_excluded':3,
                  'sixth_histories':793500,'seventh_bindings':89665500,
                  'source_callbacks':7660598,'forced_sixth_states':44,
                  'unique_actual_forced_callbacks':forced,'ordered_forced_bindings':14916,
                  'native_geometry':geometry,'python_prefix_geometry':prefix,
                  'counts':dict(sorted((callbacks+continued).items())),
                  'source_callback_sha256':callback_hash,'forced_exchange_sha256':forced_hash,
                  'max_initial_remaining':family.max_initial_remaining,
                  'source_max_reply_remaining':family.depths,
                  'all_underlying_sources_default_complete':True,'all_ordered_bindings_checked':True,
                  'canonical_callback_dedup_uses_exact_source_frame_and_X7':True,
                  'opaque_finite_payloads_preserved':True,'exact_forced_reply_exchanges':True,
                  'actual_only_OWIN':True,'full_board_DRAW_only':True,
                  'source_archives_replayed_here':False,'runtime_restored':True,
                  'loaded_repository_inputs_bound':True,'loaded_repository_python_count':modules,
                  'no_earlier_four_dependency':True,'proof_inputs':pins}
    finally:
        assert s.runtime.state() == old
        family.close()
        gc.collect()
    target = args.report or d.HERE/'verified.json'
    s.atomic(target,report)
    metrics = {'seconds':time.monotonic()-started,
               'peak_rss_kib':resource.getrusage(resource.RUSAGE_SELF).ru_maxrss,
               'receipt':s.meta(target)}
    s.atomic(d.HERE/'metrics.json',metrics)
    print(json.dumps({'complete_quiet_ordinary_fifth_family':True,**metrics},sort_keys=True),flush=True)

if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--geometry-only',action='store_true')
    parser.add_argument('--report',type=Path)
    run(parser.parse_args())
