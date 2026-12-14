"""Nine complete quiet fifth-X roots from two literal interception covers.

O5=0.  X6=124 receives a permanent component defense; every other X6 is
answered by O6=124 and the complete normal_six controller.  Unused support
cells and x/y reflection derive all nine roots without new source rows.
"""
from collections import Counter
from functools import cache
from itertools import combinations
from pathlib import Path
import json
import sys

if not __debug__:
    raise RuntimeError('Run the independent checker with assertions enabled.')

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parent))
from opening_transport_double import BOARD, LINES, exchange, local_defense
from threat_closure_replay import (
    check_policy, policy_reply, actual_policy_result, policy_from_certificate,
)
from three_round.verify import unique_object
from normal_six import strategy as normal
from normal_six import domains

B = frozenset((1, 120))
O4 = frozenset((4, 33, 62, 91))
O5 = O4 | {0}
C = O5 | {124}
DATA = Path(__file__).with_suffix('.json')


def cells(raw, size=None):
    values = tuple(raw)
    assert all(type(p) is int and p in BOARD for p in values)
    result = frozenset(values)
    assert len(result) == len(values) and (size is None or len(result) == size)
    return result


def max_live(x, o):
    return max(len(line & x) for line in LINES if not line & o)


class Book:
    def __init__(self, contents):
        data = json.loads(contents, object_pairs_hook=unique_object)
        assert set(data) == {'format', 'covers'}
        assert data['format'] == 'main-fifth-two-literal-covers-v1'
        assert isinstance(data['covers'], list) and len(data['covers']) == 2
        self.covers, self.roots, self.available = [], {}, []
        for index, row in enumerate(data['covers']):
            assert set(row) == {'reply', 'components'} and type(row['reply']) is int
            assert row['reply'] == 20
            o = O5 | {row['reply']}
            assert len(o) == 6 and isinstance(row['components'], list)
            used, groups = set(), []
            for raw_group in row['components']:
                assert isinstance(raw_group, list) and raw_group
                group = [cells(target) for target in raw_group]
                assert all(len(target) >= 2 for target in group)
                assert len(set(group)) == len(group)
                support = set().union(*group)
                assert not support & (used | o)
                used |= support
                targets = [sorted(target) for target in group]
                local_defense(targets)
                groups.append(targets)
            available = BOARD-o-used
            assert B | {124} <= available
            expected = ({1, 19, 31, 41, 43, 120, 124},
                        {1, 41, 81, 93, 120, 124})[index]
            assert available == expected
            self.available.append(available)
            self.covers.append((row['reply'], groups))
            for extra in combinations(sorted(available-B-{124}), 3):
                x5 = B | frozenset(extra)
                if max_live(x5, O4) > 2:
                    continue
                policy = {'kind': 'permanent', 'x': sorted(x5 | {124}),
                          'o': sorted(o), 'components': groups}
                check_policy(policy)
                for flip in (False, True):
                    actual = frozenset(exchange(p) for p in x5) if flip else x5
                    self.roots.setdefault(actual, (index, flip))
        assert len(self.roots) == 9

    def policy(self, x5):
        x5 = cells(x5, 5)
        index, flip = self.roots[x5]
        transform = exchange if flip else lambda p: p
        reply, groups = self.covers[index]
        reply = transform(reply)
        actual = {'kind': 'permanent', 'x': sorted(x5 | {124}),
                  'o': sorted(O5 | {reply}),
                  'components': [[[transform(p) for p in target] for target in group]
                                 for group in groups]}
        check_policy(actual)
        return reply, actual


@cache
def _book(contents):
    return Book(contents)


def book():
    return _book(DATA.read_text())


@cache
def normal_family():
    return normal.Family()


def start(x5):
    """Play O5=0 at one of the nine reconstructed quiet fifth-X roots."""
    x = cells(x5, 5)
    assert x in book().roots and B <= x and not x & O5
    assert max_live(x, O4) <= 2
    return 0, {'kind': 'await_X6', 'x': sorted(x), 'o': sorted(O5)}


def normal_result(reply, node):
    x, o = cells(node['x']), cells(node['o'])
    if node['mode'] == 'handoff':
        policy = policy_from_certificate(x, o, node['certificate'])
        return actual_policy_result(reply, policy)
    if node['mode'] in ('OWIN', 'DRAW'):
        if node['mode'] == 'OWIN':
            assert domains.won(o)
        else:
            assert x | o == BOARD
        return reply, {'kind': node['mode'], 'x': sorted(x), 'o': sorted(o)}
    assert node['mode'] == 'delegated'
    return reply, {'kind': 'normal_source', 'x': sorted(x), 'o': sorted(o),
                   'source': node}


def advance(state, xp, family=None):
    """Continue every actual move; all branches win or become permanent by O10."""
    x, o = cells(state['x']), cells(state['o'])
    assert len(x) == len(o) and not x & o
    assert not domains.won(x) and not domains.won(o)
    assert type(xp) is int and xp in BOARD-x-o
    xx = x | {xp}
    assert not domains.won(xx)
    if state['kind'] == 'permanent':
        return actual_policy_result(*policy_reply(state, xp))
    if state['kind'] == 'await_X6':
        assert x in book().roots and len(x) == 5 and o == O5
        assert max_live(xx, o) <= 3
        if xp == 124:
            reply, child = book().policy(x)
            assert set(child['x']) == xx and set(child['o']) == o | {reply}
            return actual_policy_result(reply, child)
        assert 124 in BOARD-xx-o
        assert B <= xx and not xx & C and len(xx) == 6
        return 124, {'kind': 'normal_wait', 'x': sorted(xx), 'o': sorted(C)}
    if family is None:
        family = normal_family()
    if state['kind'] == 'normal_wait':
        assert len(x) == 6 and B <= x and o == C and max_live(x, o) <= 3
        assert domains.position(xx) == xx
        reply, child = normal.start(xx, family)
    else:
        assert state['kind'] == 'normal_source'
        assert state['source']['x'] == sorted(x) and state['source']['o'] == sorted(o)
        reply, child = normal.advance(state['source'], xp, family)
    assert set(child['x']) == xx and set(child['o']) == o | ({reply} if reply is not None else set())
    return normal_result(reply, child)


def verify():
    source = book()
    assert {exchange(p) for p in BOARD} == BOARD
    assert all(exchange(exchange(p)) == p for p in BOARD)
    assert {frozenset(exchange(p) for p in line) for line in LINES} == set(LINES)
    assert {exchange(p) for p in B} == B and {exchange(p) for p in O5} == O5
    assert exchange(124) == 124 and B == domains.A and C == domains.C
    counts = Counter()
    for x5 in sorted(source.roots, key=lambda x: tuple(sorted(x))):
        assert max_live(x5, O4) <= 2 and 0 not in x5 and 124 not in x5
        reply, initial = start(x5)
        assert reply == 0 and initial['o'] == sorted(O5)
        variables = BOARD-x5-O5
        assert len(variables) == 115
        for xp in sorted(variables):
            reply, child = advance(initial, xp)
            xx, oo = cells(child['x']), cells(child['o'])
            assert xx == x5 | {xp} and oo == O5 | {reply}
            assert reply in BOARD-xx-O5
            counts['X6_branches'] += 1
            if xp != 124:
                assert child['kind'] == 'normal_wait' and oo == C
                # Any one further X mark gives a nonwinning seven-X member
                # of the complete normal_six domain; no pair census needed.
                assert len(xx) == 6 and B <= xx and max_live(xx, C) <= 3
                counts['normal_O6_handoffs'] += 1
            else:
                assert child['kind'] == 'permanent'
                check_policy(child)
                counts['permanent_O6_handoffs'] += 1
                for later in sorted(BOARD-xx-oo):
                    op, response = advance(child, later)
                    rx, ro = cells(response['x']), cells(response['o'])
                    assert op in BOARD-xx-oo-{later}
                    assert rx == xx | {later} and ro == oo | {op}
                    check_policy(response)
                    if response['kind'] == 'OWIN':
                        assert domains.won(ro)
                    counts['later_permanent_replies'] += 1
        counts['complete_fifth_roots'] += 1

    # Execute a genuine normal_six source route, using its public controller.
    # The source theorem covers its other routes; this checks our integration.
    x5 = B | {19, 41, 43}
    _, node = start(x5)
    reply, node = advance(node, 2)
    assert reply == 124 and node['kind'] == 'normal_wait'
    reply, node = advance(node, 5, normal.Family())
    assert reply == 31 and node['kind'] == 'normal_source'
    reply, node = advance(node, 6, normal.Family())
    assert reply == 93 and node['kind'] == 'OWIN' and domains.won(set(node['o']))
    counts['actual_normal_controller_fixture'] += 1
    assert counts == {'X6_branches': 1035, 'normal_O6_handoffs': 1026,
                      'permanent_O6_handoffs': 9, 'later_permanent_replies': 1017,
                      'complete_fifth_roots': 9, 'actual_normal_controller_fixture': 1}
    return {**dict(counts), 'literal_covers': 2,
            'roots': [sorted(x) for x in sorted(source.roots, key=lambda x: tuple(sorted(x)))],
            'certificate_bytes': DATA.stat().st_size,
            'source_dependency': 'normal_six complete ordinary controller',
            'latest_win_or_permanent_handoff': 'O10',
            'saved_coverage_or_matching_used': False,
            'empty_board_solution_claimed': False}


if __name__ == '__main__':
    print(json.dumps(verify(), indent=2))
