"""Fresh complete replay of the clean post-O7 ordinary continuation.

Default replays the complete normal_universal source in a subprocess.
--composition-only leaves that published theorem as an explicit premise
and is reported as a partial, dependency-preserving verification mode.
"""
from argparse import ArgumentParser
import hashlib
import json
from pathlib import Path
import resource
import subprocess
import sys
import tempfile
from time import monotonic

if not __debug__:
    raise RuntimeError('Run the independent checker with assertions enabled.')

HERE = Path(__file__).resolve().parent
CASE = HERE.parent
sys.path.insert(0, str(CASE))
from clean_forced_companions import domains as d, strategy as s, tables as t
from three_round import verify as v
from three_round import lift_response

PACKAGE_FILES = {'README.md', 'domains.py', 'tables.py', 'strategy.py', 'verify.py',
                 'tables.tar.gz', 'exceptions.json.gz'}


def check_manifest(directory):
    data = t.parse((directory / 'manifest.json').read_bytes())
    assert set(data) == {'format', 'post_o7_roots', 'maximum_round', 'files'}
    assert data['format'] == 'five-cube-clean-forced-companions-v1'
    assert data['post_o7_roots'] == 151872 and data['maximum_round'] == 10
    assert set(data['files']) == PACKAGE_FILES
    for name, record in data['files'].items():
        assert set(record) == {'bytes', 'sha256'}
        assert type(record['bytes']) is int and record['bytes'] >= 0
        raw = (directory / name).read_bytes()
        assert len(raw) == record['bytes'] and hashlib.sha256(raw).hexdigest() == record['sha256']
    return data


def source_snapshot():
    from normal_universal.proof import SOURCES
    names = list(SOURCES) + ['normal_universal/repairs.json.gz',
            'normal_universal/proof.py', 'normal_universal/strategy.py',
            'normal_universal/verify.py', 'normal_universal/check.cpp',
            'normal_seventh/strategy.py', 'delayed_counter/response.py',
            'both_inner/strategy.py', 'both_inner/domains.py', 'both_inner/manifest.json',
            'both_inner/table.json.gz', 'both_inner/table.coverage.gz',
            'three_round/verify.py', 'three_round/lift_response.py', 'four_round/verify.py',
            'bulk_verify/verify.py', 'bulk_verify/check.cpp']
    return {name: hashlib.sha256((CASE / name).read_bytes()).hexdigest() for name in names}


def bounded_games():
    original = v.defender
    raw = getattr(original, 'recursive_solver', original)
    completed, calls = {}, 0

    def exact(edges):
        nonlocal calls
        key = tuple(edges)
        if key not in completed:
            answer = raw(key)
            if len(completed) >= 16384:
                completed.clear()
            completed[key] = answer
            calls += 1
            if calls % 128 == 0:
                raw.cache_clear()
        return completed[key]

    exact.recursive_solver = raw
    v.defender = exact
    return original, raw


def check_actual(node):
    x, o = d.cells(node['x']), d.cells(node['o'])
    assert len(x) == len(o) and not x & o and not d.won(x)
    if node['mode'] == 'OWIN':
        assert d.won(o)
    elif node['mode'] == 'handoff':
        assert not d.won(o)
        v.check_cert(set(x), set(o), node['certificate'])
    else:
        assert node['mode'] in ('dual', 'counter', 'only31', 'only93', 'one_shadow')
        assert not d.won(o)
    return x, o


def counter_checks(node, family):
    """Check the forced continuation and an actual O-win exit.

The no-four check proves that every other legal X move is nonwinning;
the displayed O four then proves the same actual O-win reply for all of them.
"""
    x, o = check_actual(node)
    assert node['mode'] == 'counter' and node['forced_x'] == d.R
    assert not d.holes(x, o) and d.R in d.holes(o, x)
    free = d.BOARD - x - o
    assert d.R in free and len(free) in (107, 109)
    other = min(free - {d.R})
    for xp in (d.R, other):
        q, child = s.advance(node, xp, family)
        assert q in d.BOARD - x - o - {xp}
        assert set(child['x']) == x | {xp} and set(child['o']) == o | {q}
        assert child['mode'] in ('handoff', 'OWIN') and len(child['o']) <= 10
        if xp != d.R:
            assert q == d.R and child['mode'] == 'OWIN'
        check_actual(child)
    return {'actual_terminal_calls': 2, 'other_legal_counter_options_proved': len(free) - 1}


def collision_checks(family):
    initial = collisions = timings = 0
    for h, root in d.roots().items():
        x5, o = root['x5'], d.C | {h}
        base = x5 | {d.R, d.S}
        source = s.start(base, h, family)
        assert source['mode'] == 'handoff' and set(source['x']) == base and set(source['o']) == o
        check_actual(source)
        initial += 1
        for added in d.BOARD - base - o:
            xx = base | {added}
            q, certificate = family.collisions.find(xx, o)
            assert q in d.BOARD - xx - o
            v.check_cert(set(xx), set(o) | {q}, certificate)
            collisions += 1
            for endpoint, mode in ((d.R, 'only31'), (d.S, 'only93')):
                parent = s.start(xx - {endpoint}, h, family)
                assert parent['mode'] == mode
                reply, child = s.advance(parent, endpoint, family)
                assert child['mode'] in ('handoff', 'OWIN') and len(child['o']) == 8
                assert set(child['x']) == xx and set(child['o']) == o | {reply}
                check_actual(child)
                timings += 1
        v.local_setup.cache_clear()
        lift_response.setup.cache_clear()
    assert (initial, collisions, timings) == (24, 2664, 5328)
    return {'both_inner_initial_handoffs': initial, 'endpoint_collision_states': collisions,
            'actual_endpoint_collision_timings': timings}


def exception_checks(family):
    first = endpoint = counters = later = other_counter_options = only31 = 0
    for key, row in d.bad_virtuals().items():
        x7, h, k = row['x7'], row['hole'], row['other_hole']
        x8, o7 = row['x8'], d.C | {h}
        q, certificate = family.exceptions.find(x8, h)
        assert q == k
        v.check_cert(set(x8), set(o7) | {q}, certificate)
        # The same literal leaf is reached with 31 already owned at the cut.
        extra = sorted(x8 - (d.roots()[h]['x5'] | {d.S}))
        assert len(extra) == 2
        for first_extra, last_extra in (extra, tuple(reversed(extra))):
            parent = d.roots()[h]['x5'] | {d.S, first_extra}
            node = s.start(parent, h, family)
            assert node['mode'] == 'only31'
            reply, child = s.advance(node, last_extra, family)
            assert reply == k and set(child['x']) == x8 and set(child['o']) == o7 | {k}
            check_actual(child)
            only31 += 1
        node = s.start(x7, h, family)
        assert node['mode'] == 'one_shadow'
        for xp in d.BOARD - x7 - o7:
            reply, child = s.advance(node, xp, family)
            assert set(child['x']) == x7 | {xp} and set(child['o']) == o7 | {reply}
            check_actual(child)
            first += 1
            if xp in (d.R, d.S):
                assert child['mode'] in ('handoff', 'OWIN') and len(child['o']) == 8
                endpoint += 1
            else:
                assert reply == d.S and child['mode'] == 'counter'
                counts = counter_checks(child, family)
                counters += 1
                later += counts['actual_terminal_calls']
                other_counter_options += counts['other_legal_counter_options_proved']
        v.local_setup.cache_clear()
        lift_response.setup.cache_clear()
    assert (first, endpoint, counters, later, only31) == (1998, 36, 1962, 3924, 36)
    assert other_counter_options == 1962 * 108
    return {'literal_actual_exceptions': 18, 'only31_bad_pair_timings': only31,
            'all_bad_parent_x8_choices': first, 'immediate_endpoints': endpoint,
            'counter_states': counters, 'actual_counter_terminal_calls': later,
            'other_legal_counter_options_proved': other_counter_options}


def dual_checks(family, geometry):
    quiet_first = quiet_later = quiet_other = 0
    for h, root in d.roots().items():
        x = root['x5'] | {2, 3}
        node = s.start(x, h, family)
        assert node['mode'] == 'dual' and d.live_bound(x, d.C | {h}) <= 2
        for xp in d.BOARD - x - (d.C | {h}):
            reply, child = s.advance(node, xp, family)
            check_actual(child)
            quiet_first += 1
            if xp in (d.R, d.S):
                assert child['mode'] == 'handoff' and len(child['o']) == 8
            else:
                assert child['mode'] == 'counter' and reply == d.S
                counts = counter_checks(child, family)
                quiet_later += counts['actual_terminal_calls']
                quiet_other += counts['other_legal_counter_options_proved']
        v.local_setup.cache_clear()
        lift_response.setup.cache_clear()
    assert (quiet_first, quiet_later, quiet_other) == (2664, 5232, 24 * 109 * 108)

    selected = {}
    for h, x, xp, k in geometry['common_blocks']:
        selected.setdefault(h, x)
    assert len(selected) == 24
    branches = [(h, x, xp, k) for h, x, xp, k in geometry['common_blocks'] if selected[h] == x]
    assert len(branches) == 48
    forced = ninth = tenth = other_counter_options = 0
    for h, raw_x, xp, k in branches:
        x = frozenset(raw_x)
        node = s.start(x, h, family)
        assert node['mode'] == 'dual'
        reply, after_block = s.advance(node, xp, family)
        assert reply == k and after_block['mode'] == 'dual' and after_block['blocks'] == 1
        xx, oo = check_actual(after_block)
        assert xx == x | {xp} and oo == d.C | {h, k} and d.live_bound(xx, oo) <= 2
        forced += 1
        for next_x in d.BOARD - xx - oo:
            q, child = s.advance(after_block, next_x, family)
            assert child['mode'] != 'dual' and len(child['o']) == 9
            check_actual(child)
            ninth += 1
            if next_x in (d.R, d.S):
                assert child['mode'] in ('handoff', 'OWIN')
            else:
                assert q == d.S and child['mode'] == 'counter'
                counts = counter_checks(child, family)
                tenth += counts['actual_terminal_calls']
                other_counter_options += counts['other_legal_counter_options_proved']
        v.local_setup.cache_clear()
        lift_response.setup.cache_clear()
    assert (forced, ninth, tenth) == (48, 5232, 10272)
    assert other_counter_options == 48 * 107 * 106
    return {'quiet_example_roots': 24, 'quiet_x8_calls': quiet_first,
            'quiet_actual_counter_terminal_calls': quiet_later,
            'quiet_other_counter_options_proved': quiet_other,
            'forced_block_example_roots': 24, 'actual_common_blocks': forced,
            'all_x9_calls_after_tested_blocks': ninth, 'actual_x10_terminal_calls': tenth,
            'forced_other_counter_options_proved': other_counter_options}


def verify(directory=HERE, *, compiler='c++', composition_only=False, report=None):
    started = monotonic()
    directory = Path(directory).resolve()
    manifest = check_manifest(directory)
    sources = source_snapshot()
    original_limits = resource.getrlimit(resource.RLIMIT_AS)
    soft = 512 << 20
    if original_limits[0] != resource.RLIM_INFINITY:
        soft = min(soft, original_limits[0])
    resource.setrlimit(resource.RLIMIT_AS, (soft, original_limits[1]))
    original, raw = bounded_games()
    try:
        source_result = {'dependency': 'normal_universal', 'source_replayed': False,
                         'covered_nonwinning': 153474984, 'winning_exclusions': 1164}
        if not composition_only:
            with tempfile.TemporaryDirectory(prefix='clean-companion-source-') as temporary:
                source_report = Path(temporary) / 'source.json'
                subprocess.run([sys.executable, '-B', str(CASE / 'normal_universal/verify.py'),
                                '--compiler', compiler, '--report', str(source_report)], check=True)
                checked = t.parse(source_report.read_bytes())
                assert checked['complete'] is True and checked['covered_nonwinning'] == 153474984
                assert checked['base_x'] == sorted(d.U) and checked['base_o'] == sorted(d.Q)
                assert checked['winning_exclusions'] == 1164
                source_result = {**checked, 'source_replayed': True}
        geometry = d.geometry_report()
        assert set(d.LINES) == {frozenset(e) for e in v.LINES}
        print('VERIFIED all 151872 actual post-O7 roots and 3096 possible common forced blocks.', flush=True)
        family = s.Family(directory)
        with tempfile.TemporaryDirectory(prefix='clean-companion-tables-') as temporary:
            tables = t.replay_tables(family.companions, temporary, compiler)
        transport_checks = t.check_transports()
        print('VERIFIED complete restricted companion tables; rebuilding the actual source lookup.', flush=True)
        family.normal
        print('REBUILT normal-universal lookup; checking all endpoint collisions.', flush=True)
        collisions = collision_checks(family)
        print('VERIFIED all 2664 endpoint collisions and 5328 actual endpoint timings.', flush=True)
        exceptions = exception_checks(family)
        print('VERIFIED all 18 exceptional parents, every X8 reply, and both actual counter exits.', flush=True)
        dual_adapter = dual_checks(family, geometry)
        print('VERIFIED dual adapter in every clean hole class, including all X9 moves after 48 tested blocks.', flush=True)
        assert check_manifest(directory) == manifest and source_snapshot() == sources
        result = {'complete': not composition_only, 'complete_composition': True,
                  'verification_mode': 'composition-only' if composition_only else 'full',
                  'source': source_result, 'source_hashes': sources,
                  'geometry': {k: val for k, val in geometry.items() if k not in ('examples', 'common_blocks')},
                  'companion_tables': tables, 'singleton_transport_checks': transport_checks,
                  'collisions': collisions, 'exceptions': exceptions, 'dual_adapter': dual_adapter,
                  'maximum_round': 10, 'earlier_setup_interceptions_covered': False,
                  'seconds': monotonic() - started}
        if report is not None:
            Path(report).write_text(json.dumps(result, indent=2) + '\n')
        if composition_only:
            print('COMPOSITION-ONLY VERIFIED: all 151872 post-O7 roots; the published normal-universal theorem '
                  'remains an explicit unreplayed dependency.', flush=True)
        else:
            print('VERIFIED COMPLETE ORDINARY CONTINUATION: all 151872 stated post-O7 roots; '
                  'actual O win or permanent defense by O10; complete source theorem replayed.', flush=True)
        return result
    finally:
        v.defender = original
        v.local_setup.cache_clear()
        lift_response.setup.cache_clear()
        raw.cache_clear()
        resource.setrlimit(resource.RLIMIT_AS, original_limits)


def main():
    parser = ArgumentParser(description=__doc__)
    parser.add_argument('--directory', type=Path, default=HERE)
    parser.add_argument('--compiler', default='c++')
    parser.add_argument('--composition-only', action='store_true')
    parser.add_argument('--report', type=Path)
    args = parser.parse_args()
    verify(args.directory, compiler=args.compiler, composition_only=args.composition_only, report=args.report)


if __name__ == '__main__':
    main()
