"""Complete ordinary defense for one early forced-block branch.

After O5: X={1,120,121,122,123}, O={4,33,62,91,124}.
Every later legal X move is covered; O wins or has a permanent defense byO8.
The default gate checks both complete finite tables and every ordinary route.
"""

import argparse
import base64
from collections import Counter
from functools import lru_cache
import json
from math import comb
from pathlib import Path
import struct
import sys
import tempfile
import zlib

HERE = Path(__file__).resolve().parent
CASE = HERE.parent
sys.path.insert(0, str(HERE))
sys.path.insert(0, str(CASE))
from four_round.verify import defender, transform
from three_round.verify import check_cert
from bulk_verify.verify import verify_many
from threat_closure_geometry import BOARD, LINES, point, xyz
import threat_closure_h124_data as data


X5 = frozenset((1, 120, 121, 122, 123))
O5 = frozenset((4, 33, 62, 91, 124))
O6 = O5 | {0}
Q = O6 | {31}
Q_SECOND = O6 | {93}


def won(marks):
    return any(line <= marks for line in LINES)


def no_four(x, o):
    return all(len(line & x) <= 3 for line in LINES if not line & o)


def tau(p):
    rank = (0, 3, 2, 1, 4)
    return point(*(rank[c] for c in xyz(p)))


@lru_cache(maxsize=2)
def family(which):
    assert which in (0, 1)
    name = "FIRST" if which == 0 else "SECOND"
    base = frozenset(getattr(data, name + "_BASE"))
    supports = getattr(data, name + "_SUPPORTS")
    coverage = zlib.decompress(base64.b85decode(getattr(data, name + "_COVERAGE")))
    variables = tuple(sorted(BOARD - base - Q))
    assert len(base) == 6 and len(variables) == 112
    assert len(coverage) == comb(len(variables), 2) == 6216
    assert all(1 <= c <= len(supports) for c in coverage)
    return base, variables, supports, coverage


def canonical(x, o, which):
    return ({tau(p) for p in x}, {tau(p) for p in o}) if which else (set(x), set(o))


def transport_slice(axis, masks):
    """Pull a tau-normalized five-slice certificate back to actual cells."""
    result = [0] * 5
    for p in BOARD:
        mapped = transform(p, axis)
        if masks[mapped % 5] >> (mapped // 5) & 1:
            actual = transform(tau(p), axis)
            result[actual % 5] |= 1 << (actual // 5)
    return [axis, result]


def table_reply(which, x8, o7):
    """Return an actual O8 move and its checked permanent certificate."""
    x, o = canonical(x8, o7, which)
    base, variables, supports, coverage = family(which)
    assert len(x) == 8 and o == Q and base <= x and not x & o
    assert not won(x)
    ranks = {p: i for i, p in enumerate(variables)}
    extra = sorted(ranks[p] for p in x - base)
    assert len(extra) == 2
    index = extra[0] + comb(extra[1], 2)
    final_o, axis, masks = supports[coverage[index] - 1]
    final_o = set(final_o)
    assert Q < final_o and len(final_o) == 8 and not final_o & x
    yp = next(iter(final_o - Q))
    if which:
        yp = tau(yp)
        certificate = transport_slice(axis, masks)
    else:
        certificate = [axis, list(masks)]
    actual_o = set(o7) | {yp}
    assert yp not in set(x8) | set(o7)
    check_cert(set(x8), actual_o, certificate)
    return yp, {"kind": "handoff", "x": sorted(x8), "o": sorted(actual_o),
                "certificate": certificate}


def check_components(record):
    """Check only cells and targets, without trusting discovery metadata."""
    x, o = set(record["x"]), set(record["o"])
    assert len(x) == len(o) and not x & o and x | o <= BOARD
    assert not won(x) and not won(o)
    used = set()
    protected = set()
    for rows in record["components"]:
        targets = [frozenset(row) for row in rows]
        assert all(len(row) == len(target) and len(target) >= 2
                   for row, target in zip(rows, targets))
        assert len(set(targets)) == len(targets)
        support = set().union(*targets)
        assert support <= BOARD and not support & (used | x | o)
        used |= support
        masks = tuple(sorted(sum(1 << p for p in target) for target in targets))
        assert defender(masks)
        for line in LINES:
            if any(target <= line for target in targets):
                protected.add(line)
        assert all(any(target <= line and not line & o for line in LINES)
                   for target in targets)
    assert all(line & o or line in protected for line in LINES)
    return len(record["components"]), len(used)


def component_handoff(x, o, record):
    assert set(record["x"]) == x and set(record["o"]) == o
    return {"kind": "component_handoff", "x": sorted(x), "o": sorted(o),
            "components": record["components"]}


def family_node(which, x7, o7):
    cx, co = canonical(x7, o7, which)
    base, variables, _, _ = family(which)
    assert len(cx) == 7 and co == Q and base <= cx
    assert len(cx - base) == 1 and cx - base <= set(variables)
    assert no_four(x7, o7)
    return {"kind": "family", "family": which,
            "x": sorted(x7), "o": sorted(o7)}


def start():
    return {"kind": "root", "x": sorted(X5), "o": sorted(O5)}


def advance(node, xp):
    """Consume one actual X move; return (actual O move, next state).

    Handoff states contain permanent certificates. Continuing them uses
    the standard local-game/pairing strategy, not this finite controller.
    """
    x, o = set(node["x"]), set(node["o"])
    assert xp in BOARD - x - o and not won(x) and not won(o)
    xx = x | {xp}
    assert not won(xx)
    kind = node["kind"]
    if kind == "root":
        assert x == X5 and o == O5
        if xp == 0:
            yp = 31
            return yp, component_handoff(xx, o | {yp}, data.EARLY_ZERO)
        yp = 0
        return yp, {"kind": "route", "x": sorted(xx), "o": sorted(o | {yp})}
    if kind == "route":
        assert len(x) == 6 and X5 <= x and o == O6
        assert no_four(xx, o)
        if {31, 93} <= xx:
            yp = 20
            return yp, component_handoff(xx, o | {yp}, data.BOTH_ENDPOINTS)
        if 31 in xx:
            yp = 93
            return yp, family_node(1, xx, o | {yp})
        yp = 31
        if 93 in xx:
            return yp, family_node(0, xx, o | {yp})
        return yp, {"kind": "counter", "x": sorted(xx), "o": sorted(o | {yp})}
    if kind == "counter":
        assert len(x) == 7 and X5 <= x and o == Q
        assert 93 not in x | o and no_four(x, o)
        if xp == 93:
            return table_reply(0, xx, o)
        yp = 93
        assert yp not in xx | o and won(o | {yp})
        return yp, {"kind": "OWIN", "x": sorted(xx), "o": sorted(o | {yp})}
    if kind == "family":
        assert len(x) == len(o) == 7
        return table_reply(node["family"], xx, o)
    raise AssertionError("The finite controller cannot advance a terminal handoff")


def verify_routing():
    assert len(X5) == len(O5) == 5 and not X5 & O5
    assert not won(X5) and not won(O5)
    assert max(len(line & X5) for line in LINES if not line & O5) == 1
    assert {tau(p) for p in BOARD} == BOARD and all(tau(tau(p)) == p for p in BOARD)
    assert {frozenset(tau(p) for p in line) for line in LINES} == set(LINES)
    assert {tau(p) for p in Q_SECOND} == Q
    assert X5 | {93} == set(data.FIRST_BASE)
    assert {tau(p) for p in X5 | {31}} == set(data.SECOND_BASE)

    for record, expected in ((data.EARLY_ZERO, (24, 110)),
                             (data.BOTH_ENDPOINTS, (19, 103))):
        assert check_components(record) == expected

    counts = Counter()
    extras = [Counter(), Counter()]
    counter_pairs = Counter()
    first_base, first_variables, _, _ = family(0)
    first_ranks = {p: i for i, p in enumerate(first_variables)}
    for x6 in sorted(BOARD - X5 - O5):
        y6, six = advance(start(), x6)
        assert y6 in BOARD - X5 - O5 - {x6}
        counts["X6"] += 1
        if six["kind"] == "component_handoff":
            counts["O6_direct"] += 1
            continue
        x, o = set(six["x"]), set(six["o"])
        assert max(len(line & x) for line in LINES if not line & o) <= 2
        for x7 in sorted(BOARD - x - o):
            y7, seven = advance(six, x7)
            assert y7 in BOARD - x - o - {x7}
            counts["X7"] += 1
            xx, oo = set(seven["x"]), set(seven["o"])
            assert no_four(xx, oo)
            kind = seven["kind"]
            if kind == "component_handoff":
                counts["O7_direct"] += 1
            elif kind == "family":
                which = seven["family"]
                cx, co = canonical(xx, oo, which)
                base, variables, _, _ = family(which)
                extra, = cx - base
                extras[which][extra] += 1
                assert co == Q and extra in variables
                counts["first_family" if which == 0 else "second_family"] += 1
            else:
                assert kind == "counter" and oo == Q and 93 not in xx
                missing = next(line - oo for line in LINES if len(line & oo) == 4
                               and line - oo == {93})
                assert missing == {93}
                a, b = sorted(first_ranks[p] for p in xx - X5)
                counter_pairs[a + comb(b, 2)] += 1
                assert xx | {93} == first_base | {first_variables[a], first_variables[b]}
                counts["counter"] += 1
    assert counts == {"X6": 115, "O6_direct": 1, "X7": 12882,
                      "O7_direct": 2, "first_family": 224,
                      "second_family": 224, "counter": 12432}
    for which in (0, 1):
        assert set(extras[which]) == set(family(which)[1])
        assert set(extras[which].values()) == {2}
    assert set(counter_pairs) == set(range(6216))
    assert set(counter_pairs.values()) == {2}

    # Exercise every table support through the actual-coordinate adapter.
    # The full table gate checks all positions; symmetry plus these exact
    # occupied-set checks binds those positions to the executable adapter.
    adapter_checks = 0
    for which in (0, 1):
        base, variables, supports, coverage = family(which)
        first_index = {}
        for index, token in enumerate(coverage):
            first_index.setdefault(token, index)
        assert set(first_index) == set(range(1, len(supports) + 1))
        for index in first_index.values():
            b = 1
            while comb(b + 1, 2) <= index:
                b += 1
            a = index - comb(b, 2)
            assert 0 <= a < b < len(variables)
            canonical_x = base | {variables[a], variables[b]}
            actual_x, actual_o = canonical(canonical_x, Q, which)
            yp, node = table_reply(which, actual_x, actual_o)
            assert set(node["x"]) == actual_x and set(node["o"]) == actual_o | {yp}
            adapter_checks += 1
    assert adapter_checks == 194

    # Both outcomes of an actual counter are tested through advance.
    _, six = advance(start(), 2)
    _, counter = advance(six, 3)
    assert counter["kind"] == "counter"
    assert advance(counter, 93)[1]["kind"] == "handoff"
    assert advance(counter, 5)[1]["kind"] == "OWIN"
    return dict(counts, table_adapter_checks=adapter_checks,
                supports=194, table_positions=12432, latest_handoff_round=8)


def verify(compiler="c++"):
    assert __debug__, "Assertions must remain enabled"
    with tempfile.TemporaryDirectory(prefix="fivecube-early124-reset-") as temporary:
        folder = Path(temporary)
        paths = []
        for which in (0, 1):
            base, variables, supports, coverage = family(which)
            table = {"base_x": sorted(base), "base_o": sorted(Q), "degree": 2,
                     "variables": list(variables), "supports": supports,
                     "total": 6216, "covered": 6216}
            table_path, coverage_path = folder / f"{which}.json", folder / f"{which}.coverage"
            table_path.write_text(json.dumps(table), encoding="utf-8")
            coverage_path.write_bytes(struct.pack("<6216I", *coverage))
            paths.append((table_path, coverage_path))
        verify_many(paths, compiler, audit_hall=True)
    report = verify_routing()
    print(json.dumps(report, indent=2, sort_keys=True))
    print("PASS: all115 X6 moves and every later legal X continuation; permanent defense or O win byO8")
    print("Starting position is the stated five-round root, not the empty board.")
    return report


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--compiler", default="c++")
    parser.add_argument("--report", type=Path)
    args = parser.parse_args()
    result = verify(args.compiler)
    if args.report:
        args.report.write_text(json.dumps(result, indent=2, sort_keys=True) + "\n")
