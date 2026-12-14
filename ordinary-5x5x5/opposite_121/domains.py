"""The opposite-corner ordinary position and its two exact H7 domains."""
from three_round.verify import BOARD, won

BASE = frozenset({0, 1, 121, 124})
O4 = frozenset({4, 31, 62, 120})
FRAMES = {
    'endpoint33': (BASE | {33}, O4 | {20, 91}, 2),
    'endpoint91': (BASE | {91}, O4 | {20, 33}, 2),
}


def motion(kind, p):
    assert kind in (0, 1) and type(p) is int and p in BOARD
    x, y, z = p // 25, p // 5 % 5, p % 5
    return 25 * y + 5 * x + z if kind else p


def image(kind, cells):
    return frozenset(motion(kind, p) for p in cells)


def five_choice(x):
    x = frozenset(x)
    assert len(x) == 5 and BASE <= x and not x & O4 and not won(x)
    return 91 if 33 in x else 33


def six_choice(x, o):
    x, o = frozenset(x), frozenset(o)
    assert len(x) == 6 and len(o) == 5 and BASE <= x and not x & o
    assert not won(x) and not won(o)
    if o == O4 | {33}:
        if 91 not in x:
            assert 91 in BOARD - x - o and won(o | {91})
            return 91, None, 0
        frame = 'endpoint91'
    else:
        assert o == O4 | {91} and 33 in x
        frame = 'endpoint33'
    reply, kind = (100, 1) if 20 in x else (20, 0)
    base, before, _ = FRAMES[frame]
    assert reply in BOARD - x - o
    assert image(kind, o | {reply}) == before and base <= image(kind, x)
    return reply, frame, kind
