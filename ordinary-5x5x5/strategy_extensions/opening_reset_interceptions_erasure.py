"""Erase a virtual X93 claim and recheck a one-variable prefix family.

This extension reads the same ten original support rows as the frozen
collision package. It derives every accepted mask edit by fresh local-game
and crossing-matching checks. No saved safe-cell or response table is read.
"""
from collections import Counter
from functools import cache
from math import comb
from pathlib import Path
import json

import opening_reset_interceptions as base
from threat_closure_replay import (ROOTS, BOARD, check_policy, policy_reply,
                                  policy_from_certificate, actual_policy_result,
                                  SetupInterception, start)
from three_round.verify import local_setup, check_cert
from four_round.verify import covers_twice, transform


DATA = Path(base.__file__).with_name('opening_reset_interceptions_collision.json')


def swapped_certificate(axis, masks):
    """Transform the literal reserved cells, independently of mask shortcuts."""
    new_axis = 1-axis if axis in (0, 1) else 2
    result = [0]*5
    for p in BOARD:
        old = transform(p, axis)
        if masks[old % 5] >> (old//5) & 1:
            new = transform(base.exchange(p), new_axis)
            result[new % 5] |= 1 << (new//5)
    return new_axis, tuple(result)


@cache
def derive_prefixes(contents):
    """Compute the accepted q values from the actual original support rows."""
    records = base.collision_records(contents)
    accepted = {}
    trials = restored = 0
    for h, axis, original in records:
        fixed = ROOTS[h][0] | {31}
        o = base.C | {h}
        choices = BOARD - fixed - o
        assert len(fixed) == 6 and len(choices) == 112 and 93 in choices
        ghost = transform(93, axis)
        for q in sorted(choices):
            point = transform(q, axis)
            masks = list(original)
            masks[point % 5] &= ~(1 << (point//5))
            for add_93 in (False, True):
                if add_93:
                    if q == 93:
                        continue
                    masks[ghost % 5] |= 1 << (ghost//5)
                trials += 1
                try:
                    local, crossing = local_setup(frozenset(o), axis, tuple(masks))
                except AssertionError:
                    # A failed local game rejects this candidate; it is
                    # never recorded as a covered position.
                    continue
                x = fixed | {q}
                if local & x or not covers_twice(crossing, BOARD-x-o-local):
                    continue
                certificate = (axis, tuple(masks))
                check_cert(set(x), set(o), [axis, list(masks)])
                other_h, other_q = base.exchange(h), base.exchange(q)
                other = swapped_certificate(*certificate)
                other_x = ROOTS[other_h][0] | {31, other_q}
                other_o = base.C | {other_h}
                check_cert(set(other_x), set(other_o), [other[0], list(other[1])])
                assert (h, q) not in accepted and (other_h, other_q) not in accepted
                accepted[h, q] = certificate
                accepted[other_h, other_q] = other
                restored += 2*add_93
                break
    assert len(accepted) == 388
    assert all((h, 93) in accepted for h in ROOTS)
    return accepted, trials, restored


def prefixes():
    return derive_prefixes(DATA.read_text())[0]


def safe_cells(h):
    assert h in ROOTS
    return frozenset(q for root, q in prefixes() if root == h)


def prefix_policy(h, q):
    """Permanent defense at X7=X5+{31,q}, O7=C+{h}."""
    axis, masks = prefixes()[h, q]
    x = ROOTS[h][0] | {31, q}
    o = base.C | {h}
    assert len(x) == len(o) == 7 and not x & o
    return policy_from_certificate(x, o, [axis, list(masks)])


def handoff(h, x8, lookup=None):
    """Use an accepted virtual prefix, or the frozen marker transport."""
    x, o, _ = base.check_x8(h, x8)
    fixed = ROOTS[h][0] | {31}
    extras = x - fixed
    assert len(extras) == 2
    available = extras & safe_cells(h)
    if not available:
        return base.handoff(h, x, lookup)
    q = min(available)
    policy = prefix_policy(h, q)
    last, = extras - {q}
    reply, policy = policy_reply(policy, last)
    assert reply in BOARD-x-o
    assert set(policy['x']) == x and set(policy['o']) == o | {reply}
    return actual_policy_result(reply, policy)


def advance(state, xp, lookup=None):
    x, o = set(state['x']), set(state['o'])
    assert xp in BOARD-x-o
    if state['kind'] == 'inspect8' and 31 in x | {xp}:
        return handoff(state['hole'], x | {xp}, lookup)
    return base.advance(state, xp, lookup)


def verify():
    accepted, trials, restored = derive_prefixes(DATA.read_text())
    by_root = Counter(h for h, _ in accepted)
    erasure_positions = marker_union_positions = checked = 0
    for h in ROOTS:
        fixed = ROOTS[h][0] | {31}
        o = base.C | {h}
        variables = BOARD-fixed-o
        safe = safe_cells(h)
        assert safe <= variables and 93 in safe and len(variables) == 112
        # A two-extra position is covered precisely by this argument when
        # one of its two extras is an accepted virtual seventh X mark.
        erasure_positions += comb(112, 2)-comb(112-len(safe), 2)
        combined = safe | {3, 94}
        assert combined <= variables
        marker_union_positions += comb(112, 2)-comb(112-len(combined), 2)
        # Pick a mark outside both accepted and marker families, so this
        # handoff necessarily uses the particular tested erasure prefix.
        other = min(variables-combined)
        for q in safe:
            policy = prefix_policy(h, q)
            check_policy(policy)
            x8 = fixed | {q, other}
            reply, policy = handoff(h, x8)
            assert reply in BOARD-x8-o
            assert set(policy['x']) == x8 and set(policy['o']) == o | {reply}
            check_policy(policy)
            checked += 1
    assert checked == 388 and erasure_positions == 39004
    assert marker_union_positions == 41380

    # Exercise a plain deletion, a restored93 local mask, and its x/y image
    # with each of the three possible timings of X31.
    timing_cases = 0
    for h, q in ((6, 8), (48, 17), (108, 77)):
        assert q in safe_cells(h) and q not in {3, 94, 93}
        for moves in ((31, q, 2), (q, 31, 2), (q, 2, 31)):
            state = start(h)
            for xp in moves:
                _, state = advance(state, xp)
            assert state['kind'] in {'permanent', 'OWIN'}
            assert set(state['x']) == ROOTS[h][0] | {31, q, 2}
            check_policy(state)
            timing_cases += 1
    assert timing_cases == 9
    try:
        handoff(6, ROOTS[6][0] | {31, 2, 20})
    except SetupInterception:
        pass
    else:
        raise AssertionError('An unproved interception was accepted')
    return {
        'original_support_rows': 10,
        'shared_certificate_bytes': DATA.stat().st_size,
        'candidate_local_edits_checked': trials,
        'independently_checked_X7_prefixes': len(accepted),
        'prefixes_reserving_the_freed93_cell': restored,
        'prefix_counts': dict(sorted(by_root.items())),
        'X8_positions_from_erasure': erasure_positions,
        'X8_positions_including_marker_transport': marker_union_positions,
        'actual_handoffs_checked': checked,
        'new_X31_timing_cases': timing_cases,
        'source_dependency': 'normal_universal only for the additional marker positions',
        'full_X31_family_claimed': False,
        'X9_31_after_second_block_claimed': False,
        'empty_board_solution_claimed': False,
    }


if __name__ == '__main__':
    assert __debug__, 'Run Python with assertions enabled'
    print(json.dumps(verify(), indent=2))
