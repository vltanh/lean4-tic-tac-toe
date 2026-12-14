"""Close all sixteen nonstar fours created by early X6=124 after O5=0.

After the mandatory O6 block, a separately checked one-variable source gives
a permanent defense at O7. Only eight sources are stored; x/y exchange gives
the other eight. Both images are independently reconstructed by the gate.
"""
from collections import Counter
from pathlib import Path
import json
import sys

if not __debug__:
    raise RuntimeError('Run the strategy with assertions enabled.')

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
sys.path.insert(0, str(HERE.parent))
from three_round.verify import unique_object
from threat_closure_geometry import BOARD, LINES
from threat_closure_corner_family import OneVariableSource
from threat_closure_corners import mapped_slice
from threat_closure_replay import (
    won, live_bound, check_policy, policy_reply, actual_policy_result,
)

B = frozenset((1, 120))
O5 = frozenset((0, 4, 33, 62, 91))
CANONICAL = (20, 24, 46, 49, 72, 74, 98, 99)
XY = tuple(25*(p//5 % 5) + 5*(p//25) + p % 5 for p in range(125))
FORMAT = 'early124-nonstar-v1'


def position(values, size):
    raw = tuple(values)
    assert all(type(p) is int and p in BOARD for p in raw)
    answer = frozenset(raw)
    assert len(raw) == len(answer) == size
    return answer


def fours(x, o):
    return [(next(iter(line-x)), line) for line in LINES
            if not line & o and len(line & x) == 4]


def roots():
    """The four unblocked nonstar lines through the intercepted corner."""
    corner_lines = tuple(line for line in LINES
                         if 124 in line and not line & (B | O5))
    assert len(corner_lines) == 4
    result = {}
    for line in corner_lines:
        for h in line-{124}:
            assert h not in result
            result[h] = (B | (line-{h}), O5 | {h}, line)
    assert len(result) == 16
    return result


ROOTS = roots()


def reflected(data):
    slices = []
    for reply, axis, masks in data['slices']:
        aa, mm = mapped_slice([axis, masks], XY)
        slices.append([XY[reply], aa, mm])
    components = [[XY[reply],
                   [[sorted(XY[p] for p in target) for target in group]
                    for group in groups]]
                  for reply, groups in data['components']]
    return {'base_x': sorted(XY[p] for p in data['base_x']),
            'base_o': sorted(XY[p] for p in data['base_o']),
            'slices': slices, 'components': components}


class Family:
    """Read literal supports only; recompute every actual source binding."""
    def __init__(self, text=None):
        if text is None:
            text = (HERE / 'threat_closure_early124_nonstar.json').read_text()
        data = json.loads(text, object_pairs_hook=unique_object)
        assert isinstance(data, dict) and set(data) == {'format', 'sources'}
        assert data['format'] == FORMAT and isinstance(data['sources'], dict)
        assert set(data['sources']) == {str(h) for h in CANONICAL}
        self.raw, self.checked = data['sources'], {}
        for h in CANONICAL:
            source = self.raw[str(h)]
            assert isinstance(source, dict) and set(source) == {
                'base_x', 'base_o', 'slices', 'components'}
            assert source['base_x'] == sorted(ROOTS[h][0])
            assert source['base_o'] == sorted(ROOTS[h][1])

    def source(self, h):
        assert type(h) is int and h in ROOTS
        if h not in self.checked:
            if h in CANONICAL:
                raw = self.raw[str(h)]
            else:
                self.source(XY[h])  # Validate literal types before transporting them.
                raw = reflected(self.raw[str(XY[h])])
            source = OneVariableSource(raw)
            assert source.x == ROOTS[h][0] and source.o == ROOTS[h][1]
            assert not source.continuations
            assert all(kind in ('slice', 'components') for kind, _ in source.selected.values())
            self.checked[h] = source
        return self.checked[h]


def start(x6):
    """At the pending O6 turn, block the unique four and wait for X7."""
    x = position(x6, 6)
    assert B | {124} <= x and not x & O5 and not won(x)
    current = fours(x, O5)
    assert len(current) == 1
    h, line = current[0]
    assert not line & B and h in ROOTS
    assert ROOTS[h] == (x, O5 | {h}, line)
    assert not fours(x-{124}, O5-{0})
    return h, {'kind': 'seventh', 'hole': h, 'x': sorted(x), 'o': sorted(O5 | {h})}


def advance(node, xp, family=None):
    """Consume one legal X move and return exactly one actual O response."""
    x, o = position(node['x'], len(node['x'])), position(node['o'], len(node['o']))
    assert len(x) == len(o) and not x & o and not won(x) and not won(o)
    assert type(xp) is int and xp in BOARD-x-o
    if node['kind'] == 'permanent':
        return actual_policy_result(*policy_reply(node, xp))
    assert node['kind'] == 'seventh'
    h = node['hole']
    assert type(h) is int and h in ROOTS
    assert x == ROOTS[h][0] and o == ROOTS[h][1]
    xx = x | {xp}
    assert not won(xx)
    family = Family() if family is None else family
    reply, child = family.source(h).policy(xx)
    assert reply in BOARD-xx-o
    assert child['x'] == sorted(xx) and child['o'] == sorted(o | {reply})
    assert child['kind'] in ('permanent', 'OWIN')
    if child['kind'] == 'permanent':
        check_policy(child)
    else:
        assert won(set(child['o']))
    return reply, child


def verify():
    """Check complete domain geometry, all source positions, and actual API seams."""
    assert set(XY) == BOARD and all(XY[XY[p]] == p for p in BOARD)
    assert {frozenset(XY[p] for p in line) for line in LINES} == set(LINES)
    assert {XY[p] for p in B} == B and {XY[p] for p in O5} == O5
    assert set(ROOTS) == set(CANONICAL) | {XY[h] for h in CANONICAL}
    assert set(CANONICAL).isdisjoint(XY[h] for h in CANONICAL)
    expected_lines = {
        frozenset((24, 49, 74, 99, 124)), frozenset((104, 109, 114, 119, 124)),
        frozenset((20, 46, 72, 98, 124)), frozenset((100, 106, 112, 118, 124)),
    }
    assert {line for _, _, line in ROOTS.values()} == expected_lines
    assert all(len(line & B) <= 1 for line in LINES)
    assert all(len(a & b) <= 1 for i, a in enumerate(LINES) for b in LINES[i+1:])
    family, counts = Family(), Counter()
    for h, (x, o, line) in sorted(ROOTS.items()):
        assert line-x == {h} and not x & o and len(x) == len(o) == 6
        assert not won(x) and not won(o) and not fours(x-{124}, O5-{0})
        assert fours(x, O5) == [(h, line)]
        # Once h blocks the old line, every surviving line meets it and B at
        # most once. Thus every legal X7 is quiet, independently of the book.
        assert live_bound(x, o) <= 2
        reply, node = start(x)
        assert reply == h and node['x'] == sorted(x) and node['o'] == sorted(o)
        source = family.source(h)
        assert len(source.variables) == len(source.selected) == 113
        for xp in source.variables:
            xx = x | {xp}
            assert not won(xx) and live_bound(xx, o) <= 3
            selected_reply = source.reply(xx)
            assert selected_reply in BOARD-xx-o
            counts['actual_source_positions'] += 1
        if h in CANONICAL:
            counts['canonical_source_positions'] += 113
            counts['slice_allocations'] += len(source.slices)
            counts['literal_cores'] += len(source.components)
        # The constructor already freshly checks all113 source bindings.
        # Exercise the public move API at both ends of each actual domain.
        for xp in (source.variables[0], source.variables[-1]):
            reply, permanent = advance(node, xp, family)
            assert reply == source.reply(x | {xp})
            counts['actual_api_handoffs'] += 1
            if permanent['kind'] == 'OWIN':
                counts['actual_wins'] += 1
                continue
            future = sorted(BOARD-set(permanent['x'])-set(permanent['o']))
            for q in (future[0], future[-1]):
                answer, child = advance(permanent, q, family)
                assert answer in BOARD-set(permanent['x'])-set(permanent['o'])-{q}
                assert set(child['x']) == set(permanent['x']) | {q}
                assert set(child['o']) == set(permanent['o']) | {answer}
                if child['kind'] == 'OWIN':
                    assert won(set(child['o']))
                else:
                    check_policy(child)
                counts['later_api_replies'] += 1
        counts['closed_roots'] += 1
    assert counts['closed_roots'] == 16
    assert counts['canonical_source_positions'] == 904
    assert counts['actual_source_positions'] == 1808
    assert counts['actual_api_handoffs'] == 32 and counts['later_api_replies'] == 64
    return {'theorem': 'all sixteen early-X124 nonstar fours close by O7',
            **dict(counts), 'complete': True}


if __name__ == '__main__':
    print(json.dumps(verify(), indent=2))
