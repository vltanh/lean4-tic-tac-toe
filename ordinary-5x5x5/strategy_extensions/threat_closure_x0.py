"""Complete O7 defenses for X6=0 after the early blocks at 6 and 26.

The proof input has only 38 five-slice allocations. The verifier computes
all local games and a fresh crossing matching for every legal X7, without
loading discovery code or a saved coverage table.
"""
from collections import Counter
from functools import cache
from pathlib import Path
import json

from threat_closure_geometry import BOARD, LINES, O4
from threat_closure_replay import (
    ROOTS, live_bound, won, policy_from_certificate, policy_reply,
    check_policy, actual_policy_result,
)
from opening_transport_double import exchange, LINES as INDEPENDENT_LINES
from three_round.verify import local_setup, check_cert, unique_object
from four_round.verify import covers_twice


SOURCE_X = frozenset({0, 1, 11, 16, 21, 120})
SOURCE_O = frozenset({4, 6, 31, 33, 62, 91})
VARIABLES = tuple(sorted(BOARD - SOURCE_X - SOURCE_O))


@cache
def certified_contents(contents):
    data = json.loads(contents, object_pairs_hook=unique_object)
    assert set(data) == {'format', 'base_x', 'base_o', 'supports'}
    assert data['format'] == 'early-x0-h6-seventh-v1'
    assert all(type(p) is int for field in ('base_x', 'base_o') for p in data[field])
    assert data['base_x'] == sorted(SOURCE_X)
    assert data['base_o'] == sorted(SOURCE_O)
    assert len(data['supports']) == 38
    rows = []
    for raw in data['supports']:
        assert isinstance(raw, list) and len(raw) == 3
        reply, axis, masks = raw
        assert type(reply) is int and reply in BOARD - SOURCE_X - SOURCE_O
        assert type(axis) is int and axis in range(3)
        assert isinstance(masks, list) and len(masks) == 5
        assert all(type(m) is int and 0 <= m < 1 << 25 for m in masks)
        final_o = SOURCE_O | {reply}
        local, crossing = local_setup(final_o, axis, tuple(masks))
        assert not local & (SOURCE_X | final_o)
        rows.append((reply, axis, tuple(masks), local, crossing))
    assert len({row[:3] for row in rows}) == len(rows)

    # Reconstruct the complete one-move domain from literal allocations.
    # The matching is solved at each actual X7, rather than read from data.
    selected = {}
    for xp in VARIABLES:
        x = SOURCE_X | {xp}
        assert not won(x)
        for index, (reply, axis, masks, local, crossing) in enumerate(rows):
            if reply == xp or local & x:
                continue
            free = BOARD - x - SOURCE_O - {reply} - local
            if covers_twice(crossing, free):
                check_cert(set(x), set(SOURCE_O | {reply}), [axis, list(masks)])
                selected[xp] = index
                break
        assert xp in selected, f'Uncovered X7 cell {xp}'
    assert len(selected) == len(VARIABLES) == 113
    assert {p for p, i in selected.items() if rows[i][0] == 100} == {
        30, 35, 40, 50, 60, 61, 63, 70, 80, 88, 89, 90, 94, 95, 101, 121, 124}
    assert {rows[i][0] for i in selected.values()} == {100, 124}
    return tuple(rows), selected


def certificate():
    return certified_contents(Path(__file__).with_suffix('.json').read_text())


def mapping(h):
    assert h in (6, 26)
    return (lambda p: p) if h == 6 else exchange


def initial(h):
    """After the stated O5 block and actual X6=0, reply O6=31."""
    x5, o5, _ = ROOTS[h]
    assert h in (6, 26) and 0 in BOARD - x5 - o5
    x, o = x5 | {0}, o5 | {31}
    assert 31 in BOARD - x - o5 and live_bound(x, o) <= 2
    assert not won(x) and not won(o)
    transform = mapping(h)
    assert {transform(p) for p in x} == SOURCE_X
    assert {transform(p) for p in o} == SOURCE_O
    return 31, {'kind': 'x0_seventh', 'hole': h, 'x': sorted(x), 'o': sorted(o)}


def handoff(h, x7):
    """Return an actual O7 reply and permanent defense, in played coordinates."""
    transform = mapping(h)  # Both maps are involutions.
    x7 = frozenset(x7)
    assert all(type(p) is int and p in BOARD for p in x7)
    source_x = frozenset(transform(p) for p in x7)
    assert len(source_x) == 7 and SOURCE_X <= source_x
    assert not source_x & SOURCE_O and not won(source_x)
    xp, = source_x - SOURCE_X
    rows, selected = certificate()
    reply, axis, masks, _, _ = rows[selected[xp]]
    virtual = policy_from_certificate(source_x, SOURCE_O | {reply},
                                      [axis, list(masks)])
    actual = {'kind': 'permanent', 'x': sorted(x7),
              'o': sorted(transform(p) for p in virtual['o']),
              'components': [[[transform(p) for p in target] for target in group]
                             for group in virtual['components']]}
    check_policy(actual)
    return actual_policy_result(transform(reply), actual)


def advance(state, xp):
    """Play the remaining handoff move, then every ordinary later response."""
    x, o = set(state['x']), set(state['o'])
    assert type(xp) is int and xp in BOARD - x - o
    assert not won(x) and not won(o)
    if state['kind'] == 'permanent':
        return actual_policy_result(*policy_reply(state, xp))
    assert state['kind'] == 'x0_seventh'
    _, expected = initial(state['hole'])
    assert state == expected
    return handoff(state['hole'], x | {xp})


def verify():
    assert {frozenset(l) for l in INDEPENDENT_LINES} == set(LINES)
    assert len(LINES) == 109 and not SOURCE_X & SOURCE_O
    assert len(SOURCE_X) == len(SOURCE_O) == 6
    assert {exchange(p) for p in BOARD} == BOARD
    assert {frozenset(exchange(p) for p in l) for l in LINES} == set(LINES)
    assert {exchange(p) for p in O4} == O4
    assert all(exchange(exchange(p)) == p for p in BOARD)
    rows, selected = certificate()
    replies = Counter()
    fixtures = 0
    for h in (6, 26):
        reply6, state = initial(h)
        assert reply6 == 31 and len(state['x']) == len(state['o']) == 6
        assert live_bound(set(state['x']), set(state['o'])) <= 2
        for xp in BOARD - set(state['x']) - set(state['o']):
            reply, final = advance(state, xp)
            assert reply in BOARD - set(state['x']) - set(state['o']) - {xp}
            assert set(final['x']) == set(state['x']) | {xp}
            assert set(final['o']) == set(state['o']) | {reply}
            assert len(final['x']) == len(final['o']) == 7
            check_policy(final)
            replies[reply] += 1
            # Exercise all later X choices at both the ordinary and the
            # intercepted-corner handoff in each board orientation.
            if xp in {2, 124}:
                for next_x in BOARD - set(final['x']) - set(final['o']):
                    next_o, child = advance(final, next_x)
                    assert next_o in BOARD - set(final['x']) - set(final['o']) - {next_x}
                    check_policy(child)
                    fixtures += 1
    assert sum(replies.values()) == 226 and fixtures == 444
    return {'complete_X6_interception_roots': 2, 'forced_O5_holes': [6, 26],
            'actual_X6': 0, 'actual_O6': 31, 'handoff_by_O7': True,
            'literal_allocations': len(rows), 'source_X7_positions': len(selected),
            'actual_O7_handoffs_checked': sum(replies.values()),
            'later_reply_fixtures': fixtures, 'O7_reply_counts': dict(replies),
            'certificate_bytes': Path(__file__).with_suffix('.json').stat().st_size,
            'large_source_archives_used': False, 'full_reset_roots_claimed': False,
            'empty_board_solution_claimed': False}


if __name__ == '__main__':
    if not __debug__:
        raise SystemExit('Run with Python assertions enabled.')
    print(json.dumps(verify(), indent=2))
