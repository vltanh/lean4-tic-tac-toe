"""All six quiet forks in the four-fixed-X outer source.

A two-carrier incidence argument gives the exact domain.  Every listed
root has a literal permanent defense, checked with fresh local games and
crossing matching.  This is not a complete outer source or empty-board proof.
"""
if not __debug__:
    raise RuntimeError('Run the six-fork proof with assertions enabled.')

from functools import lru_cache
from itertools import combinations
from pathlib import Path
import hashlib
import json
import sys

HERE = Path(__file__).resolve().parent
CASE = HERE.parent
sys.path[:0] = [str(HERE), str(CASE)]
from three_round.verify import unique_object
from threat_closure_geometry import BOARD, LINES
from threat_closure_replay import (actual_policy_result, check_policy,
    policy_from_certificate, policy_reply, won)

FORMAT = 'initial0-outer-six-forks-v1'
DATA = HERE/'initial0_outer_six_forks.json'
BASE = frozenset((19, 24, 120, 124))
BEFORE = frozenset((0, 4, 33, 62, 91, 100))
FACE = frozenset(p for p in BOARD if p//5 % 5 == 4)
PIVOT = 72
DIAGONALS = frozenset((frozenset((24, 48, 72, 96, 120)),
                       frozenset((20, 46, 72, 98, 124))))


def cells(value, size=None):
    assert isinstance(value, (list, tuple, set, frozenset))
    raw = tuple(value)
    assert all(type(p) is int and p in BOARD for p in raw)
    result = frozenset(raw)
    assert len(raw) == len(result) and (size is None or len(result) == size)
    return result


def four_holes(x, o):
    return {next(iter(line-x)) for line in LINES
            if not line & o and len(line & x) == 4}


def fork_sites(x, o):
    triples = [line for line in LINES if not line & o and len(line & x) == 3]
    return set().union(*(left & right - x - o
                         for left, right in combinations(triples, 2)))


def root_domain():
    """Derive the six roots without enumerating all three-variable positions.

    At a free crossing the two variable-X subsets are disjoint.  Making
    both carriers triples with three new X marks requires their fixed-X
    occupancies to sum to at least three.  Only the stated diagonal pair
    meets this necessary condition at a free point.
    """
    live = tuple(line for line in LINES if not line & BEFORE)
    assert max(len(line & BASE) for line in live) == 2
    rich = tuple(line for line in live if len(line & BASE) == 2)
    assert len(rich) == 3 and all(line <= FACE for line in rich)
    critical = [(left, right, left & right - BASE - BEFORE)
                for left, right in combinations(live, 2)
                if left & right - BASE - BEFORE
                and len(left & BASE) + len(right & BASE) >= 3]
    assert len(critical) == 1
    left, right, meet = critical[0]
    assert meet == {PIVOT} and {left, right} == DIAGONALS
    result = {frozenset((p, *pair)) for p in (48, 96)
              for pair in combinations((20, 46, 98), 2)}
    assert len(result) == 6
    for extra in result:
        x = BASE | extra
        assert len(x) == 7 and not x & BEFORE and not won(x)
        assert not four_holes(x, BEFORE) and fork_sites(x, BEFORE) == {PIVOT}
    return result


def reject_constant(value):
    raise ValueError('Invalid nonfinite JSON number: '+value)


@lru_cache(maxsize=1)
def read_data():
    raw = DATA.read_bytes()
    data = json.loads(raw, object_pairs_hook=unique_object,
                      parse_constant=reject_constant)
    assert isinstance(data, dict) and set(data) == {
        'format', 'base_x', 'base_o', 'roots'}
    assert data['format'] == FORMAT
    assert cells(data['base_x'], 4) == BASE and cells(data['base_o'], 6) == BEFORE
    assert isinstance(data['roots'], list) and len(data['roots']) == 6
    roots = {}
    for row in data['roots']:
        assert isinstance(row, dict) and set(row) == {'extra', 'reply', 'certificate'}
        extra = cells(row['extra'], 3)
        assert extra not in roots and type(row['reply']) is int and row['reply'] == PIVOT
        certificate = row['certificate']
        assert isinstance(certificate, list) and len(certificate) == 2
        axis, masks = certificate
        assert type(axis) is int and axis in range(3)
        assert isinstance(masks, list) and len(masks) == 5
        assert all(type(mask) is int and 0 <= mask < 1 << 25 for mask in masks)
        roots[extra] = certificate
    assert set(roots) == root_domain()
    return roots, {'bytes': len(raw), 'sha256': hashlib.sha256(raw).hexdigest()}


def start(x7):
    """Play the actual O7=72 and reconstruct its permanent component policy."""
    x = cells(x7, 7)
    roots, _ = read_data()
    assert BASE <= x and not x & BEFORE and x-BASE in roots
    assert PIVOT in BOARD-x-BEFORE and not won(x)
    policy = policy_from_certificate(x, BEFORE | {PIVOT}, roots[x-BASE])
    return actual_policy_result(PIVOT, policy)


def advance(state, xp):
    """Continue the actual game until a genuine O win or a full-board draw."""
    assert state['kind'] == 'permanent'
    x, o = cells(state['x']), cells(state['o'])
    assert len(x) == len(o) and not x & o and not won(x) and not won(o)
    assert type(xp) is int and xp in BOARD-x-o
    return actual_policy_result(*policy_reply(state, xp))


def verify():
    roots, metadata = read_data()
    next_replies = 0
    for extra in sorted(roots, key=lambda row: tuple(sorted(row))):
        x = BASE | extra
        q, policy = start(x)
        assert q == PIVOT and cells(policy['x']) == x
        assert cells(policy['o']) == BEFORE | {PIVOT}
        assert policy['kind'] == 'permanent'
        check_policy(policy)
        for xp in BOARD-x-BEFORE-{PIVOT}:
            reply, child = advance(policy, xp)
            assert reply in BOARD-x-BEFORE-{PIVOT, xp}
            assert cells(child['x']) == x | {xp}
            assert cells(child['o']) == BEFORE | {PIVOT, reply}
            assert not won(cells(child['x']))
            if child['kind'] == 'OWIN':
                assert won(cells(child['o']))
            else:
                assert child['kind'] == 'permanent'
                check_policy(child)
            next_replies += 1
    maximum = max(mask.bit_count() for certificate in roots.values()
                  for mask in certificate[1])
    assert next_replies == 666 and maximum == 13
    return {'critical_carrier_pairs': 1, 'complete_quiet_fork_roots': 6,
            'actual_next_X_replies': next_replies, 'maximum_local_support': maximum,
            'permanent_handoff_round': 7, 'data': metadata,
            'full_outer_source_complete': False, 'empty_board_game_solved': False,
            'external_archives_or_discovery_coverage_read': False}


if __name__ == '__main__':
    print(json.dumps(verify(), sort_keys=True))
