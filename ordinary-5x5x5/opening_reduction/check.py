"""Exhaustive independent small-game checks of residual.py."""

from functools import lru_cache
from itertools import combinations, product
from residual import antichain, from_position, maximal_moves, value


def raw_value(x_lines, o_lines, n, x_turn):
    """Unpruned game on original winning sets and explicit occupied sets."""
    board = (1 << n) - 1

    @lru_cache(None)
    def rec(x_marks, o_marks, turn):
        if any(x_marks & e == e for e in x_lines):
            return 1
        if any(o_marks & e == e for e in o_lines):
            return -1
        free = board & ~(x_marks | o_marks)
        if not free:
            return 0
        results = []
        for i in range(n):
            move = 1 << i
            if free & move:
                if turn:
                    results.append(rec(x_marks | move, o_marks, False))
                else:
                    results.append(rec(x_marks, o_marks | move, True))
        return max(results) if turn else min(results)

    return rec(0, 0, x_turn)


def all_antichains(n):
    # Construct by the defining incomparability condition, independently of
    # the production normalization routine.
    targets = tuple(range(1, 1 << n))
    result = [()]
    for size in range(1, len(targets) + 1):
        found = []
        for chosen in combinations(targets, size):
            if all(a & b not in (a, b) for a, b in combinations(chosen, 2)):
                found.append(chosen)
        if not found:
            break
        result.extend(found)
    return result


def lines_five():
    points = set(product(range(5), repeat=3))
    result = set()
    for d in product((-1, 0, 1), repeat=3):
        if not any(d) or next(t for t in d if t) < 0:
            continue
        for p in points:
            if tuple(p[i] + 4 * d[i] for i in range(3)) not in points:
                continue
            result.add(sum(1 << (25 * (p[0] + t*d[0]) + 5 * (p[1] + t*d[1])
                                      + p[2] + t*d[2]) for t in range(5)))
    return tuple(sorted(result))


def run():
    families = all_antichains(4)
    assert len(families) == 167
    count = 0
    # All asymmetric monotone winning conditions on four cells, both turns.
    # The raw reference enumerates every move, including completely dead
    # cells.  The reduced solver omits dead moves, normalizes targets,
    # forces unique blocks, removes dominated moves, and forgets cell names.
    for x in families:
        for o in families:
            for turn in (True, False):
                expected = raw_value(x, o, 4, turn)
                observed = value(x, o, turn)
                assert observed == expected, (x, o, turn, expected, observed)
                count += 1
    assert count == 55_778
    print(f"Verified all {count:,} asymmetric four-cell games/turns.")

    # Inclusion-minimal target families preserve the unnormalized rules.
    for mask in range(1 << 7):
        family = tuple(e for e in range(1, 8) if mask & (1 << (e - 1)))
        for other in all_antichains(3):
            for turn in (True, False):
                assert raw_value(family, other, 3, turn) == value(family, other, turn)

    lines = lines_five()
    assert len(lines) == 109
    assert all((a & b).bit_count() <= 1 for a, b in combinations(lines, 2))
    board = (1 << 125) - 1
    assert min(sum(bool(e & (1 << i)) for e in lines) for i in range(125)) == 3
    positions = [
        ({1}, {62}),
        ({1, 57}, {33, 62}),
        ({1, 57, 91}, {4, 33, 62}),
        ({1, 31, 57, 91}, {4, 33, 62, 83}),
        ({1, 14, 29, 62, 98, 113}, {4, 38, 41, 72, 81, 112}),
    ]
    for xs, os in positions:
        x_marks = sum(1 << v for v in xs)
        o_marks = sum(1 << v for v in os)
        x, o = from_position(lines, x_marks, o_marks)
        free = board & ~(x_marks | o_marks)
        representatives = maximal_moves(x, o, free)
        assert len(representatives) == free.bit_count()
        print(f"Five-cube X={sorted(xs)}, O={sorted(os)}: "
              f"{free.bit_count()} legal, {len(representatives)} undominated moves.")
    # Check every second X choice for this proposed fixed O prefix.
    for b in set(range(125)) - {1, 33, 62}:
        x_marks = (1 << 1) | (1 << b)
        o_marks = (1 << 33) | (1 << 62)
        x, o = from_position(lines, x_marks, o_marks)
        assert len(maximal_moves(x, o, board & ~(x_marks | o_marks))) == 121
    print("All 122 second-X choices with fixed O={33,62}: no dominance reduction.")


if __name__ == "__main__":
    run()
