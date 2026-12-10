"""Check a universal ordinary opening prefix, without checking permanent defenses.

The variable-set domains below are checked by incidence bounds, binomial
identities, and a small symbolic move partition.  No three-extra or move-history
enumeration is used.  See opening_closure_prefix.md for the strategy argument.
"""

from collections import Counter
from dataclasses import dataclass
from itertools import combinations
from math import comb

from four_round.verify import BOARD, LINES


LS = tuple(frozenset(line) for line in LINES)
LINE_SET = frozenset(LS)
M = frozenset({4, 33, 62, 91, 120})
O3 = frozenset({33, 62, 91})
O4 = O3 | {4}
B2 = frozenset({1, 120})
DIAGONALS = tuple(map(frozenset, (
    {0, 31, 93, 124}, {24, 43, 81, 100}, {20, 41, 83, 104},
)))


def live_lines(o):
    return tuple(line for line in LS if not line & o)


def live_max(x, o):
    return max((len(line & x) for line in live_lines(o)), default=0)


@dataclass(frozen=True)
class Family:
    """All X = base union k distinct cells outside base and O."""

    base: frozenset
    o: frozenset
    k: int

    def __post_init__(self):
        assert self.base <= BOARD and self.o <= BOARD
        assert not self.base & self.o
        assert 0 <= self.k <= len(self.variables)

    @property
    def variables(self):
        return BOARD - self.base - self.o

    @property
    def size(self):
        return comb(len(self.variables), self.k)

    @property
    def max_live(self):
        # This is an exact maximum over every line and every set in the family.
        return max((len(line & self.base) +
                    min(self.k, len(line & self.variables))
                    for line in live_lines(self.o)), default=0)


def family(base, o, k):
    return Family(frozenset(base), frozenset(o), k)


def normalizer(p):
    """Swap rank 1 with 3 in every coordinate, then reflect coordinate z."""
    rank = (0, 3, 2, 1, 4)
    x, y, z = p // 25, p // 5 % 5, p % 5
    return 25 * rank[x] + 5 * rank[y] + 4 - rank[z]


def g(p):
    x, y, z = p // 25, p // 5 % 5, p % 5
    return 25*x + 5*(4-z) + 4-y


def h(p):
    x, y, z = p // 25, p // 5 % 5, p % 5
    return 25*(4-z) + 5*y + 4-x


def check_automorphism(f):
    assert frozenset(map(f, BOARD)) == BOARD
    assert frozenset(frozenset(map(f, line)) for line in LS) == LINE_SET


def check_normalization():
    check_automorphism(normalizer)
    assert all(normalizer(normalizer(p)) == p for p in BOARD)
    assert normalizer(1) == 1 and normalizer(62) == 62
    assert frozenset(map(normalizer, M)) == DIAGONALS[0] | {62}
    images = Counter()
    for x2 in BOARD - {1, 62}:
        use = normalizer if x2 in M else lambda p: p
        q = use(x2)
        assert q not in M | {1}
        # The normalizing map is its own inverse, so this is the actual O2.
        assert use(33) not in {1, 62, x2}
        images[q] += 1
    assert set(images) == BOARD - M - {1}
    assert Counter(images.values()) == {1: 115, 2: 4}
    assert {p for p, count in images.items() if count == 2} == DIAGONALS[0]
    return {"original_x2": 123, "normalized_x2": 119}


def check_regular_four():
    regular = family({1}, O3, 3)
    generic = family({1}, O4, 3)
    endpoint = family({1, 4}, O3, 2)
    assert (regular.size, generic.size, endpoint.size) == (287980, 280840, 7140)
    assert generic.size + endpoint.size == regular.size
    # Three variable marks cannot all be on M: at least one can be chosen as X2.
    assert len(regular.variables & M) < regular.k

    # A surviving X4 four must be the whole X set, hence a line through 1.
    axial = tuple(line for line in live_lines(O4) if 1 in line)
    assert set(axial) == {
        frozenset({1, 6, 11, 16, 21}),
        frozenset({1, 26, 51, 76, 101}),
    }
    exceptions = set()
    for line in axial:
        for hole in line - {1}:
            x = line - {hole}
            assert len(x) == 4 and not x & O4
            assert live_max(x, O3 | {hole}) == 1
            exceptions.add((x, hole))
    assert len(exceptions) == 8

    # When 4 is owned, the only possible four is on the common line of 1 and 4.
    common = [line for line in LS if {1, 4} <= line]
    assert common == [frozenset({0, 1, 2, 3, 4})]
    endpoint_families = (
        family({1, 4}, O3 | {0}, 2),
        family({0, 1, 4}, O3 | {3}, 1),
        family({0, 1, 3, 4}, O3 | {2}, 0),
    )
    assert [f.size for f in endpoint_families] == [7021, 118, 1]
    assert [f.max_live for f in endpoint_families] == [3, 2, 1]
    assert sum(f.size for f in endpoint_families) == endpoint.size
    return {
        "regular_x4": regular.size,
        "generic_x4": generic.size,
        "generic_axial_exceptions": len(exceptions),
        "generic_safe_x4": generic.size - len(exceptions),
        "endpoint_families": [f.size for f in endpoint_families],
    }


def check_early_four_and_five():
    o3 = frozenset({4, 33, 62})
    c = frozenset({1, 31, 91})
    common = frozenset({1, 31, 61, 91, 121})
    early = family({1, 91}, o3, 2)
    free31 = family({1, 91}, o3 | {31}, 2)
    owned31 = family(c, o3, 1)
    assert (early.size, free31.size, owned31.size) == (7140, 7021, 119)
    assert free31.size + owned31.size == early.size
    assert free31.max_live == 3
    assert len(early.variables & M) < early.k
    assert [line for line in LS if {1, 91} <= line] == [common]
    assert all(len(line & c) <= 1 for line in LS if line != common)

    outputs = (
        family(c, {4, 33, 61, 62, 83}, 2),
        family(c | {61}, {4, 33, 62, 83, 121}, 1),
        family(c | {83}, {4, 20, 33, 61, 62}, 1),
        family(c | {61, 83}, {4, 20, 33, 62, 121}, 0),
    )
    assert [f.size for f in outputs] == [6786, 116, 116, 1]
    assert [f.max_live for f in outputs] == [3, 2, 3, 2]

    # The controller distinguishes only these four cells.  The other 115 cells
    # are exchangeable for legality and routing (not for line incidence).
    special = frozenset({20, 61, 83, 121})
    ordinary = BOARD - c - o3 - special
    n = len(ordinary)
    assert n == 115
    alpha, beta = 125, 126  # Formal distinct cells outside the board.
    routed = Counter()
    patterns = 0
    for a in sorted(special) + [alpha]:
        if a == 61:
            reply4 = 121
        elif a == 121:
            reply4 = 61
        elif a == 83:
            reply4 = 20
        else:
            reply4 = 83
        assert reply4 not in c | o3 | {a}
        available_special = special - {a, reply4}
        fresh = beta if a == alpha else alpha
        for b in sorted(available_special) + [fresh]:
            x = c | {a, b}
            if reply4 in {61, 121}:
                reply5 = 20 if b == 83 else 83
            else:
                reply5 = next(p for p in (61, 121) if p not in x)
            o = o3 | {reply4, reply5}
            assert len(x) == len(o) == 5 and not x & o
            signature = (x & special, len(x - c - special), o)
            weight = (n if a == alpha else 1)
            weight *= n - (a == alpha) if b in {alpha, beta} else 1
            routed[signature] += weight
            patterns += 1

    expected = {}
    for f in outputs:
        assert ordinary <= f.variables
        assert f.variables == ordinary | (f.variables & special)
        for j in range(f.k + 1):
            for chosen in combinations(sorted(f.variables & special), j):
                anonymous_count = f.k - j
                signature = (f.base & special | frozenset(chosen),
                             anonymous_count, f.o)
                assert signature not in expected
                expected[signature] = comb(n, anonymous_count)
    # Each route is equivariant under arbitrary permutations of `ordinary`:
    # it tests only special-cell membership and whether two moves coincide.
    # Therefore one symbolic output reaches EVERY labelled set of its signature,
    # not just an unspecified number of those sets.  The incidence bounds above
    # separately prove safety for every labelling; geometry is not permuted here.
    assert set(routed) == set(expected)
    assert all(routed[s] >= expected[s] for s in expected)
    assert sum(expected.values()) == sum(f.size for f in outputs) == 7019
    assert sum(routed.values()) == 119 * 117 == 13923
    assert all(not any(line <= f.o for line in LS) for f in outputs)
    return {
        "early_x4": early.size,
        "early_31_free": free31.size,
        "early_31_owned": owned31.size,
        "early_o5_families": [f.size for f in outputs],
        "symbolic_move_patterns": patterns,
        "represented_x4_x5_histories": sum(routed.values()),
    }


def check_side_five():
    """Extend both two-fixed-mark side branches to all possible X5 sets."""
    sides = (
        family({1, 4}, {0, 33, 62, 91}, 3),
        family({1, 91}, {4, 31, 33, 62}, 3),
    )
    counts = []
    for f in sides:
        assert f.size == 273819 and f.max_live == 4
        # At least two extras are outside M, so one can always be the
        # normalized X2 and another can be the remaining variable X4 mark.
        assert len(f.variables & M) <= 1
        live = live_lines(f.o)
        assert all(len(line & f.base) <= 1 for line in live)
        stars = tuple(line for line in live if line & f.base)
        assert len(stars) == 7
        threats = set()
        for line in stars:
            for hole in line - f.base:
                x = f.base | (line - f.base - {hole})
                assert len(x) == 5 and not x & f.o
                assert [target for target in live if len(target & x) == 4] == [line]
                assert live_max(x, f.o | {hole}) <= 2
                threats.add((x, hole))
        assert len(threats) == 28
        counts.append(len(threats))
    return {
        "side_x5_families": [f.size for f in sides],
        "side_four_exceptions": counts,
    }


def check_main_five():
    main = family(B2, O4, 3)
    assert len(main.variables) == 119 and main.size == 273819
    assert M == O4 | {120} and M in LINE_SET
    assert not main.variables & M
    # Every member is reachable: put 120 and any two extras in X4.  No such
    # X4 can be a four, since no line contains both fixed marks.
    assert not any(B2 <= line for line in LS)
    live = live_lines(O4)
    stars = tuple(line for line in live if line & B2)
    assert len(stars) == 8
    assert all(len(line & B2) <= 1 for line in live)
    assert all(not (a & b) - B2 for a, b in combinations(stars, 2))
    assert all(len(a & b) <= 1 for a, b in combinations(LS, 2))

    threats = set()
    threat_diagonals = Counter()
    for line in stars:
        for hole in line - B2:
            x = B2 | (line - B2 - {hole})
            assert len(x) == 5 and not x & O4
            assert [target for target in live if len(target & x) == 4] == [line]
            assert live_max(x, O4 | {hole}) <= 2
            assert sum(bool(x & d) for d in DIAGONALS) <= 1
            k = next(i for i, d in enumerate(DIAGONALS) if not x & d)
            threat_diagonals[k] += 1
            threats.add((x, hole))
    assert len(threats) == 32
    assert threat_diagonals == {0: 26, 1: 6}

    assert all(len(d) == 4 and d <= main.variables for d in DIAGONALS)
    assert all(not a & b for a, b in combinations(DIAGONALS, 2))
    raw = [comb(115, 3), comb(115, 3) - comb(111, 3),
           comb(115, 3) - 2*comb(111, 3) + comb(107, 3), 4**3]
    assert raw == [246905, 25090, 1760, 64]
    assert sum(raw) == main.size
    quiet = [count - threat_diagonals[i] for i, count in enumerate(raw)]
    assert quiet == [246879, 25084, 1760, 64]
    assert sum(quiet) + len(threats) == main.size

    # In a transversal one point is selected from each D.  This one incidence
    # inequality checks all 64 choices, without enumerating their products.
    assert max(len(line & B2) + sum(bool(line & d) for d in DIAGONALS)
               for line in live) == 2

    for f, source, image in ((g, DIAGONALS[1], {19, 120}),
                             (h, DIAGONALS[2], {79, 120})):
        check_automorphism(f)
        assert frozenset(map(f, O4)) == O4
        assert frozenset(map(f, source)) == DIAGONALS[0]
        assert frozenset(map(f, B2)) == image
    return {
        "main_x5_family": main.size,
        "main_live_base_lines": len(stars),
        "main_four_exceptions": len(threats),
        "quiet_unused_diagonal_classes": quiet[:3],
        "quiet_all_diagonals_hit": quiet[3],
        "transversal_max_live_x": 2,
    }


def check():
    assert len(LS) == len(LINE_SET) == 109
    report = {}
    for part in (check_normalization, check_regular_four,
                 check_early_four_and_five, check_side_five, check_main_five):
        report.update(part())
    return report


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Run with Python assertions enabled.")
    import json
    print(json.dumps(check(), indent=2, sort_keys=True))
    print("VERIFIED opening-prefix domains and safety bounds only; "
          "permanent defenses for the enlarged handoff families remain to be supplied.")
