"""Actual occupied-board composition gate for all6903 owned124 fifth roots.

Completed source gates remain explicit premises. This checker binds every
finite setup, every forced-O6 continuation, and the complete early104 entry
domain. Remaining two-completion play uses the pinned generic LocalBook
counter theorem; no universal early handoff round is asserted.
"""
if not __debug__:
    raise RuntimeError('Assertions required')
from collections import Counter
from itertools import combinations
from math import comb
from pathlib import Path
import argparse
import gc
import hashlib
import json
import resource
import time
import sys
sys.path.insert(0, str(Path(__file__).resolve().parent.parent))
from owned124_controller import strategy as t
from last4_early104_guards import runtime as gate_runtime

s, d, HERE, BOARD = t.s, t.d, t.HERE, t.BOARD


def encode(value):
    return (json.dumps(value, sort_keys=True, separators=(',', ':')) + '\n').encode()


def check_step(x, o, xp, result):
    xx, oo = s.cells(result['x']), s.cells(result['o'])
    assert xx == x | {xp} and not xx & oo and not s.v.won(set(xx))
    q = result['reply']
    if q is None:
        assert result['kind'] == 'DRAW' and oo == o and xx | oo == BOARD
        assert len(xx) == 63 and len(oo) == 62
    else:
        assert type(q) is int and q in BOARD - xx - o and oo == o | {q}
        assert (result['kind'] == 'OWIN') == s.v.won(set(oo))


def run(output):
    assert not output.exists()
    started = time.monotonic()
    previous_runtime = s.runtime_state()
    counts, digest, pure_seen = Counter(), hashlib.sha256(), set()
    with gate_runtime.bounded_runtime():
        f = t._Composition()
        inputs = f.proof_inputs()
        assert len(f.target_roots) == 6903 and len(f.normal_roots) == 6537
        data = s.read(HERE / 'geometry.json')
        contract = s.read(HERE / 'forced_contract.json')

        def bind(tag, value):
            digest.update(encode([tag, value]))

        def pure(policy, swapped=False):
            x, o = t.policy_shape(policy)
            assert policy['mode'] == 'pure'
            cert = policy['certificate']
            if swapped:
                x, o = d.image(x, True), d.image(o, True)
                cert = t.p.old_double.image_certificate(cert, True)
            key = (s.d.bits(x), s.d.bits(o), cert[0], *cert[1])
            if key not in pure_seen:
                s.v.check_cert(set(x), set(o), cert)
                pure_seen.add(key)
                counts['fresh_distinct_actual_or_virtual_pure_checks'] += 1

        def inspect_result(result, *, check_new=False):
            x, o = s.cells(result['x']), s.cells(result['o'])
            kind = result['kind']
            assert not x & o and not s.v.won(set(x))
            if kind == 'dual':
                a, b = result['endpoints']
                assert {a, b} <= BOARD - x - o
                assert any({a, b} <= line <= o | {a, b} for line in d.LINES)
                assert t.policy_shape(result['left']) == (x | {a}, o | {b})
                assert t.policy_shape(result['right']) == (x | {b}, o | {a})
                assert result['left']['mode'] != 'OWIN' and result['right']['mode'] != 'OWIN'
                if check_new:
                    for policy in (result['left'], result['right']):
                        assert policy['mode'] == 'pure'
                        pure(policy)
            elif kind == 'policy':
                assert t.policy_shape(result['policy']) == (x, o)
                if check_new and result['policy']['mode'] == 'pure':
                    pure(result['policy'])
            elif kind == 'early_policy':
                assert t.p.policy_shape(result['policy']) == (x, o)
                assert result['policy']['mode'] == 'owned124_early104'
                assert result['policy']['remaining'] > 0
            elif kind == 'known':
                assert s.cells(result['child']['x']) == x and s.cells(result['child']['o']) == o
            elif kind == 'OWIN':
                assert s.v.won(set(o))
            elif kind == 'DRAW':
                assert x | o == BOARD and len(x) == 63 and len(o) == 62
            else:
                assert kind in ('early_sixth', 'ordinary_primary', 'forced_sixth')

        # Every physical fifth start, including the exact145 old-source roots.
        ordered_roots = sorted(f.target_roots, key=lambda row:
            (0, f.known.entries[row]['source'], tuple(sorted(row)))
            if row in f.known_roots else (1, '', tuple(sorted(row))))
        for x in ordered_roots:
            result = f.start(x)
            assert s.cells(result['x']) == x and s.cells(result['o']) == t.A | {result['reply']}
            assert result['reply'] in BOARD - x - t.A
            assert not d.holes(x, t.A) or d.holes(x, t.A) == {result['reply']}
            counts['physical_fifth_starts'] += 1
            if x in f.known_roots:
                counts['published_known_starts'] += 1
                for xp in sorted(BOARD - x - s.cells(result['o'])):
                    child = f.advance(result, xp)
                    check_step(x, s.cells(result['o']), xp, child)
                    counts['published_known_X6_calls'] += 1
            else:
                canonical, swap = d.normalized(x, f.known_roots)
                assert result['swapped'] is swap and s.cells(result['canonical']['x']) == canonical
                counts['physical_normal_fifths'] += 1
                counts['physical_normal_X6_histories_bound'] += len(BOARD - x - s.cells(result['o']))
            bind('start', [sorted(x), result['reply'], result.get('swapped')])
        assert counts['physical_fifth_starts'] == 6903
        assert counts['published_known_starts'] == 145 and counts['published_known_X6_calls'] == 16675
        assert counts['physical_normal_fifths'] == 6758 and counts['physical_normal_X6_histories_bound'] == 777170
        # This phase exhausts the known adapter boundary. Its active archive
        # cache is unnecessary for normal setup enumeration; reconstructing the
        # same receipt-bound Family releases it without changing any premise.
        known_type, known_inputs = type(f.known), f.known.proof_inputs()
        del f.known
        gc.collect()
        f.known = known_type()
        assert f.known.proof_inputs() == known_inputs
        print(json.dumps({'stage': 'physical_starts', 'roots': 6903,
                          'known_X6_calls': 16675,
                          'current_rss_kib': gate_runtime.current_rss()}), flush=True)

        # A sixth action depends only on its occupied board. Repeated X5/X6
        # orderings are bound to that same exact action, rather than retaining
        # hundreds of thousands of duplicated source policy objects.
        signatures, forced, special_duals, representatives = {}, [], [], {}
        early_variables = tuple(sorted(BOARD - (t.B | {104}) - (t.O5 | {4})))
        early_rank = {cell: i for i, cell in enumerate(early_variables)}
        early_indices, routes = set(), Counter()
        assert len(early_variables) == 115
        for number, x5 in enumerate(sorted(f.normal_roots, key=lambda row: tuple(sorted(row))), 1):
            for xp in sorted(BOARD - x5 - t.O5):
                x = x5 | {xp}
                key = s.d.bits(x)
                counts['canonical_X5_X6_bindings'] += 1
                if key in signatures:
                    bind('repeated_sixth', [sorted(x5), xp, signatures[key]])
                    continue
                result = f.sixth(x)
                check_step(x5, t.O5, xp, result)
                inspect_result(result)
                signature = [result['kind'], result['reply'], hashlib.sha256(encode(result)).hexdigest()]
                signatures[key] = signature
                bind('sixth', [sorted(x5), xp, result])
                representatives.setdefault(result['kind'], (x5, xp))
                if 4 in x:
                    route = 'published_uniform_exception'
                elif d.holes(x, t.O5):
                    route = 'forced_O6'
                elif 104 in x:
                    route = 'early104'
                elif {41, 83} <= x:
                    route = 'published_double'
                elif x & t.R:
                    route = 'one_owned_endpoint'
                else:
                    route = 'free_three_endpoints'
                routes[route] += 1
                if result['kind'] == 'forced_sixth':
                    forced.append(result)
                elif result['kind'] == 'early_sixth':
                    assert d.maximum(x, t.O5 | {4}) <= 3
                    for next_x in BOARD - x - (t.O5 | {4}):
                        xx = x | {next_x}
                        i, j, k = sorted(early_rank[p] for p in xx - t.B - {104})
                        early_indices.add(i + comb(j, 2) + comb(k, 3))
                        counts['early104_ordered_memberships'] += 1
                elif result['kind'] == 'ordinary_primary':
                    assert d.maximum(x, t.O6) <= 3
                    assert t.B | {result['ghost']} <= x and not x & t.O6
                    # The completed ordinary provider covers every nonwinning
                    # H7 extension of this fixed base and before-O6 board.
                    assert len(BOARD - x - t.O6) == 113
                    counts['ordinary_primary_ordered_memberships'] += 113
                    sample = min(BOARD - x - t.O6)
                    child = f._canonical_advance(result, sample)
                    check_step(x, t.O6, sample, child)
                    inspect_result(child)
                    counts['ordinary_primary_representative_calls'] += 1
                elif result['kind'] == 'dual' and 104 in result['endpoints']:
                    special_duals.append((x5, xp, result))
            if number % 250 == 0 or number == len(f.normal_roots):
                gc.collect()
                print(json.dumps({'stage': 'sixth', 'canonical_fifths': number,
                                  'distinct_sixths': len(signatures),
                                  'current_rss_kib': gate_runtime.current_rss()}), flush=True)
        assert counts['canonical_X5_X6_bindings'] == 751755
        assert len(signatures) == 259977
        assert dict(routes) == data['X6_routes'], (routes, data['X6_routes'])
        assert len(forced) == 367 and len(special_duals) == 32
        assert len(early_indices) == 246901
        assert sorted(set(range(246905)) - early_indices) == contract['early104_excluded_H7']
        # All distinct actual entries are bound to the ordinary source runtime;
        # no source archive or local-game replay is repeated here.
        for k in range(2, 115):
            for j in range(1, k):
                for i in range(j):
                    index = i + comb(j, 2) + comb(k, 3)
                    if index not in early_indices:
                        continue
                    x = t.B | {104, early_variables[i], early_variables[j], early_variables[k]}
                    q, source = f.early.reply(x)
                    child = f._early_policy(source)
                    assert q in BOARD - x - (t.O5 | {4})
                    assert t.p.policy_shape(child) == (x, t.O5 | {4, q})
                    assert not d.holes(x, t.O5 | {4}) or d.holes(x, t.O5 | {4}) == {q}
                    bind('early104', [index, q, child])
                    counts['early104_distinct_runtime_bindings'] += 1
        assert counts['early104_distinct_runtime_bindings'] == 246901
        # These exact finite domains have been exhausted and folded into the
        # binding digest. Their individual keys are not needed by later gates.
        signatures.clear()
        early_indices.clear()
        gc.collect()

        # Every earlier forced block has an exact actual continuation. The
        # endpoint-free case consumes one main pure response on each side.
        forced_routes = Counter()
        for number, state in enumerate(forced, 1):
            x, o = s.cells(state['x']), s.cells(state['o'])
            assert d.maximum(x, o) <= 2
            for xp in sorted(BOARD - x - o):
                xx = x | {xp}
                child = f._canonical_advance(state, xp)
                check_step(x, o, xp, child)
                inspect_result(child, check_new=True)
                route = ('uniform' if 4 in xx else 'early104' if 104 in xx else
                         'ordinary_primary' if xx & {41, 83} else 'postblock_counter')
                forced_routes[route] += 1
                bind('forced_sixth_step', [sorted(x), state['hole'], xp, child])
                counts['forced_O6_X7_callbacks'] += 1
            if number % 25 == 0 or number == len(forced):
                gc.collect()
                print(json.dumps({'stage': 'forced_sixths', 'parents': number,
                                  'current_rss_kib': gate_runtime.current_rss()}), flush=True)
        assert forced_routes == {'uniform': 366, 'early104': 1033,
                                 'ordinary_primary': 1376, 'postblock_counter': 38696}
        assert counts['forced_O6_X7_callbacks'] == 41471

        # Concrete finite-child preservation fixtures supplement the generic
        # theorem: consume the selected104 book and keep an unequal-preview
        # pending child intact if one occurs in this exact source inventory.
        finite_fixtures = []
        for _, _, state in special_duals:
            x, o = s.cells(state['x']), s.cells(state['o'])
            for xp in sorted(BOARD - x - o):
                child = f.counter.advance(state, xp)
                check_step(x, o, xp, child)
                counts['special_counter_initial_callbacks'] += 1
                if child['kind'] == 'pending' and child['child']['remaining'] > 0:
                    forced_x = child['forced_x']
                    accepted = f.counter.advance(child, forced_x)
                    check_step(s.cells(child['x']), s.cells(child['o']), forced_x, accepted)
                    assert accepted['kind'] in ('policy', 'OWIN')
                    if accepted['kind'] == 'policy':
                        assert accepted['policy'] == child['child']
                        next_x = min(BOARD - s.cells(accepted['x']) - s.cells(accepted['o']))
                        continued = f.counter.advance(accepted, next_x)
                        check_step(s.cells(accepted['x']), s.cells(accepted['o']), next_x, continued)
                        inspect_result(continued, check_new=True)
                    declines = BOARD - s.cells(child['x']) - s.cells(child['o']) - {forced_x}
                    assert all(not s.v.won(set(s.cells(child['x']) | {p0})) for p0 in declines)
                    decline = min(declines)
                    declined = f.counter.advance(child, decline)
                    check_step(s.cells(child['x']), s.cells(child['o']), decline, declined)
                    assert declined['kind'] == 'OWIN'
                    finite_fixtures.append({'x6': sorted(x), 'incoming_X7': xp,
                                            'saved_remaining': child['child']['remaining'],
                                            'forced_X8': forced_x})
                bind('special_counter_step', [sorted(x), xp, child])

        # Ordinary continued-play traces include both physical orientations.
        traces = []
        cases = list(representatives.items())
        if special_duals:
            sx, sp, _ = special_duals[0]
            cases.append(('selected104_counter', (sx, sp)))
        xy_root = next(x for x in sorted(f.target_roots - f.known_roots, key=lambda z: tuple(sorted(z)))
                       if d.normalized(x, f.known_roots)[1])
        cases.append(('physical_XY', (xy_root, min(BOARD - xy_root - s.cells(f.start(xy_root)['o'])))))
        for label, (x5, first_x6) in cases:
            state = f.start(x5)
            steps = 0
            while state['kind'] not in ('OWIN', 'DRAW'):
                x, o = s.cells(state['x']), s.cells(state['o'])
                xp = first_x6 if steps == 0 else min(BOARD - x - o)
                child = f.advance(state, xp)
                check_step(x, o, xp, child)
                if child['kind'] == 'owned124':
                    canonical = child['canonical']
                    if canonical['kind'] == 'policy' and canonical['policy']['mode'] == 'pure':
                        pure(canonical['policy'], child['swapped'])
                steps += 1
                assert steps <= 58
                state = child
            traces.append({'case': label, 'x5': sorted(x5), 'first_X6': first_x6,
                           'actual_calls': steps, 'terminal': state['kind']})
        f.pin_check()
        assert inputs == f.proof_inputs()
    assert s.runtime_state() == previous_runtime
    assert all(s.meta(t.ROOT / name) == value for name, value in inputs.items())
    report = {'format': 'OWNED124-WHOLE-FIFTH-VERIFIED-V1',
              'complete_fifth_roots': 6903, 'unresolved': [],
              'base_x5': sorted(t.B), 'before_o4': sorted(t.A),
              'counts': dict(counts), 'distinct_X6_routes': dict(routes),
              'forced_O6_routes': dict(forced_routes), 'bindings_sha256': digest.hexdigest(),
              'all_source_contracts_complete': True,
              'source_archives_replayed_in_this_gate': False,
              'ordinary_provider_memberships_are_universal_source_premises': True,
              'generic_counter_theorem': 'FiveCube.CounterDefense.two_endpoint_nonloss_of_books',
              'all_later_counter_callbacks_enumerated': False,
              'finite_pending_fixtures': finite_fixtures, 'ordinary_play_traces': traces,
              'early_handoff_round_claimed': False, 'earlier_opening_count_claimed': False,
              'runtime_restored': True, 'proof_inputs': inputs}
    output.parent.mkdir(parents=True, exist_ok=True)
    output.write_bytes(encode(report))
    print(json.dumps({'complete_fifth_roots': 6903, 'counts': dict(counts),
                      'seconds': time.monotonic() - started,
                      'peak_rss_kib': resource.getrusage(resource.RUSAGE_SELF).ru_maxrss}), flush=True)


if __name__ == '__main__':
    parser = argparse.ArgumentParser()
    parser.add_argument('--output', type=Path, default=HERE / 'verified.json')
    run(parser.parse_args().output)
