"""Exact opening routes from X2={1,121}, O2={31,62}."""
from three_round.verify import BOARD, won

X2 = frozenset({1, 121})
O2 = frozenset({31, 62})
NORMAL_O4 = frozenset({0, 31, 62, 124})
A = frozenset({1, 93, 121})
EARLY_BASE = frozenset({1, 121, 124})
EARLY_O4 = frozenset({0, 31, 62, 120})
OPPOSITE_X4 = frozenset({0, 1, 121, 124})
OPPOSITE_O4 = frozenset({4, 31, 62, 120})


def motion(kind, p):
    assert kind in (0, 1) and type(p) is int and p in BOARD
    if not kind:
        return p
    rho = (4, 1, 2, 3, 0)
    return 25 * rho[p // 25] + 5 * rho[p // 5 % 5] + rho[p % 5]


def image(kind, cells):
    return frozenset(motion(kind, p) for p in cells)


def third_reply(a):
    assert type(a) is int and a in BOARD - X2 - O2
    return {0: 4, 124: 120, 120: 124}.get(a, 0)


def fourth_reply(a, b):
    x3, o3 = X2 | {a}, O2 | {third_reply(a)}
    assert type(b) is int and b in BOARD - x3 - o3
    x, kind, route = x3 | {b}, 0, 'normal'
    if a in (0, 124):
        kind = int(a == 0)
        if 0 in image(kind, x):
            q, route = motion(kind, 4), 'opposite'
        else:
            q, route = motion(kind, 0), 'early124'
    elif a == 120:
        if b == 0:
            q, kind, route = 4, 1, 'early124'
        else:
            q = 0
    elif b == 124:
        q, route = 120, 'early124'
    else:
        q = 124
    assert q in BOARD - x - o3 and not won(x)
    o = o3 | {q}
    if route == 'normal':
        assert o == NORMAL_O4 and X2 <= x
    elif route == 'early124':
        assert image(kind, o) == EARLY_O4 and EARLY_BASE <= image(kind, x)
    else:
        assert x == OPPOSITE_X4 and o == OPPOSITE_O4
    return q, route, kind
