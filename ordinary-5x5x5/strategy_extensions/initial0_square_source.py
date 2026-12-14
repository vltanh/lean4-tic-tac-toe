"""Fail-closed reader/controller for the complete square source.

The default input is not a completion claim. Family() is exposed only after
fresh local games, all 6,441 fresh position matchings, and both permitted late
books have passed. An incomplete candidate raises UncoveredSource.
"""
if not __debug__:
    raise RuntimeError('Run this source reader with assertions enabled.')

from collections import Counter
from contextlib import contextmanager
from functools import lru_cache
from itertools import combinations, product
from math import comb
from pathlib import Path
import argparse
import hashlib
import json
import sys

HERE = Path(__file__).resolve().parent
CASE = HERE.parent
sys.path[:0] = [str(HERE), str(CASE)]
from three_round import verify as v
from threat_closure_replay import (policy_from_certificate, policy_reply,
    actual_policy_result, check_policy)
import initial0_outer_forced as forced
import initial0_outer_forks as forks
import initial0_square_prefix_reduction as prefix

BOARD, LINES = prefix.BOARD, prefix.LINES
BASE, BEFORE = prefix.SQUARE, prefix.BEFORE
VARIABLES = tuple(sorted(BOARD-BASE-BEFORE))
PAIRS = tuple(combinations(VARIABLES, 2))
FORMAT = 'initial0-square-source-v1'
DATA = HERE/'initial0_square_source.json'
FIFTH_ROOTS = prefix.ROOTS
LATE = {frozenset((72, 96)): 48, frozenset((48, 72)): 96}
NORMAL_MANIFEST = 'ed1af43df0c3807cc919c64e343635f4db9101f2c6ecd91e854dbe1d4a060a32'
NORMAL_REPLAY = '4b3bd0347a11d524b73a2311c5f5ff646552d7324f662041be2b519c0b663b59'


def cells(values, size=None):
    assert isinstance(values, (list, tuple, set, frozenset))
    raw = tuple(values)
    assert all(type(p) is int and p in BOARD for p in raw)
    result = frozenset(raw)
    assert len(result) == len(raw) and (size is None or len(result) == size)
    return result


def reject_constant(value):
    raise ValueError('Nonfinite JSON value: '+value)


def sha(path):
    return hashlib.sha256(Path(path).read_bytes()).hexdigest()


@contextmanager
def exact_games(clear=True):
    """Fresh exact minimax; retain only completed top-level answers."""
    original = v.defender
    raw = getattr(original, 'recursive_solver', original)
    raw.cache_clear()
    if clear:
        v.local_setup.cache_clear()
    completed = {}

    def exact(edges):
        edges = tuple(edges)
        if edges not in completed:
            if len(completed) >= 8192:
                completed.clear()
            # This bounds recursive memoization between different games.
            raw.cache_clear()
            completed[edges] = raw(edges)
            raw.cache_clear()
        return completed[edges]

    exact.recursive_solver = raw
    exact.cache_clear = completed.clear
    v.defender = exact
    try:
        yield
    finally:
        v.defender = original
        raw.cache_clear()


class MissingInput(FileNotFoundError):
    pass


class UncoveredSource(ValueError):
    def __init__(self, missing, direct, allocations):
        self.missing = tuple(tuple(pair) for pair in missing)
        self.direct = direct
        self.allocations = allocations
        super().__init__(f'Incomplete square source: {len(self.missing)} uncovered X7 roots.')


class Family:
    """A complete source object exists only if every legal source root passes.

    Inputs contain original [reply, axis, five masks] rows only. The reader
    derives the entire two-variable domain and chooses fresh matchings. The
    only permitted non-direct entries are the two named, fully replayed
    initial0_outer_forced books. There is no supplied coverage map.
    """
    def __init__(self, path=DATA, *, text=None):
        if text is None:
            path = Path(path)
            if not path.is_file():
                raise MissingInput('No frozen square-source input at '+str(path))
            raw = path.read_bytes()
            self.path = path
        else:
            assert isinstance(text, (str, bytes))
            raw = text.encode() if isinstance(text, str) else text
            self.path = None
        self.input_sha256 = hashlib.sha256(raw).hexdigest()
        self.input_bytes = len(raw)
        data = json.loads(raw, object_pairs_hook=v.unique_object, parse_constant=reject_constant)
        assert isinstance(data, dict) and set(data) == {'format', 'base_x', 'base_o', 'supports'}
        assert data['format'] == FORMAT
        assert data['base_x'] == sorted(BASE) and data['base_o'] == sorted(BEFORE)
        assert isinstance(data['supports'], list) and data['supports']
        with exact_games():
            self._build(data['supports'])
        if self.path is not None:
            assert sha(self.path) == self.input_sha256, 'Input changed during source replay'

    def _build(self, supports):
        assert len(VARIABLES) == 114 and len(PAIRS) == comb(114, 2) == 6441
        assert BASE == forced.BASE == forks.B and BEFORE == forced.BEFORE == forks.BEFORE
        assert LATE == forced.LATE
        assert all(line & BEFORE or len(line & BASE) <= 2 for line in LINES)
        self.rows, prepared = [], []
        for row in supports:
            assert isinstance(row, list) and len(row) == 3
            q, axis, masks = row
            assert type(q) is int and q in BOARD-BASE-BEFORE
            assert type(axis) is int and axis in range(3)
            assert isinstance(masks, list) and len(masks) == 5
            assert all(type(m) is int and 0 <= m < (1 << 25) for m in masks)
            masks = tuple(masks)
            local, cross = v.local_setup(BEFORE | {q}, axis, masks)
            assert not local & (BASE | BEFORE | {q})
            available = BOARD-BASE-BEFORE-{q}-local
            assert v.covers_twice(cross, available), 'Allocation fails before variable deletion'
            self.rows.append((q, axis, masks))
            prepared.append((sum(1 << p for p in local | {q}), cross, available))
        assert len(set(self.rows)) == len(self.rows), 'Duplicate allocation'

        # Replay every late reply before allowing either exact deferred entry.
        forced.read_data.cache_clear()
        self.late_report = forced.verify()
        assert self.late_report['current_four_roots'] == 18
        assert self.late_report['complete_O8_books'] == 2
        assert self.late_report['actual_X8_replies'] == 222
        self.selected, missing = {}, []
        for pair in PAIRS:
            extra = frozenset(pair)
            x = BASE | extra
            assert len(x) == 7 and not prefix.broad.geometry.won(x)
            pair_bits = sum(1 << p for p in pair)
            selected = None
            for index, (forbidden, cross, available) in enumerate(prepared):
                if pair_bits & forbidden:
                    continue
                if v.covers_twice(cross, available-extra):
                    selected = ('direct', index)
                    break
            if selected is None and extra in LATE:
                selected = ('late', LATE[extra])
            if selected is None:
                missing.append(pair)
            else:
                self.selected[pair] = selected
        direct = sum(kind == 'direct' for kind, _ in self.selected.values())
        if missing:
            raise UncoveredSource(missing, direct, len(self.rows))
        assert len(self.selected) == 6441
        self.direct_positions = direct
        self.deferred = tuple(pair for pair, (kind, _) in self.selected.items() if kind == 'late')
        assert {frozenset(pair) for pair in self.deferred} <= set(LATE)
        self.maximum_local_support = max(mask.bit_count() for _, _, masks in self.rows for mask in masks)
        self.used_allocations = len({i for kind, i in self.selected.values() if kind == 'direct'})

    def start(self, value):
        x = cells(value, 7)
        assert BASE <= x and not x & BEFORE and not prefix.broad.geometry.won(x)
        pair = tuple(sorted(x-BASE))
        kind, index = self.selected[pair]
        if kind == 'late':
            q, child = forced.start(x)
            assert q == LATE[frozenset(pair)] == index
            assert child['mode'] == 'initial0_outer_forced'
        else:
            q, axis, masks = self.rows[index]
            certificate = [axis, list(masks)]
            assert q in BOARD-x-BEFORE
            v.check_cert(set(x), set(BEFORE | {q}), certificate)
            child = {'mode': 'handoff', 'x': sorted(x), 'o': sorted(BEFORE | {q}),
                     'certificate': certificate}
        assert cells(child['x']) == x and cells(child['o']) == BEFORE | {q}
        return q, child

    def advance(self, node, xp):
        x, o = cells(node['x']), cells(node['o'])
        assert len(x) == len(o) and not x & o
        assert not prefix.broad.geometry.won(x) and not prefix.broad.geometry.won(o)
        assert type(xp) is int and xp in BOARD-x-o
        if node['mode'] == 'initial0_outer_forced':
            q, child = forced.advance(node, xp)
            assert child['mode'] == 'handoff'
            axis, masks = child['certificate']
            child = {**child, 'certificate': [axis, list(masks)]}
            assert cells(child['x']) == x | {xp} and cells(child['o']) == o | {q}
            return q, child
        if node['mode'] == 'handoff':
            policy = policy_from_certificate(x, o, node['certificate'])
        else:
            assert node['mode'] == 'permanent'
            policy = {'kind': 'permanent', 'x': sorted(x), 'o': sorted(o),
                      'components': node['components']}
            check_policy(policy)
        q, policy = actual_policy_result(*policy_reply(policy, xp))
        child = {k: value for k, value in policy.items() if k != 'kind'}
        child['mode'] = policy['kind']
        assert cells(child['x']) == x | {xp}
        assert cells(child['o']) == o | ({q} if q is not None else set())
        if q is None:
            assert child['mode'] == 'DRAW' and cells(child['x']) | cells(child['o']) == BOARD
        else:
            assert q in BOARD-x-o-{xp}
        if child['mode'] == 'OWIN':
            assert prefix.broad.geometry.won(cells(child['o']))
        return q, child


@lru_cache(maxsize=1)
def default_family():
    return Family()


def start(x7, family=None):
    return (default_family() if family is None else family).start(x7)


def advance(node, xp, family=None):
    return (default_family() if family is None else family).advance(node, xp)


def normal_dependency():
    root = CASE/'initial0_normal'
    assert sha(root/'manifest.json') == NORMAL_MANIFEST
    assert sha(root/'source_replay.json') == NORMAL_REPLAY
    normal = prefix.broad.normal
    manifest, files = normal.sources.checked_files()
    replay = normal.sources.parse_json((root/'source_replay.json').read_bytes())
    assert replay['complete'] and replay['complete_composition'] and replay['source_coverage_replayed']
    assert replay['sources']['fresh_table_hall_and_matchings'] == 13351949
    assert manifest['base_x'] == [19, 24, 120] and manifest['base_o'] == sorted(prefix.C)
    assert manifest['maximum_round'] == 10 and manifest['nonwinning_positions'] == 7160125
    return {'name': 'initial0_normal', 'nonwinning_positions': 7160125,
            'maximum_round': 10, 'manifest_sha256': NORMAL_MANIFEST,
            'prior_full_replay_sha256': NORMAL_REPLAY, 'bound_files': files,
            'source_coverage_replayed_here': False}


class PrefixFamily(prefix.Family):
    """Supply the complete checked square source to the conditional prefix."""
    def __init__(self, square=None):
        square = Family() if square is None else square
        assert isinstance(square, Family) and len(square.selected) == 6441
        self.normal_theorem = normal_dependency()
        super().__init__(square=square)


@lru_cache(maxsize=1)
def default_prefix_family():
    return PrefixFamily()


def fifth(x5, family=None):
    """Give actual O5 in any of the 228 completely supplied physical roots."""
    family = default_prefix_family() if family is None else family
    assert isinstance(family, PrefixFamily)
    assert cells(x5, 5) in FIFTH_ROOTS
    return prefix.start(x5, family)


def advance_fifth(node, xp, family=None):
    family = default_prefix_family() if family is None else family
    assert isinstance(family, PrefixFamily)
    if node['mode'] in ('handoff', 'permanent'):
        return family.outer.advance(node, xp)
    return prefix.advance(node, xp, family)


def fresh_geometry():
    points = tuple(product(range(5), repeat=3))
    lines = set()
    for first, last in combinations(points, 2):
        delta = tuple(b-a for a, b in zip(first, last))
        if any(n not in (-4, 0, 4) for n in delta):
            continue
        step = tuple(n//4 for n in delta)
        lines.add(frozenset(25*(first[0]+t*step[0])+5*(first[1]+t*step[1])
                            +first[2]+t*step[2] for t in range(5)))
    assert len(lines) == 109 and lines == set(LINES) == {frozenset(line) for line in v.LINES}
    incidence = prefix.verify_geometry()
    fork_geometry = forks.classify_geometry()
    assert fork_geometry['square_positions'] == len(PAIRS)
    assert fork_geometry['current_fours'] == 18 and fork_geometry['quiet_fork_positions'] == 4
    return incidence, fork_geometry


def actual_prefix(source):
    """Bind all source handoffs; use incidence for the normal-family quantifier."""
    family = PrefixFamily(square=source)
    first, after124 = {}, {}
    for name in prefix.ORIENTATIONS:
        back = prefix.broad.BACK[name]
        for a in prefix.VARIABLES:
            x5 = prefix.broad.image(prefix.PREFIX | {a}, back)
            q5, node5 = fifth(x5, family)
            assert q5 == back[0] and cells(node5['o']) == prefix.K | {q5}
            q6, node6 = advance_fifth(node5, back[124], family)
            assert q6 == back[100]
            assert cells(node6['x']) == x5 | {back[124]}
            assert cells(node6['o']) == prefix.broad.image(BEFORE, back)
            first[name, a], after124[name, a] = node5, node6
    assert len(first) == len(after124) == 228

    forced_sixth = {}
    for line in LINES:
        if line & prefix.O5 or len(line & prefix.PREFIX) != 2:
            continue
        for h in line-prefix.PREFIX:
            x6 = prefix.PREFIX | (line-{h})
            forced_sixth[tuple(sorted(x6-prefix.PREFIX))] = h
    assert len(forced_sixth) == 9
    needed_source_states = {}
    source_calls = direct_calls = late_calls = late_replies = component_replies = 0
    physical_component_replies = 0
    for name in prefix.ORIENTATIONS:
        back = prefix.broad.BACK[name]
        for a, b in PAIRS:
            q7, child = advance_fifth(after124[name, a], back[b], family)
            x7 = prefix.broad.image(BASE | {a, b}, back)
            o7 = prefix.broad.image(BEFORE, back) | {q7}
            assert cells(child['x']) == x7 and cells(child['o']) == o7
            assert q7 in BOARD-x7-prefix.broad.image(BEFORE, back)
            source_calls += 1
            if (a, b) in forced_sixth:
                needed_source_states[name, (a, b)] = child
            if child['mode'] == 'handoff':
                direct_calls += 1
                if (a, b) == (46, 48):
                    continued = child
                    for _ in range(2):
                        if continued['mode'] in ('OWIN', 'DRAW'):
                            break
                        old_x, old_o = cells(continued['x']), cells(continued['o'])
                        xp = min(BOARD-old_x-old_o)
                        yp, continued = advance_fifth(continued, xp, family)
                        assert yp in BOARD-old_x-old_o-{xp}
                        assert cells(continued['x']) == old_x | {xp}
                        assert cells(continued['o']) == old_o | {yp}
                        if continued['mode'] == 'OWIN':
                            assert prefix.broad.geometry.won(cells(continued['o']))
                        else:
                            assert continued['mode'] == 'permanent'
                        physical_component_replies += 1
            else:
                assert child['mode'] == 'initial0_prefix'
                assert child['canonical']['mode'] == 'delegate'
                assert child['canonical']['source'] == 'outer'
                assert frozenset((a, b)) in LATE
                late_calls += 1
                for xp in sorted(BOARD-x7-o7):
                    q8, leaf = advance_fifth(child, xp, family)
                    assert leaf['mode'] == 'handoff'
                    assert cells(leaf['x']) == x7 | {xp} and cells(leaf['o']) == o7 | {q8}
                    assert len(leaf['o']) == 8
                    late_replies += 1
    assert source_calls == 12882 and direct_calls == 2*source.direct_positions
    assert late_calls == 2*len(source.deferred) and late_replies == 111*late_calls
    assert len(needed_source_states) == 18

    normal_interfaces = normal_next = square_retimings = geometry_bindings = 0
    for pair, h in forced_sixth.items():
        x6 = prefix.PREFIX | set(pair)
        for name in prefix.ORIENTATIONS:
            back = prefix.broad.BACK[name]
            q6, node6 = advance_fifth(first[name, pair[0]], back[pair[1]], family)
            assert q6 == back[h]
            for xp in BOARD-x6-prefix.O5-{h}:
                xx = x6 | {xp}
                assert not prefix.broad.geometry.won(xx)
                geometry_bindings += 1
                if xp == 124:
                    q7, child = advance_fifth(node6, back[xp], family)
                    assert q7 == back[100]
                    assert child == needed_source_states[name, pair]
                    square_retimings += 1
                else:
                    assert prefix.broad.geometry.holes(xx, prefix.C) == {h}
                    assert (prefix.O5 | {h}) | {124} == prefix.C | {h}
                    if xp in (2, 31, 93):
                        q7, child = advance_fifth(node6, back[xp], family)
                        assert q7 == back[124]
                        assert cells(child['x']) == prefix.broad.image(xx, back)
                        assert cells(child['o']) == prefix.broad.image(prefix.C | {h}, back)
                        normal_interfaces += 1
                        if child['mode'] == 'initial0_prefix':
                            next_x = 31 if 31 not in xx else 93
                            assert next_x in BOARD-xx-prefix.C-{h}
                            q8, leaf = advance_fifth(child, back[next_x], family)
                            assert cells(leaf['x']) == prefix.broad.image(xx | {next_x}, back)
                            assert cells(leaf['o']) == cells(child['o']) | {q8}
                            assert len(leaf['o']) <= 10
                            normal_next += 1
    assert geometry_bindings == 2034 and square_retimings == 18 and normal_interfaces == 54

    actual_counter_wins = 0
    for name in prefix.ORIENTATIONS:
        back = prefix.broad.BACK[name]
        _, node6 = advance_fifth(first[name, 2], back[5], family)
        q7, node7 = advance_fifth(node6, back[6], family)
        assert q7 == back[31]
        xp = min(BOARD-cells(node7['x'])-cells(node7['o'])-{back[93]})
        q8, leaf = advance_fifth(node7, xp, family)
        assert q8 == back[93] and leaf['mode'] == 'OWIN'
        assert prefix.broad.geometry.won(cells(leaf['o']))
        actual_counter_wins += 1

    # Exercise the executable permanent policy on every forced/fork direct root.
    probes = set(forced.root_domain()) | {frozenset(pair) for pair in forks.MASKS}
    for extra in probes:
        q7, node7 = source.start(BASE | extra)
        if node7['mode'] != 'handoff':
            continue
        xp = min(BOARD-cells(node7['x'])-cells(node7['o']))
        q8, leaf = source.advance(node7, xp)
        assert q8 in BOARD-cells(node7['x'])-cells(node7['o'])-{xp}
        assert cells(leaf['x']) == cells(node7['x']) | {xp}
        assert cells(leaf['o']) == cells(node7['o']) | {q8}
        if leaf['mode'] == 'OWIN':
            assert prefix.broad.geometry.won(cells(leaf['o']))
        else:
            assert leaf['mode'] == 'permanent'
            check_policy({'kind': 'permanent', 'x': leaf['x'], 'o': leaf['o'],
                          'components': leaf['components']})
        component_replies += 1
    assert component_replies == 22-len(set(source.deferred) & {tuple(sorted(p)) for p in probes})
    isolated_book_returns = 0
    for pair in source.deferred:
        _, node7 = source.start(BASE | set(pair))
        xp = min(BOARD-cells(node7['x'])-cells(node7['o']))
        q, leaf = source.advance(node7, xp)
        saved = [leaf['certificate'][0], list(leaf['certificate'][1])]
        leaf['certificate'][1][0] ^= 1
        again_q, again = source.advance(node7, xp)
        assert again_q == q and again['certificate'] == saved
        isolated_book_returns += 1
    return {'physical_fifth_roots': 228, 'actual_O5_and_early_O6_calls': 228,
            'actual_source_handoffs': source_calls, 'direct_O7_handoffs': direct_calls,
            'deferred_O7_entries': late_calls, 'actual_O8_book_replies': late_replies,
            'early_ordered_X7_histories_bound_by_sets': 25764,
            'forced_X7_geometry_bindings': geometry_bindings,
            'actual_square_retimings': square_retimings,
            'actual_normal_blocked_entries': normal_interfaces,
            'actual_next_normal_replies': normal_next,
            'actual_normal_counter_wins': actual_counter_wins,
            'actual_component_replies': component_replies,
            'actual_physical_component_replies': physical_component_replies,
            'isolated_deferred_certificate_returns': isolated_book_returns,
            'normal_X7_choices_safe_by_incidence': True,
            'maximum_ordinary_round': 10}


def proof_inputs():
    paths = (Path(__file__), HERE/'initial0_square_prefix_reduction.py',
             HERE/'initial0_prefix_reduction.py', HERE/'initial0_outer_forced.py',
             HERE/'initial0_outer_forced.json', HERE/'initial0_outer_forks.py',
             HERE/'threat_closure_replay.py', HERE/'threat_closure_geometry.py',
             CASE/'three_round/verify.py', CASE/'four_round/verify.py')
    return {str(path.relative_to(CASE)): sha(path) for path in paths}


def verify(path=DATA, *, coverage_only=False):
    initial_inputs = proof_inputs()
    geometry, fork_geometry = fresh_geometry()
    source = Family(path)
    source_report = {
        'positions': len(PAIRS), 'direct_O7_positions': source.direct_positions,
        'complete_O8_books': len(source.deferred), 'deferred_extra_pairs': list(source.deferred),
        'current_four_positions': 18, 'quiet_fork_positions': 4,
        'winning_exclusions': 0, 'original_allocations': len(source.rows),
        'used_allocations': source.used_allocations,
        'maximum_local_support': source.maximum_local_support,
        'fresh_selected_position_matchings': source.direct_positions,
        'fresh_late_reply_matchings': source.late_report['actual_X8_replies'],
        'source_bytes': source.input_bytes, 'source_sha256': source.input_sha256,
        'coverage_or_matching_input_used': False, 'maximum_round': 8}
    if coverage_only:
        assert proof_inputs() == initial_inputs
        return {'format': FORMAT, 'complete_source': True, 'complete_prefix': False,
                'source': source_report, 'prefix_not_checked': True,
                'proof_inputs': initial_inputs,
                'empty_board_solution_claimed': False}
    dependency = normal_dependency()
    with exact_games(clear=False):
        actual = actual_prefix(source)
    if source.path is not None:
        assert sha(source.path) == source.input_sha256
    assert proof_inputs() == initial_inputs
    assert sha(HERE/'initial0_outer_forced.json') == source.late_report['input']['sha256']
    assert normal_dependency() == dependency
    return {'format': FORMAT, 'complete_source': True, 'complete_prefix': True,
            'source': source_report, 'actual_prefix': actual,
            'incidence': geometry, 'fork_geometry': fork_geometry,
            'normal_dependency': dependency, 'normal_source_replayed_here': False,
            'conditional_square_source_premise_discharged': True,
            'proof_inputs': initial_inputs,
            'proof_code_sha256': sha(__file__),
            'forced_book_sha256': source.late_report['input']['sha256'],
            'empty_board_solution_claimed': False, 'Lean_formalization_claimed': False}


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--input', type=Path, default=DATA)
    parser.add_argument('--coverage-only', action='store_true')
    parser.add_argument('--report', type=Path)
    args = parser.parse_args()
    try:
        result = verify(args.input, coverage_only=args.coverage_only)
    except (MissingInput, UncoveredSource) as error:
        result = {'format': FORMAT, 'complete_source': False, 'complete_prefix': False,
                  'error': str(error), 'empty_board_solution_claimed': False}
        if isinstance(error, UncoveredSource):
            result.update(uncovered=len(error.missing), first_uncovered=list(error.missing[:20]),
                          direct_positions=error.direct, input_allocations=error.allocations)
        print(json.dumps(result, indent=2))
        raise SystemExit(1)
    if args.report is not None:
        assert args.report.resolve() != args.input.resolve(), 'Report cannot replace proof input'
        args.report.write_text(json.dumps(result, indent=2)+'\n')
    print(json.dumps(result, indent=2))
