"""Small exact checks for the center-opening cycle gadgets.

This is a research check, not a controller for the full 5^3 game.  Every
recursive check below concerns at most eight cells.  The two-gadget claim
is proved by composing the checked one-pass strategies, not by searching
the fourteen-cell game.
"""

from functools import lru_cache
from itertools import combinations, product
import json


def mask(points):
    return sum(1 << p for p in points)


def defend(n, targets, skipped_on=None):
    """Exact local Maker--Breaker game, optionally with one forced pass.

    Maker moves first.  When Maker first completes ``skipped_on``, Breaker
    must omit that local reply.  The pass models a move in a different
    component; all later replies are ordinary.  Maker wins only by taking
    a target, not by completing ``skipped_on``.  A tuple of masks requests
    the pass upon the first completion of any mask in that tuple.
    """
    full = (1 << n) - 1
    pass_targets = (() if skipped_on is None else
                    (skipped_on,) if isinstance(skipped_on, int) else skipped_on)

    @lru_cache(None)
    def winning(x, o, passed):
        if any(x & e == e for e in targets):
            return False
        empty = full & ~(x | o)
        if not empty:
            return True
        for p in range(n):
            bit = 1 << p
            if not empty & bit:
                continue
            xx = x | bit
            if any(xx & e == e for e in targets):
                return False
            if not passed and any(xx & e == e for e in pass_targets):
                if not winning(xx, o, True):
                    return False
                continue
            replies = empty & ~bit
            if replies and not any(
                winning(xx, o | (1 << q), passed)
                for q in range(n) if replies >> q & 1
            ):
                return False
        return True

    result = winning(0, 0, False)
    return result, winning.cache_info().currsize


def raw_position(n, targets, x=0, o=0):
    """Same exact game with an already claimed position and Maker to move."""
    surviving = [e & ~x for e in targets if not e & o]
    free = [p for p in range(n) if not (x | o) >> p & 1]
    residual = tuple(mask(i for i, p in enumerate(free) if e >> p & 1)
                     for e in surviving)
    return defend(len(free), residual)[0]


def check_pairing(targets, x, o, pairs):
    occupied = x | o
    used = 0
    for pair in pairs:
        assert pair.bit_count() == 2
        assert not pair & (occupied | used)
        used |= pair
    assert all(e & o or any(pair & e == pair for pair in pairs) for e in targets)


def check():
    seven = tuple(map(mask, ({0, 1}, {1, 2, 4}, {2, 3, 5}, {3, 0, 6})))
    assert defend(7, seven)[0]
    pass_counts = {}
    for pair in combinations((4, 5, 6), 2):
        result, states = defend(7, seven, mask(pair))
        assert result
        pass_counts[str(pair)] = states
        # A target is materially stronger than the permitted local pass.
        assert not defend(7, seven + (mask(pair),))[0]
    assert not defend(7, seven + (mask((4, 5, 6)),))[0]
    assert not defend(7, seven, tuple(mask(pair) for pair in combinations((4, 5, 6), 2)))[0]
    assert all(not raw_position(7, seven, 1 << p) for p in range(7))

    eight = tuple(mask((i, (i + 1) % 4, 4 + i)) for i in range(4))
    gate_target = mask(range(4, 8))
    # Two representative first moves suffice by rotating the cycle.
    check_pairing(eight + (gate_target,), 1 << 0, 1 << 4,
                  tuple(map(mask, ((1, 5), (2, 6), (3, 7)))))
    check_pairing(eight + (gate_target,), 1 << 4, 1 << 0,
                  tuple(map(mask, ((1, 5), (2, 3), (6, 7)))))
    assert defend(8, eight + (gate_target,))[0]
    assert [raw_position(8, eight, 1 << p) for p in range(8)] == [False] * 4 + [True] * 4
    assert all(not raw_position(8, eight, mask(pair))
               for pair in combinations(range(4, 8), 2))
    assert all(not raw_position(8, eight + (gate_target,), 1 << p) for p in range(8))

    # One double-gated edge, three single-gated edges.  After an unanswered
    # X tail move, orient the path obtained by removing the double edge
    # away from X and pair each child with its edge's private gate.
    nine = (mask((0, 1, 4)), mask((1, 2, 5)),
            mask((2, 3, 6)), mask((3, 0, 7, 8)))
    for root in range(4):
        pairs = [mask((7, 8))]
        for edge in range(3):
            child = edge if edge < root else edge + 1
            pairs.append(mask((child, 4 + edge)))
        check_pairing(nine, 1 << root, 0, pairs)
    # Absolute ports are distinct from the designated-pair transferable
    # reply above: Maker already owns the port and still moves first.
    assert all(raw_position(9, nine, 1 << p) for p in range(9))
    double_gate = {7, 8}
    safe_double_ports = 0
    for pair in combinations(range(4, 9), 2):
        safe = raw_position(9, nine, mask(pair))
        assert safe == bool(set(pair) & double_gate)
        safe_double_ports += safe
    assert safe_double_ports == 7
    assert all(not raw_position(9, nine, mask(triple))
               for triple in combinations(range(4, 9), 3))

    # Regenerate the geometry without loading a strategy book.
    board = set(product(range(5), repeat=3))
    directions = [d for d in product((-1, 0, 1), repeat=3)
                  if any(d) and next(v for v in d if v) > 0]
    lines = set()
    for start in board:
        for d in directions:
            line = frozenset(tuple(start[i] + t * d[i] for i in range(3))
                             for t in range(5))
            if line <= board:
                lines.add(line)
    assert len(lines) == 109
    outer = set(product((0, 2, 4), repeat=3))
    inner = set(product((1, 2, 3), repeat=3))
    mixed = board - outer - inner
    center = (2, 2, 2)
    central = [line for line in lines if center in line]

    def flip(p, a, b):
        return tuple(b if x == a else a if x == b else x for x in p)

    cycles = {frozenset((p, flip(p, 0, 4), flip(p, 1, 3),
                         flip(flip(p, 0, 4), 1, 3))) for p in mixed}
    attached = {line for line in lines if len(line & mixed) == 2}
    axes = {line for line in lines if line <= mixed}
    assert (len(cycles), len(attached), len(axes)) == (18, 72, 24)
    assert all(sum(bool(line & cycle) for cycle in cycles) == 5 for line in axes)
    incidences = []
    ray_counts = {1: [], 2: [], 3: []}
    for ray in central:
        eligible = []
        for cycle in cycles:
            local_lines = [line for line in attached if line & mixed <= cycle]
            assert len(local_lines) == 4
            gates = [line & ray for line in local_lines]
            if all(len(gate) == 1 for gate in gates) and frozenset.union(*gates) == ray - {center}:
                eligible.append(cycle)
                incidences.append((ray, cycle))
        dimension = sum(len({p[i] for p in ray}) > 1 for i in range(3))
        ray_counts[dimension].append(len(eligible))
    assert sorted(ray_counts[1]) == [0] * 3
    assert sorted(ray_counts[2]) == [2] * 6
    assert sorted(ray_counts[3]) == [6] * 4
    assert len(incidences) == 36
    assert all(sum(c == cycle for _, c in incidences) == 2 for cycle in cycles)

    return {
        "scope": "local gadgets and geometric incidence only; no full opening controller",
        "seven_cell_designated_pair_pass_states": pass_counts,
        "seven_cell_unanswered_openings_losing": 7,
        "eight_cell_central_gate_pairing_cases": 2,
        "nine_cell_unanswered_tail_pairing_cases": 4,
        "absolute_ports": {
            "seven_cell": 0,
            "eight_cell_base_gate_ports": 4,
            "eight_cell_base_tail_ports": 0,
            "eight_cell_with_central_ray": 0,
            "nine_cell": 9,
            "nine_cell_safe_two_gate_port_sets": safe_double_ports,
            "nine_cell_safe_three_gate_port_sets": 0,
        },
        "cycles": len(cycles),
        "mixed_axes": len(axes),
        "central_ray_cycle_incidences": len(incidences),
        "central_ray_eligible_cycles_by_dimension": ray_counts,
    }


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Run with assertions enabled.")
    print(json.dumps(check(), indent=2, sort_keys=True))
