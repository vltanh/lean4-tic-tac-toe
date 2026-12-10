"""Fresh full source proof and ordinary composition of the larger normal core."""
if not __debug__:
    raise RuntimeError('Run with assertions enabled.')

from argparse import ArgumentParser
from collections import Counter
from itertools import combinations
import hashlib
import json
from math import comb
from pathlib import Path
import subprocess
import sys
import tempfile
from time import monotonic

HERE = Path(__file__).resolve().parent
CASE = HERE.parent
sys.path.insert(0, str(CASE))
from alternate_corner_normal import strategy as s, sources
from alternate_corner_normal.domains import winning_extras, four_domain, double_four_minimum
from alternate_corner_normal.sources import bounded_runtime
from three_round import verify as v


def snapshot():
    result = s.source_hashes()
    for name in ('three_round/verify.py', 'three_round/lift_response.py', 'four_round/verify.py',
                 'delayed_counter/response.py', 'delayed_counter/five_blocks.cpp',
                 'corner_normal/tables.py', 'bulk_verify/verify.py', 'bulk_verify/check.cpp',
                 'matching_reduction/hall_components.hpp'):
        result[name] = hashlib.sha256((CASE/name).read_bytes()).hexdigest()
    return result


def five_block_bound(compiler='c++'):
    rank = (1, 0, 2, 4, 3)
    f = tuple(25*rank[p//25]+5*rank[p//5 % 5]+4-rank[p % 5] for p in range(125))
    assert set(f) == s.BOARD
    assert {s.image(line, f) for line in s.LINES} == set(s.LINES)
    assert s.image(s.PROHIBITED, f) == s.Q | {120}
    source = CASE/'delayed_counter/five_blocks.cpp'
    before = hashlib.sha256(source.read_bytes()).hexdigest()
    with tempfile.TemporaryDirectory(prefix='larger-corner-five-block-') as temporary:
        executable = Path(temporary)/'check'
        subprocess.run([compiler, '-O3', '-std=c++20', str(source), '-o', str(executable)], check=True)
        result = subprocess.run([str(executable)], check=True, text=True, capture_output=True)
    assert '5461512 five-line sets' in result.stdout and 'five private holes = 12' in result.stdout
    assert hashlib.sha256(source.read_bytes()).hexdigest() == before
    print(result.stdout.strip(), flush=True)
    return {'prohibited_actual': sorted(s.PROHIBITED), 'prohibited_compiled': sorted(s.Q | {120}),
            'five_line_sets': 5461512, 'minimum_x_marks': 12, 'source_sha256': before,
            'maximum_additional_common_blocks': 3, 'maximum_round': 12}


def geometry():
    assert set(s.LINES) == {frozenset(line) for line in v.LINES}
    assert set(s.F3) == s.BOARD and all(s.F3[s.F3[p]] == p for p in s.BOARD)
    assert {s.image(line) for line in s.LINES} == set(s.LINES)
    assert s.image(s.C) == s.C and s.image(s.B) == {9, 100, 120}
    assert s.F3[31] == 93 and s.F3[93] == 31
    wins = winning_extras(s.B, s.C, 7)
    assert len(wins) == 120 and comb(116, 4) == 7160245
    assert double_four_minimum(s.B, s.C) >= 8
    for base in (s.B | {93}, s.image(s.B) | {93}):
        assert len(winning_extras(base, s.Q, 8)) == 122
        assert double_four_minimum(base, s.Q) >= 9
    assert not winning_extras(s.B | {31, 93}, s.C, 7)
    modes = Counter()
    for owned in (frozenset(), frozenset((31,)), frozenset((93,)), frozenset((31, 93))):
        excluded = sum((extra & {31, 93}) == owned for extra in wins)
        label = 'neither' if not owned else 'both' if len(owned) == 2 else 'only'+str(next(iter(owned)))
        modes[label] = comb(114, 4-len(owned))-excluded
    assert modes == {'neither': 6672758, 'only31': 240463, 'only93': 240463, 'both': 6441}
    assert sum(modes.values()) == 7160125
    fours = four_domain(s.B, s.C, 7)
    routes, collisions = Counter(), set()
    completion_bindings = retimings = 0
    for x, (_, h) in fours.items():
        owned = x & {31, 93}
        if len(owned) == 2:
            routes['both_inner'] += 1
        elif h in (31, 93):
            assert not owned
            assert not s.holes(x, s.C | {h})
            routes['inner_hole'] += 1
        else:
            endpoints = (31, 93) if not owned else (next(iter(owned)),)
            for r in endpoints:
                # Source X owns r; the virtual O move is the other endpoint.
                xx = x | {r}
                if r in x:
                    continue
                before = s.C | ({93} if r == 31 else {31})
                assert len(xx) == 8 and not s.won(xx) and not xx & before
                assert s.holes(xx, before) == {h}
                completion_bindings += 1
            if not owned:
                routes['dual_outside'] += 1
            else:
                routes['single_inner_outside'] += 1
                r, = owned
                free, = {31, 93}-owned
                actual = s.C | {h}
                collisions.add((x | {free}, actual))
                for p in s.BOARD-x-actual-{free}:
                    xx, before = x | {p}, s.C | {free}
                    assert len(xx) == 8 and r in xx and not s.won(xx) and not xx & before
                    assert s.holes(xx, before) == {h}
                    assert actual | {free} == before | {h}
                    retimings += 1
    assert routes == {'both_inner': 3, 'inner_hole': 8, 'dual_outside': 21655,
                      'single_inner_outside': 754}
    assert len(fours) == 22420 and completion_bindings == 43310
    assert len(collisions) == 393 and retimings == 82940
    return fours, collisions, {'raw_positions': 7160245, 'winning_exclusions': 120,
                              'nonwinning_positions': 7160125, 'endpoint_partition': dict(modes),
                              'current_four_partition': dict(routes), 'dual_source_bindings': completion_bindings,
                              'one_inner_noncollision_retimings': retimings,
                              'literal_collision_positions': 393}


def replay(*, compiler="c++", composition_only=False, report_path=None):
    started = monotonic()
    before = snapshot()
    source_report = sources.verify_sources(compiler=compiler, replay=not composition_only)
    with bounded_runtime():
        fours, collisions, report = geometry()
        bound = five_block_bound(compiler)
        family = s.Family()
        assert set(family.literal) == collisions
        calls, modes = 0, Counter()

        def response(node, xp):
            nonlocal calls
            x, o = s.cells(node['x']), s.cells(node['o'])
            q, child = s.advance(node, xp, family)
            xx, oo = s.cells(child['x']), s.cells(child['o'])
            assert type(q) is int and q in s.BOARD-x-o-{xp}
            assert xx == x | {xp} and oo == o | {q} and len(xx) == len(oo) <= 12
            assert not xx & oo and not s.won(xx)
            if child['mode'] == 'handoff':
                v.check_cert(set(xx), set(oo), child['certificate'])
            elif child['mode'] == 'OWIN':
                assert s.won(oo)
            else:
                assert child['mode'] in ('dual', 'counter')
            calls += 1
            modes[child['mode']] += 1
            return child

        inner_base = s.B | {31, 93}
        for extra in combinations(sorted(s.BOARD-inner_base-s.C), 2):
            x = inner_base | frozenset(extra)
            q, node = s.start(x, family)
            assert node['mode'] == 'handoff' and set(node['o']) == s.C | {q}
        single_roots = endpoint_roots = 0
        for x, (_, h) in fours.items():
            owned = x & {31, 93}
            if len(owned) == 1:
                q, node = s.start(x, family)
                assert q == h and node['mode'] in ('only31', 'only93')
                free, = {31, 93}-owned
                assert response(node, free)['mode'] == 'handoff'
                other = min(s.BOARD-x-(s.C | {h})-{free})
                assert response(node, other)['mode'] == 'handoff'
                single_roots += 1
            elif h in (31, 93):
                q, node = s.start(x, family)
                assert q == h and node['mode'] in ('counter31', 'counter93')
                for p in s.BOARD-x-(s.C | {h}):
                    response(node, p)
                endpoint_roots += 1
        assert single_roots == 754 and endpoint_roots == 8

        # Exercise the generic invariant on two roots that really admit a
        # further common block, as well as both endpoint and counter paths.
        sampled = forced = 0
        for x, (_, h) in fours.items():
            if x & {31, 93} or h in (31, 93):
                continue
            o = s.C | {h}
            if not any(not line & (o | {31, 93}) and len(line & x) == 3 for line in s.LINES):
                continue
            q, node = s.start(x, family)
            assert q == h and node['mode'] == 'dual'
            for p in s.BOARD-x-o:
                child = response(node, p)
                if child['mode'] == 'dual':
                    assert child['blocks'] == 1
                    forced += 1
                    for endpoint in (31, 93):
                        assert response(child, endpoint)['mode'] == 'handoff'
                elif child['mode'] == 'counter':
                    for p2 in s.BOARD-s.cells(child['x'])-s.cells(child['o']):
                        response(child, p2)
            sampled += 1
            if sampled == 2:
                break
        assert sampled == 2 and forced > 0
        for owned in (frozenset(), frozenset((31,)), frozenset((93,))):
            base = s.B | owned
            extra = next(frozenset(extra) for extra in combinations(sorted(s.BOARD-base-s.C-{31, 93}), 7-len(base))
                         if not s.holes(base | frozenset(extra), s.C) and not s.won(base | frozenset(extra)))
            x = base | extra
            _, node = s.start(x, family)
            for p in s.BOARD-x-s.cells(node['o']):
                response(node, p)
        assert before == snapshot()
        result = {'complete': not composition_only, 'complete_composition': True,
                  'source_coverage_replayed': not composition_only, 'sources': source_report,
                  'source_and_code_hashes': before, 'geometry': report, 'five_block_bound': bound,
                  'both_inner_actual_starts': 6441, 'single_inner_actual_parents': single_roots,
                  'inner_hole_actual_parents': endpoint_roots, 'sampled_dual_roots': sampled,
                  'sampled_common_blocks': forced, 'actual_response_calls': calls,
                  'actual_response_modes': dict(modes), 'maximum_round': 12,
                  'earlier_prefix_claim': False, 'seconds': round(monotonic()-started, 3)}
        if report_path is not None:
            Path(report_path).write_text(json.dumps(result, indent=2)+'\n')
        print(json.dumps({key: value for key, value in result.items() if key != 'source_and_code_hashes'}, indent=2))
        if composition_only:
            print('PARTIAL composition check; the full source coverage was not replayed.', flush=True)
        else:
            print('VERIFIED all7160125 stated normal positions byO12 with fresh full source replay.', flush=True)
        return result


if __name__ == '__main__':
    parser = ArgumentParser(description=__doc__)
    parser.add_argument('--compiler', default='c++')
    parser.add_argument('--composition-only', action='store_true')
    parser.add_argument('--report', type=Path)
    args = parser.parse_args()
    replay(compiler=args.compiler, composition_only=args.composition_only, report_path=args.report)
