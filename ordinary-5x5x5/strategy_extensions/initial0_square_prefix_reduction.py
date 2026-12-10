"""Conditional 228-root prefix from one 6,441-position square source.

This module proves the exact earlier entry and forced-move exchanges. It
keeps the source premise explicit; initial0_square_source supplies and
freshly verifies that premise in its separate complete wrapper.
"""
if not __debug__:
    raise RuntimeError('Run the conditional reduction with assertions enabled.')

from collections import Counter
from itertools import combinations
from math import comb
from pathlib import Path
import argparse
import hashlib
import json
import sys

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
import initial0_prefix_reduction as broad

BOARD, LINES, K = broad.BOARD, broad.LINES, broad.K
PREFIX = frozenset((19, 20, 24, 120))
SQUARE = PREFIX | {124}
BEFORE = K | {0, 100}
O5, C = K | {0}, K | {0, 124}
VARIABLES = BOARD-PREFIX-K-{0, 100, 124}
CANONICAL = frozenset(PREFIX | {a} for a in VARIABLES)
ORIENTATIONS = ('D2', 'D3')
ROOTS = frozenset(broad.image(x, broad.BACK[name])
                  for x in CANONICAL for name in ORIENTATIONS)
MAX_ROUND = 10


def canonical_fifth(value):
    x = broad.cells(value)
    return x in CANONICAL


class MissingSquareSource(NotImplementedError):
    pass


class Family(broad.Family):
    """The complete normal theorem plus one explicit, missing source policy.

    ``square.start(x7)`` must handle EVERY seven-X position containing
    SQUARE and disjoint from BEFORE. It returns a legal O7 and its exact
    actual continuation. ``square.advance(child, xp)`` must answer every
    later legal X move, reaching an actual O win or a permanent certificate
    by O10. Ordinary mode/x/o nodes and valid slice handoffs are required,
    as in initial0_prefix_reduction.Family. No hypothetical O win suffices.

    All 6,441 source positions are nonwinning. Completing selected source
    anchors, the current-four cases, or the quiet forks alone does not meet
    this contract. The default object fails explicitly at source entry;
    initial0_square_source.Family supplies the fully checked source.
    """
    def __init__(self, square=None):
        super().__init__(outer=square)

    def outer_start(self, value):
        x = broad.cells(value)
        assert len(x) == 7 and SQUARE <= x and not x & BEFORE
        assert not broad.geometry.won(x)
        if self.outer is None:
            raise MissingSquareSource(
                'Missing complete source: all 6441 X7 sets containing '
                '{19,20,24,120,124}, O6={0,4,33,62,91,100}.')
        q, child = self.outer.start(x)
        broad._response(x, BEFORE, q, child)
        return q, child

    def bridge_start(self, x):
        raise AssertionError('The square-prefix incidence lemma excludes this collision.')


def canonical_start(value):
    """Play canonical O5=0 in the exact 114-root domain."""
    x = broad.cells(value)
    assert x in CANONICAL
    return 0, broad.node('sixth', x, O5)


def start(value, family=None):
    """Play physical O5=24 or 104, conditional on the square-source contract."""
    x = broad.cells(value)
    assert x in ROOTS
    entries = [(name, broad.image(x, broad.MAPS[name])) for name in ORIENTATIONS
               if broad.image(x, broad.MAPS[name]) in CANONICAL]
    assert len(entries) == 1
    name, canonical = entries[0]
    q, child = canonical_start(canonical)
    reply, actual = broad.BACK[name][q], broad.wrap(child, name)
    assert reply in BOARD-x-K and broad.cells(actual['o']) == K | {reply}
    return reply, actual


def advance(state, xp, family):
    """Consume one physical X move using the proved restricted routing."""
    assert state['mode'] == 'initial0_prefix'
    assert PREFIX <= broad.cells(state['canonical']['x'])
    return broad.advance(state, xp, family)


def verify_geometry():
    """Check the small incidence proof, without claiming source completion."""
    assert broad.B <= PREFIX and BEFORE == broad.OUTER_O and C == broad.normal.C
    assert len(CANONICAL) == 114 and len(ROOTS) == 228
    assert VARIABLES == BOARD-SQUARE-BEFORE
    assert comb(len(VARIABLES), 2) == 6441
    assert not ROOTS & broad.EXCEPTIONS
    physical_base = frozenset((0, 1, 20, 120))
    physical_roots = frozenset(physical_base | {p}
                              for p in BOARD-physical_base-K-{24, 100, 124})
    assert len(physical_roots) == 114
    assert physical_roots == frozenset(broad.image(x, broad.BACK['D2']) for x in CANONICAL)
    xy = tuple(25*(p//5 % 5)+5*(p//25)+p % 5 for p in range(125))
    reflected = frozenset(broad.image(x, xy) for x in physical_roots)
    assert not physical_roots & reflected and ROOTS == physical_roots | reflected
    for name in ORIENTATIONS:
        mapping, back = broad.MAPS[name], broad.BACK[name]
        assert set(mapping) == set(back) == BOARD
        assert all(back[mapping[p]] == p for p in BOARD)
        assert {broad.image(line, mapping) for line in LINES} == set(LINES)
        assert broad.image(K, mapping) == K
    live = tuple(line for line in LINES if not line & O5)
    assert max(len(line & PREFIX) for line in live) == 2
    assert max(len(line & SQUARE) for line in LINES if not line & BEFORE) == 2
    pair_lines = tuple(line for line in live if len(line & PREFIX) == 2)
    expected = frozenset((frozenset((20, 21, 22, 23, 24)),
                          frozenset((20, 45, 70, 95, 120)),
                          frozenset((24, 48, 72, 96, 120))))
    assert frozenset(pair_lines) == expected
    assert all(len(left & right) <= 1 for left, right in combinations(LINES, 2))
    assert all(not ((left-PREFIX) & (right-PREFIX))
               for left, right in combinations(pair_lines, 2))
    assert all(not any((PREFIX-line) <= other for other in live)
               for line in pair_lines)
    # The last two facts give unique fours and the post-block two-mark bound:
    # a four uses both non-PREFIX marks; its two outside PREFIX marks share
    # no live line, and every other line meets the blocked carrier at most once.
    forced = {}
    for line in pair_lines:
        for h in line-PREFIX:
            x = PREFIX | (line-{h})
            assert len(x) == 6 and broad.geometry.holes(x, O5) == {h}
            assert not x & {100, 124} and h not in (100, 124)
            assert all(other & (O5 | {h}) or len(other & x) <= 2 for other in LINES)
            parents = frozenset(x-{p} for p in x-PREFIX)
            assert len(parents) == 2 and parents <= CANONICAL
            forced[x] = h
    assert len(forced) == 9
    # Neither ordinary source can avoid a forced block by winning immediately.
    for before, fixed in ((C, PREFIX), (BEFORE, SQUARE)):
        assert max(len(line & before) for line in LINES if not line & fixed) <= 3
    for x in CANONICAL:
        assert not x & (K | {0, 100, 124}) and broad.quiet(x, K)
        assert max(len(line & x) for line in live) <= 3
    for x, h in forced.items():
        square_entry = x | {124}
        assert SQUARE <= square_entry and not square_entry & BEFORE
        assert broad.geometry.holes(square_entry, BEFORE) == {h}
        assert (O5 | {h}) | {100} == BEFORE | {h}
        assert 100 not in square_entry

    # Deliberately unproved callbacks exercise only transport and move order.
    # They never return a permanent certificate or a completed defense claim.
    class FixtureFamily(Family):
        def __init__(self):
            super().__init__()
            self.calls = Counter()

        def answer(self, label, x, before):
            hs = broad.geometry.holes(x, before)
            assert len(hs) <= 1 and not broad.geometry.won(x)
            q = next(iter(hs)) if hs else min(BOARD-x-before)
            self.calls[label] += 1
            return q, broad.node('unproved_fixture_only', x, before | {q})

        def normal_start(self, x):
            assert PREFIX <= x and len(x) == 7 and not x & C
            return self.answer('normal_start', x, C)

        def normal_blocked(self, x, h):
            assert PREFIX <= x and len(x) == 7 and broad.geometry.holes(x, C) == {h}
            self.calls['normal_blocked'] += 1
            return broad.node('unproved_fixture_only', x, C | {h})

        def outer_start(self, x):
            assert SQUARE <= x and len(x) == 7 and not x & BEFORE
            return self.answer('square_start', x, BEFORE)

    fixture, checked = FixtureFamily(), 0
    for x, h in forced.items():
        for p in x-PREFIX:
            for name in ORIENTATIONS:
                back = broad.BACK[name]
                initial = broad.image(x-{p}, back)
                q5, state = start(initial)
                assert state['orientation'] == name and q5 == back[0]
                q6, sixth = advance(state, back[p], fixture)
                assert q6 == back[h]
                free = BOARD-x-O5-{h}
                probes = (100, 124, min(free-{100, 124}))
                for xp in probes:
                    q7, seventh = advance(sixth, back[xp], fixture)
                    assert q7 == back[100 if xp == 124 else 124]
                    assert broad.cells(seventh['x']) == broad.image(x | {xp}, back)
                    assert broad.cells(seventh['o']) == broad.cells(sixth['o']) | {q7}
                    checked += 1
    for name in ORIENTATIONS:
        back = broad.BACK[name]
        _, state = start(broad.image(PREFIX | {2}, back))
        for xp, next_x in ((5, 6), (124, 5)):
            _, sixth = advance(state, back[xp], fixture)
            _, seventh = advance(sixth, back[next_x], fixture)
            assert PREFIX <= broad.cells(seventh['canonical']['x'])
            checked += 1
    assert checked == 112 and fixture.calls == {
        'normal_start': 2, 'normal_blocked': 72, 'square_start': 38}
    try:
        Family().outer_start(SQUARE | {2, 5})
    except MissingSquareSource:
        pass
    else:
        raise AssertionError('The missing source was silently accepted.')
    forced_histories = sum(len(x-PREFIX) for x in forced)
    early_histories = len(CANONICAL)
    normal_histories = len(CANONICAL)*115-early_histories-forced_histories
    assert (normal_histories, early_histories, forced_histories) == (12978, 114, 18)
    return {
        'conditional_reduction': True, 'square_policy_supplied': False,
        'complete_fifth_roots_claimed': 0,
        'canonical_fifth_roots_if_source_supplied': len(CANONICAL),
        'physical_fifth_roots_if_source_supplied': len(ROOTS),
        'missing_source_positions': comb(len(VARIABLES), 2),
        'source_X_winning_exclusions': 0,
        'pair_carriers': [sorted(line) for line in pair_lines],
        'distinct_forced_X6_states': len(forced),
        'ordered_canonical_forced_X6_histories': forced_histories,
        'canonical_X6_partition': {'normal': normal_histories, 'early124': early_histories,
                                  'forced': forced_histories},
        'generic_collision_states': 0,
        'all_next_X7_choices_safe_by_incidence': True,
        'unproved_callback_adapter_fixtures': checked,
        'fixture_calls': dict(fixture.calls),
        'maximum_round_if_source_supplied': MAX_ROUND,
        'normal_theorem_is_explicit_dependency': 'initial0_normal',
        'source_archives_replayed': False, 'empty_board_solution_claimed': False,
        'Lean_formalization_claimed': False}


def frontier_effect(path):
    """Check how the conditional roots cover a stated published frontier.

    The report's completed-source census is an explicit premise. This small
    check proves inclusion of its missing children, not that prior census.
    """
    raw = path.read_bytes()
    data = json.loads(raw)
    assert data['format'] == 'initial0-residual-reuse-v1'
    rows = data['nearest_frontier']['one']
    assert len(rows) == data['nearest_frontier']['one_missing_child']
    assert len({tuple(row['x4']) for row in rows}) == len(rows)
    matched = []
    for row in rows:
        x = broad.cells(row['x4'])
        assert len(x) == 4 and {1, 120} <= x and not x & K
        assert len(row['missing']) == 1
        p = row['missing'][0]
        assert type(p) is int and p in BOARD-x-K
        if x | {p} in ROOTS:
            matched.append(row)
    return {'prior_census_report': str(path),
            'prior_census_sha256': hashlib.sha256(raw).hexdigest(),
            'prior_fifth_complete': data['fifth']['complete'],
            'prior_fourth_complete': data['fourth']['complete'],
            'reported_single_child_gaps': len(rows),
            'single_child_gaps_closed_if_source_supplied': len(matched),
            'single_child_gaps_outside_this_reduction': len(rows)-len(matched),
            'missing_cells_in_matched_frontier': sorted({r['missing'][0] for r in matched}),
            'prior_census_is_explicit_premise': True}


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--frontier-report', type=Path)
    args = parser.parse_args()
    result = verify_geometry()
    if args.frontier_report is not None:
        result['conditional_frontier_effect'] = frontier_effect(args.frontier_report)
    print(json.dumps(result, indent=2))
