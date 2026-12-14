"""Exact domains for the earlier pair 1,121 continuation."""
from functools import lru_cache

from delayed_counter import domains as d

BOARD, LINES = d.BOARD, d.LINES
A, R, S, Q = d.BASE, d.R, d.S, d.Q
O6 = Q - {S}
O5 = O6 - {91}
DOUBLE_BASE = A | {R, S}


@lru_cache(maxsize=1)
def first_blocks():
    """The 32 six-X sets whose four survives the scheduled O6=91."""
    result = set()
    for e in LINES:
        if e & O6:
            continue
        for h in e - A:
            x = A | (e - {h})
            if len(x) != 6:
                continue
            assert not x & O6 and h not in x | Q | {R}
            assert not x & {R, S}
            key = tuple(sorted(x)), h
            assert key not in result
            result.add(key)
    assert len(result) == 32
    return tuple(sorted(result))


def verify_first_blocks():
    """Check every actual X7 response and its exact public destination."""
    assert O5 == {0, 31, 33, 62, 124}
    assert O6 == {0, 31, 33, 62, 91, 124}
    assert all(e & O5 or len(e & A) <= 1 for e in LINES)
    assert all(e & O6 or len(e & DOUBLE_BASE) <= 1 for e in LINES)
    main, occupied = set(d.roots()), set(d.occupied_roots())
    counts = {'roots': 0, 'x7_replies': 0, 'collision_leaves': 0,
              'main_delayed': 0, 'occupied_endpoint': 0,
              'reflected_occupied_endpoint': 0}
    for row, h in first_blocks():
        x, o = frozenset(row), O5 | {h}
        assert len(x) == len(o) == 6 and not x & o
        assert not d.won(x) and not d.won(o)
        assert d.finishers(x, O5) == d.finishers(x, O6) == {h}
        assert max(len(e & x) for e in LINES if not e & o) <= 2
        counts['roots'] += 1
        for xp in BOARD - x - o:
            xx = x | {xp}
            assert not d.won(xx) and not d.finishers(xx, o)
            counts['x7_replies'] += 1
            if xp == 91:
                counts['collision_leaves'] += 1
                continue
            assert 91 in BOARD - xx - o
            oo = o | {91}
            assert oo == O6 | {h} and len(xx) == len(oo) == 7
            assert not d.won(oo)
            if xp == R:
                assert (tuple(sorted(xx)), h) in occupied
                counts['occupied_endpoint'] += 1
            elif xp == S:
                assert (tuple(sorted(d.image(xx))), d.g(h)) in occupied
                assert d.image(oo) == O6 | {d.g(h)}
                counts['reflected_occupied_endpoint'] += 1
            else:
                assert (tuple(sorted(xx)), h) in main
                counts['main_delayed'] += 1
    assert counts == {'roots': 32, 'x7_replies': 3616,
                      'collision_leaves': 32, 'main_delayed': 3520,
                      'occupied_endpoint': 32,
                      'reflected_occupied_endpoint': 32}
    return counts
