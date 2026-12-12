"""Defensive components joined on a protected pair of cells.

A local component protects {p,q} when adjoining that two-cell Maker target
preserves a Maker--Breaker defense. Two such components with intersection
exactly {p,q} compose. See global_response_ports.md for the proof.

The masks below are proof candidates, not saved game outcomes. Every local
port can be recomputed by the existing exact local solver. Geometry and
monotone target deletion are checked from the 109 full winning lines.
"""
from collections import Counter, defaultdict
from functools import cache, lru_cache
from itertools import combinations
import json
from pathlib import Path
import sys

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "opening_reduction"))

from forcing_q3 import LINES, LINE_INDEX, planes
from local_defender import defender


def bits(mask):
    return {p for p in range(mask.bit_length()) if mask >> p & 1}


def mask(points):
    return sum(1 << p for p in points)


# (25-cell planar support mask, protected-pair masks).
# Each target is the intersection with a full planar carrier having >=3 cells.
PLANAR10_PORTS = (
    (375137, (65792,)),
    (463307, (65792,)),
    (463322, (262208,)),
    (867152, (262208,)),
    (1423712, (262208,)),
    (11997632, (262208,)),
    (17644352, (65792,)),
    (19944531, (1048592,)),
    (20010003, (16777217,)),
    (22024821, (1048592,)),
    (22025013, (16777217,)),
    (22646805, (16777217,)),
    (22843413, (1048592,)),
    (26236185, (16777217,)),
    (26498073, (1048592,)),
    (27726272, (65792,)),
)

PLANAR13_PORTS = (
    (368079, (4352,)),
    (368109, (69632,)),
    (375277, (69632,)),
    (376269, (69632,)),
    (382811, (262400,)),
    (472431, (69632,)),
    (472551, (69632,)),
    (472555, (69632,)),
    (474471, (4352,)),
    (482142, (266240,)),
    (482266, (266240,)),
    (482268, (266240,)),
    (490332, (4160,)),
    (499147, (4352,)),
    (499149, (4352,)),
    (505191, (4352,)),
    (506215, (4352,)),
    (867286, (266240,)),
    (873851, (65600,)),
    (881118, (4160,)),
    (881622, (266240,)),
    (883158, (266240,)),
    (998236, (4160,)),
    (1006428, (4160,)),
    (1012182, (4160,)),
    (1012186, (4160,)),
    (7704941, (327680,)),
    (7714272, (266240,)),
    (7715296, (266240,)),
    (7716288, (266240,)),
    (7845312, (4160,)),
    (12000736, (266240,)),
    (12039616, (4160,)),
    (12387187, (262145,)),
    (12419929, (65,)),
    (13996391, (320,)),
    (14097888, (266240,)),
    (14105952, (4160,)),
    (14130528, (4160,)),
    (14137696, (4160,)),
    (16102848, (4160,)),
    (16194912, (266240,)),
    (19930839, (1052672,)),
    (19930869, (4112,)),
    (19938169, (16777232,)),
    (19945175, (1052672,)),
    (19947221, (1052672,)),
    (20157139, (17825792,)),
    (20173847, (16781312,)),
    (20174871, (16781312,)),
    (20175893, (16781312,)),
    (20284219, (17039360,)),
    (20284251, (32769, 528, 576, 768, 33024, 262400, 1048832, 16777472, 33280, 262656, 1049088, 16777728, 98304, 294912, 1081344, 16809984, 1310720, 17039360, 17825792)),
    (20284281, (9, 24, 264, 65544, 262152, 2097160, 16777224, 65552, 262160, 2097168, 16777232, 2097216, 327680, 2162688, 16842752, 2359296, 17039360, 3145728, 18874368)),
    (20284282, (17039360,)),
    (20648179, (17,)),
    (20699157, (4097,)),
    (20743003, (1048832,)),
    (20775291, (33, 524289, 48, 524304, 96, 288, 65568, 524320, 1048608, 524352, 589824, 786432, 17301504)),
    (20775801, (9, 24, 72, 264, 262152, 2097160, 16777224, 2097168, 2097216, 2097408, 2162688, 3145728, 18874368)),
    (20808057, (9, 2097153, 24, 264, 65544, 262152, 1048584, 2097160, 2097216, 2162688, 2359296, 3145728, 18874368)),
    (20808523, (1048832,)),
    (20808537, (9, 65, 257, 1048577, 2097153, 24, 72, 264, 262152, 1048584, 2097160, 320, 1048640, 2097216, 1048832, 2097408, 2162688, 3145728, 18874368)),
    (20822041, (1048577,)),
    (22034237, (16781312,)),
    (22034333, (16781312,)),
    (22034361, (16781312,)),
    (22042871, (1052672,)),
    (22043255, (1052672,)),
    (22043379, (1052672,)),
    (22043891, (4112,)),
    (22050713, (4097,)),
    (22474781, (1052672,)),
    (22475801, (4112,)),
    (22649879, (16781312,)),
    (22748183, (16781312,)),
    (22764563, (4097,)),
    (22780947, (16781312,)),
    (22867997, (1052672,)),
    (22999065, (1052672,)),
    (23557056, (69632,)),
    (23558976, (4352,)),
    (23925596, (320,)),
    (24066880, (4352,)),
    (24081216, (4352,)),
    (24125045, (4112,)),
    (24125141, (4112,)),
    (24138995, (4112,)),
    (24140019, (4112,)),
    (24369173, (4097,)),
    (24762389, (4097,)),
    (24845331, (4097,)),
    (24859667, (4097,)),
    (26229619, (1048577,)),
    (26236349, (16781312,)),
    (26243517, (16781312,)),
    (26244021, (4097,)),
    (26244533, (16781312,)),
    (26575707, (513, 32769, 528, 32784, 576, 768, 33024, 33280, 262656, 16777728, 98304, 294912, 1081344)),
    (26575731, (3, 8388609, 18, 66, 258, 65538, 1048578, 8388610, 8388672, 8388864, 8650752, 9437184, 25165824)),
    (26645401, (17,)),
    (26837371, (16777280,)),
    (27066747, (33, 524304, 96, 288, 65568, 524320, 1048608, 16777248, 65600, 524352, 1048640, 16777280, 589824, 1114112, 16842752, 786432, 1572864, 17301504, 17825792)),
    (27067003, (1114112,)),
    (27067243, (1114112,)),
    (27067251, (3, 65537, 262145, 1048577, 8388609, 18, 66, 65538, 262146, 1048578, 8388610, 8388864, 327680, 1114112, 8454144, 1310720, 8650752, 9437184, 25165824)),
    (27099507, (3, 18, 66, 258, 65538, 8388610, 16777218, 80, 272, 8388624, 16777232, 320, 8388672, 16777280, 8388864, 16777472, 8650752, 9437184, 25165824)),
    (27099514, (16777280,)),
    (27099987, (3, 18, 66, 65538, 262146, 8388610, 16777218, 8388624, 8388864, 8454144, 8650752, 9437184, 25165824)),
    (27113491, (16777232,)),
    (27136441, (17825792,)),
    (27145245, (1052672,)),
    (27153437, (1052672,)),
    (27161621, (1052672,)),
    (27178005, (4112,)),
    (27624313, (65552,)),
    (27751360, (69632,)),
    (28148083, (272,)),
    (28268992, (4352,)),
    (28672633, (65552,)),
    (28672851, (32769, 528, 576, 32832, 768, 33280, 66048, 1049088, 16777728, 98304, 294912, 1081344, 16809984)),
    (28672857, (17, 65, 513, 32769, 65537, 80, 528, 32784, 65552, 576, 32832, 65600, 768, 33280, 66048, 16777728, 98304, 294912, 1081344)),
    (28694336, (65600,)),
    (28935001, (65,)),
    (29131123, (272,)),
    (29163891, (17, 33, 257, 262145, 524289, 48, 272, 262160, 524304, 96, 288, 262176, 524320, 1048608, 262400, 524544, 589824, 786432, 17301504)),
    (29163897, (33, 524304, 96, 288, 262176, 524320, 1048608, 16777248, 524544, 589824, 786432, 1572864, 17301504)),
    (29164339, (262145,)),
    (29185376, (262400,)),
    (30217046, (327680,)),
    (30227392, (69632,)),
    (30235584, (69632,)),
    (30243264, (69632,)),
    (30366144, (4352,)),
    (30422937, (4097,)),
    (30431129, (4097,)),
    (30437813, (4097,)),
    (30438197, (4097,)),
    (30856217, (4112,)),
    (30863385, (4112,)),
    (31241237, (4112,)),
    (31339541, (4112,)),
    (31945536, (69632,)),
    (32332224, (4352,)),
)


def planar_carriers():
    return ([{5*r+c for c in range(5)} for r in range(5)]
            + [{5*r+c for r in range(5)} for c in range(5)]
            + [{6*r for r in range(5)}, {4+4*r for r in range(5)}])


@cache
def local_templates():
    result = []
    carriers = planar_carriers()
    for name, source, size, count in [('ten', PLANAR10_PORTS, 10, 8),
                                      ('thirteen', PLANAR13_PORTS, 13, 10)]:
        for support_mask, port_masks in source:
            support = bits(support_mask)
            rows = [(i, sorted(line & support)) for i, line in enumerate(carriers)
                    if len(line & support) >= 3]
            assert len(support) == size and len(rows) == count
            assert {p for _, t in rows for p in t} == support
            assert all(len(bits(p)) == 2 and bits(p) <= support for p in port_masks)
            result.append({'kind': name, 'support': sorted(support), 'rows': rows,
                           'ports': [sorted(bits(p)) for p in port_masks]})
    assert len(result) == 160
    return result


def verify_local_ports():
    count = 0
    for template in local_templates():
        targets = tuple(mask(t) for _, t in template['rows'])
        for pair in template['ports']:
            assert defender(targets + (mask(pair),))
            count += 1
    return {'planar_templates': len(local_templates()),
            'protected_pair_certificates': count}


@cache
def geometric_port_kernels():
    result = []
    carriers = planar_carriers()
    for name, embed in planes():
        mapping = {p: embed(p//5, p%5) for p in range(25)}
        carrier_map = [LINE_INDEX[frozenset(mapping[p] for p in line)]
                       for line in carriers]
        for template in local_templates():
            rows = [(carrier_map[i], sorted(mapping[p] for p in target))
                    for i, target in template['rows']]
            result.append({'kind': template['kind'], 'plane': name,
                           'support': sorted(mapping[p] for p in template['support']),
                           'rows': rows,
                           'ports': [sorted(mapping[p] for p in pair)
                                     for pair in template['ports']]})
    assert len(result) == 3360
    return result


@cache
def full_pair_glues():
    """Compose before filtering occupied cells; O deletion happens afterwards.

    Restrict to distinct planes. Their only common full carrier is the line
    through the shared protected pair. Replace its two original targets by
    the stronger pair target, preserving exactly the augmented local game.
    """
    kernels = geometric_port_kernels()
    by_port = defaultdict(list)
    for i, kernel in enumerate(kernels):
        for pair in kernel['ports']:
            by_port[tuple(pair)].append(i)
    seen = set()
    result = []
    for pair, candidates in sorted(by_port.items()):
        for i, j in combinations(candidates, 2):
            left, right = kernels[i], kernels[j]
            if left['plane'] == right['plane']:
                continue
            if set(left['support']) & set(right['support']) != set(pair):
                continue
            common = {line for line, _ in left['rows']} & {line for line, _ in right['rows']}
            assert len(common) == 1
            shared_line, = common
            assert set(pair) <= LINES[shared_line]
            assert all(set(pair) <= set(target)
                       for line, target in left['rows'] + right['rows']
                       if line == shared_line)
            rows = tuple(sorted([(line, tuple(target))
                                 for line, target in left['rows'] + right['rows']
                                 if line != shared_line] + [(shared_line, pair)]))
            if rows in seen:
                continue
            seen.add(rows)
            result.append({'kind': 'protected-pair-glue', 'parts': [i, j],
                           'port': list(pair), 'full_rows': rows})
    return result


def geometric_pair_glues(o=(), x=()):
    """Yield defensive compounds after deleting O-blocked carrier targets.

    An O preclaim may lie in an original local support or in the shared pair.
    Remove its blocked carriers first. No surviving target then uses O's cell.
    Likewise an X cell used only by removed targets does not invalidate the
    weakened component. The retained support, not the original one, is tested.
    """
    o, x = set(o), set(x)
    seen = set()
    for compound in full_pair_glues():
        rows = [(i, target) for i, target in compound['full_rows'] if not LINES[i] & o]
        if not rows:
            continue
        support = {p for _, target in rows for p in target}
        assert not support & o
        if support & x:
            continue
        key = tuple(rows)
        if key in seen:
            continue
        seen.add(key)
        yield dict(compound, lines=[i for i, _ in rows],
                   targets=[list(t) for _, t in rows], support=sorted(support))


def verify_glue(compound, o=(), x=(), exact_union=False):
    kernels = geometric_port_kernels()
    left, right = [kernels[i] for i in compound['parts']]
    pair = set(compound['port'])
    assert len(pair) == 2
    assert set(left['support']) & set(right['support']) == pair
    for part in (left, right):
        assert sorted(pair) in part['ports']
        assert defender(tuple(mask(t) for _, t in part['rows']) + (mask(pair),))
        assert all(set(t) <= LINES[i] for i, t in part['rows'])
    # The retained full rows are the minimal targets of the literal union
    # plus the common pair. This check does not trust a saved game outcome.
    raw = {frozenset(t) for _, t in left['rows'] + right['rows']} | {frozenset(pair)}
    minimal = {t for t in raw if not any(s < t for s in raw)}
    assert {frozenset(t) for _, t in compound['full_rows']} == minimal
    assert len(compound['full_rows']) == len(minimal)
    assert len({i for i, _ in compound['full_rows']}) == len(compound['full_rows'])
    assert all(set(t) <= LINES[i] for i, t in compound['full_rows'])
    rows = [(i, tuple(t)) for i, t in compound['full_rows'] if not LINES[i] & set(o)]
    support = {p for _, t in rows for p in t}
    assert not support & (set(o) | set(x))
    if 'lines' in compound:
        assert list(zip(compound['lines'], map(tuple, compound['targets']))) == rows
        assert sorted(support) == compound['support']
    if exact_union:
        assert defender(tuple(mask(t) for _, t in rows))
    return len(support), len(rows)


if __name__ == '__main__':
    import argparse
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--exact-example', action='store_true')
    args = parser.parse_args()
    if not __debug__:
        raise SystemExit('Run with assertions enabled.')
    report = verify_local_ports()
    full = full_pair_glues()
    report['full_geometric_compounds'] = len(full)
    report['full_size_counts'] = {str(k): v for k, v in Counter(
        (len({p for _, t in g['full_rows'] for p in t}), len(g['full_rows']))
        for g in full).items()}
    for name, o, x in [('noncentral_o4', {4,33,62,91}, {1}),
                       ('center_o5', {0,4,33,91,124}, {62})]:
        compounds = list(geometric_pair_glues(o, x))
        for g in compounds:
            verify_glue(g, o, x)
        report[name] = {'valid_weakened_compounds': len(compounds),
                        'size_counts': {str(k): v for k, v in Counter(
                            (len(g['support']), len(g['lines'])) for g in compounds).items()}}
    if args.exact_example:
        example = next(g for g in geometric_pair_glues({4,33,62,91}, {1})
                       if len(g['support']) == 24 and len(g['lines']) == 19)
        assert verify_glue(example, {4,33,62,91}, {1}, exact_union=True) == (24,19)
        report['24_cell_example_independent_exact_minimax'] = True
    print(json.dumps(report, indent=2))
