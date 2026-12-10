"""Exact board geometry and source domains for X4={0,1,4,120}."""
if not __debug__:
    raise RuntimeError("Assertions are required.")

from itertools import product
from math import comb

BOARD = frozenset(range(125))
BASE = frozenset({0, 1, 4, 120})
O3 = frozenset({33, 62, 91})
O4 = O3 | {3}
O5 = O4 | {24}
BEFORE = O5 | {100}
PAIR = frozenset({43, 81})
WIN = 0xffffffff
DEFERRED = 0xfffffffe


def board_lines():
    result = set()
    for direction in product((-1, 0, 1), repeat=3):
        if next((a for a in direction if a), 0) != 1:
            continue
        for origin in product(range(5), repeat=3):
            if all(0 <= a + 4 * b < 5 for a, b in zip(origin, direction)):
                result.add(frozenset(25 * (origin[0] + t * direction[0])
                                    + 5 * (origin[1] + t * direction[1])
                                    + origin[2] + t * direction[2] for t in range(5)))
    assert len(result) == 109
    return tuple(sorted(result, key=lambda line: tuple(sorted(line))))


LINES = board_lines()


def won(x):
    return any(line <= x for line in LINES)


def holes(x, o):
    return {next(iter(line - x)) for line in LINES if not line & o and len(line & x) == 4}


def configuration(ghost):
    assert type(ghost) is int and ghost in PAIR
    base, before = BASE | {ghost}, BEFORE | (PAIR - {ghost})
    variables = tuple(sorted(BOARD - base - before))
    assert len(base) == 5 and len(before) == 7 and comb(len(variables), 3) == 234136
    return base, before, variables


def source_configuration(name):
    if name in ("main43", "main81"):
        base, before, variables = configuration(int(name[4:]))
        return base, before, 3, variables, 234136
    assert name == "early100"
    base, before = BASE | {100}, O5 | {104}
    variables = tuple(sorted(BOARD - base - before))
    assert comb(len(variables), 2) == 6441
    return base, before, 2, variables, 6441


def index_of(extra, rank):
    return sum(comb(rank[p], k) for k, p in enumerate(sorted(extra), 1))


def decode(index, variables, degree=3):
    remainder, limit, extra = index, len(variables) - 1, []
    for k in range(degree, 0, -1):
        while comb(limit, k) > remainder:
            limit -= 1
        extra.append(variables[limit])
        remainder -= comb(limit, k)
        limit -= 1
    assert remainder == 0
    return frozenset(extra)
