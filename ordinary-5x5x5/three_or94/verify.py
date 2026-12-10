"""Check exact domains and the constructive 3-or-94 continuation adapter.

The public normal_universal gate proves the source theorem. Use --full-source
to repeat that complete fresh replay; otherwise the source theorem is an
explicit dependency, and every returned adapter leaf is still freshly checked.
"""
from argparse import ArgumentParser
from itertools import combinations
import json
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
        reply, node = s.quiet_start(x)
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
    exclusions = []
    for frame in d.quiet_frames():
        for extra in sorted(frame['forbidden']):
            x = frame['base'] | set(extra)
            hole, = d.finishers(x, d.C)
            exclusions.append({'x7': sorted(x), 'forced_o7': hole, 'unproved_x8': d.R})
    assert len(exclusions) == 96
    print('VERIFIED exact domains and source memberships:', geometry, flush=True)
    source = {'dependency': 'ordinary-5x5x5/normal_universal',
              'complete_nonwinning': 153474984, 'winning_exclusions': 1164,
              'source_gate_rerun': False}
    if full_source:
        from normal_universal.verify import verify as verify_source
        source = {**verify_source(compiler=compiler), 'source_gate_rerun': True}
    adapter = None
    if not geometry_only:
        raw = bounded_exact_games()
        try:
            print('REBUILDING public universal lookup candidates.', flush=True)
            family = s.NormalFamily()
            print('REBUILT', family.count, 'candidate supports; checking actual leaves.', flush=True)
            adapter = exercise_adapter(family)
        finally:
            v.defender = raw
            v.local_setup.cache_clear()
            raw.cache_clear()
    result = {'geometry': geometry, 'source': source, 'adapter': adapter,
              'verification_mode': 'geometry-only' if geometry_only else 'extension',
              'adapter_checked': not geometry_only,
              'quiet_current_four_exclusions': exclusions,
              'outside_round_bound': 9, 'endpoint_and_quiet_round_bound': 8,
              'earlier_opening_claim': False, 'seconds': time.monotonic() - started}
    if geometry_only:
        print('GEOMETRY-ONLY: checked', 7520, 'outside roots,', 8,
              'endpoint roots and', 474504,
              'quiet X31 roots; the constructive adapter was not run.', flush=True)
    else:
        print('VERIFIED conditional 3-or-94 extension:', 7520, 'outside roots,',
              8, 'endpoint roots and', 474504, 'quiet X31 roots.', flush=True)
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
