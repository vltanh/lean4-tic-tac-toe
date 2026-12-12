"""Fresh source replay and exact ordinary composition of all117 prefix roots."""
if not __debug__:
    raise RuntimeError('Run with assertions enabled.')

from argparse import ArgumentParser
from collections import Counter
import hashlib
from pathlib import Path
import json
import sys
from time import monotonic

HERE = Path(__file__).resolve().parent
CASE = HERE.parent
sys.path.insert(0, str(CASE))
from corner_prefix import domains as d, strategy as s, tables
from corner_normal import verify as normal_verify
from corner_normal import tables as normal_tables
from three_round import verify as v


def snapshot():
    _, own = tables.checked_files()
    result = {'corner_prefix/'+name: digest for name, digest in own.items()}
    result.update({'corner_normal/'+name: digest for name, digest in normal_tables.checked_files().items()})
    for name in ('three_round/verify.py', 'three_round/lift_response.py', 'four_round/verify.py',
                 'delayed_counter/response.py', 'bulk_verify/verify.py', 'bulk_verify/check.cpp',
                 'matching_reduction/hall_components.hpp'):
        result[name] = hashlib.sha256((CASE/name).read_bytes()).hexdigest()
    return result


def composition(family):
    geometry = d.census()
    calls, modes = 0, Counter()

    def checked(parent, xp, q, child):
        nonlocal calls
        x, o = d.cells(parent['x']), d.cells(parent['o'])
        xx, oo = d.cells(child['x']), d.cells(child['o'])
        assert type(q) is int and q in d.BOARD-x-o-{xp}
        assert xx == x | {xp} and oo == o | {q}
        assert len(xx) == len(oo) and len(oo) <= 10 and not xx & oo and not d.won(xx)
        mode = child['mode']
        if mode == 'handoff':
            assert not d.won(oo)
            v.check_cert(set(xx), set(oo), child['certificate'])
        elif mode == 'OWIN':
            assert d.won(oo)
        else:
            assert mode in {'corner_prefix', 'sixth', 'normal_seventh', 'early_four',
                            'early124_seventh', 'early124_main', 'early124_guard',
                            'early124_forced', 'normal_delegate', 'later_table', 'late_book'}
            assert not d.won(oo)
        calls += 1
        modes[mode] += 1
        return child

    def response(parent, xp):
        q, child = s.canonical_advance(parent, xp, family)
        return q, checked(parent, xp, q, child)

    def physical_response(parent, xp):
        q, child = s.advance(parent, xp, family)
        return q, checked(parent, xp, q, child)

    physical_counts, starts = Counter(), {}
    for t in sorted(d.BOARD-d.PHYSICAL-d.O4):
        x5 = d.PHYSICAL | {t}
        q5, parent = s.start(x5, family)
        xx, expected_q, orientation = d.normalized_root(x5)
        assert q5 == expected_q and d.cells(parent['x']) == x5
        assert d.cells(parent['o']) == d.O4 | {q5}
        assert parent['orientation'] == orientation
        assert d.cells(parent['canonical']['x']) == xx
        starts.setdefault(xx, (x5, orientation))
        for xp in d.BOARD-x5-d.cells(parent['o']):
            _, child = physical_response(parent, xp)
            physical_counts[child['canonical']['mode']] += 1
        # Exercise actual certificate pullback in both normalizations.
        node = parent
        cx = d.cells(node['canonical']['x'])
        p = next(p for p in sorted(d.BOARD-cx-d.O5-{31, 93, 124})
                 if not d.holes(cx | {p}, d.O5))
        _, node = physical_response(node, d.INVERSES[orientation][p])
        cx = d.cells(node['canonical']['x'])
        p = next(p for p in sorted(d.BOARD-cx-d.C-{31, 93})
                 if not d.holes(cx | {p}, d.C))
        _, node = physical_response(node, d.INVERSES[orientation][p])
        assert node['canonical']['mode'] == 'normal_delegate'
        assert node['canonical']['delegate']['mode'] == 'normal_counter'
        _, child = physical_response(node, d.INVERSES[orientation][93])
        assert child['mode'] == 'handoff' and len(child['o']) == 8
    assert len(starts) == 113 and sum(physical_counts.values()) == 117*115

    early_retimings, double_retimings = 0, 0
    for x6, h in d.early_fours().items():
        parent = {'mode': 'early_four', 'x': sorted(x6), 'o': sorted(d.O5 | {h}), 'hole': h}
        for p in d.BOARD-x6-(d.O5 | {h})-{124}:
            q, child = response(parent, p)
            assert q == 124 and set(child['o']) == d.C | {h}
            assert child['mode'] == 'normal_delegate'
            delegated = child['delegate']
            assert delegated['x'] == child['x'] and delegated['o'] == child['o']
            assert d.holes(x6 | {p}, d.C) == {h}
            early_retimings += 1
        q, child = response(parent, 124)
        assert q == 31 and child['mode'] == 'early124_forced' and child['hole'] == h
        assert set(child['o']) == d.E6 | {h}
        double_retimings += 1
        for p in d.BOARD-d.cells(child['x'])-d.cells(child['o']):
            _, grandchild = response(child, p)
            assert grandchild['mode'] == ('handoff' if p == 93 else 'later_table')
    assert early_retimings == 672 and double_retimings == 6

    prefixes, guard_calls = Counter(), 0
    guard_reached = {q: set() for q in (112, 118)}
    literal_reached, forced_parents, main_parents = set(), {}, set()
    for t in sorted(d.BOARD-d.H-d.O4-d.D1):
        x6 = d.B | {t}
        parent = {'mode': 'early124_seventh', 'x': sorted(x6), 'o': sorted(d.E6)}
        for p in d.BOARD-x6-d.E6:
            q7, child = response(parent, p)
            x7, o7 = d.cells(child['x']), d.cells(child['o'])
            mode = child['mode']
            if mode == 'early124_forced':
                prefixes['forced'] += 1
                assert d.holes(x7, d.E6) == {q7}
                forced_parents[x7] = child
                _, terminal = response(child, 93)
                assert terminal['mode'] == 'handoff'
                literal_reached.add((x7 | {93}, o7))
                guard_calls += 1
            elif mode == 'early124_guard':
                prefixes['guard'+str(q7)] += 1
                for p8 in d.BOARD-x7-o7:
                    _, terminal = response(child, p8)
                    assert terminal['mode'] == 'handoff' and len(terminal['o']) == 8
                    guard_reached[q7].add(d.cells(terminal['x']))
                    guard_calls += 1
            else:
                assert mode == 'early124_main' and q7 == 93
                assert not d.holes(x7, d.E7) and d.max_live(x7, d.E7) <= 3
                assert d.B <= x7 and not x7 & d.E7
                main_parents.add(x7)
                prefixes['main'] += 1
    assert prefixes == {'forced': 30, 'guard112': 112, 'guard118': 1, 'main': 12626}
    assert sum(prefixes.values()) == 12769 and len(forced_parents) == 15 and len(main_parents) == 6313
    assert guard_calls == 12573 and literal_reached == set(d.literal_domain())
    assert {q: len(xs) for q, xs in guard_reached.items()} == {112: 6216, 118: 111}
    for q, reached in guard_reached.items():
        table = family.guards[q]
        assert {table.index(x) for x in reached} == set(range(table.data['total']))

    forced_retimings = 0
    for x7, child in forced_parents.items():
        h = child['hole']
        for p in d.BOARD-x7-d.cells(child['o'])-{93}:
            q8, result = response(child, p)
            assert q8 == 93 and result['mode'] == 'later_table'
            assert set(result['o']) == d.E7 | {h}
            assert d.holes(x7 | {p}, d.E7) == {h}
            forced_retimings += 1
    assert forced_retimings == 1650

    # Every deferred main token has a concrete full later source.
    # Enumerate all actual X9 choices, and bind their colex indices exactly.
    later_seen = {name: set() for name in family.later}
    sampled, later_bindings = set(), 0
    for x8, (label, h) in d.later_domains()[1].items():
        q8, node = family.main_response(x8)
        assert q8 == h and node['mode'] == 'later_table' and node['label'] == label
        assert set(node['x']) == x8 and set(node['o']) == d.E7 | {h}
        source = family.later[label]
        for p9 in d.BOARD-x8-source.before:
            x9 = x8 | {p9}
            assert source.base <= x9 and source.before == d.cells(node['o'])
            assert len(x9-source.base) == source.degree and not d.won(x9)
            later_seen[label].add(source.index(x9))
            later_bindings += 1
        # Bind a reachable preceding X7 and exercise one actual physical H9
        # response per source. The source replay checks every table position.
        if label not in sampled:
            p8 = next(p for p in sorted(x8-d.B) if not d.holes(x8-{p}, d.E6))
            x7 = x8-{p8}
            t, p7 = sorted(x7-d.B)
            actual_x5, orientation = starts[d.H | {t}]
            back = d.INVERSES[orientation]
            _, physical = s.start(actual_x5, family)
            _, physical = physical_response(physical, back[124])
            _, physical = physical_response(physical, back[p7])
            assert physical['canonical']['mode'] == 'early124_main'
            _, physical = physical_response(physical, back[p8])
            assert physical['canonical']['mode'] == 'later_table'
            assert physical['canonical']['label'] == label
            p9 = min(d.BOARD-x8-source.before)
            _, terminal = physical_response(physical, back[p9])
            if terminal['mode'] == 'corner_prefix':
                assert terminal['canonical']['mode'] == 'late_book' and len(terminal['o']) == 9
                p10 = min(d.BOARD-d.cells(terminal['x'])-d.cells(terminal['o']))
                _, terminal = physical_response(terminal, p10)
                assert terminal['mode'] in ('handoff', 'OWIN') and len(terminal['o']) == 10
            else:
                assert terminal['mode'] in ('handoff', 'OWIN') and len(terminal['o']) == 9
            sampled.add(label)
    assert later_bindings == 1690*109 == 184210
    assert set(sampled) == set(family.later) and len(sampled) == 55
    assert sum(len(values) for values in later_seen.values()) == 94285
    for label, reached in later_seen.items():
        assert reached == set(range(family.later[label].data['total']))

    # Each skipped H9 entry is bound to its actual forced O9 and a full flat
    # H10 book. Exercise every binding, then every physical X10 response once
    # per distinct book, including inverse transport of its certificate.
    final_bindings, final_replies, final_seen = 0, 0, set()
    for label, source in family.later.items():
        for index, row in source.late.items():
            x9 = d.cells(row['x'])
            assert source.index(x9) == index
            p9 = min(x9-source.base)
            x8 = x9-{p9}
            assert d.later_domains()[1][x8] == (label, next(iter(source.before-d.E7)))
            _, parent = family.main_response(x8)
            q9, child = response(parent, p9)
            assert q9 == row['reply'] and child['mode'] == 'late_book'
            assert child['book'] == row['book'] and len(child['o']) == 9
            final_bindings += 1
            if child['book'] in final_seen:
                continue
            p8 = next(p for p in sorted(x8-d.B) if not d.holes(x8-{p}, d.E6))
            x7 = x8-{p8}
            t, p7 = sorted(x7-d.B)
            actual_x5, orientation = starts[d.H | {t}]
            back = d.INVERSES[orientation]
            _, physical = s.start(actual_x5, family)
            for p in (124, p7, p8, p9):
                _, physical = physical_response(physical, back[p])
            assert physical['canonical'] == child
            for p10 in d.BOARD-d.cells(physical['x'])-d.cells(physical['o']):
                _, terminal = physical_response(physical, p10)
                assert terminal['mode'] in ('handoff', 'OWIN') and len(terminal['o']) == 10
                final_replies += 1
            final_seen.add(child['book'])
    assert final_bindings == 34 and final_seen == set(family.books)
    assert len(final_seen) == 17 and final_replies == 1819
    return {'geometry': geometry, 'physical_sixth_interfaces': dict(physical_counts),
            'early124_history_routes': dict(prefixes), 'actual_guard_replies': guard_calls,
            'early_four_retimings': early_retimings, 'early_four_double_retimings': double_retimings,
            'forced_interception_retimings': forced_retimings,
            'actual_later_bindings': later_bindings, 'later_table_positions_reached': 94285,
            'actual_tenth_book_bindings': final_bindings, 'actual_tenth_replies': final_replies,
            'actual_response_calls': calls, 'actual_response_modes': dict(modes)}


def replay(*, compiler='c++', composition_only=False, geometry_only=False, report=None):
    started = monotonic()
    assert set(d.LINES) == {frozenset(line) for line in v.LINES}
    if geometry_only:
        result = {'complete': False, 'geometry_only': True, 'geometry': d.census()}
    else:
        before = snapshot()
        dependency = normal_verify.replay(compiler=compiler, composition_only=composition_only)
        sources = tables.verify_sources(compiler=compiler, replay=not composition_only)
        with tables.bounded_runtime():
            family = s.Family()
            routing = composition(family)
        assert snapshot() == before
        result = {'complete': not composition_only, 'complete_composition': True,
                  'verification_mode': 'composition-only' if composition_only else 'full',
                  'source_coverage_replayed': not composition_only,
                  'initial_roots': 117, 'canonical_roots': 113, 'maximum_round': 10,
                  'normal_dependency_complete': dependency['complete'], 'sources': sources,
                  'routing': routing, 'source_and_code_hashes': before,
                  'empty_board_claim': False}
    result['seconds'] = round(monotonic()-started, 3)
    if report is not None:
        Path(report).write_text(json.dumps(result, indent=2)+'\n')
    print(json.dumps({k: value for k, value in result.items() if k != 'source_and_code_hashes'}, indent=2))
    if result['complete']:
        print('VERIFIED all117 ordinary both-corner fifth-move roots byO10.', flush=True)
    else:
        print('PARTIAL CHECK ONLY; no complete-prefix result from this mode.', flush=True)
    return result


if __name__ == '__main__':
    parser = ArgumentParser(description=__doc__)
    parser.add_argument('--compiler', default='c++')
    modes = parser.add_mutually_exclusive_group()
    modes.add_argument('--composition-only', action='store_true')
    modes.add_argument('--geometry-only', action='store_true')
    parser.add_argument('--report', type=Path)
    args = parser.parse_args()
    replay(compiler=args.compiler, composition_only=args.composition_only,
           geometry_only=args.geometry_only, report=args.report)
