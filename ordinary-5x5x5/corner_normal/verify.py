"""Complete fresh replay of the normal corner-position continuation.

The default first proves all three source tables, including a fresh matching
for every entry, then checks the exact ordinary composition and actual replies.
"""
if not __debug__:
    raise RuntimeError('Assertions are required.')

from argparse import ArgumentParser
from collections import Counter
import hashlib
from itertools import combinations
import json
from pathlib import Path
import sys
from time import monotonic

HERE = Path(__file__).resolve().parent
CASE, ROOT = HERE.parent, HERE.parents[1]
sys.path.insert(0, str(CASE))
from three_round import verify as v
from three_round import lift_response
from corner_normal import domains as d, strategy as s, tables
from corner_normal.tables import bounded_runtime


def snapshot():
    files = tables.checked_files()
    files.update({name: hashlib.sha256((CASE/name).read_bytes()).hexdigest()
                  for name in ('three_round/verify.py', 'three_round/lift_response.py',
                               'four_round/verify.py', 'delayed_counter/response.py',
                               'bulk_verify/verify.py', 'bulk_verify/check.cpp')})
    return files


def replay(*, compiler="c++", composition_only=False, report=None):
    started = monotonic()
    before = snapshot()
    sources = tables.verify_sources(compiler=compiler, replay=not composition_only)
    geometry = d.geometry()
    calls, modes, largest = 0, Counter(), 0
    literal = {}

    def checked_child(parent, xp, q, child):
        nonlocal calls, largest
        x, o = frozenset(parent['x']), frozenset(parent['o'])
        xx, oo = frozenset(v.cells(child['x'])), frozenset(v.cells(child['o']))
        assert type(q) is int and q in d.BOARD-x-o-{xp}
        assert xx == x | {xp} and oo == o | {q}
        assert len(xx) == len(oo) and len(oo) <= 10 and not xx & oo and not d.won(xx)
        if child['mode'] == 'handoff':
            assert not d.won(oo)
            v.check_cert(set(xx), set(oo), child['certificate'])
        elif child['mode'] == 'OWIN':
            assert d.won(oo)
        else:
            assert child['mode'] in ('dual', 'counter') and not d.won(oo)
        calls += 1
        largest = max(largest, len(oo))
        modes[child['mode']] += 1
        return child

    def response(node, xp):
        q, child = s.advance(node, xp, family)
        return checked_child(node, xp, q, child)

    def settle_both(node):
        assert node['mode'] == 'counter'
        legal = d.BOARD-set(node['x'])-set(node['o'])
        r = node['forced_x']
        assert r in legal
        forced = response(node, r)
        other = response(node, min(legal-{r}))
        assert forced['mode'] == 'handoff' and other['mode'] == 'OWIN'

    with bounded_runtime():
        family = s.Family()
        both_base = d.H | {31, 93}
        for t in d.BOARD-both_base-d.C:
            x = both_base | {t}
            q, node = s.start(x, family)
            assert node['mode'] == 'handoff'
            assert set(node['x']) == x and set(node['o']) == d.C | {q}
            v.check_cert(set(x), set(d.C | {q}), node['certificate'])

        initial_duals = {}
        single_calls = 0
        for row_number, (x, (_, h)) in enumerate(d.current_fours().items()):
            q, node = s.start(x, family)
            assert q == h and set(node['x']) == x and set(node['o']) == d.C | {h}
            assert node['mode'] in ('only31', 'only93', 'dual')
            available = d.BOARD-x-(d.C | {h})
            if node['mode'] != 'dual':
                for xp in available:
                    child = response(node, xp)
                    assert child['mode'] == 'handoff' and len(child['o']) == 8
                    single_calls += 1
                    if {31, 93} <= set(child['x']):
                        key = ','.join(map(str, child['x']))
                        record = {'x8': child['x'], 'o7': node['o'],
                                  'reply8': next(iter(set(child['o'])-set(node['o']))),
                                  'certificate': child['certificate']}
                        assert key not in literal or literal[key] == record
                        literal[key] = record
            else:
                initial_duals[(tuple(sorted(x)), h)] = node
                for xp in (31, 93):
                    assert response(node, xp)['mode'] == 'handoff'
                quiet = next(p for p in sorted(available-{31, 93}) if not d.holes(x | {p}, d.C | {h}))
                counter = response(node, quiet)
                assert counter['mode'] == 'counter'
                settle_both(counter)
            if row_number % 64 == 63:
                v.local_setup.cache_clear()
                lift_response.setup.cache_clear()
                print('CHECKED FORCED ROOTS', row_number+1, '/704', 'actual calls', calls, flush=True)
        assert single_calls == 1332 and len(literal) == 6 and len(initial_duals) == 692

        for row in geometry['delayed_common_block_transitions']:
            h, = set(row['o7'])-d.C
            parent = initial_duals[(tuple(row['x7']), h)]
            child = response(parent, row['x8'])
            assert child['mode'] == 'dual' and child['blocks'] == 1
            assert set(child['o']) == set(row['o7']) | {row['o8']}
            x, o = frozenset(child['x']), frozenset(child['o'])
            assert d.max_live(x, o) <= 2
            for p in (31, 93):
                assert response(child, p)['mode'] == 'handoff'
            quiet = min(d.BOARD-x-o-{31, 93})
            counter = response(child, quiet)
            assert counter['mode'] == 'counter'
            settle_both(counter)

        for owned in (31, 93):
            x = d.H | {owned, 6, 7}
            assert not d.holes(x, d.C)
            q, node = s.start(x, family)
            assert q == (93 if owned == 31 else 31)
            for p in d.BOARD-x-frozenset(node['o']):
                assert response(node, p)['mode'] == 'handoff'
        x = d.H | {6, 7, 8}
        assert not d.holes(x, d.C)
        q, node = s.start(x, family)
        assert q == 31 and node['mode'] == 'normal_counter'
        assert response(node, 93)['mode'] == 'handoff'
        assert response(node, 2)['mode'] == 'OWIN'

        assert largest == 10 and snapshot() == before
        result = {'complete': not composition_only, 'complete_composition': True,
                  'verification_mode': 'composition-only' if composition_only else 'full',
                  'source_coverage_replayed': not composition_only,
                  'sources': sources, 'source_and_code_hashes': before,
                  'normal_x7_domain': 246903, 'maximum_round': 10,
                  'current_four_roots': 704, 'single_inner_actual_replies': single_calls,
                  'literal_collision_states': len(literal),
                  'outside_four_roots': len(initial_duals),
                  'common_block_transitions': 36, 'actual_response_calls': calls,
                  'actual_response_modes': dict(modes),
                  'earlier_117_root_claim': False,
                  'seconds': round(monotonic()-started, 3)}
        if report is not None:
            Path(report).write_text(json.dumps(result, indent=2)+'\n')
        print(json.dumps({k: v for k, v in result.items() if k not in ('sources', 'source_and_code_hashes')}, indent=2))
        print('VERIFIED exact246903 normal-O6 roots byO10; earlier setup remains separate.', flush=True)
    return result


if __name__ == '__main__':
    parser = ArgumentParser(description=__doc__)
    parser.add_argument('--compiler', default='c++')
    parser.add_argument('--composition-only', action='store_true')
    parser.add_argument('--report', type=Path)
    args = parser.parse_args()
    replay(compiler=args.compiler, composition_only=args.composition_only, report=args.report)
