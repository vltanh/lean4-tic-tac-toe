"""Complete roots96/116 using six sparse one-extra-round continuations."""
from functools import cache
from pathlib import Path
import json

if not __debug__:
    raise RuntimeError('Run the independent checker with assertions enabled.')

from threat_closure_corner_family import TwoCornerController
from threat_closure_replay import BOARD, ROOTS, live_bound, check_policy, won

DATA = Path(__file__).with_suffix('.json')


@cache
def certified_contents(contents):
    result = TwoCornerController.from_text(contents)
    assert result.holes == (96, 116) and result.corner == 0
    assert result.special_reply == 93
    early, shared = result.sources
    assert (len(early.slices), len(early.components)) == (35, 2)
    assert not early.continuations
    assert (len(shared.slices), len(shared.components)) == (36, 1)
    assert set(shared.continuations) == {20, 106, 108, 112, 116, 118}
    assert {q for q, (kind, _) in shared.selected.items() if kind == 'components'} == {49, 74, 99}
    for q, (reply, child) in shared.continuations.items():
        assert reply == (46 if q == 20 else 100)
        assert len(child.selected) == 111 and not child.continuations
        assert live_bound(child.x, child.o) <= 2
    return result


def controller():
    return certified_contents(DATA.read_text())


def start(hole=96):
    return controller().start(hole)


def advance(state, xp, family=None):
    return controller().advance(state, xp, family)


def verify():
    c = controller()
    result = c.verify()
    # Every delayed book and its reflected actual interface is replayed,
    # including both orders in which X can take its corner and exceptional q.
    positions = replies = actual_wins = 0
    fixtures = []
    for h in c.holes:
        f = c.mapping(h)
        for q, (setup, source) in c.sources[1].continuations.items():
            nodes = []
            for moves in ((124, f(q)), (f(q), 124)):
                node = start(h)
                for xp in moves:
                    _, node = advance(node, xp)
                assert node['kind'] == 'source_handoff'
                assert set(node['x']) == ROOTS[h][0] | {124, f(q)}
                assert set(node['o']) == ROOTS[h][1] | {0, f(setup)}
                nodes.append(node)
            assert nodes[0] == nodes[1]
            parent = c.materialize(nodes[0])
            assert parent['kind'] == 'one_move_pending'
            assert live_bound(set(parent['x']), set(parent['o'])) <= 2
            first = None
            for xp in sorted(BOARD - set(parent['x']) - set(parent['o'])):
                reply, child = advance(parent, xp)
                assert reply in BOARD - set(parent['x']) - set(parent['o']) - {xp}
                assert set(child['x']) == set(parent['x']) | {xp}
                assert set(child['o']) == set(parent['o']) | {reply}
                assert len(child['x']) == len(child['o']) == 8
                assert child['kind'] in ('permanent', 'OWIN')
                check_policy(child)
                if child['kind'] == 'OWIN':
                    assert won(set(child['o']))
                    actual_wins += 1
                elif first is None:
                    first = child
                positions += 1
            if first is not None:
                fixtures.append(first)
    assert positions == 2 * 6 * 111
    for node in fixtures:
        for xp in sorted(BOARD - set(node['x']) - set(node['o'])):
            reply, child = advance(node, xp)
            assert reply in BOARD - set(node['x']) - set(node['o']) - {xp}
            assert set(child['x']) == set(node['x']) | {xp}
            assert set(child['o']) == set(node['o']) | {reply}
            check_policy(child)
            replies += 1
    result.update({
        'new_certificate_bytes': DATA.stat().st_size,
        'direct_source_slice_allocations': 71,
        'direct_source_component_allocations': 3,
        'complete_extra_round_books': 6,
        'extra_round_slice_allocations': sum(len(s.slices) for _, s in c.sources[1].continuations.values()),
        'extra_round_actual_O8_handoffs': positions,
        'extra_round_actual_O_wins': actual_wins,
        'extra_round_later_policy_replies': replies,
        'extra_round_bound': 'O8',
        'full_root_bound': 'O10',
    })
    return result


if __name__ == '__main__':
    print(json.dumps(verify(), indent=2))
