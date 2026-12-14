"""Complete screened inner-body MB sources by transport to normal_companion.

The direct source is a one-round MB policy, not an immediate component
certificate. A delayed source with an already-played forced block adopts
the companion certificate without playing that block a second time.
The complete normal_companion theorem is an explicit prior dependency.
"""
from collections import Counter
from functools import cache
from itertools import combinations
from pathlib import Path
import json
import struct
import sys
import tempfile

if not __debug__:
    raise RuntimeError('Run the source adapter with assertions enabled.')

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
sys.path.insert(0, str(HERE.parent))
from normal_companion import proof as companion
from normal_companion.strategy import CompanionFamily
from opening_transversal_screened import obstruction
from threat_closure_geometry import BOARD, LINES
from threat_closure_corners import mapped_slice
from threat_closure_replay import (
    won, policy_from_certificate, policy_reply, check_policy, actual_policy_result,
)
from three_round.verify import check_cert

OLD_B = frozenset((1, 120))
O4 = frozenset((4, 33, 62, 91))
BASE = frozenset((1, 31, 120))
O7 = frozenset((0, 4, 33, 62, 91, 93, 124))
BODY = frozenset((0, 31, 62, 93, 124))
RANK = (0, 3, 2, 1, 4)
R = tuple(25*RANK[p//25] + 5*RANK[p//5 % 5] + RANK[p % 5] for p in range(125))


def cells(values, size):
    raw = tuple(values)
    assert all(type(p) is int and p in BOARD for p in raw)
    result = frozenset(raw)
    assert len(raw) == len(result) == size
    return result


def mapped(values):
    return frozenset(R[p] for p in values)


def holes(x, o):
    return {next(iter(line-x)) for line in LINES
            if not line & o and len(line & x) == 4}


@cache
def default_family():
    return CompanionFamily()


def start(x7):
    """Adopt a screened virtual X7/O7 source, without making an O move."""
    x = cells(x7, 7)
    assert BASE <= x and not x & O7 and not won(x)
    assert obstruction(x, O7) is None
    return {'kind': 'inner_body_pending', 'x': sorted(x), 'o': sorted(O7)}


def source_handoff(x8, family=None, required=None):
    """Return the source O8 reply and its actual-coordinate MB certificate."""
    x = cells(x8, 8)
    assert BASE <= x and not x & O7 and not won(x)
    current = holes(x, O7)
    assert len(current) <= 1
    assert required is None or (type(required) is int and required in BOARD-x-O7)
    if current:
        forced, = current
        assert required is None or required == forced
        required = forced
    normalized = mapped(x)
    assert companion.B <= normalized and mapped(O7) == companion.O
    assert not companion.v.won(normalized) and len(companion.holes(normalized)) <= 1
    family = default_family() if family is None else family
    q, certificate = family.find(normalized, required=None if required is None else R[required])
    assert type(q) is int and q in BOARD-normalized-companion.O
    reply = R[q]
    assert required is None or reply == required
    certificate = mapped_slice(certificate, R)
    check_cert(set(x), set(O7 | {reply}), certificate)
    return reply, policy_from_certificate(x, O7 | {reply}, certificate)


def mb_reply(node, xp, family=None):
    """One genuine MB turn; virtual O wins never terminate this policy."""
    x, o = cells(node['x'], len(node['x'])), cells(node['o'], len(node['o']))
    assert len(x) == len(o) and not x & o and not won(x)
    assert type(xp) is int and xp in BOARD-x-o
    if node['kind'] == 'permanent':
        check_policy(node)
        return policy_reply(node, xp)
    assert node['kind'] == 'inner_body_pending' and o == O7
    start(x)
    xx = x | {xp}
    # An X win would require a four before xp. Two new fours would require
    # two old triples meeting at the previously free cell xp.
    assert not won(xx) and len(holes(xx, o)) <= 1
    return source_handoff(xx, family)


def advance(node, xp, family=None):
    """The same policy in actual ordinary play, reporting actual O wins."""
    assert not won(set(node['x'])) and not won(set(node['o']))
    return actual_policy_result(*mb_reply(node, xp, family))


def adopt_delayed(x8, h, family=None):
    """Adopt a checked O8=h handoff that is already present in the position.

    The input contains the original four and is four-free after its actual
    block h. Removing h exposes only that four. The returned policy has the
    same X and O sets as the input and plays no additional move.
    """
    x = cells(x8, 8)
    assert BASE <= x and not x & O7 and not won(x)
    assert type(h) is int and h in BOARD-x-O7
    actual_o = O7 | {h}
    assert all(line & actual_o or len(line & x) <= 3 for line in LINES)
    originals = [line for line in LINES if not line & O7 and line-x == {h}]
    assert originals
    line = originals[0]
    fixed = OLD_B | (line-{h})
    assert fixed <= x and len(fixed) in (5, 6)
    extras = len(x-fixed)
    for other in LINES:
        if other == line or other & O4 or h not in other:
            continue
        assert len(other & fixed) + extras <= 3
    assert holes(x, O7) == {h}
    reply, policy = source_handoff(x, family, required=h)
    assert reply == h and set(policy['x']) == x and set(policy['o']) == actual_o
    return policy


def bind_body_endpoint(actual_x, actual_o, pair, *, h=None, family=None):
    """Build the inner ghost31 source of a real body-diagonal counter pair."""
    marks = 6 if h is None else 7
    x, o = cells(actual_x, marks), cells(actual_o, marks)
    pair = cells(pair, 2)
    assert OLD_B <= x and not x & o and not pair & (x | o)
    assert pair in (frozenset((0, 31)), frozenset((31, 124)))
    assert BODY-pair <= o and not won(x) and not won(o)
    mate, = pair-{31}
    if h is None:
        assert o | {mate} == O7
        return start(x | {31})
    assert type(h) is int and h in o-O7 and o | {mate} == O7 | {h}
    return adopt_delayed(x | {31}, h, family)


FIXTURES = (
    (frozenset((1, 2, 3, 5, 6, 32, 93, 120)), 104,
     (0, (6765440, 22758421, 10027899, 20994013, 522592))),
    (frozenset((1, 3, 8, 13, 18, 32, 93, 120)), 23,
     (0, (204480, 21682197, 20545899, 5273437, 114166))),
)


def verify():
    """Verify the domain reduction and API, with the large source explicit."""
    assert set(R) == BOARD and all(R[R[p]] == p for p in BOARD)
    assert {mapped(line) for line in LINES} == set(LINES) == set(companion.LINES)
    assert mapped(BASE) == companion.B and mapped(O7) == companion.O
    assert not won(O7)
    assert all(len(a & b) <= 1 for a, b in combinations(LINES, 2))
    assert all(len(line & OLD_B) <= 1 for line in LINES if not line & O4)
    stars = [line for line in LINES if not line & O4 and line & OLD_B]
    assert all(not ((a-OLD_B) & (b-OLD_B)) for a, b in combinations(stars, 2))

    counts = Counter()
    # Every possible predecessor of either exact source exclusion is caught
    # by the screen. This avoids enumerating the 6,913,340 seven-mark roots.
    winning, doubles = companion.exact_exclusions()
    rejected_parents, quiet_fork_parents = set(), set()
    for x8 in winning | doubles:
        for xp in x8-companion.B:
            x7 = x8-{xp}
            reason = obstruction(x7, companion.O)
            assert reason is not None
            rejected_parents.add(x7)
            if reason['kind'] == 'next_double_four':
                quiet_fork_parents.add(x7)
            actual = mapped(x7)
            assert obstruction(actual, O7) is not None
            counts['excluded_source_predecessor_bindings'] += 1
    assert counts['excluded_source_predecessor_bindings'] == (1164+18)*5 == 5910
    assert len(quiet_fork_parents) == 18
    for x7 in quiet_fork_parents:
        try:
            start(mapped(x7))
        except AssertionError:
            counts['rejected_quiet_fork_API_inputs'] += 1
        else:
            raise AssertionError('A losing source predecessor was accepted.')

    # Through a deleted old block h, every surviving carrier has <=3 X
    # even if all extra marks lie on it. Other carriers stay four-free by
    # the delayed source's stated premise.
    for line in LINES:
        if line & O4:
            continue
        for h in line-OLD_B:
            fixed = OLD_B | (line-{h})
            assert len(fixed) in (5, 6)
            for other in LINES:
                if other == line or other & O4 or h not in other:
                    continue
                assert len(other & fixed) + (8-len(fixed)) <= 3
            counts['delayed_symbolic_frames'] += 1
    assert counts['delayed_symbolic_frames'] == 382

    # Two literal original-mask rows exercise the real source lookup. Their
    # tiny fixture pool is not claimed to prove the complete source theorem.
    with tempfile.TemporaryDirectory(prefix='inner-body-fixture-') as directory:
        path = Path(directory)/'supports.bin'
        records = []
        for x8, reply, (axis, masks) in FIXTURES:
            check_cert(set(x8), set(companion.O | {reply}), [axis, list(masks)])
            records.append(companion.RECORD.pack(reply, axis, *masks))
        path.write_bytes(companion.MAGIC+struct.pack('<Q', len(records))+b''.join(records))
        source = CompanionFamily(path)
        for normalized_x8, _, _ in FIXTURES:
            for last in sorted(normalized_x8-companion.B):
                normalized_x7 = normalized_x8-{last}
                if obstruction(normalized_x7, companion.O) is not None:
                    continue
                x7, xp = mapped(normalized_x7), R[last]
                for mate in (0, 124):
                    pending = bind_body_endpoint(x7-{31}, O7-{mate}, {31, mate})
                    assert pending == start(x7)
                    counts['direct_counter_endpoint_bindings'] += 1
                reply, permanent = mb_reply(pending, xp, source)
                assert set(permanent['x']) == mapped(normalized_x8)
                assert set(permanent['o']) == O7 | {reply}
                check_policy(permanent)
                counts['real_source_replies'] += 1
                if holes(mapped(normalized_x8), O7):
                    counts['forced_source_replies'] += 1
                future = min(BOARD-set(permanent['x'])-set(permanent['o']))
                _, child = mb_reply(permanent, future, source)
                check_policy(child)
                counts['later_MB_replies'] += 1
        normalized_x8, normalized_h, _ = FIXTURES[1]
        x8, h = mapped(normalized_x8), R[normalized_h]
        for mate in (0, 124):
            policy = bind_body_endpoint(x8-{31}, (O7 | {h})-{mate}, {31, mate},
                                        h=h, family=source)
            assert set(policy['x']) == x8 and set(policy['o']) == O7 | {h}
            check_policy(policy)
            counts['delayed_counter_endpoint_adoptions'] += 1
    assert counts['real_source_replies'] == counts['later_MB_replies'] == 8
    assert counts['forced_source_replies'] == 3
    assert counts['direct_counter_endpoint_bindings'] == 16
    assert counts['delayed_counter_endpoint_adoptions'] == 2
    return {'complete_inner_source_transport': True,
            'complete_outer_sources_claimed': False,
            'source_dependency': 'normal_companion:153474966 exact O8 defenses',
            'large_source_replayed_in_this_gate': False,
            'distinct_rejected_source_predecessors': len(rejected_parents),
            'distinct_quiet_fork_predecessors': len(quiet_fork_parents), **dict(counts)}


if __name__ == '__main__':
    print(json.dumps(verify(), indent=2))
