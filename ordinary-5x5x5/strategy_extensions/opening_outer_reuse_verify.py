"""Complete logical replay of preplayed-zero outer/startup source reuse."""
if not __debug__:
    raise RuntimeError('Run with assertions enabled.')

from argparse import ArgumentParser
from collections import Counter
from pathlib import Path
from time import monotonic
import hashlib
import json

import opening_outer_reuse as s
from corner_normal.tables import bounded_runtime

d = s.d
HERE, CASE = s.HERE, s.CASE


def snapshot():
    names = s.OWN_FILES + ('threat_closure_quiet_setup.py', 'threat_closure_quiet_setup.md',
                          'README.md', 'verify.py')
    return {name: hashlib.sha256((HERE/name).read_bytes()).hexdigest() for name in names}


def support_cells(certificate):
    axis, masks = certificate
    return frozenset(p for p in d.BOARD
                     if masks[s.v.ORIENTED[axis][p] % 5] >> (s.v.ORIENTED[axis][p]//5) & 1)


def verify(*, replay_source=False, report_path=None):
    started = monotonic()
    before = snapshot()
    if replay_source:
        from alternate_corner_prefix import verify as source_verify
        fresh = source_verify.replay()
        assert fresh['complete'] and fresh['maximum_round'] == 10
    broad_geometry = d.geometry()
    residual, new_delayed, remaining = d.residual_census()
    assert len(new_delayed) == 22 and len(remaining) == 740
    assert set(d.LINES) == {frozenset(line) for line in s.v.LINES}
    basis = 0
    for name, mapping in d.ALL_MAPS.items():
        inverse = d.ALL_BACK[name]
        assert {d.image(line, mapping) for line in d.LINES} == set(d.LINES)
        for axis in range(3):
            for p in d.BOARD:
                z = s.v.ORIENTED[axis][p]
                masks = [0]*5
                masks[z % 5] = 1 << (z//5)
                moved = s.image_certificate([axis, masks], mapping)
                restored = s.image_certificate(moved, inverse)
                assert support_cells(moved) == {mapping[p]} and support_cells(restored) == {p}
                basis += 1
    assert basis == 1500
    with bounded_runtime():
        family = s.Family()
        expected = d.literal_domain()
        assert set(family.literal) == set(expected)
        for (x7, hole), (reply, certificate) in family.literal.items():
            s.v.check_cert(set(x7), set(d.O5 | {hole, reply}), certificate)

        keys = (('outer124', 'G'), ('outer124', 'J'), ('startup', 'identity'), ('startup', 'XY'))
        used = {key: set() for key in keys}
        targets = {key: bytearray(len(family.parents[key[0]].tokens)) for key in keys}
        replies = {}
        for name, table in family.parents.items():
            replies[name] = []
            for final, _, _ in table.data['supports']:
                q, = frozenset(final)-table.before
                assert frozenset(final) == table.before | {q}
                replies[name].append(q)
        actual_calls, actual_modes, binding_modes = Counter(), Counter(), Counter()
        later_seen = set()

        def response(node, xp):
            x, o = d.cells(node['x']), d.cells(node['o'])
            q, child = s.advance(node, xp, family)
            xx, oo = d.cells(child['x']), d.cells(child['o'])
            assert q in d.BOARD-x-o-{xp}
            assert xx == x | {xp} and oo == o | {q} and len(xx) == len(oo) <= 8
            assert not d.won(xx)
            actual_calls[len(oo)] += 1
            actual_modes[child['mode']] += 1
            return q, child

        def replay_later(node):
            x, o = d.cells(node['x']), d.cells(node['o'])
            key = node['orientation'], node['label'], x, o
            if key in later_seen:
                return
            later_seen.add(key)
            assert len(x) == len(o) == 7 and len(d.BOARD-x-o) == 111
            for p in d.BOARD-x-o:
                _, child = response(node, p)
                assert child['mode'] == 'handoff' and len(child['o']) == 8

        roots = sorted(d.quiet_domain(), key=lambda x: tuple(sorted(x)))
        routes, bindings = Counter(), 0
        for ri, x6 in enumerate(roots, 1):
            q6, node = s.start(x6)
            assert d.cells(node['x']) == x6 and d.cells(node['o']) == d.O5 | {q6}
            parent, orientation = node['parent'], node['orientation']
            key = parent, orientation
            routes[orientation] += 1
            table = family.parents[parent]
            mapping, back = d.ALL_MAPS[orientation], d.ALL_BACK[orientation]
            virtual_x6 = d.image(x6, mapping)
            o6 = d.O5 | {q6}
            assert d.max_live(x6, d.O5) <= 3 and d.max_live(x6, o6) <= 3
            assert d.image(o6, mapping) == table.before
            for p in d.BOARD-x6-o6:
                virtual = virtual_x6 | {mapping[p]}
                index = table.index(virtual)
                token = table.tokens[index]
                assert token not in (0, s.sources.WIN)
                targets[key][index] = 1
                if token == s.sources.LATE:
                    label, cq = family.later[parent][index]
                    reply = back[cq]
                    assert reply in d.BOARD-x6-o6-{p}
                    marker = ('late', index)
                    if marker not in used[key]:
                        actual_q, child = response(node, p)
                        assert actual_q == reply and child['mode'] == 'outer_reuse_later'
                        replay_later(child)
                        used[key].add(marker)
                    binding_modes['late_H8'] += 1
                else:
                    assert 1 <= token <= len(replies[parent])
                    reply = back[replies[parent][token-1]]
                    assert reply in d.BOARD-x6-o6-{p}
                    if token not in used[key]:
                        actual_q, child = response(node, p)
                        assert actual_q == reply and child['mode'] == 'handoff'
                        used[key].add(token)
                    binding_modes['direct_H7'] += 1
                bindings += 1
            if ri % 2000 == 0:
                print('ROOTS', ri, 'bindings', bindings, 'actual_calls', sum(actual_calls.values()),
                      'seconds', round(monotonic()-started, 3), flush=True)
                s.v.local_setup.cache_clear()
        assert len(roots) == 13094 and bindings == 1479622
        assert routes == {'G': 6546, 'J': 6433, 'identity': 114, 'XY': 1}
        delayed_modes = Counter()
        for x6, h in sorted(d.all_delayed_domain(), key=lambda item: (tuple(sorted(item[0])), item[1])):
            x7, o6 = x6 | {124}, d.O5 | {h}
            reply, child = s.delayed_start(x6, h, family)
            assert reply in d.BOARD-x7-o6
            assert d.cells(child['x']) == x7 and d.cells(child['o']) == o6 | {reply}
            assert len(child['o']) == 7
            delayed_modes[child['mode']] += 1
            actual_calls[7] += 1
            if child['mode'] == 'outer_reuse_later':
                replay_later(child)
            else:
                assert child['mode'] == 'handoff'
        assert sum(delayed_modes.values()) == 716
        assert all(hashlib.sha256((CASE/name).read_bytes()).hexdigest() == digest
                   for name, digest in family.source_hashes.items())
        assert before == snapshot()
        result = {'complete_reuse_proof': True, 'maximum_round': 8,
                  'complete_opening_strategy': False, 'empty_board_solution_claimed': False,
                  'quiet_early_roots': 13094, 'all_ordered_X7_bindings': bindings,
                  'quiet_routes': dict(routes), 'binding_modes': dict(binding_modes),
                  'broad_geometry': broad_geometry, 'exact_residual_census': residual,
                  'distinct_targets': {name+'_'+orientation: sum(values)
                                       for (name, orientation), values in targets.items()},
                  'allocations_replayed': {name+'_'+orientation: sum(type(t) is int for t in values)
                                           for (name, orientation), values in used.items()},
                  'basis_support_pullbacks': basis, 'literal_actual_certificates': 12,
                  'actual_response_calls_by_round': dict(actual_calls),
                  'actual_early_response_modes': dict(actual_modes),
                  'actual_delayed_start_modes': dict(delayed_modes),
                  'distinct_later_parents_replayed': len(later_seen),
                  'source_coverage_replayed': replay_source,
                  'source_dependency': family.dependency,
                  'source_hashes': family.source_hashes, 'code_hashes': before,
                  'seconds': round(monotonic()-started, 3)}
    if report_path is not None:
        Path(report_path).write_text(json.dumps(result, indent=2)+'\n')
    print(json.dumps({key: value for key, value in result.items()
                     if key not in ('source_hashes', 'code_hashes')}, indent=2), flush=True)
    print('VERIFIED 13,094 quiet early branches and 716 delayed branches; 22 delayed branches are new.', flush=True)
    return result


def main():
    parser = ArgumentParser(description=__doc__)
    parser.add_argument('--replay-source', action='store_true',
                        help='Additionally repeat the complete published prefix source gate.')
    parser.add_argument('--report', type=Path)
    args = parser.parse_args()
    verify(replay_source=args.replay_source, report_path=args.report)


if __name__ == '__main__':
    main()
