"""Two eight-cell, six-line defensive kernels and 840 cube embeddings.

The local defense is verified by eight explicit first replies and residual
pairs, without minimax or an optimizer.  This is a reusable component, not
an opening strategy for the full cube.
"""

from collections import Counter
from itertools import combinations, product
from math import gcd
import argparse
import json

from forcing_q3 import LINES, LINE_INDEX, planes


TARGETS = tuple(map(frozenset, (
    (3, 5, 6), (0, 2, 3), (0, 1, 7),
    (1, 2, 6), (4, 6, 7), (1, 4, 5),
)))

PAIRS = (
    ((2, 3), (5, 6), (4, 7)),
    ((0, 7), (2, 3), (4, 5)),
    ((0, 3), (5, 6), (4, 7)),
    ((0, 2), (5, 6), (4, 7)),
    ((6, 7), (3, 5), (0, 2)),
    ((3, 6), (0, 2), (4, 7)),
    ((3, 5), (0, 2), (4, 7)),
    ((4, 6), (3, 5), (0, 2)),
)


def canonical(gadget):
    return tuple(sorted((line, tuple(sorted(target)))
                        for line, target in zip(gadget["lines"], gadget["targets"])))


def check_local():
    assert len(set().union(*TARGETS)) == 8
    assert all(len(a & b) <= 1 for a, b in combinations(TARGETS, 2))
    for x in range(8):
        o = 6 if x == 1 else 1
        pairs = [set(pair) for pair in PAIRS[x]]
        assert x != o and all(len(pair) == 2 for pair in pairs)
        assert len(set().union(*pairs)) == 6
        assert not set().union(*pairs) & {x, o}
        assert all(o in target or any(pair <= target for pair in pairs)
                   for target in TARGETS)
    # Deleting either hub leaves a loose path of three triples.
    for hub in (1, 6):
        remaining = [target for target in TARGETS if hub not in target]
        assert len(remaining) == 3 and len(set().union(*remaining)) == 7
        assert sorted(sum(bool(a & b) for b in remaining if a != b)
                      for a in remaining) == [1, 1, 2]


def path_hub_gadgets():
    """Every geometric realization of this kernel among full cube lines."""
    seen = set()
    for name, embed in planes():
        for r in (0, 1, 3, 4):
            for s in sorted(set(range(5)) - {2, r, 4-r}):
                points = ((s, 2), (2, 2), (s, s), (s, r),
                          (r, 4-r), (4-r, r), (r, r), (r, 2))
                carriers = (
                    [(t, r) for t in range(5)],
                    [(s, t) for t in range(5)],
                    [(t, 2) for t in range(5)],
                    [(t, t) for t in range(5)],
                    [(r, t) for t in range(5)],
                    [(t, 4-t) for t in range(5)],
                )
                for swap, flip_x, flip_y in product((False, True), repeat=3):
                    def transform(p):
                        a, b = p
                        if flip_x:
                            a = 4-a
                        if flip_y:
                            b = 4-b
                        if swap:
                            a, b = b, a
                        return embed(a, b)

                    vertex_map = [transform(p) for p in points]
                    assert len(set(vertex_map)) == 8
                    targets = [sorted(vertex_map[p] for p in target) for target in TARGETS]
                    lines = [LINE_INDEX[frozenset(map(transform, row))] for row in carriers]
                    assert len(set(lines)) == 6
                    assert all(set(target) <= LINES[i] for i, target in zip(lines, targets))
                    gadget = {"kind": "dense8", "subtype": "path_hubs", "plane": name,
                              "lines": lines, "targets": targets}
                    key = canonical(gadget)
                    if key not in seen:
                        seen.add(key)
                        yield gadget


def alternating_targets(k):
    """Two hubs and the two alternate perfect matchings of a 2k-cycle."""
    assert k >= 2
    first = [frozenset((0, 2+2*i, 3+2*i)) for i in range(k)]
    second = [frozenset((1, 3+2*i, 2+(2*i+2) % (2*k))) for i in range(k)]
    return tuple(first + second)


def check_two_matchings(first, second):
    """Constructive two-hub proof; the matchings may have several cycles."""
    leaves = set().union(*first)
    assert len(leaves) == 2 * len(first)
    assert set().union(*second) == leaves and len(second) == len(first)
    assert all(len(pair) == 2 for pair in first + second)
    assert len(set().union(*second)) == 2 * len(second)
    assert not leaves & {0, 1}
    targets = [pair | {0} for pair in first] + [pair | {1} for pair in second]
    for x in leaves | {0, 1}:
        o = 1 if x == 0 else 0
        hub = 1-o
        pairs = [set(pair) for pair in (first if hub == 0 else second)]
        if x != hub:
            pair = next(pair for pair in pairs if x in pair)
            pair.remove(x)
            pair.add(hub)
        assert len(set().union(*pairs)) == len(leaves)
        assert not set().union(*pairs) & {x, o}
        assert all(o in target or any(pair <= target for pair in pairs) for target in targets)


def alternating_hub_gadgets():
    """168 center-avoiding instances of the six-cycle two-hub kernel."""
    seen = set()
    abstract = alternating_targets(3)
    for name, embed in planes():
        for a in (0, 1, 3, 4):
            for b in sorted(set((0, 1, 3, 4)) - {a, 4-a}):
                points = ((a, a), (b, 4-b),
                          (b, a), (4-a, a), (a, 4-a),
                          (a, 4-b), (4-b, 4-b), (b, b))
                vertex_map = [embed(*p) for p in points]
                assert len(set(vertex_map)) == 8
                assert embed(2, 2) not in vertex_map
                carriers = (
                    [embed(t, a) for t in range(5)],
                    [embed(a, t) for t in range(5)],
                    [embed(t, t) for t in range(5)],
                    [embed(t, 4-t) for t in range(5)],
                    [embed(t, 4-b) for t in range(5)],
                    [embed(b, t) for t in range(5)],
                )
                targets = [sorted(vertex_map[p] for p in target) for target in abstract]
                lines = [LINE_INDEX[frozenset(row)] for row in carriers]
                assert len(set(lines)) == 6
                assert all(set(target) <= LINES[i] for i, target in zip(lines, targets))
                gadget = {"kind": "dense8", "subtype": "alternating_hubs", "plane": name,
                          "lines": lines, "targets": targets}
                key = canonical(gadget)
                if key not in seen:
                    seen.add(key)
                    yield gadget


def dense_gadgets():
    yield from path_hub_gadgets()
    yield from alternating_hub_gadgets()


def direction_check():
    """Every plane has at most four of the 13 winning directions."""
    directions = [d for d in product((-1, 0, 1), repeat=3)
                  if any(d) and next(v for v in d if v) > 0]
    normals = set()
    for a, b in combinations(directions, 2):
        n = (a[1]*b[2]-a[2]*b[1], a[2]*b[0]-a[0]*b[2], a[0]*b[1]-a[1]*b[0])
        divisor = gcd(*n)
        if not divisor:
            continue
        n = tuple(v // divisor for v in n)
        if next(v for v in n if v) < 0:
            n = tuple(-v for v in n)
        normals.add(n)
    four = []
    for normal in normals:
        count = sum(sum(a*b for a, b in zip(normal, d)) == 0 for d in directions)
        assert count <= 4
        if count == 4:
            four.append(normal)
            assert sum(v != 0 for v in normal) in (1, 2)
            assert all(abs(v) <= 1 for v in normal)
    assert len(four) == 9  # three coordinate and six diagonal orientations


def check():
    check_local()
    direction_check()
    for k in range(2, 9):
        targets = alternating_targets(k)
        first = [set(target - {0}) for target in targets[:k]]
        second = [set(target - {1}) for target in targets[k:]]
        check_two_matchings(first, second)
    # A disconnected union of two alternating four-cycles also satisfies
    # the abstract lemma; geometric realizability is a separate question.
    check_two_matchings([{2, 3}, {4, 5}, {6, 7}, {8, 9}],
                       [{3, 4}, {5, 2}, {7, 8}, {9, 6}])
    gadgets = list(dense_gadgets())
    by_plane = Counter(gadget["plane"] for gadget in gadgets)
    by_type = Counter(gadget["subtype"] for gadget in gadgets)
    assert len(set(map(canonical, gadgets))) == len(gadgets) == 840
    assert len(by_plane) == 21 and set(by_plane.values()) == {40}
    assert dict(by_type) == {"path_hubs": 672, "alternating_hubs": 168}
    full_planes = [frozenset(embed(r, s) for r, s in product(range(5), repeat=2))
                   for _, embed in planes()]
    intersections = Counter()
    for first, second in combinations(full_planes, 2):
        shared = first & second
        assert not shared or shared in LINE_INDEX
        intersections[len(shared)] += 1
    assert dict(intersections) == {0: 30, 5: 180}
    return {
        "scope": "reusable component and complete geometric catalogue only",
        "local_cells": 8,
        "local_targets": 6,
        "first_reply_pairing_cases": 8,
        "geometric_images": len(gadgets),
        "planes": len(by_plane),
        "images_per_plane": 40,
        "images_by_type": dict(by_type),
        "two_matching_lemma_checked_k": list(range(2, 9)),
        "full_plane_intersections": dict(intersections),
    }


def planar_support_census():
    """Bounded support census, not an enumeration of full-cube play.

    Among seven through nine chosen cells of one grid plane, examine only
    carrier intersections with at least three cells.  If a support carries
    extra lines, test each subfamily at the stated threshold as well.
    """
    import sys
    from pathlib import Path
    sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
    from opening_reduction.local_defender import defender

    lines = [sum(1 << (5*x+y) for y in range(5)) for x in range(5)]
    lines += [sum(1 << (5*x+y) for x in range(5)) for y in range(5)]
    lines += [sum(1 << (6*x) for x in range(5)),
              sum(1 << (5*x+4-x) for x in range(5))]
    expected = {7: ({5: 12}, 12, 0),
                8: ({6: 64}, 64, 40),
                9: ({7: 144, 8: 2}, 160, 0)}
    report = []
    winning_eight = set()
    for size, threshold in ((7, 5), (8, 6), (9, 7)):
        histogram = Counter()
        tested = won = 0
        for points in combinations(range(25), size):
            support = sum(1 << p for p in points)
            targets = tuple(line & support for line in lines
                            if (line & support).bit_count() >= 3)
            if len(targets) < threshold:
                continue
            histogram[len(targets)] += 1
            for chosen in combinations(targets, threshold):
                tested += 1
                if defender(chosen):
                    won += 1
                    if size == 8:
                        winning_eight.add(tuple(sorted(chosen)))
        assert (dict(histogram), tested, won) == expected[size]
        report.append({"cells": size, "minimum_lines": threshold,
                       "eligible_supports_by_lines": dict(histogram),
                       "target_subfamilies_checked": tested,
                       "breaker_wins": won})
    catalogue = {tuple(sorted(sum(1 << p for p in target)
                              for target in gadget["targets"]))
                 for gadget in dense_gadgets()
                 if gadget["plane"] == "coordinate-0-0"}
    assert len(catalogue) == 40 and catalogue == winning_eight
    return report


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Run with assertions enabled.")
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--planar-census", action="store_true",
                        help="also check the bounded seven-to-nine-cell planar census")
    args = parser.parse_args()
    report = check()
    if args.planar_census:
        report["planar_support_census"] = planar_support_census()
    print(json.dumps(report, indent=2, sort_keys=True))
