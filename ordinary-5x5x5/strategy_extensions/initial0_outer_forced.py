"""Complete ordinary defense of all eighteen fours in the small outer source.

Only the standard-library exact local-game and fresh matching checker is
used.  The discovery optimizer and its planar catalogs are not imported.
"""
if not __debug__:
    raise RuntimeError('This certificate checker requires assertions.')

from functools import lru_cache
from pathlib import Path
from itertools import combinations
import hashlib
import json
import sys

CASE = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(CASE))
from three_round import verify as v
from alternate_corner_prefix import domains as d

HERE = Path(__file__).resolve().parent
BASE = frozenset((19, 20, 24, 120, 124))
BEFORE = frozenset((0, 4, 33, 62, 91, 100))
BOARD, LINES = d.BOARD, d.LINES
LATE = {frozenset((72, 96)): 48, frozenset((48, 72)): 96}
MAX_ROUND = 8


def cells(value):
    assert isinstance(value, (list, tuple, set, frozenset))
    return frozenset(v.cells(list(value)))


def root_domain():
    """Six two-anchor carriers, with three possible four-holes each."""
    carriers = [line for line in LINES if not line & BEFORE and len(line & BASE) == 2]
    assert len(carriers) == 6
    assert all(line & BEFORE or len(line & BASE) <= 2 for line in LINES)
    result = {}
    for line in carriers:
        for h in line-BASE:
            extra = line-BASE-{h}
            assert len(extra) == 2 and extra not in result
            x = BASE | extra
            assert not d.won(x) and d.holes(x, BEFORE) == {h}
            result[extra] = h
    assert len(result) == 18
    return result


def reject_constant(value):
    raise ValueError('Invalid nonfinite JSON value: ' + value)


@lru_cache(maxsize=1)
def read_data():
    raw = (HERE/'initial0_outer_forced.json').read_bytes()
    data = json.loads(raw, object_pairs_hook=v.unique_object, parse_constant=reject_constant)
    assert set(data) == {'format', 'base_x', 'o6', 'maximum_round', 'roots'}
    assert data['format'] == 'initial0-outer-forced-v1'
    assert cells(data['base_x']) == BASE and cells(data['o6']) == BEFORE
    assert type(data['maximum_round']) is int and data['maximum_round'] == MAX_ROUND
    domain, roots = root_domain(), {}
    assert isinstance(data['roots'], list) and len(data['roots']) == len(domain)
    for row in data['roots']:
        extra = cells(row['extra'])
        assert extra in domain and extra not in roots
        assert type(row['reply']) is int and row['reply'] == domain[extra]
        if extra in LATE:
            assert set(row) == {'extra', 'reply', 'allocations', 'bindings'}
            assert row['reply'] == LATE[extra]
            assert isinstance(row['allocations'], list) and row['allocations']
            assert all(set(a) == {'reply', 'certificate'} for a in row['allocations'])
            bindings = v.indexed_book(row['bindings'])
            x, o = BASE | extra, BEFORE | {row['reply']}
            assert set(bindings) == BOARD-x-o and len(bindings) == 111
            assert all(type(t) is int and 0 <= t < len(row['allocations']) for t in bindings.values())
        else:
            assert set(row) == {'extra', 'reply', 'certificate'}
        roots[extra] = row
    assert set(roots) == set(domain)
    return roots, {'bytes': len(raw), 'sha256': hashlib.sha256(raw).hexdigest()}


def position(x7):
    x = cells(x7)
    assert len(x) == 7 and BASE <= x and not x & BEFORE and not d.won(x)
    assert x-BASE in root_domain()
    return x


def handoff(x, o, certificate):
    assert len(x) == len(o) <= MAX_ROUND and not x & o and not d.won(x)
    assert not d.won(o)
    v.check_cert(set(x), set(o), certificate)
    return {'mode': 'handoff', 'x': sorted(x), 'o': sorted(o), 'certificate': certificate}


def start(x7):
    """Give the forced O7 and a complete continuation at these exact sets."""
    x = position(x7)
    roots, _ = read_data()
    row = roots[x-BASE]
    h = row['reply']
    assert h in BOARD-x-BEFORE and d.holes(x, BEFORE) == {h}
    o = BEFORE | {h}
    if x-BASE not in LATE:
        return h, handoff(x, o, row['certificate'])
    return h, {'mode': 'initial0_outer_forced', 'x': sorted(x), 'o': sorted(o),
               'extra': sorted(x-BASE)}


def advance(state, xp):
    """Handle every X8 move in either deferred root; establish defense at O8."""
    assert state['mode'] == 'initial0_outer_forced'
    x, o, extra = cells(state['x']), cells(state['o']), cells(state['extra'])
    assert extra in LATE and x == BASE | extra and o == BEFORE | {LATE[extra]}
    assert type(xp) is int and xp in BOARD-x-o
    xx = x | {xp}
    assert not d.won(xx)
    roots, _ = read_data()
    row = roots[extra]
    allocation = row['allocations'][row['bindings'][str(xp)]]
    q = allocation['reply']
    assert type(q) is int and q == (98 if xp == 46 else 46)
    assert q in BOARD-xx-o
    return q, handoff(xx, o | {q}, allocation['certificate'])


def verify():
    assert len(LINES) == 109 and set(LINES) == {frozenset(line) for line in v.LINES}
    assert all(len(e & f) <= 1 for e, f in combinations(LINES, 2))
    roots, binding = read_data()
    direct = delayed = actual = local = second_four = 0
    for extra, h in root_domain().items():
        x = BASE | extra
        # All source fours arise on the six sides/diagonals of one face.
        assert max(len(line & x) for line in LINES if not line & (BEFORE | {h})) <= 3
        reply, state = start(x)
        assert reply == h and cells(state['x']) == x and cells(state['o']) == BEFORE | {h}
        if extra not in LATE:
            assert state['mode'] == 'handoff'
            direct += 1
            local += 1
            continue
        delayed += 1
        o = BEFORE | {h}
        triples = [line for line in LINES if not line & o and len(line & x) == 3]
        assert triples == [frozenset((20, 46, 72, 98, 124))]
        used = set()
        for xp in sorted(BOARD-x-o):
            xx = x | {xp}
            assert not d.won(xx)
            hs = d.holes(xx, o)
            assert hs == ({98} if xp == 46 else {46} if xp == 98 else set())
            second_four += bool(hs)
            q, child = advance(state, xp)
            assert cells(child['x']) == xx and cells(child['o']) == o | {q}
            assert child['mode'] == 'handoff'
            used.add(roots[extra]['bindings'][str(xp)])
            actual += 1
        assert used == set(range(len(roots[extra]['allocations'])))
        local += len(used)
    assert (direct, delayed, actual, second_four) == (16, 2, 222, 4)
    assert local == 123
    return {'complete_stated_source': True, 'current_four_roots': 18,
            'direct_O7_roots': direct, 'complete_O8_books': delayed,
            'actual_X8_replies': actual, 'later_forced_blocks': second_four,
            'literal_allocations': local, 'maximum_round': MAX_ROUND,
            'input': binding, 'fresh_local_games_and_cross_matchings': True,
            'broader_quiet_outer_source_complete': False,
            'empty_board_solution_claimed': False, 'lean_kernel_theorem': False}


if __name__ == '__main__':
    print(json.dumps(verify(), indent=2))
