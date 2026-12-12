"""A gated-octahedron attack and a conditional ordinary core defense.

The default check is geometric and constructive.  --ordinary-core computes
the exact ordinary nonloss of a 24-cell component from source, using proved
incidence domination and one-sided defensive terminals.  No opening
controller or full-board defense is asserted.
"""

from functools import lru_cache
from itertools import combinations, product
from pathlib import Path
import argparse
import json
import sys

from forcing_q3 import LINES


def gated_octahedron_check():
    """Maker wins within four moves, despite one opponent preclaim."""
    hubs = set(range(6))
    edges = [pair for pair in combinations(range(6), 2)
             if pair[0] // 2 != pair[1] // 2]
    gates = {pair: 6+i for i, pair in enumerate(edges)}
    vertices = set(range(18))
    checked = 0
    for before in [None] + list(range(18)):
        if before is None:
            first = 0
        elif before in hubs:
            first = before ^ 1
        else:
            a, b = edges[before-6]
            first = next(u for u in hubs if u // 2 not in (a // 2, b // 2))
        assert first != before
        for response in [None] + sorted(vertices - {before, first}):
            blocked = {before, response} - {None}
            triangles = []
            for a, b in combinations(sorted(hubs - {first}), 2):
                triangle = {first, a, b}
                if len({u // 2 for u in triangle}) != 3:
                    continue
                needed = triangle | {gates[tuple(sorted(pair))]
                                     for pair in combinations(triangle, 2)}
                if not needed & blocked:
                    triangles.append((a, b))
            assert triangles
            second, third = triangles[0]
            forced = gates[tuple(sorted((first, second)))]
            fork = {gates[tuple(sorted((first, third)))],
                    gates[tuple(sorted((second, third)))]}
            assert len(fork) == 2 and not fork & (blocked | {forced})
            checked += 1
    assert checked == 324
    return {"hubs": 6, "private_gates": 12, "targets": 12,
            "maker_moves_to_win": 4, "preclaim_response_cases": checked}


def core_game():
    """Return two target families on 24 labeled cells of a centered 3-cube."""
    excluded = {(0, 0, 0), (-1, -1, -1), (1, 1, 1)}
    points = tuple(p for p in product((-1, 0, 1), repeat=3) if p not in excluded)
    x_targets = set()
    for varying in range(3):
        for fixed in range(3):
            if fixed == varying:
                continue
            for sign in (-1, 1):
                line = []
                for value in (-1, 0, 1):
                    p = [0, 0, 0]
                    p[varying], p[fixed] = value, sign
                    line.append(tuple(p))
                x_targets.add(frozenset(line))
    hubs = [p for p in points if 0 not in p]
    o_targets = set()
    for a, b in combinations(hubs, 2):
        if a == tuple(-v for v in b):
            continue
        midpoint = tuple((u+v) // 2 for u, v in zip(a, b))
        o_targets.add(frozenset((a, b, midpoint)))
    assert len(points) == 24 and len(x_targets) == len(o_targets) == 12
    assert len(set().union(*x_targets)) == 18
    assert len(set().union(*o_targets)) == 18
    assert all(sum(p in edge for edge in x_targets) == 2
               for p in set().union(*x_targets))
    assert all(sum(p in edge for edge in o_targets) == 4 for p in hubs)
    assert all(sum(p in edge for edge in o_targets) == 1
               for p in set().union(*o_targets) - set(hubs))

    def mask(target):
        return sum(1 << points.index(p) for p in target)

    x = tuple(sorted(map(mask, x_targets)))
    o = tuple(sorted(map(mask, o_targets)))
    pairs = {kind: [] for kind in ("axis", "face_same", "face_opposite", "body")}
    for p in points:
        opposite = tuple(-v for v in p)
        if p > opposite:
            continue
        nonzero = [v for v in p if v]
        kind = ("axis" if len(nonzero) == 1 else
                "body" if len(nonzero) == 3 else
                "face_same" if len(set(nonzero)) == 1 else "face_opposite")
        pairs[kind].append(mask((p, opposite)))
    assert all(len(group) == 3 for group in pairs.values())
    return points, x, o, pairs


def geometry_check():
    points, x, o, _ = core_game()
    tail_sets = []
    core_targets = {}
    counter_targets = {}
    local_supports = []
    for radius in (1, 2):
        embedded = [sum((2+radius*v)*weight for v, weight in zip(p, (25, 5, 1)))
                    for p in points]
        local_supports.append(set(embedded))
        groups = []
        for color, targets in (("x", x), ("o", o)):
            tails = set()
            carriers = set()
            for target in targets:
                selected = {embedded[i] for i in range(24) if target >> i & 1}
                full = [line for line in LINES if selected <= line]
                assert len(full) == 1 and len(full[0] - selected) == 2
                carriers.add(full[0])
                tails.update(full[0] - selected)
                (core_targets if color == "x" else counter_targets)[full[0]] = selected
            assert len(carriers) == 12 and len(tails) == 24
            groups.append(frozenset(tails))
        assert not groups[0] & groups[1]
        tail_sets.append(tuple(groups))
    assert tail_sets[0] == tail_sets[1]
    assert len(core_targets) == len(counter_targets) == 24
    assert not local_supports[0] & local_supports[1]

    # Audit every actual winning line, including the lines not assigned to
    # the ordinary components.  The harmless extra X mark balances turns.
    x_tails, o_tails = tail_sets[0]
    x_marks = set(x_tails) | {31, 62}
    o_marks = set(o_tails) | {0, 124}
    assert len(x_marks) == len(o_marks) == 26 and not x_marks & o_marks
    assert all(not line <= x_marks and not line <= o_marks for line in LINES)
    inner_core = {25*a+5*b+c for a, b, c in product((1, 2, 3), repeat=3)}
    central = []
    paired = []
    live = [line for line in LINES if not line & o_marks]
    for line in live:
        residual = line - x_marks
        if line in core_targets:
            assert residual == core_targets[line] and len(residual) == 3
        elif 62 in line:
            assert len(residual) == 4
            central.append(line)
        else:
            assert len(line & inner_core) == 3
            pair = line - inner_core
            assert len(pair) == 2 and not pair & (x_marks | o_marks)
            assert pair <= residual
            paired.append(pair)
    assert (len(live), len(central), len(paired)) == (48, 12, 12)
    assert len(set().union(*paired)) == 24
    assert not set().union(*paired) & set().union(*local_supports)
    for line, target in counter_targets.items():
        assert not line & x_marks and line - o_marks == target
    assert not {31, 93} & set().union(*local_supports)
    for point in (31, 93):
        assert all(line & o_marks for line in LINES if 62 in line and point in line)
    return {"cells_per_shell": 24, "x_targets_per_shell": 12,
            "o_targets_per_shell": 12, "common_x_tail_cells": 24,
            "common_o_tail_cells": 24, "balanced_witness_round": 26,
            "actual_x_live_lines": len(live), "shell_axis_lines": 24,
            "central_live_lines": len(central), "separately_paired_lines": len(paired),
            "separate_pair_cells": 24}


def ordinary_nonlosing(x_targets, o_targets, state_limit=200_000):
    """Exact O-nonloss, with a failure rather than a guess at the resource cap.

    States are always taken immediately before X's turn.  The existing
    one-sided solver is a sufficient defensive terminal; all other states
    retain both colors and quantify every nondominated move.
    """
    sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
    from opening_reduction.local_defender import defender
    from opening_reduction.residual import (active_cells, after_move, antichain,
                                            compact, maximal_moves)
    defender.cache_clear()
    visited = 0
    one_sided_terminals = 0

    @lru_cache(None)
    def solve(x, o):
        nonlocal visited, one_sided_terminals
        visited += 1
        if visited > state_limit:
            raise RuntimeError("Ordinary state cap reached; result is inconclusive")
        if 0 in x:
            return False
        if 0 in o:
            return True
        if any(edge.bit_count() < 2 for edge in x):
            return False
        if defender(x):
            one_sided_terminals += 1
            return True
        for first in maximal_moves(x, o, active_cells(x, o)):
            a, b = after_move(x, o, True, first)
            if 0 in a:
                return False
            if any(edge.bit_count() == 1 for edge in b):
                continue  # O completes an actual O target immediately.
            forced = {edge for edge in a if edge.bit_count() == 1}
            if len(forced) > 1:
                return False
            replies = tuple(forced) if forced else maximal_moves(a, b, active_cells(a, b))
            # This is ordering only: no available nondominated reply is omitted.
            replies = sorted(replies, key=lambda point: sum(
                10 if edge & point and edge.bit_count() == 2 else
                1 if edge & point else 0 for edge in b), reverse=True)
            for reply in replies:
                c, d = after_move(a, b, False, reply)
                c, d = compact(c, d)
                if solve(c, d):
                    break
            else:
                return False
        return True

    x, o = compact(antichain(x_targets), antichain(o_targets))
    result = solve(x, o)
    return {"o_nonlosing": result, "ordinary_states": visited,
            "one_sided_defensive_terminals": one_sided_terminals}


def ordinary_checks(check_pairs=False):
    _, x, o, pairs = core_game()
    sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
    from opening_reduction.local_defender import defender
    assert not defender(x)
    cases = [("ordinary_core", (), True),
             ("two_body_pairs", tuple(pairs["body"][:2]), True)]
    if check_pairs:
        cases += [("one_"+kind+"_pair", (pairs[kind][0],), kind == "body")
                  for kind in ("axis", "face_same", "face_opposite", "body")]
        cases += [("three_body_pairs", tuple(pairs["body"]), False)]
    report = {}
    for name, extra, expected in cases:
        checked = ordinary_nonlosing(x+extra, o)
        assert checked["o_nonlosing"] == expected
        report[name] = checked
    return report


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Run with assertions enabled.")
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--ordinary-core", action="store_true",
                        help="recompute the two positive ordinary component results")
    parser.add_argument("--central-pairs", action="store_true",
                        help="also recompute the scoped central-pair obstructions")
    args = parser.parse_args()
    report = {"scope": "conditional components only; no opening strategy",
              "gated_octahedron": gated_octahedron_check(),
              "geometry": geometry_check()}
    if args.ordinary_core or args.central_pairs:
        report["ordinary"] = ordinary_checks(args.central_pairs)
    print(json.dumps(report, indent=2, sort_keys=True))
