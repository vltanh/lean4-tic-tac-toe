"""Check exact domains and the constructive 3-or-94 continuation adapter.

The public normal_universal gate proves the source theorem. Use --full-source
to repeat that complete fresh replay; otherwise the source theorem is an
explicit dependency, and every returned adapter leaf is still freshly checked.
"""
from argparse import ArgumentParser
from itertools import combinations
import json
import hashlib
from pathlib import Path
import resource
import shutil
import sys
import time

HERE = Path(__file__).resolve().parent
CASE = HERE.parent
sys.path.insert(0, str(CASE))
sys.path.insert(0, str(HERE))
from three_or94 import domains as d
from three_or94 import strategy as s
from normal_universal.proof import bounded_exact_games, v


def four_retimings():
    """Check every actual/virtual binding for the 96 current-four roots."""
    count = collisions = 0
    for cells, h in d.four_roots():
        x, o = frozenset(cells), d.C | {h}
        assert len(x) == len(o) == 7 and not x & o
        assert d.finishers(x, d.C) == {h} and not d.finishers(x, o)
        assert h not in (d.R, d.S) and not d.won(x) and not d.won(o)
        f = d.companion_map(x)
        virtual_o = d.C | {d.R}
        assert d.image(virtual_o, f) == d.Q
        for xp in sorted(d.BOARD - x - o):
            xx = x | {xp}
            assert not d.won(xx)
            if xp == d.R:
                collisions += 1
                continue
            assert not xx & virtual_o and d.finishers(xx, virtual_o) == {h}
            canonical = d.image(xx, f)
            d.universal_member(canonical)
            assert d.finishers(canonical, d.Q) == {f[h]}
            assert d.R in d.BOARD - xx - o
            assert o | {d.R} == virtual_o | {h}
            assert d.image(o | {d.R}, f) == d.Q | {f[h]}
            count += 1
    assert (count, collisions) == (10560, 96)
    return {'retimed_source_bindings': count, 'endpoint_collisions': collisions,
            'all_x8_choices': count + collisions}


def verify_collision_archive():
    collisions = s.CollisionFamily()
    assert len(collisions.rows) == 96
    for (raw_x, raw_o), (q, certificate) in collisions.rows.items():
        x, o = set(raw_x), set(raw_o)
        assert len(x) == 8 and len(o) == 7 and not x & o and not v.won(x)
        assert type(q) is int and q in d.BOARD - x - o
        v.check_cert(x, o | {q}, certificate)
    return collisions, hashlib.sha256((HERE / 'collisions.json.gz').read_bytes()).hexdigest()


def exercise_four_adapter(family, collisions):
    """Replay all 10,656 actual X8 responses, including source lookups."""
    count = literal = retimed = 0
    for index, (cells, h) in enumerate(d.four_roots()):
        x = frozenset(cells)
        q7, node = s.inner_start(x)
        assert q7 == h and node['mode'] == 'inner_four'
        o = d.C | {h}
        for xp in sorted(d.BOARD - x - o):
            q, child = s.inner_response(node, xp, family, collisions)
            assert q in d.BOARD - x - o - {xp}
            assert child['mode'] in ('OWIN', 'handoff')
            assert set(child['x']) == x | {xp} and set(child['o']) == o | {q}
            assert len(child['x']) == len(child['o']) == 8
            if xp == d.R:
                literal += 1
            else:
                assert q == d.R
                retimed += 1
            count += 1
        if (index + 1) % 24 == 0:
            v.local_setup.cache_clear()
            print('CHECKED inner-four adapter', index + 1, '/ 96 roots;',
                  count, 'actual X8 responses.', flush=True)
    assert (count, literal, retimed) == (10656, 96, 10560)
    return {'roots': 96, 'literal_collision_responses': literal,
            'actual_retimed_responses': retimed, 'all_actual_x8_responses': count}


def exercise_adapter(family):
    candidates = []
    selectors = (lambda x: 3 in x and 94 not in x,
                 lambda x: 94 in x and 3 not in x,
                 lambda x: {3, 94} <= x)
    for select in selectors:
        for cells, h in d.outside_roots():
            x, o = frozenset(cells), d.C | {h}
            if select(x):
                candidates.append((cells, h))
                break
        else:
            raise AssertionError('No adapter example in the selected marker class')
    first = counters = forced = endpoint = 0
    for cells, h in candidates:
        node = s.outside_start(cells, h, family)
        x, o = frozenset(node['x']), frozenset(node['o'])
        for xp in sorted(d.BOARD - x - o):
            reply, child = s.advance(node, xp)
            assert reply in d.BOARD - x - o - {xp}
            first += 1
            if xp in (d.R, d.S):
                endpoint += 1
                assert child['mode'] == 'handoff'
            if child['mode'] == 'dual':
                forced += 1
            elif child['mode'] == 'counter':
                for xp2 in sorted(d.BOARD - set(child['x']) - set(child['o'])):
                    reply2, final = s.advance(child, xp2)
                    assert reply2 in d.BOARD - set(child['x']) - set(child['o']) - {xp2}
                    assert final['mode'] in ('OWIN', 'handoff')
                    counters += 1
        print('CHECKED dual adapter root', list(cells), 'hole', h, flush=True)
    assert first == 333 and endpoint == 6 and forced == 0
    assert counters == 3 * 109 * 109 == 35643

    endpoint_choices = 0
    for cells in d.endpoint_roots():
        for xp in sorted(d.BOARD - set(cells) - (d.C | {d.R})):
            s.endpoint_response(cells, xp, family)
            endpoint_choices += 1
    assert endpoint_choices == 888
    print('CHECKED all eight endpoint roots and 888 X8 choices.', flush=True)

    quiet_examples = []
    for select in selectors:
        for frame in d.quiet_frames():
            for extra in combinations(frame['variables'], 3):
                x = frame['base'] | set(extra)
                if select(x) and extra not in frame['forbidden']:
                    quiet_examples.append(x)
                    break
            else:
                continue
            break
        else:
            raise AssertionError('No quiet adapter example in the selected marker class')
    quiet_choices = 0
    for x in quiet_examples:
        reply, node = s.inner_start(x)
        assert reply == d.R
        for xp in sorted(d.BOARD - x - set(node['o'])):
            s.companion_response(node, xp, family)
            quiet_choices += 1
        print('CHECKED quiet companion root', sorted(x), flush=True)
    assert quiet_choices == 333
    return {'outside_examples': [[list(x), h] for x, h in candidates],
            'outside_first_choices': first, 'counter_choices': counters,
            'common_forced_blocks': forced, 'endpoint_moves_in_dual': endpoint,
            'endpoint_root_choices': endpoint_choices,
            'quiet_examples': [sorted(x) for x in quiet_examples],
            'quiet_choices': quiet_choices}


def verify(*, compiler='c++', geometry_only=False, full_source=False):
    assert __debug__, 'Run with Python assertions enabled.'
    assert not full_source or shutil.which(compiler), 'A C++20 compiler is required.'
    resource.setrlimit(resource.RLIMIT_AS, (512 << 20, 512 << 20))
    started = time.monotonic()
    assert set(d.LINES) == {frozenset(line) for line in v.LINES}
    geometry = d.verify_domains()
    assert geometry['outside_roots'] == 7520 and geometry['endpoint_roots'] == 8
    assert geometry['quiet31_roots'] == 474504
    assert geometry['four31_roots'] == 96 and geometry['inner31_roots'] == 474600
    bindings = four_retimings()
    print('VERIFIED exact domains and source memberships:', geometry, flush=True)
    source = {'dependency': 'ordinary-5x5x5/normal_universal',
              'complete_nonwinning': 153474984, 'winning_exclusions': 1164,
              'source_gate_rerun': False}
    if full_source:
        from normal_universal.verify import verify as verify_source
        source = {**verify_source(compiler=compiler), 'source_gate_rerun': True}
    adapter = four_adapter = archive_sha256 = None
    if not geometry_only:
        raw = bounded_exact_games()
        try:
            collisions, archive_sha256 = verify_collision_archive()
            print('CHECKED all 96 actual inner-four collision certificates.', flush=True)
            print('REBUILDING public universal lookup candidates.', flush=True)
            family = s.NormalFamily()
            print('REBUILT', family.count, 'candidate supports; checking actual leaves.', flush=True)
            adapter = exercise_adapter(family)
            four_adapter = exercise_four_adapter(family, collisions)
        finally:
            v.defender = raw
            v.local_setup.cache_clear()
            raw.cache_clear()
    result = {'geometry': geometry, 'source': source, 'adapter': adapter,
              'four_retimings': bindings, 'four_adapter': four_adapter,
              'collision_archive_sha256': archive_sha256,
              'verification_mode': 'geometry-only' if geometry_only else 'extension',
              'adapter_checked': not geometry_only,
              'quiet_current_four_exclusions': [],
              'covered_inner_four_roots': [
                  {'x7': list(x), 'forced_o7': h, 'literal_collision_x8': d.R}
                  for x, h in d.four_roots()],
              'outside_round_bound': 9, 'endpoint_and_quiet_round_bound': 8,
              'earlier_opening_claim': False, 'seconds': time.monotonic() - started}
    if geometry_only:
        print('GEOMETRY-ONLY: checked', 7520, 'outside roots,', 8,
              'endpoint roots and', 474600,
              'inner X31 roots; collision certificates and the constructive adapter '
              'were not replayed.', flush=True)
    else:
        print('VERIFIED conditional 3-or-94 extension:', 7520, 'outside roots,',
              8, 'endpoint roots and', 474600, 'complete inner X31 roots;',
              'all 96 collision certificates and 10,560 actual retimings replayed.', flush=True)
    return result


def main():
    parser = ArgumentParser(description=__doc__)
    parser.add_argument('--compiler', default='c++')
    parser.add_argument('--geometry-only', action='store_true')
    parser.add_argument('--full-source', action='store_true')
    parser.add_argument('--report', type=Path)
    args = parser.parse_args()
    result = verify(compiler=args.compiler, geometry_only=args.geometry_only,
                    full_source=args.full_source)
    if args.report:
        args.report.write_text(json.dumps(result, indent=2) + '\n')


if __name__ == '__main__':
    main()
