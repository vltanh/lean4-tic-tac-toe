"""Two one-variable source books close a clean reset root and its x/y image.

Literal slices and disjoint target components are the only proof inputs.
All 113 positions of each source are reconstructed. Arrival-order equality
and a checked board automorphism bind the complete ordinary opening domain.
"""
from collections import Counter
from functools import cache
from math import comb
import json

if not __debug__:
    raise RuntimeError('Run the independently checked strategy with assertions enabled.')

from threat_closure_geometry import BOARD, LINES, O4, point, xyz
from threat_closure_replay import (
    ROOTS, won, live_bound, check_policy, policy_from_certificate,
    policy_reply, actual_policy_result,
)
from clean_forced_companions import domains as clean
from three_round.verify import unique_object, local_setup, check_cert
from four_round.verify import defender, covers_twice


def cells(raw, size=None):
    assert isinstance(raw, list)
    assert all(type(p) is int and p in BOARD for p in raw)
    assert raw == sorted(set(raw)) and (size is None or len(raw) == size)
    return frozenset(raw)


def exchange(p):
    x, y, z = xyz(p)
    return point(y, x, z)


def pair_complement(x, o, groups, crossing):
    """Add a fresh disjoint pair for every line not covered by the literal core."""
    x, o = set(x), set(o)
    used = {p for group in groups for target in group for p in target}
    assert not used & (x | o)
    free = BOARD - x - o - used
    slots = [tuple(sorted(line & free)) for line in crossing for _ in range(2)]
    owner = {}

    def place(slot, seen):
        for p in slots[slot]:
            if p in seen:
                continue
            seen.add(p)
            if p not in owner or place(owner[p], seen):
                owner[p] = slot
                return True
        return False

    assert all(place(slot, set()) for slot in range(len(slots)))
    assigned = {slot: p for p, slot in owner.items()}
    assert len(assigned) == len(slots)
    components = [[list(target) for target in group] for group in groups]
    for i, line in enumerate(crossing):
        pair = sorted((assigned[2 * i], assigned[2 * i + 1]))
        assert len(set(pair)) == 2 and set(pair) <= line
        components.append([pair])
    result = {'kind': 'permanent', 'x': sorted(x), 'o': sorted(o), 'components': components}
    check_policy(result)
    return result


class OneVariableSource:
    """Check every next X move, with at most one fully checked extra round."""
    def __init__(self, data, marks=6):
        assert type(marks) is int and marks in (6, 7)
        keys = {'base_x', 'base_o', 'slices', 'components'}
        assert isinstance(data, dict)
        assert set(data) == keys or (marks == 6 and set(data) == keys | {'continuations'})
        self.marks = marks
        self.x, self.o = cells(data['base_x'], marks), cells(data['base_o'], marks)
        assert not self.x & self.o and not won(self.x) and not won(self.o)
        self.variables = tuple(sorted(BOARD - self.x - self.o))
        assert len(self.variables) == 125 - 2 * marks
        assert isinstance(data['slices'], list) and isinstance(data['components'], list)
        assert data['slices'] or data['components'] or data.get('continuations')
        self.slices, self.components = [], []
        for raw in data['slices']:
            assert isinstance(raw, list) and len(raw) == 3
            reply, axis, masks = raw
            assert type(reply) is int and reply in BOARD - self.x - self.o
            assert type(axis) is int and axis in range(3)
            assert isinstance(masks, list) and len(masks) == 5
            assert all(type(mask) is int and 0 <= mask < 1 << 25 for mask in masks)
            final_o = self.o | {reply}
            local, crossing = local_setup(final_o, axis, tuple(masks))
            assert not local & (self.x | final_o)
            self.slices.append((reply, axis, tuple(masks), local, crossing))
        assert len({row[:3] for row in self.slices}) == len(self.slices)
        for raw in data['components']:
            assert isinstance(raw, list) and len(raw) == 2
            reply, groups = raw
            assert type(reply) is int and reply in BOARD - self.x - self.o
            assert isinstance(groups, list) and groups
            final_o, used, protected, normalized = self.o | {reply}, set(), set(), []
            for group in groups:
                assert isinstance(group, list) and group
                targets = [cells(target) for target in group]
                assert all(len(target) >= 2 for target in targets)
                assert len(set(targets)) == len(targets)
                support = set().union(*targets)
                assert not support & (self.x | final_o | used)
                used |= support
                masks = tuple(sorted(sum(1 << p for p in target) for target in targets))
                assert defender(masks)
                for target in targets:
                    carriers = [line for line in LINES if not line & final_o and target <= line]
                    assert carriers, 'Every literal target must protect a live winning line'
                    protected.update(carriers)
                normalized.append(tuple(tuple(sorted(target)) for target in targets))
            crossing = tuple(line for line in LINES if not line & final_o and line not in protected)
            assert covers_twice(crossing, BOARD - self.x - final_o - used)
            self.components.append((reply, tuple(normalized), frozenset(used), crossing))
        assert len({row[:2] for row in self.components}) == len(self.components)

        self.continuations = {}
        later = data.get('continuations', [])
        assert isinstance(later, list)
        for raw in later:
            assert isinstance(raw, list) and len(raw) == 3
            xp, reply, child_data = raw
            assert type(xp) is int and xp in self.variables and xp not in self.continuations
            assert type(reply) is int and reply in BOARD - self.x - self.o - {xp}
            child = OneVariableSource(child_data, marks=7)
            assert child.x == self.x | {xp} and child.o == self.o | {reply}
            # Every next X move was checked by the child constructor. This
            # incidence bound also proves the setup move is safe directly.
            assert live_bound(child.x, child.o) <= 3
            self.continuations[xp] = (reply, child)

        self.selected = {}
        for xp in self.variables:
            x = self.x | {xp}
            assert not won(x)
            for index, (reply, axis, masks, local, crossing) in enumerate(self.slices):
                if reply == xp or xp in local:
                    continue
                if covers_twice(crossing, BOARD - x - self.o - {reply} - local):
                    check_cert(set(x), set(self.o | {reply}), [axis, list(masks)])
                    self.selected[xp] = ('slice', index)
                    break
            if xp in self.selected:
                continue
            for index, (reply, groups, used, crossing) in enumerate(self.components):
                if reply == xp or xp in used:
                    continue
                if not covers_twice(crossing, BOARD - x - self.o - {reply} - used):
                    continue
                pair_complement(x, self.o | {reply}, groups, crossing)
                self.selected[xp] = ('components', index)
                break
            if xp not in self.selected and xp in self.continuations:
                self.selected[xp] = ('continuation', xp)
            assert xp in self.selected, f'Uncovered source next-X cell {xp}'
        assert len(self.selected) == len(self.variables)
        assert {p for p, (kind, _) in self.selected.items() if kind == 'continuation'} == set(self.continuations)

    def select(self, x7):
        x7 = frozenset(x7)
        assert all(type(p) is int and p in BOARD for p in x7)
        assert len(x7) == self.marks + 1 and self.x <= x7 and not x7 & self.o and not won(x7)
        xp, = x7 - self.x
        return xp, self.selected[xp]

    def reply(self, x7):
        _, (kind, index) = self.select(x7)
        if kind == 'continuation':
            return self.continuations[index][0]
        return (self.slices if kind == 'slice' else self.components)[index][0]

    def policy(self, x7):
        x7 = frozenset(x7)
        _, (kind, index) = self.select(x7)
        if kind == 'continuation':
            reply, child = self.continuations[index]
            assert child.x == x7 and child.o == self.o | {reply}
            return reply, {'kind': 'one_move_pending', 'x': sorted(child.x),
                           'o': sorted(child.o), 'continuation_x': index}
        if kind == 'slice':
            reply, axis, masks, _, _ = self.slices[index]
            policy = policy_from_certificate(x7, self.o | {reply}, [axis, list(masks)])
        else:
            reply, groups, _, crossing = self.components[index]
            policy = pair_complement(x7, self.o | {reply}, groups, crossing)
        return actual_policy_result(reply, policy)


@cache
def default_clean_family():
    from clean_forced_companions.strategy import Family
    return Family()


def adopt_clean(node):
    """Adopt the actual source position without playing another O move."""
    mode = node['mode']
    if mode == 'handoff':
        return policy_from_certificate(node['x'], node['o'], node['certificate'])
    if mode in ('OWIN', 'DRAW'):
        if mode == 'OWIN':
            assert won(set(node['o']))
        return {'kind': mode, 'x': list(node['x']), 'o': list(node['o'])}
    return {'kind': 'clean_running', 'hole': node['hole'],
            'x': list(node['x']), 'o': list(node['o']), 'source': node}


class TwoCornerController:
    """A complete ordinary continuation at one clean hole and its x/y image."""
    @classmethod
    def from_text(cls, text):
        return cls(json.loads(text, object_pairs_hook=unique_object))

    def __init__(self, data):
        assert isinstance(data, dict) and set(data) == {'format', 'hole', 'default_corner', 'sources'}
        assert data['format'] in ('two-corner-reset-v1', 'two-corner-reset-v2')
        self.hole, self.corner = data['hole'], data['default_corner']
        assert type(self.hole) is int and self.hole in ROOTS
        assert type(self.corner) is int and self.corner in (0, 124)
        self.opposite = 124 - self.corner
        self.holes = self.hole, exchange(self.hole)
        assert len(set(self.holes)) == 2 and all(h in ROOTS for h in self.holes)
        assert set(clean.LINES) == set(LINES) and clean.O4 == O4
        assert {exchange(p) for p in BOARD} == BOARD
        assert all(exchange(exchange(p)) == p for p in BOARD)
        assert {frozenset(exchange(p) for p in line) for line in LINES} == set(LINES)
        assert {exchange(p) for p in O4} == O4
        assert isinstance(data['sources'], list) and len(data['sources']) == 2
        self.sources = tuple(OneVariableSource(row) for row in data['sources'])
        if data['format'] == 'two-corner-reset-v1':
            assert all(not source.continuations for source in self.sources)
        x5, o5, _ = ROOTS[self.hole]
        early, opposite = self.sources
        assert early.x == x5 | {self.corner} and o5 < early.o
        self.special_reply, = early.o - o5
        assert self.special_reply in BOARD - early.x - o5
        assert opposite.x == x5 | {self.opposite} and opposite.o == o5 | {self.corner}
        for h in self.holes:
            x, o, _ = ROOTS[h]
            transform = self.mapping(h)
            assert {transform(p) for p in x} == x5
            assert {transform(p) for p in o} == o5
            assert clean.roots()[h]['x5'] == x and clean.C == O4 | {0, 124}
            assert live_bound(x, o) == 1 and not won(x) and not won(o)

    def mapping(self, h):
        assert type(h) is int and h in self.holes
        return (lambda p: p) if h == self.hole else exchange

    def start(self, h):
        self.mapping(h)
        x, o, _ = ROOTS[h]
        return {'kind': 'root', 'hole': h, 'x': sorted(x), 'o': sorted(o)}

    def source_handoff(self, h, which, x7):
        """Return O7 and its checked permanent source; play no hidden move."""
        assert type(which) is int and which in (0, 1)
        transform, source = self.mapping(h), self.sources[which]
        canonical_x = frozenset(transform(p) for p in x7)
        canonical_reply = source.reply(canonical_x)
        reply = transform(canonical_reply)
        o = {transform(p) for p in source.o | {canonical_reply}}
        assert not set(x7) & o and len(x7) == len(o) == 7
        node = {'kind': 'OWIN' if won(o) else 'source_handoff', 'hole': h,
                'source_index': which, 'x': sorted(x7), 'o': sorted(o)}
        return reply, node

    def materialize(self, node):
        """Expand an already-played source handoff without playing O7 again."""
        assert node['kind'] == 'source_handoff'
        h, which = node['hole'], node['source_index']
        assert type(which) is int and which in (0, 1)
        transform, source = self.mapping(h), self.sources[which]
        x = frozenset(transform(p) for p in node['x'])
        reply, canonical = source.policy(x)
        if canonical['kind'] == 'one_move_pending':
            actual = {'kind': 'one_move_pending', 'hole': h, 'source_index': which,
                      'continuation_x': canonical['continuation_x'],
                      'x': sorted(transform(p) for p in canonical['x']),
                      'o': sorted(transform(p) for p in canonical['o'])}
            assert actual['x'] == node['x'] and actual['o'] == node['o']
            assert transform(reply) in set(node['o'])
            return actual
        actual = {'kind': canonical['kind'],
                  'x': sorted(transform(p) for p in canonical['x']),
                  'o': sorted(transform(p) for p in canonical['o']),
                  'components': [[[transform(p) for p in target] for target in group]
                                 for group in canonical['components']]}
        assert actual['x'] == node['x'] and actual['o'] == node['o']
        assert transform(reply) in set(node['o'])
        check_policy(actual)
        return actual

    def advance(self, state, xp, family=None):
        """Consume one actual X move and produce exactly one actual O move."""
        x, o = set(state['x']), set(state['o'])
        assert x | o <= BOARD and not x & o and len(x) == len(o)
        assert type(xp) is int and xp in BOARD - x - o
        assert not won(x) and not won(o)
        kind = state['kind']
        assert kind not in ('OWIN', 'DRAW')
        if kind == 'source_handoff':
            return self.advance(self.materialize(state), xp, family)
        if kind == 'permanent':
            return actual_policy_result(*policy_reply(state, xp))
        h, xx = state['hole'], x | {xp}
        transform = self.mapping(h)
        x5, o5, _ = ROOTS[h]
        assert not won(xx)
        if kind == 'one_move_pending':
            which, q = state['source_index'], state['continuation_x']
            assert type(which) is int and which in (0, 1)
            _, source = self.sources[which].continuations[q]
            assert {transform(p) for p in x} == source.x
            assert {transform(p) for p in o} == source.o
            canonical_reply, policy = source.policy({transform(p) for p in xx})
            reply = transform(canonical_reply)
            actual = {'kind': policy['kind'],
                      'x': sorted(transform(p) for p in policy['x']),
                      'o': sorted(transform(p) for p in policy['o']),
                      'components': [[[transform(p) for p in target] for target in group]
                                     for group in policy['components']]}
            assert reply in BOARD - xx - o
            assert set(actual['x']) == xx and set(actual['o']) == o | {reply}
            check_policy(actual)
            return reply, actual
        if kind == 'root':
            assert state == self.start(h)
            early = xp == self.corner
            reply = transform(self.special_reply) if early else self.corner
            assert reply in BOARD - xx - o
            assert live_bound(xx, o | {reply}) <= 2
            return reply, {'kind': 'intercepted' if early else 'default_corner',
                           'hole': h, 'x': sorted(xx), 'o': sorted(o | {reply})}
        if kind == 'intercepted':
            assert x == x5 | {self.corner} and o == o5 | {transform(self.special_reply)}
            return self.source_handoff(h, 0, xx)
        if kind == 'default_corner':
            assert len(x) == 6 and x5 <= x and self.corner not in x
            assert o == o5 | {self.corner} and live_bound(xx, o) <= 3
            if self.opposite in xx:
                return self.source_handoff(h, 1, xx)
            reply = self.opposite
            source_x, source_o = clean.position(xx, h)
            assert source_x == xx and source_o == o | {reply}
            return reply, {'kind': 'clean_pending', 'hole': h,
                           'x': sorted(xx), 'o': sorted(source_o)}

        from clean_forced_companions.strategy import start as source_start, advance as source_advance
        if family is None:
            family = default_clean_family()
        if kind == 'clean_pending':
            source_x, source_o = clean.position(x, h)
            assert source_x == x and source_o == o
            source = source_start(x, h, family)
            assert set(source['x']) == x and set(source['o']) == o
            if source['mode'] == 'handoff':
                return self.advance(adopt_clean(source), xp, family)
            assert source['mode'] not in ('OWIN', 'DRAW')
        else:
            assert kind == 'clean_running'
            source = state['source']
            assert source['hole'] == h and set(source['x']) == x and set(source['o']) == o
        reply, child = source_advance(source, xp, family)
        assert reply in BOARD - xx - o
        assert set(child['x']) == xx and set(child['o']) == o | {reply}
        return reply, adopt_clean(child)

    def verify(self):
        """Fresh sources, symbolic complete-domain binding, and actual policies."""
        assert __debug__, 'Run with assertions enabled'
        counts, direct, clean_positions = Counter(), Counter(), {}
        fixtures = {}
        for h in self.holes:
            x5, o5, old_line = ROOTS[h]
            transform = self.mapping(h)
            initial = BOARD - x5 - o5
            variables = BOARD - x5 - (clean.C | {h})
            assert len(initial) == 115 and len(variables) == 113
            assert initial == variables | {self.corner, self.opposite}
            assert not variables & {self.corner, self.opposite}
            # Any two distinct variables give exactly the clean source domain.
            # No enumeration of their C(113,2) pairs is needed: the original
            # line has hole h, and every other unblocked line has <=1 fixed X.
            assert old_line - x5 == {h} and not old_line & clean.C
            assert all(line & clean.C or line == old_line or len(line & x5) <= 1
                       for line in LINES)
            sixes = {}
            for x6 in sorted(initial):
                o6, six = self.advance(self.start(h), x6)
                assert o6 in BOARD - x5 - o5 - {x6}
                assert set(six['x']) == x5 | {x6} and set(six['o']) == o5 | {o6}
                assert live_bound(set(six['x']), set(six['o'])) <= 2
                sixes[x6] = six
                counts['X6'] += 1

            def bind_direct(x6, x7, expected_source):
                six = sixes[x6]
                reply, seven = self.advance(six, x7)
                assert reply in BOARD - set(six['x']) - set(six['o']) - {x7}
                assert set(seven['x']) == x5 | {x6, x7}
                assert set(seven['o']) == set(six['o']) | {reply}
                assert len(seven['x']) == len(seven['o']) == 7
                assert seven['kind'] in ('source_handoff', 'OWIN')
                which = seven['source_index']
                assert which == expected_source
                source = self.sources[which]
                canonical_x = frozenset(transform(p) for p in seven['x'])
                _, (support_kind, _) = source.select(canonical_x)
                canonical_reply = source.reply(canonical_x)
                assert {transform(p) for p in seven['o']} == source.o | {canonical_reply}
                assert reply == transform(canonical_reply)
                counts['intercepted_default' if which == 0 else 'shared_opposite'] += 1
                direct[tuple(seven['x']), tuple(seven['o'])] += 1
                fixtures.setdefault((h, which, support_kind), seven)
                return seven

            early_variables = initial - {self.corner, transform(self.special_reply)}
            assert {transform(p) for p in early_variables} == set(self.sources[0].variables)
            assert {transform(p) for p in variables} == set(self.sources[1].variables)
            for xp in sorted(early_variables):
                bind_direct(self.corner, xp, 0)
            for xp in sorted(variables):
                first = bind_direct(self.opposite, xp, 1)
                second = bind_direct(xp, self.opposite, 1)
                assert first == second, 'Both corner arrival orders must have identical states'
            # Exercise the clean branch at every possible noncorner X6. The
            # incidence argument above supplies all its other X7 choices.
            ordered_variables = sorted(variables)
            for i, x6 in enumerate(ordered_variables):
                x7 = ordered_variables[(i + 1) % len(ordered_variables)]
                reply, seven = self.advance(sixes[x6], x7)
                assert reply == self.opposite and seven['kind'] == 'clean_pending'
                assert set(seven['x']) == x5 | {x6, x7}
                assert set(seven['o']) == clean.C | {h}
                clean.position(seven['x'], h)
                counts['clean_route_witnesses'] += 1
            clean_positions[h] = comb(len(variables), 2)
            counts['clean_histories_bound_logically'] += len(variables) * (len(variables) - 1)
        assert counts == {'X6': 230, 'intercepted_default': 226,
                          'shared_opposite': 452, 'clean_route_witnesses': 226,
                          'clean_histories_bound_logically': 25312}
        assert len(direct) == 452 and Counter(direct.values()) == {1: 226, 2: 226}
        # One actual fixture of each used source representation, in each
        # orientation. The other images follow from the checked line bijection.
        policy_replies, actual_wins = 0, 0
        for node in fixtures.values():
            if node['kind'] == 'OWIN':
                assert won(set(node['o']))
                actual_wins += 1
                continue
            materialized = self.materialize(node)
            assert materialized['x'] == node['x'] and materialized['o'] == node['o']
            for xp in BOARD - set(node['x']) - set(node['o']):
                reply, child = self.advance(materialized, xp)
                assert reply in BOARD - set(node['x']) - set(node['o']) - {xp}
                assert set(child['x']) == set(node['x']) | {xp}
                assert set(child['o']) == set(node['o']) | {reply}
                check_policy(child)
                if child['kind'] == 'OWIN':
                    assert won(set(child['o']))
                policy_replies += 1
        return {'complete_reset_roots': list(self.holes), 'handoff_or_actual_win_by': 'O10',
                'counts': dict(counts), 'distinct_direct_positions': len(direct),
                'ordered_X6_X7_histories_covered': 25990,
                'clean_pair_domains_enumerated': False,
                'direct_history_multiplicity': dict(Counter(direct.values())),
                'distinct_clean_source_positions': clean_positions,
                'canonical_sources': [{'positions': len(s.selected), 'slices': len(s.slices),
                                       'components': len(s.components),
                                       'one_move_continuations': len(s.continuations),
                                       'selected_kinds': dict(Counter(k for k, _ in s.selected.values()))}
                                      for s in self.sources],
                'materialized_actual_policy_fixtures': len(fixtures),
                'later_actual_policy_replies': policy_replies,
                'immediate_O_win_fixtures': actual_wins,
                'saved_coverage_or_matching_used': False, 'large_source_archives_loaded': False,
                'prior_complete_source': 'clean_forced_companions',
                'complete_source_gate_replayed': False,
                'empty_board_solution_claimed': False}
