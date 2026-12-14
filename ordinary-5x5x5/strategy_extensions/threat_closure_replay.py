"""Forced-reply replay for the 20 Q-compatible noncorner early fours.

The geometric gate checks a conditional route, not all 20 roots. Interceptions
of 0, 124, or 31 before O owns them remain explicit side obligations. The
permanent source is the separately verified normal_universal theorem.
"""
from collections import Counter
from functools import lru_cache
from pathlib import Path
import sys

HERE = Path(__file__).resolve().parent
CASE = HERE.parent
sys.path.insert(0, str(CASE))
sys.path.insert(0, str(HERE))
from four_round.verify import defender, transform
from three_round.verify import check_cert, local_setup
from threat_closure_geometry import BOARD, LINES, B, O4, Q, fixed_stars

B3 = frozenset((1, 93, 120))
CORNERS = frozenset((0, 20, 24, 100, 104, 124))
HOLES = frozenset((6, 11, 16, 21, 26, 51, 76, 101, 45, 70, 95, 48,
                   72, 96, 105, 110, 115, 108, 112, 116))


def won(x):
    return any(line <= x for line in LINES)


def fours(x, o):
    return [(next(iter(line - x)), line) for line in LINES
            if not line & o and len(line & x) == 4]


def live_bound(x, o):
    return max((len(line & x) for line in LINES if not line & o), default=0)


def roots():
    _, stars, crossings = fixed_stars(B, O4)
    assert not crossings
    result = {}
    for line in stars:
        for h in line - B:
            x5, o5 = B | (line - {h}), O4 | {h}
            if h not in CORNERS and not x5 & Q:
                result[h] = (x5, o5, line)
    assert set(result) == HOLES
    return result


ROOTS = roots()


def _mask(points):
    return sum(1 << p for p in points)


def _targets(rows):
    return tuple(sorted({_mask(row) for row in rows}))


def check_policy(state):
    """Recheck the residual disjoint-component defense at actual cells."""
    x, o = set(state['x']), set(state['o'])
    assert not x & o and x | o <= BOARD and not won(x)
    used, targets = set(), []
    for component in state['components']:
        edges = [frozenset(row) for row in component]
        assert all(len(row) == len(edge) for row, edge in zip(component, edges))
        support = set().union(*edges) if edges else set()
        assert support <= BOARD
        assert not support & (x | o | used)
        used |= support
        assert defender(_targets(edges))
        targets.extend(edges)
    assert all(line & o or any(edge <= line for edge in targets) for line in LINES)


def policy_from_certificate(x, o, certificate):
    """Reconstruct local games and a fresh crossing matching, with no saved pairs."""
    x, o = set(x), set(o)
    check_cert(x, o, certificate)
    axis, masks = certificate
    local, crossing = local_setup(frozenset(o), axis, tuple(masks))
    groups = [[] for _ in range(5)]
    for line in LINES:
        if line & o:
            continue
        layers = {transform(p, axis) % 5 for p in line}
        if len(layers) == 1:
            groups[next(iter(layers))].append(sorted(line & local))
    spare = BOARD - x - o - local
    slots = [tuple(sorted(set(line) & spare)) for line in crossing for _ in range(2)]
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
    for i, line in enumerate(crossing):
        pair = sorted((assigned[2 * i], assigned[2 * i + 1]))
        assert len(set(pair)) == 2 and set(pair) <= set(line)
        groups.append([pair])
    state = {'kind': 'permanent', 'x': sorted(x), 'o': sorted(o),
             'components': [sorted({tuple(row) for row in group})
                            for group in groups if group]}
    check_policy(state)
    return state


def policy_reply(state, xp):
    """Play a genuine next X move in a permanent Maker--Breaker defense.

    O wins do not stop this virtual policy. A caller may only claim an O win
    after checking the actual occupied sets. No virtual X win is permitted.
    """
    x, o = set(state['x']), set(state['o'])
    assert xp in BOARD - x - o
    xx = x | {xp}
    assert not won(xx)
    groups = [[set(row) for row in group] for group in state['components']]
    touched = [i for i, group in enumerate(groups)
               if any(xp in edge for edge in group)]
    assert len(touched) <= 1
    reduced = [[edge - {xp} for edge in group] for group in groups]
    free = BOARD - xx - o
    if not free:
        assert not touched
        return None, {'kind': 'DRAW', 'x': sorted(xx), 'o': sorted(o),
                      'components': []}
    if touched:
        group = reduced[touched[0]]
        active = set().union(*group)
        candidates = sorted(active & free)
        yp = next(p for p in candidates
                  if defender(_targets(edge for edge in group if p not in edge)))
    else:
        yp = min(free)
    result = {'kind': 'permanent', 'x': sorted(xx), 'o': sorted(o | {yp}),
              'components': [[sorted(edge) for edge in group if yp not in edge]
                             for group in reduced]}
    check_policy(result)
    return yp, result


@lru_cache(maxsize=1)
def normal_family():
    from normal_universal.strategy import NormalFamily
    return NormalFamily()


def source_policy(x8, h, lookup=None):
    """Invoke the complete source; its reply h is forced by the original four."""
    x8 = frozenset(x8)
    assert len(x8) == 8 and B3 <= x8 and not x8 & Q and not won(x8)
    assert any(hole == h for hole, _ in fours(x8, Q))
    if lookup is None:
        lookup = normal_family().find
    reply, certificate = lookup(x8, required=h)
    assert reply == h
    return policy_from_certificate(x8, Q | {h}, certificate)


class SetupInterception(ValueError):
    """This conditional route needs a separately proved side strategy."""


def start(h):
    x, o, _ = ROOTS[h]
    return {'kind': 'setup0', 'hole': h, 'x': sorted(x), 'o': sorted(o)}


def actual_policy_result(reply, policy):
    """Only actual moves may turn a virtual permanent policy into an O win."""
    if won(set(policy['o'])):
        policy = {**policy, 'kind': 'OWIN'}
    return reply, policy


def advance(state, xp, lookup=None):
    """Run the conditional route and then its actual permanent policy.

    Interceptions are rejected explicitly; they are never treated as losses,
    draws, completed handoffs, or covered branches.
    """
    x, o = set(state['x']), set(state['o'])
    assert xp in BOARD - x - o and not won(x) and not won(o)
    if state['kind'] == 'permanent':
        return actual_policy_result(*policy_reply(state, xp))
    xx = x | {xp}
    assert not won(xx)
    h = state['hole']
    x5, o5, _ = ROOTS[h]
    kind = state['kind']

    def next_state(yp, next_kind, **extra):
        assert yp in BOARD - xx - o
        return yp, {'kind': next_kind, 'hole': h, 'x': sorted(xx),
                    'o': sorted(o | {yp}), **extra}

    if kind == 'setup0':
        if xp in {0, 124, 31}:
            raise SetupInterception(f'X6={xp} needs a side strategy')
        assert live_bound(xx, o) <= 2
        return next_state(0, 'setup124')
    if kind == 'setup124':
        if xp in {124, 31}:
            raise SetupInterception(f'X7={xp} needs a side strategy')
        assert live_bound(xx, o) <= 3
        return next_state(124, 'inspect8')
    if kind == 'inspect8':
        if xp == 31:
            raise SetupInterception('X8=31 needs a side strategy')
        threats = fours(xx, o)
        assert len(threats) <= 1
        if threats:
            k, line = threats[0]
            triple = xx - x5
            assert len(triple) == 3 and triple <= line
            assert 93 not in triple and k != 93
            if k != 31:
                return next_state(k, 'second_block', triple=sorted(triple), second=k)
        assert live_bound(xx, o | {31}) <= 3
        if 93 in xx:
            policy = source_policy(xx, h, lookup)
            assert set(policy['x']) == xx and set(policy['o']) == o | {31}
            return actual_policy_result(31, policy)
        return next_state(31, 'counter1')
    if kind == 'second_block':
        if xp == 31:
            raise SetupInterception('X9=31 after the second block needs a side strategy')
        assert live_bound(xx, o) <= 3
        triple, k = set(state['triple']), state['second']
        e = min(triple)
        if xp == 93:
            policy = source_policy(xx - {e}, h, lookup)
            reply, policy = policy_reply(policy, e)
            assert reply == k
            assert set(policy['x']) == xx and set(policy['o']) == o | {31}
            return actual_policy_result(31, policy)
        return next_state(31, 'counter2', deleted=e, quiet=xp, second=k)
    assert kind in {'counter1', 'counter2'}
    assert 93 not in x | o and live_bound(x, o) <= 3
    if xp != 93:
        assert won(o | {93})
        return next_state(93, 'OWIN')
    if kind == 'counter1':
        q = min(xx - x5 - {93})
        policy = source_policy(xx - {q}, h, lookup)
        reply, policy = policy_reply(policy, q)
    else:
        e, q, k = state['deleted'], state['quiet'], state['second']
        assert len({e, q, 93}) == 3
        policy = source_policy(xx - {e, q}, h, lookup)
        reply, policy = policy_reply(policy, e)
        assert reply == k
        reply, policy = policy_reply(policy, q)
    assert reply in BOARD - xx - o
    assert set(policy['x']) == xx and set(policy['o']) == o | {reply}
    return actual_policy_result(reply, policy)


def verify_geometry():
    counts = Counter()
    for h, (x5, o5, first_line) in ROOTS.items():
        assert len(x5) == len(o5) == 5 and not x5 & o5
        assert first_line - x5 == {h} and not first_line & Q
        assert live_bound(x5, o5) == 1
        middle_o = o5 | {0, 124}
        # This six-mark bound proves every possible one-block source safe.
        assert live_bound(x5 | {93}, middle_o) == 1
        assert max(len(line & (x5 | {93})) for line in LINES
                   if not line & Q and line != first_line) == 1
        counts['roots'] += 1
        for line in LINES:
            if line & middle_o or len(line & x5) != 1:
                continue
            for k in line - x5:
                triple = line - x5 - {k}
                assert len(triple) == 3
                if 31 in triple:
                    continue
                xx = x5 | triple
                assert not won(xx) and fours(xx, middle_o) == [(k, line)]
                assert live_bound(xx, middle_o | {k}) <= 2
                assert 93 not in triple and k != 93
                counts['second_four_sets'] += 1
                counts['merged31' if k == 31 else 'distinct_second_block'] += 1
                # Remove a mark of the new four, preserving the old four.
                e = min(triple)
                source_x = (xx - {e}) | {93}
                assert len(source_x) == 8 and B3 <= source_x
                assert not source_x & Q and not won(source_x)
                assert fours(source_x, Q) == [(h, first_line)]
                assert live_bound(source_x, Q | {h}) <= 3
                if k != 31:
                    assert fours(source_x | {e}, Q | {h}) == [(k, line)]
                    assert live_bound(source_x | {e}, Q | {h, k}) <= 3
    assert counts == {'roots': 20, 'second_four_sets': 862,
                      'merged31': 6, 'distinct_second_block': 856}
    return dict(counts)


FIXTURES = (
    ({1, 11, 16, 21, 57, 93, 120, 121},
     [0, [13022208, 23745557, 10027899, 22043549, 112111]]),
    ({1, 11, 16, 21, 93, 96, 120, 121},
     [0, [30029056, 18666517, 25265019, 21002621, 497142]]),
)
MERGED_FIXTURE = (
    {1, 6, 16, 21, 81, 93, 106, 120},
    [1, [5716416, 21550229, 25789225, 5273437, 244213]],
)


def verify_replay_adapter():
    """Actual independent certificates exercise the postponed virtual turns."""
    policies = [policy_from_certificate(x, Q | {6}, cert) for x, cert in FIXTURES]
    policies.append(policy_from_certificate(MERGED_FIXTURE[0], Q | {11},
                                            MERGED_FIXTURE[1]))
    replies = 0
    for policy in policies:
        for xp in sorted(BOARD - set(policy['x']) - set(policy['o'])):
            reply, child = policy_reply(policy, xp)
            assert reply in BOARD - set(policy['x']) - set(policy['o']) - {xp}
            assert len(child['x']) == len(child['o']) == 9
            replies += 1
    # The source contains three points of the second four, so its next reply
    # is forced regardless of which exact local winning policy is used.
    reply, policy = policy_reply(policies[1], 71)
    assert reply == 46
    for xp in sorted(BOARD - set(policy['x']) - set(policy['o'])):
        reply, child = policy_reply(policy, xp)
        assert reply in BOARD - set(policy['x']) - set(policy['o']) - {xp}
        assert len(child['x']) == len(child['o']) == 10
        replies += 1

    def lookup(x, required):
        for h, (xx, cert) in [(6, f) for f in FIXTURES] + [(11, MERGED_FIXTURE)]:
            if required == h and set(x) == xx:
                return h, cert
        raise AssertionError('Unexpected fixture lookup')

    cases = (
        (6, (57, 121, 2, 93), (0, 124, 31), 9),
        (6, (57, 121, 93), (0, 124, 31), 8),
        (6, (96, 121, 71, 2, 93), (0, 124, 46, 31), 10),
        (6, (96, 121, 71, 93), (0, 124, 46, 31), 9),
        (11, (56, 81, 106, 93), (0, 124, 31), 9),
    )
    for h, moves, expected, round_number in cases:
        state = start(h)
        actual = []
        for xp in moves:
            reply, state = advance(state, xp, lookup)
            actual.append(reply)
        assert tuple(actual[:len(expected)]) == expected
        assert state['kind'] == 'permanent'
        assert len(state['x']) == len(state['o']) == round_number
        assert set(state['x']) == ROOTS[h][0] | set(moves)
        check_policy(state)
    for moves in ((57, 121, 2, 3), (96, 121, 71, 2, 3)):
        state = start(6)
        for xp in moves:
            reply, state = advance(state, xp, lookup)
        assert reply == 93 and state['kind'] == 'OWIN'
        assert won(set(state['o']))
    interceptions = ((0,), (124,), (31,), (57, 124), (57, 31),
                     (57, 121, 31), (96, 121, 71, 31))
    for moves in interceptions:
        state = start(6)
        try:
            for xp in moves:
                _, state = advance(state, xp, lookup)
        except SetupInterception:
            pass
        else:
            raise AssertionError('An uncovered setup interception was accepted')
    return {'fresh_fixture_certificates': 3, 'actual_policy_replies': replies,
            'complete_retimed_routes': len(cases), 'actual_O_wins': 2,
            'explicit_interception_guards': len(interceptions)}


def main():
    assert __debug__, 'Run Python with assertions enabled'
    print('Geometry:', verify_geometry(), flush=True)
    print('Replay adapter:', verify_replay_adapter(), flush=True)
    print('PASS: conditional Q route, including both forced-block timings, '
          'reaches permanent defense or actual O win by O10.', flush=True)
    print('Source dependency: the complete normal_universal theorem. '
          'This command does not replay its full coverage.', flush=True)
    print('OPEN: setup interceptions of 0, 124, or 31; this is not full closure '
          'of the 20 roots or the empty-board game.', flush=True)


if __name__ == '__main__':
    main()
