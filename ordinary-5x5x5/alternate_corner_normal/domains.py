"""Regenerated geometry of the larger fixed-X100 normal seventh-move core."""
if not __debug__:
    raise RuntimeError('Run with assertions enabled.')

from itertools import combinations, product

BOARD = frozenset(range(125))
B = frozenset((19, 100, 120))
C = frozenset((0, 4, 33, 62, 91, 124))
Q = C | {31}


def make_lines():
    result = set()
    for direction in product((-1, 0, 1), repeat=3):
        if next((n for n in direction if n), 0) != 1:
            continue
        for start in product(range(5), repeat=3):
            if all(0 <= start[j]+4*direction[j] < 5 for j in range(3)):
                result.add(frozenset(sum((start[j]+i*direction[j])*(25, 5, 1)[j]
                                         for j in range(3)) for i in range(5)))
    assert len(result) == 109
    assert all(len(a & b) <= 1 for a, b in combinations(result, 2))
    return tuple(sorted(result, key=lambda e: tuple(sorted(e))))


LINES = make_lines()


def won(x):
    return any(line <= x for line in LINES)


def holes(x, o):
    return {next(iter(line-x)) for line in LINES if not line & o and len(line & x) == 4}


def winning_extras(base, o, size):
    degree, variables, result = size-len(base), BOARD-base-o, set()
    for line in LINES:
        if line & o:
            continue
        need = line-base
        if len(need) > degree:
            continue
        for fill in combinations(sorted(variables-need), degree-len(need)):
            result.add(frozenset(need) | frozenset(fill))
    return result


def four_domain(base, o, size):
    degree, variables, result = size-len(base), BOARD-base-o, {}
    for line in LINES:
        if line & o:
            continue
        for h in line-base:
            required = line-base-{h}
            if len(required) > degree:
                continue
            for extra in combinations(sorted(variables-required-{h}), degree-len(required)):
                x = base | required | frozenset(extra)
                if won(x):
                    continue
                assert holes(x, o) == {h}
                result[x] = (line, h)
    return result


def double_four_minimum(base, o):
    live = [line for line in LINES if not line & o]
    smallest = 126
    for i, line in enumerate(live):
        for other in live[:i]:
            for h in line-base:
                for k in other-base:
                    if h == k:
                        continue
                    x = base | (line-{h}) | (other-{k})
                    if h not in x and k not in x:
                        smallest = min(smallest, len(x))
    return smallest
