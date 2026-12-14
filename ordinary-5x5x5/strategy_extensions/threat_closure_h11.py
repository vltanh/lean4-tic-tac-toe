"""Complete ordinary reset-root continuations at holes11 and51 by O10."""
from functools import cache
from pathlib import Path
import json

if not __debug__:
    raise RuntimeError('Run the independently checked strategy with assertions enabled.')

from threat_closure_corner_family import TwoCornerController
from threat_closure_replay import ROOTS, BOARD, won, check_policy, MERGED_FIXTURE
from clean_forced_companions import domains as clean
from clean_forced_companions.strategy import InnerCollisions
from three_round.verify import check_cert


@cache
def certified_contents(text):
    result = TwoCornerController.from_text(text)
    assert result.hole == 11 and result.holes == (11, 51) and result.corner == 0
    assert result.special_reply == 31
    assert [(len(s.slices), len(s.components)) for s in result.sources] == [(35, 1), (45, 1)]
    assert [{q for q, (kind, _) in s.selected.items() if kind == 'components'}
            for s in result.sources] == [{7}, {106}]
    return result


def controller():
    return certified_contents(Path(__file__).with_suffix('.json').read_text())


def start(h=11):
    return controller().start(h)


def advance(state, xp, family=None):
    return controller().advance(state, xp, family)


BOTH = {
    11: [0, [13250976, 24779799, 27067225, 29383485, 129455]],
    51: [1, [13250976, 24779799, 27067225, 29383485, 129455]],
}
EXCEPTION_X = frozenset((1, 6, 16, 21, 31, 81, 106, 120))
EXCEPTION = [0, [13009312, 8050711, 26805017, 21264157, 114095]]


def verify_source_adapter():
    """Actual source API fixtures use literal certificates, not archive claims."""
    for h, certificate in BOTH.items():
        check_cert(set(ROOTS[h][0] | {31, 93}), set(clean.C | {h}), certificate)
    check_cert(set(MERGED_FIXTURE[0]), set(clean.Q | {11}), MERGED_FIXTURE[1])
    check_cert(set(EXCEPTION_X), set(clean.C | {11, 56}), EXCEPTION)

    class Fixtures:
        def __init__(self):
            self.normal = self
            self.exceptions = self
            self.collisions = InnerCollisions(self)

        def both_certificate(self, h):
            return BOTH[h]

        def primary(self, x, h):
            assert h == 11 and set(x) == MERGED_FIXTURE[0]
            return MERGED_FIXTURE[1]

        def find(self, x, required):
            assert required == 11
            if set(x) == MERGED_FIXTURE[0]:
                return 11, MERGED_FIXTURE[1]
            assert set(x) == EXCEPTION_X
            return 56, EXCEPTION

    family, replies = Fixtures(), 0
    for h in (11, 51):
        _, six = advance(start(h), 31)
        _, seven = advance(six, 93)
        assert seven['kind'] == 'clean_pending'
        for xp in BOARD - set(seven['x']) - set(seven['o']):
            reply, child = advance(seven, xp, family)
            assert reply in BOARD - set(seven['x']) - set(seven['o']) - {xp}
            assert set(child['x']) == set(seven['x']) | {xp}
            assert set(child['o']) == set(seven['o']) | {reply}
            check_policy(child)
            replies += 1
    routes = (
        ((81, 93, 106), (0, 124, 31), 8, 'permanent'),
        ((81, 106, 31), (0, 124, 56), 8, 'permanent'),
        ((81, 106, 93), (0, 124, 31), 8, 'permanent'),
        ((81, 106, 2, 93), (0, 124, 31), 9, 'permanent'),
        ((81, 106, 2, 3), (0, 124, 31, 93), 9, 'OWIN'),
        ((31, 81, 106), (0, 124, 56), 8, 'permanent'),
    )
    for moves, prefix, round_number, kind in routes:
        node, actual = start(11), []
        for xp in moves:
            reply, node = advance(node, xp, family)
            actual.append(reply)
        assert tuple(actual[:len(prefix)]) == prefix and node['kind'] == kind
        assert set(node['x']) == ROOTS[11][0] | set(moves)
        assert len(node['x']) == len(node['o']) == round_number
        if kind == 'permanent':
            check_policy(node)
        else:
            assert won(set(node['o']))
        replies += len(moves) - 2
    assert replies == 230
    return {'fresh_literal_certificates': 4, 'actual_source_replies': replies,
            'complete_route_fixtures': len(routes), 'actual_O_win_routes': 1,
            'exceptional_companion_arrival_orders_checked': 2}


def verify():
    result = controller().verify()
    result['source_adapter'] = verify_source_adapter()
    result['new_certificate_bytes'] = Path(__file__).with_suffix('.json').stat().st_size
    return result


if __name__ == '__main__':
    print(json.dumps(verify(), indent=2))
