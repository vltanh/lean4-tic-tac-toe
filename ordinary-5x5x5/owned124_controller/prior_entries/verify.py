"""Finite entry gate against explicitly completed ordinary premises."""
if not __debug__:
    raise RuntimeError('Assertions required')
from collections import Counter
import gc
from itertools import combinations
import json
from pathlib import Path
import random
import resource
import sys
import time

if __package__:
    from . import source as s
else:
    sys.path.insert(0, str(Path(__file__).resolve().parent))
    import source as s
from last4_early104_guards import runtime


def progress(phase, **extra):
    gc.collect()
    rss = runtime.current_rss()
    assert rss <= 384*1024, ('Combined adapter RSS ceiling exceeded', rss)
    print(json.dumps({'phase': phase, 'current_rss_kib': rss, **extra}, sort_keys=True), flush=True)


def transition(before, xp, after):
    x, o = s.shape(before)
    xx, oo = s.shape(after)
    assert type(xp) is int and xp in s.BOARD - x - o and xx == x | {xp}
    q = after['reply']
    if q is None:
        assert after['kind'] == 'DRAW' and oo == o
    else:
        assert q in s.BOARD - xx - o and oo == o | {q}


def full_play(family, root, seed):
    node = family.start(root)
    rng = random.Random(seed)
    moves = 0
    pure = 0
    while node['kind'] not in ('OWIN', 'DRAW'):
        x, o = s.shape(node)
        child_kind = node['child'].get('kind', node['child'].get('mode'))
        pure += child_kind in ('permanent', 'handoff', 'certificate')
        free = sorted(s.BOARD - x - o)
        assert free
        xp = rng.choice(free)
        after = family.advance(node, xp)
        transition(node, xp, after)
        node = after
        moves += 1
        assert moves <= 58
    return {'source': family.entries[root]['source'], 'x5': sorted(root),
            'seed': seed, 'steps': moves, 'terminal': node['kind'],
            'continued_permanent_steps': pure, 'x': node['x'], 'o': node['o']}


def verify():
    started = time.monotonic()
    before_runtime = runtime.state()
    counts, quiet_routes, uniform_kinds = Counter(), Counter(), Counter()
    fixtures = []
    with runtime.bounded_runtime():
        family = s.SourceBoundFamily()
        inputs = family.proof_inputs()
        source_roots = {}
        rows = sorted(family.entries, key=lambda x: (family.entries[x]['source'], sorted(x)))
        for x in rows:
            source = family.entries[x]['source']
            source_roots.setdefault(source, x)
            node = family.start(x)
            xx, oo = s.shape(node)
            assert xx == x and oo == s.BEFORE | {node['reply']}
            assert node['kind'] == 'known_entry'
            counts[source] += 1
            for xp in sorted(s.BOARD - xx - oo):
                after = family.advance(node, xp)
                transition(node, xp, after)
                counts['actual_X6_entry_bindings'] += 1
                if source == 'threat_closure_quiet_setup':
                    child = after['child']
                    label = child.get('source', child.get('mode'))
                    assert child['mode'] in ('delegated', 'handoff', 'OWIN', 'DRAW')
                    assert label not in ('unresolved', 'normal_wait', 'postponed')
                    quiet_routes[label] += 1
            if counts['actual_X6_entry_bindings'] % 575 == 0:
                progress('fifth_interfaces', fifths=sum(counts[n] for n in s.MODULES),
                         bindings=counts['actual_X6_entry_bindings'])
        assert sum(counts[n] for n in s.MODULES) == 145
        assert counts['actual_X6_entry_bindings'] == 16675
        assert sum(quiet_routes.values()) == 460
        assert {n: counts[n] for n in s.MODULES} == {
            'uniform_endpoint_exception': 117, 'normal_owned124_forced': 3,
            'normal_owned124_outer': 4, 'normal_owned124_fibers': 8,
            'normal_owned124_pair24': 4, 'normal_owned124_double': 2,
            'complete_fourth_entry': 2, 'threat_closure_quiet_setup': 4,
            'two_round_121.normal_x5': 1}
        for a, b in combinations(sorted(s.BOARD - s.UNIFORM - s.UNIFORM_O5), 2):
            x = s.UNIFORM | {a, b}
            node = family.uniform_sixth(x)
            xx, oo = s.shape(node)
            assert xx == x and oo == s.UNIFORM_O5 | {node['reply']}
            uniform_kinds[node['child']['kind']] += 1
        assert sum(uniform_kinds.values()) == 6670
        progress('uniform_sixth_interfaces', entries=6670)
        selected = set(source_roots.values()) | {
            x for x in rows if family.entries[x]['source'] in
            ('threat_closure_quiet_setup', 'complete_fourth_entry')}
        for index, x in enumerate(sorted(selected, key=sorted)):
            fixture = full_play(family, x, 1021 + 37*index)
            fixtures.append(fixture)
            progress('ordinary_fixture', source=fixture['source'], terminal=fixture['terminal'])
        # Invalid or uncovered entries are rejected, never called losses.
        rejected = 0
        for operation in (
            lambda: family.start(s.BASE | {2, 3}),
            lambda: family.uniform_sixth(s.UNIFORM | {20, 2}),
            lambda: family.uniform_sixth(s.UNIFORM | {2}),
            lambda: family.advance(family.start(rows[0]), next(iter(rows[0]))),
        ):
            try:
                operation()
            except AssertionError:
                rejected += 1
            else:
                raise AssertionError('Invalid source boundary accepted')
        assert rejected == 4
        loaded = set()
        for module in tuple(sys.modules.values()):
            name = getattr(module, '__file__', None)
            if name is None:
                continue
            path = Path(name).resolve()
            if path.is_file() and path.is_relative_to(s.ROOT):
                loaded.add(str(path.relative_to(s.ROOT)))
        assert loaded <= set(inputs), ('Unbound imported Python files', sorted(loaded-set(inputs)))
        family.pin_check()
        calls = dict(sorted(family.calls.items()))
        del family
        progress('complete')
    assert runtime.state() == before_runtime
    report = {
        'format': s.FORMAT, 'complete': True,
        'complete_fifth_entries': 145, 'actual_X6_entry_bindings': 16675,
        'uniform_sixth_entries': 6670, 'quiet_prefix_actual_X6_entries': 460,
        'source_root_counts': {n: counts[n] for n in sorted(s.MODULES)},
        'quiet_prefix_routes': dict(sorted(quiet_routes.items())),
        'uniform_sixth_kinds': dict(sorted(uniform_kinds.items())),
        'ordinary_fixtures': fixtures, 'rejected_boundaries': rejected,
        'line_preserving_motions': 192, 'independent_line_count': 109,
        'source_states_preserve_historical_reply_metadata': True,
        'earlier_completed_source_theorems_are_explicit_premises': True,
        'source_archives_replayed': False, 'whole_owned124_family_proved': False,
        'runtime_restored': True, 'call_counts': calls, 'proof_inputs': inputs}
    report['loaded_repository_python_inputs_bound'] = True
    report['loaded_repository_python_files'] = sorted(loaded)
    (s.HERE/'verified.json').write_bytes(s.d.encoded(report))
    print(json.dumps({'complete': True, 'seconds': time.monotonic()-started,
                      'peak_rss_kib': resource.getrusage(resource.RUSAGE_SELF).ru_maxrss,
                      'receipt': s.d.meta(s.HERE/'verified.json')}, sort_keys=True), flush=True)
    return report


if __name__ == '__main__':
    verify()
