"""A weighted cell budget for the current disjoint kernel certificate class.

Axis targets require three charge units; other targets require two. Each
selected cell has capacity two. The charge assignment proves the inequality
for every target deletion simultaneously, with no game-tree enumeration.
"""
from collections import Counter
from itertools import combinations
import json

from forcing_clean import BOARD, LINES, weight
from center_global_dense import dense_gadgets


def charge_assignment(gadget):
    demands = [3 if weight(LINES[i]) == 1 else 2 for i in gadget['lines']]
    slots = [(line, unit) for line, demand in enumerate(demands) for unit in range(demand)]
    owner = {}
    def augment(slot, seen):
        line, _ = slot
        for point in gadget['targets'][line]:
            for copy in range(2):
                cell = (point, copy)
                if cell in seen:
                    continue
                seen.add(cell)
                if cell not in owner or augment(owner[cell], seen):
                    owner[cell] = slot
                    return True
        return False
    assert all(augment(slot, set()) for slot in slots)
    charges = Counter((slot[0], cell[0]) for cell, slot in owner.items())
    assert all(sum(value for (line, _), value in charges.items() if line == i) == demand
               for i, demand in enumerate(demands))
    assert all(sum(value for (_, p), value in charges.items() if p == point) <= 2
               for point in {p for target in gadget['targets'] for p in target})
    assert all(point in gadget['targets'][line] for line, point in charges)
    return charges


def check():
    counts = Counter(weight(line) for line in LINES)
    assert counts == {1: 75, 2: 30, 3: 4}
    demand = [3 if weight(line) == 1 else 2 for line in LINES]
    incident = {p: sum(d for line, d in zip(LINES, demand) if p in line) for p in BOARD}
    assert sum(demand) == 293 and incident[62] == 29
    assert max(value for p, value in incident.items() if p != 62) == 17
    gadgets = list(dense_gadgets())
    for gadget in gadgets:
        charge_assignment(gadget)
    # Every rank-three target family of point degree at most two has the same
    # budget: charge one unit per incidence, then omit one unit per nonaxis row.
    # A two-cell target also fits its demand (at most three) into capacity four.
    assert 293-3*17 > 2*(125-2*3)  # X center: no O-center mark is available.
    assert 293-29-17 > 2*(125-2*2)  # O center: no handoff by round two.
    return {'dense_geometric_charge_certificates': len(gadgets),
            'initial_charge_units': 293, 'center_removes_at_most': 29,
            'other_point_removes_at_most': 17,
            'minimum_round_with_x_center': 4,
            'minimum_round_with_o_center': 3,
            'scope': 'disjoint pairs, degree-two triple kernels, and the dense8 families'}


if __name__ == '__main__':
    if not __debug__:
        raise SystemExit('Run with assertions enabled.')
    print(json.dumps(check(), indent=2, sort_keys=True))
