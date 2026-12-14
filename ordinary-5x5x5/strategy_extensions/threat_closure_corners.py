"""One ordinary controller closes all six corner-hole early-four branches.

Default verification replays all eight complete finite tables, all eight
component certificates, four exact canonical routings and six normalizations.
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
from types import SimpleNamespace
import zlib

HERE=Path(__file__).resolve().parent
CASE=HERE.parent
sys.path.insert(0,str(HERE))
sys.path.insert(0,str(CASE))
from bulk_verify.verify import verify_many
from three_round.verify import check_cert
from four_round.verify import transform
from threat_closure_geometry import BOARD,LINES,point,xyz
from threat_closure_h124 import won,no_four,tau,canonical,transport_slice,check_components,component_handoff
import threat_closure_h124_data as axis1_data
import threat_closure_h0_data as diag1_data
import threat_closure_corner19_data as new_data

O4=frozenset((4,33,62,91))
Q=frozenset((0,4,31,33,62,91,124))
Q_SECOND=frozenset((0,4,33,62,91,93,124))

class CornerCase:
    def __init__(self,name,shape,anchor,source):
        self.name=name
        self.x5=frozenset(({120,121,122,123} if shape=='axis' else {30,60,90,120})|{anchor})
        self.o5=O4|({124} if shape=='axis' else {0})
        self.corner=next(iter({0,124}-self.o5))
        self.o6=self.o5|{self.corner}
        self.data=source
    @lru_cache(maxsize=8)
    def family(self, which):
        assert which in (0, 1)
        name = 'FIRST' if which == 0 else 'SECOND'
        base = frozenset(getattr(self.data, name + '_BASE'))
        supports = getattr(self.data, name + '_SUPPORTS')
        coverage = zlib.decompress(base64.b85decode(getattr(self.data, name + '_COVERAGE')))
        variables = tuple(sorted(BOARD - base - Q))
        assert len(base) == 6 and len(variables) == 112
        assert len(coverage) == comb(len(variables), 2) == 6216
        assert all((1 <= c <= len(supports) for c in coverage))
        return (base, variables, supports, coverage)

    def table_reply(self, which, x8, o7):
        """Return an actual O8 move and its checked permanent certificate."""
        x, o = canonical(x8, o7, which)
        base, variables, supports, coverage = self.family(which)
        assert len(x) == 8 and o == Q and (base <= x) and (not x & o)
        assert not won(x)
        ranks = {p: i for i, p in enumerate(variables)}
        extra = sorted((ranks[p] for p in x - base))
        assert len(extra) == 2
        index = extra[0] + comb(extra[1], 2)
        final_o, axis, masks = supports[coverage[index] - 1]
        final_o = set(final_o)
        assert Q < final_o and len(final_o) == 8 and (not final_o & x)
        yp = next(iter(final_o - Q))
        if which:
            yp = tau(yp)
            certificate = transport_slice(axis, masks)
        else:
            certificate = [axis, list(masks)]
        actual_o = set(o7) | {yp}
        assert yp not in set(x8) | set(o7)
        check_cert(set(x8), actual_o, certificate)
        return (yp, {'kind': 'handoff', 'x': sorted(x8), 'o': sorted(actual_o), 'certificate': certificate})

    def family_node(self, which, x7, o7):
        cx, co = canonical(x7, o7, which)
        base, variables, _, _ = self.family(which)
        assert len(cx) == 7 and co == Q and (base <= cx)
        assert len(cx - base) == 1 and cx - base <= set(variables)
        assert no_four(x7, o7)
        return {'kind': 'family', 'family': which, 'x': sorted(x7), 'o': sorted(o7)}

    def start(self):
        return {'kind': 'root', 'x': sorted(self.x5), 'o': sorted(self.o5)}

    def advance(self, node, xp):
        """Consume one actual X move; return (actual O move, next state).

        Handoff states contain permanent certificates. Continuing them uses
        the standard local-game/pairing strategy, not this finite controller.
        """
        x, o = (set(node['x']), set(node['o']))
        assert xp in BOARD - x - o and (not won(x)) and (not won(o))
        xx = x | {xp}
        assert not won(xx)
        kind = node['kind']
        if kind == 'root':
            assert x == self.x5 and o == self.o5
            if xp == self.corner:
                yp = 31
                return (yp, component_handoff(xx, o | {yp}, self.data.EARLY_ZERO))
            yp = self.corner
            return (yp, {'kind': 'route', 'x': sorted(xx), 'o': sorted(o | {yp})})
        if kind == 'route':
            assert len(x) == 6 and self.x5 <= x and (o == self.o6)
            assert no_four(xx, o)
            if {31, 93} <= xx:
                yp = 20
                return (yp, component_handoff(xx, o | {yp}, self.data.BOTH_ENDPOINTS))
            if 31 in xx:
                yp = 93
                return (yp, self.family_node(1, xx, o | {yp}))
            yp = 31
            if 93 in xx:
                return (yp, self.family_node(0, xx, o | {yp}))
            return (yp, {'kind': 'counter', 'x': sorted(xx), 'o': sorted(o | {yp})})
        if kind == 'counter':
            assert len(x) == 7 and self.x5 <= x and (o == Q)
            assert 93 not in x | o and no_four(x, o)
            if xp == 93:
                return self.table_reply(0, xx, o)
            yp = 93
            assert yp not in xx | o and won(o | {yp})
            return (yp, {'kind': 'OWIN', 'x': sorted(xx), 'o': sorted(o | {yp})})
        if kind == 'family':
            assert len(x) == len(o) == 7
            return self.table_reply(node['family'], xx, o)
        raise AssertionError('The finite controller cannot advance a terminal handoff')

    def verify_routing(self):
        assert len(self.x5) == len(self.o5) == 5 and (not self.x5 & self.o5)
        assert not won(self.x5) and (not won(self.o5))
        assert max((len(line & self.x5) for line in LINES if not line & self.o5)) == 1
        assert {tau(p) for p in BOARD} == BOARD and all((tau(tau(p)) == p for p in BOARD))
        assert {frozenset((tau(p) for p in line)) for line in LINES} == set(LINES)
        assert {tau(p) for p in Q_SECOND} == Q
        assert self.x5 | {93} == set(self.data.FIRST_BASE)
        assert {tau(p) for p in self.x5 | {31}} == set(self.data.SECOND_BASE)
        for record in (self.data.EARLY_ZERO, self.data.BOTH_ENDPOINTS):
            check_components(record)
        counts = Counter()
        extras = [Counter(), Counter()]
        counter_pairs = Counter()
        first_base, first_variables, _, _ = self.family(0)
        first_ranks = {p: i for i, p in enumerate(first_variables)}
        for x6 in sorted(BOARD - self.x5 - self.o5):
            y6, six = self.advance(self.start(), x6)
            assert y6 in BOARD - self.x5 - self.o5 - {x6}
            counts['X6'] += 1
            if six['kind'] == 'component_handoff':
                counts['O6_direct'] += 1
                continue
            x, o = (set(six['x']), set(six['o']))
            assert max((len(line & x) for line in LINES if not line & o)) <= 2
            for x7 in sorted(BOARD - x - o):
                y7, seven = self.advance(six, x7)
                assert y7 in BOARD - x - o - {x7}
                counts['X7'] += 1
                xx, oo = (set(seven['x']), set(seven['o']))
                assert no_four(xx, oo)
                kind = seven['kind']
                if kind == 'component_handoff':
                    counts['O7_direct'] += 1
                elif kind == 'family':
                    which = seven['family']
                    cx, co = canonical(xx, oo, which)
                    base, variables, _, _ = self.family(which)
                    extra, = cx - base
                    extras[which][extra] += 1
                    assert co == Q and extra in variables
                    counts['first_family' if which == 0 else 'second_family'] += 1
                else:
                    assert kind == 'counter' and oo == Q and (93 not in xx)
                    missing = next((line - oo for line in LINES if len(line & oo) == 4 and line - oo == {93}))
                    assert missing == {93}
                    a, b = sorted((first_ranks[p] for p in xx - self.x5))
                    counter_pairs[a + comb(b, 2)] += 1
                    assert xx | {93} == first_base | {first_variables[a], first_variables[b]}
                    counts['counter'] += 1
        assert counts == {'X6': 115, 'O6_direct': 1, 'X7': 12882, 'O7_direct': 2, 'first_family': 224, 'second_family': 224, 'counter': 12432}
        for which in (0, 1):
            assert set(extras[which]) == set(self.family(which)[1])
            assert set(extras[which].values()) == {2}
        assert set(counter_pairs) == set(range(6216))
        assert set(counter_pairs.values()) == {2}
        adapter_checks = 0
        for which in (0, 1):
            base, variables, supports, coverage = self.family(which)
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
                yp, node = self.table_reply(which, actual_x, actual_o)
                assert set(node['x']) == actual_x and set(node['o']) == actual_o | {yp}
                adapter_checks += 1
        assert adapter_checks == sum((len(self.family(i)[2]) for i in (0, 1)))
        _, six = self.advance(self.start(), 2)
        _, counter = self.advance(six, 3)
        assert counter['kind'] == 'counter'
        assert self.advance(counter, 93)[1]['kind'] == 'handoff'
        assert self.advance(counter, 5)[1]['kind'] == 'OWIN'
        return dict(counts, table_adapter_checks=adapter_checks, supports=adapter_checks, table_positions=12432, latest_handoff_round=8)


def old_source(module, early_name):
    names = [prefix + suffix for prefix in ("FIRST", "SECOND")
             for suffix in ("_BASE", "_SUPPORTS", "_COVERAGE")]
    result = {name: getattr(module, name) for name in names}
    result["EARLY_ZERO"] = getattr(module, early_name)
    result["BOTH_ENDPOINTS"] = module.BOTH_ENDPOINTS
    return SimpleNamespace(**result)


CASES = {
    "axis1": CornerCase("axis1", "axis", 1, old_source(axis1_data, "EARLY_ZERO")),
    "diag1": CornerCase("diag1", "diag", 1, old_source(diag1_data, "EARLY_124")),
    "axis19": CornerCase("axis19", "axis", 19, SimpleNamespace(**new_data.CASES["axis19"])),
    "diag19": CornerCase("diag19", "diag", 19, SimpleNamespace(**new_data.CASES["diag19"])),
}


def g(p):
    x, y, z = xyz(p)
    return point(x, 4-z, 4-y)


def h(p):
    x, y, z = xyz(p)
    return point(y, 4-z, 4-x)


NORMALIZATION = {
    0: ("diag1", tuple(range(125))),
    124: ("axis1", tuple(range(125))),
    24: ("diag19", tuple(map(g, range(125)))),
    100: ("axis19", tuple(map(g, range(125)))),
    20: ("axis19", tuple(map(h, range(125)))),
    104: ("diag19", tuple(map(h, range(125)))),
}


def physical_root(hole):
    assert hole in NORMALIZATION
    line, = [line for line in LINES if {120, hole} <= line]
    x = frozenset({1, 120} | (line - {hole}))
    o = O4 | {hole}
    assert len(x) == len(o) == 5 and not x & o
    return x, o


@lru_cache(maxsize=3)
def inverse(mapping):
    assert set(mapping) == BOARD
    return tuple(mapping.index(p) for p in range(125))


@lru_cache(maxsize=9)
def slice_axis(mapping, axis):
    # These normalizations take every coordinate slice onto a coordinate
    # slice. The exact cell test determines the output axis and proves it
    # for all five slices, without inferring it from a matrix convention.
    images = [{mapping[p] for p in BOARD if xyz(p)[axis] == s}
              for s in range(5)]
    candidates = [a for a in range(3)
                  if all(len({xyz(p)[a] for p in image}) == 1 for image in images)]
    assert len(candidates) == 1
    out_axis = candidates[0]
    assert len({xyz(next(iter(image)))[out_axis] for image in images}) == 5
    return out_axis


def mapped_slice(certificate, mapping):
    axis, masks = certificate
    out_axis = slice_axis(mapping, axis)
    result = [0] * 5
    expected = set()
    for p in BOARD:
        c = transform(p, axis)
        if masks[c % 5] >> (c // 5) & 1:
            q = mapping[p]
            expected.add(q)
            d = transform(q, out_axis)
            result[d % 5] |= 1 << (d // 5)
    actual = {p for p in BOARD
              if result[transform(p, out_axis) % 5] >> (transform(p, out_axis) // 5) & 1}
    assert actual == expected
    return [out_axis, result]


def start(hole):
    """Start at the actual five-round root whose forced O5 move was hole."""
    name, mapping = NORMALIZATION[hole]
    x, o = physical_root(hole)
    assert {mapping[p] for p in x} == CASES[name].x5
    assert {mapping[p] for p in o} == CASES[name].o5
    return {"kind": "normalized", "hole": hole, "x": sorted(x), "o": sorted(o),
            "node": CASES[name].start()}


def advance(state, xp):
    """Return an actual-board O reply and transported continuation state."""
    assert state["kind"] == "normalized"
    hole = state["hole"]
    name, mapping = NORMALIZATION[hole]
    back = inverse(mapping)
    x, o = set(state["x"]), set(state["o"])
    assert xp in BOARD - x - o
    assert {mapping[p] for p in x} == set(state["node"]["x"])
    assert {mapping[p] for p in o} == set(state["node"]["o"])
    yp, child = CASES[name].advance(state["node"], mapping[xp])
    actual_yp = back[yp]
    xx, oo = x | {xp}, o | {actual_yp}
    assert actual_yp in BOARD - xx - o
    assert {back[p] for p in child["x"]} == xx
    assert {back[p] for p in child["o"]} == oo
    kind = child["kind"]
    if kind == "handoff":
        certificate = mapped_slice(child["certificate"], back)
        check_cert(xx, oo, certificate)
        return actual_yp, {"kind": kind, "x": sorted(xx), "o": sorted(oo),
                           "certificate": certificate}
    if kind == "component_handoff":
        record = {"x": sorted(xx), "o": sorted(oo),
                  "components": [[[back[p] for p in target] for target in component]
                                 for component in child["components"]]}
        check_components(record)
        return actual_yp, dict(record, kind=kind)
    if kind == "OWIN":
        assert won(oo) and not won(xx)
        return actual_yp, {"kind": kind, "x": sorted(xx), "o": sorted(oo)}
    return actual_yp, {"kind": "normalized", "hole": hole,
                       "x": sorted(xx), "o": sorted(oo), "node": child}


def verify_normalization():
    images = set()
    for hole, (name, mapping) in NORMALIZATION.items():
        assert set(mapping) == BOARD
        assert {frozenset(mapping[p] for p in line) for line in LINES} == set(LINES)
        assert {mapping[p] for p in O4} == O4
        assert mapping[120] == 120
        for axis in range(3):
            slice_axis(mapping, axis)
            slice_axis(inverse(mapping), axis)
        x, o = physical_root(hole)
        assert max(len(line & x) for line in LINES if not line & o) == 1
        assert {mapping[p] for p in x} == CASES[name].x5
        assert {mapping[p] for p in o} == CASES[name].o5
        images.add((frozenset(x), frozenset(o)))
        back = inverse(mapping)
        # Verify all four terminal routes through the actual-board wrapper.
        assert advance(start(hole), back[CASES[name].corner])[1]["kind"] == "component_handoff"
        _, six = advance(start(hole), back[31])
        assert advance(six, back[93])[1]["kind"] == "component_handoff"
        _, six = advance(start(hole), back[2])
        _, seven = advance(six, back[3])
        assert advance(seven, back[93])[1]["kind"] == "handoff"
        assert advance(seven, back[5])[1]["kind"] == "OWIN"
    assert len(images) == 6
    return {"physical_corner_roots": 6, "canonical_roots": 4,
            "physical_terminal_adapter_checks": 24}


def verify(compiler="c++"):
    assert __debug__, "Assertions must remain enabled"
    with tempfile.TemporaryDirectory(prefix="fivecube-corner-resets-") as temporary:
        folder = Path(temporary)
        paths = []
        for name, case in CASES.items():
            for which in (0, 1):
                base, variables, supports, coverage = case.family(which)
                table = {"base_x": sorted(base), "base_o": sorted(Q), "degree": 2,
                         "variables": list(variables), "supports": supports,
                         "total": 6216, "covered": 6216}
                table_path = folder / f"{name}_{which}.json"
                coverage_path = folder / f"{name}_{which}.coverage"
                table_path.write_text(json.dumps(table), encoding="utf-8")
                coverage_path.write_bytes(struct.pack("<6216I", *coverage))
                paths.append((table_path, coverage_path))
        verify_many(paths, compiler, audit_hall=True)
    reports = {name: case.verify_routing() for name, case in CASES.items()}
    report = dict(verify_normalization(), cases=reports, supports=sum(r["supports"] for r in reports.values()),
                  table_positions=8*6216, latest_handoff_round=8)
    assert report["supports"] == 749
    print(json.dumps(report, indent=2, sort_keys=True))
    print("PASS: every later X move from all six corner-hole roots; O win or permanent defense byO8")
    print("The other26 early-four roots and the empty-board outcome are not claimed here.")
    return report


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--compiler", default="c++")
    parser.add_argument("--report", type=Path)
    args = parser.parse_args()
    report = verify(args.compiler)
    if args.report:
        args.report.write_text(json.dumps(report, indent=2, sort_keys=True) + "\n")
