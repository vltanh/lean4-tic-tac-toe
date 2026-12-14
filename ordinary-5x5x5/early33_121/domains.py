"""Exact occupied sets and ordinary opening choices for the early-33 branch."""
from three_round.verify import BOARD, LINES, won

BASE = frozenset({1, 33, 93, 121})
O4 = frozenset({0, 31, 62, 124})
FRAMES = {
    'main': (BASE, O4 | {63, 4}, 3),
    'midpoint_collision': (BASE | {63}, O4 | {3, 24}, 2),
    'endpoint_collision': (BASE | {4, 120}, O4 | {63, 24}, 1),
}


def motion(kind, p):
    assert kind in (0, 1, 2) and type(p) is int and p in BOARD
    x, y, z = p // 25, p // 5 % 5, p % 5
    if kind == 1:
        rho = (4, 1, 2, 3, 0)
        return 25 * rho[y] + 5 * rho[x] + rho[z]
    if kind == 2:
        return 25 * y + 5 * x + z
    return p


def image(kind, cells):
    return frozenset(motion(kind, p) for p in cells)


def five_choice(x):
    x = frozenset(x)
    assert len(x) == 5 and BASE <= x and not x & O4 and not won(x)
    reply = 3 if 63 in x else 63
    assert reply in BOARD - x - O4
    return reply


def six_choice(x, o):
    x, o = frozenset(x), frozenset(o)
    assert len(x) == 6 and len(o) == 5 and BASE <= x and not x & o
    assert not won(x) and not won(o)
    if 63 in x:
        assert o == O4 | {3}
        frame, kind, reply = ('midpoint_collision', 2, 104) if 24 in x else (
            'midpoint_collision', 0, 24)
    else:
        assert o == O4 | {63}
        if {4, 120} <= x:
            frame, kind, reply = 'endpoint_collision', 0, 24
        elif 4 in x:
            frame, kind, reply = 'main', 1, 120
        else:
            frame, kind, reply = 'main', 0, 4
    base, before, _ = FRAMES[frame]
    assert reply in BOARD - x - o
    assert image(kind, o | {reply}) == before and base <= image(kind, x)
    return reply, frame, kind
