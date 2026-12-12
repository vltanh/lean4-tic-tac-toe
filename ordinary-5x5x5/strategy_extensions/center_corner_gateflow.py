"""A one-reply reserve after X center / O corner.

The certificate protects only the 72 noncentral cycle-attached lines.
It deliberately does not claim a full-game controller.
"""

from collections import Counter
import json

import center_gateflow as geometry

BOARD = geometry.geometry["board"]
CORE = set(geometry.CORE)
CENTER = (2, 2, 2)
CORNER = (0, 0, 0)


def cell(p):
    return 25 * p[0] + 5 * p[1] + p[2]


def certificate(x, o):
    """Produce a fresh gadget/pairing certificate using the minimum quota.

    Untouched four-cycles use the seven-cell gadget.  Every other cycle
    fragment uses two distinct free cells per surviving line.  A shared
    core pool enforces the sum of the local minimum gate quotas.
    """
    assert not x & o
    source, pool, sink = 215, 216, 217
    flow = geometry.Flow(218)
    demand = 0
    core_quota = 0
    adaptive_cycles = set()
    live_by_cycle = {}
    allocations = {}
    for ci, local in enumerate(geometry.CYCLE_LINES):
        live = [j for j in local if not geometry.LINES[j] & o]
        live_by_cycle[ci] = live
        adaptive = len(live) == 4 and not geometry.CYCLES[ci] & x
        active_tail = set().union(*(geometry.LINES[j] & geometry.MIXED for j in live))
        free_tail = active_tail - x - o
        if adaptive:
            adaptive_cycles.add(ci)
            core_quota += 3
            demand += 3
            flow.add(source, ci, 3)
            for j in live:
                flow.add(ci, 18 + j, 1)
        else:
            core_quota += 2 * len(live) - len(free_tail)
            for j in live:
                demand += 2
                flow.add(source, 18 + j, 2)
        for j in live:
            for p in geometry.LINES[j] - x - o:
                if not adaptive or p in CORE:
                    allocations[j, p] = flow.add(18 + j, 90 + cell(p), 1)
    for p in BOARD - x - o:
        flow.add(90 + cell(p), pool if p in CORE else sink, 1)
    flow.add(pool, sink, core_quota)
    if flow.maximum(source, sink) != demand:
        return None

    selected = {j: {p for (i, p), edge in allocations.items() if i == j and edge[1] == 0}
                for j in range(len(geometry.LINES))}
    used = [p for group in selected.values() for p in group]
    assert len(used) == len(set(used)) == demand
    assert not set(used) & (x | o)
    assert sum(p in CORE for p in used) == core_quota
    reserved = set()
    for ci, live in live_by_cycle.items():
        if ci in adaptive_cycles:
            assert sorted(len(selected[j]) for j in live) == [0, 1, 1, 1]
            assert all(selected[j] <= CORE for j in live)
            assert not geometry.CYCLES[ci] & (x | o | set(used) | reserved)
            reserved |= geometry.CYCLES[ci]
        else:
            assert all(len(selected[j]) == 2 for j in live)
        assert all(selected[j] <= geometry.LINES[j] for j in live)
    return {
        "core_quota": core_quota,
        "spare_core": len(CORE - x - o) - core_quota,
        "adaptive_cycles": len(adaptive_cycles),
        "pairing_lines": sum(len(live) for ci, live in live_by_cycle.items()
                             if ci not in adaptive_cycles),
    }


def check():
    initial = certificate({CENTER}, {CORNER})
    assert initial is not None
    assert (initial["core_quota"], initial["spare_core"]) == (48, 3)
    reserve = Counter()
    second_o_reserve = Counter()
    for p in sorted(BOARD - {CENTER, CORNER}):
        unanswered = certificate({CENTER, p}, {CORNER})
        assert unanswered is not None
        reserve[unanswered["spare_core"]] += 1
        # The free reply can be spent on the antipodal corner.  If X has
        # already taken it, use the inner point on the same body diagonal.
        q = (1, 1, 1) if p == (4, 4, 4) else (4, 4, 4)
        after_reply = certificate({CENTER, p}, {CORNER, q})
        assert after_reply is not None
        second_o_reserve[after_reply["spare_core"]] += 1
    assert dict(reserve) == {1: 48, 2: 75}
    assert dict(second_o_reserve) == {7: 1, 12: 48, 13: 74}

    # Two omitted replies already exceed this certificate family's core
    # budget: these are distinct intact cycles, each promoted by +2.
    assert certificate({CENTER, (0, 1, 2), (0, 2, 1)}, {CORNER}) is None
    return {
        "scope": "72 noncentral attached lines only; no central-ray or mixed-axis closure",
        "initial": initial,
        "all_unanswered_second_x": sum(reserve.values()),
        "remaining_core_reserve": dict(sorted(reserve.items())),
        "after_antipodal_or_inner_reply_reserve": dict(sorted(second_o_reserve.items())),
        "two_unanswered_tail_claims_exceed_quota": [[0, 1, 2], [0, 2, 1]],
    }


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Run with assertions enabled.")
    print(json.dumps(check(), indent=2, sort_keys=True))
