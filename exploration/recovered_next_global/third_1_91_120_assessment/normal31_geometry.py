"""Finite O3=31 reduction and exact completed-source membership scan.

No certificate archive is replayed or searched. A matching entry names an
existing complete source at identical occupied sets, not a new source proof.
"""
if not __debug__:
    raise RuntimeError('Assertions required')
from collections import Counter
from itertools import combinations
from math import comb
from pathlib import Path
import hashlib
import json
import sys

HERE = Path(__file__).resolve().parent
ROOT = next(p for p in HERE.parents if (p/'ordinary-5x5x5/FiveCube/Board.lean').is_file())
CASE = ROOT/'ordinary-5x5x5'
EXT = CASE/'strategy_extensions'
sys.path[:0] = [str(CASE), str(EXT)]
import opening_known_sources as geometry
from early91_121 import domains as early
from six_121 import domains as six
import bypass31_source as bypass31
import bypass93_source as bypass93
from normal_six import domains as normal

BOARD = frozenset(range(125))
P = frozenset((1, 91, 120))
O3 = frozenset((31, 33, 62))
O4 = O3 | {0}
O5 = O4 | {124}
B93 = P | {93}


def meta(path):
    raw = path.read_bytes()
    return {'bytes': len(raw), 'sha256': hashlib.sha256(raw).hexdigest()}


def encoded(value):
    return (json.dumps(value, sort_keys=True, separators=(',', ':'))+'\n').encode()


def image(x, m):
    return frozenset(m[p] for p in x)


def main():
    raw, motions, _, _ = geometry.geometry()
    lines = tuple(frozenset(geometry.cells(x)) for x in raw)
    def maximum(x, o):
        return max((len(line & x) for line in lines if not line & o), default=0)
    def holes(x, o):
        return {next(iter(line-x)) for line in lines if not line & o and len(line & x) == 4}
    assert maximum(P, O3) == 1
    assert frozenset((0, 31, 62, 93, 124)) in lines
    assert frozenset((30, 31, 32, 33, 34)) in lines
    assert early.O5 == six.O5 == bypass93.BASE_O == O5
    assert early.B == frozenset((1, 91, 93, 121))
    assert six.A == frozenset((1, 93, 121))
    assert bypass93.BASE_X == B93 | {4}
    assert normal.A == frozenset((1, 120))
    assert normal.C == frozenset((0, 4, 33, 62, 91, 124))

    specs = [('bypass93_source', bypass93.BASE_X, bypass93.BASE_O),
             ('bypass31_source', bypass31.BASE, bypass31.BEFORE),
             ('early91_121', early.B, early.O5),
             ('six_121', six.A, six.O5)]
    images = []
    for name, base, before in specs:
        for mi, m in enumerate(motions):
            if image(before, m) == O5:
                images.append((name, image(base, m), mi))
    normal_images = [(image(normal.A, m), image(normal.C, m), mi)
                     for mi, m in enumerate(motions) if O5 < image(normal.C, m)]
    counter_fifths = {P | frozenset(pair) for pair in combinations(sorted(BOARD-P-O5), 2)}
    assert len(counter_fifths) == 6786
    named_fifths = {}
    for x in sorted(counter_fifths, key=lambda x: tuple(sorted(x))):
        assert maximum(x, O5) <= 3
        # If93 is absent, X6=93 is the only continuation avoiding O6=93 win.
        # If93 is already present, every next X still contains this envelope.
        envelope = x | {93}
        for name, base, mi in images:
            if base <= envelope:
                named_fifths[x] = {'source': name, 'motion': mi, 'required_X': sorted(base)}
                break
    marker_fifths = {x for x in counter_fifths if x & {4, 121}}
    assert len(marker_fifths) == 231 and marker_fifths <= named_fifths.keys()

    source_bindings, normal_bindings, unmatched = {}, {}, []
    source_routes, preparation = Counter(), Counter()
    variables = sorted(BOARD-B93-O5)
    assert len(variables) == 116
    for a, b in combinations(variables, 2):
        x = B93 | {a, b}
        assert not any(line <= x for line in lines)
        key = ','.join(map(str, sorted(x)))
        for name, base, mi in images:
            if base <= x:
                source_bindings[key] = {'source': name, 'motion': mi, 'required_X': sorted(base)}
                source_routes[name] += 1
                break
        else:
            for base, o6, mi in normal_images:
                q, = o6-O5
                if base <= x and q not in x and not holes(x, o6):
                    normal_bindings[key] = {'source': 'normal_six', 'motion': mi,
                                            'actual_O6': q, 'required_X': sorted(base), 'actual_O6_set': sorted(o6)}
                    source_routes['normal_six'] += 1
                    break
            else:
                unmatched.append(sorted(x))
        q = 90 if 90 not in x else 94 if 94 not in x else 92
        assert q in BOARD-x-O5 and (not holes(x, O5) or holes(x, O5) == {q})
        assert maximum(x, O5 | {q}) <= 3
        preparation[q] += 1
    assert sum(preparation.values()) == comb(116, 2) == 6670

    def frame(name, base, before, degree):
        variables = sorted(BOARD-base-before)
        lb = sum(1 << p for p in base)
        live = [sum(1 << p for p in line) for line in lines if not line & before]
        counts = Counter()
        for extras in combinations(variables, degree):
            x = lb | sum(1 << p for p in extras)
            ns = [(line, (line & x).bit_count()) for line in live]
            if any(n == 5 for _, n in ns):
                counts['win'] += 1
                continue
            h = {line & ~x for line, n in ns if n == 4}
            if h:
                counts['single_four' if len(h) == 1 else 'double_four'] += 1
                continue
            tails = [line & ~x for line, n in ns if n == 3]
            fork = any(a != b and a & b for i, a in enumerate(tails) for b in tails[:i])
            counts['quiet_fork' if fork else 'quiet'] += 1
        return {'name': name, 'base_x': sorted(base), 'before_o': sorted(before),
                'extra_X': degree, 'variables': len(variables),
                'positions': comb(len(variables), degree), 'geometry': dict(counts),
                'complete_source_claimed': False}

    frames = [frame('normal93_main', B93, O5 | {90}, 3),
              frame('normal93_early90', B93 | {90}, O5 | {94}, 2),
              frame('normal93_90_94', B93 | {90, 94}, O5 | {92}, 1)]
    assert preparation == {90: 6555, 94: 114, 92: 1}
    # The two other initial branches are kept explicit, with no source claim.
    assert len(BOARD-P-O3) == 119
    initial = {'completed_fourth_entries': [37, 57], 'completed_actual_O4': 4,
               'early_zero_X4': 0, 'early_zero_proposed_O4': 124,
               'other_X4_choices': 116, 'other_proposed_O4': 0,
               'normal_X4_X5_histories': 116*117,
               'corner_X4_X5_histories': 117,
               'normal_counter_fifths_124_free': 6786,
               'normal_already_owned124_fifths': 117,
               'owned124_proposed_O5': 32,
               'owned124_counter_endpoints': [30, 34],
               'owned124_interception_X5': sorted(P | {32, 124}),
               'early_zero_interception_X5': sorted(P | {0, 30})}
    assert all(maximum(P | {124, a}, O4) <= 3 for a in BOARD-P-O4-{124})
    assert frozenset((30, 31, 32, 33, 34)) <= O4 | {32, 30, 34}

    # Check the additional published swapped-four source separately; it was
    # not needed by the main fixed-O3/source-prefix inventory.
    swapped = []
    for mi, m in enumerate(motions):
        x, o = image({1, 4, 57, 91}, m), image({0, 31, 33, 62}, m)
        if P < x and {33, 62} <= o:
            p, = x-P
            for q3 in o-{33, 62}:
                q4, = o-{33, 62, q3}
                swapped.append({'X4': p, 'O3': q3, 'O4': q4, 'motion': mi})

    paths = {Path(__file__), HERE/'assessment.json', Path(geometry.__file__),
             Path(early.__file__), Path(six.__file__), Path(normal.__file__),
             Path(bypass31.__file__), Path(bypass93.__file__)}
    for package in ('early91_121', 'six_121', 'normal_six', 'swapped_four'):
        paths.update(CASE/package/name for name in ('README.md', 'verify.py'))
        if (CASE/package/'strategy.py').exists():
            paths.add(CASE/package/'strategy.py')
    for name in ('bypass31_source.json', 'bypass31_source_replay.json',
                 'bypass93_source.json', 'bypass93_source_replay.json'):
        paths.add(EXT/name)
    manifest_path = CASE/'early91_121/manifest.json'
    paths.add(manifest_path)
    for name, pin in json.loads(manifest_path.read_text())['files'].items():
        path = manifest_path.parent/name
        assert meta(path) == pin
        paths.add(path)
    pins = {str(p.relative_to(ROOT)): meta(p) for p in sorted(paths)}
    report = {'format': 'THIRD-1-91-120-O3-31-STRUCTURAL-ASSESSMENT-V1',
              'root_x3': sorted(P), 'after_O3': sorted(O3),
              'live_X_pair_carriers_after_O3': 0, 'initial_partition': initial,
              'normal_O5': sorted(O5), 'normal_H6_base': sorted(B93),
              'normal_H6_states': 6670, 'normal_H6_old_source_routes': dict(source_routes),
              'normal_H6_unmatched_by_listed_sources': len(unmatched),
              'normal_fifths_with_exact_old_H6_envelopes': len(named_fifths),
              'fixed4_or121_fifth_subfamily': 231,
              'remaining_proposed_H7_source_frames': frames,
              'H6_preparation_counts': dict(preparation),
              'additional_swapped_four_transports': swapped,
              'old_source_memberships': source_bindings,
              'old_normal_six_after_O6_memberships': normal_bindings,
              'missing_H6_rows': unmatched,
              'no_source_archive_replayed': True, 'no_native_search': True,
              'new_complete_third_or_fifth_claimed': False,
              'source_interfaces_still_need_a_dedicated_actual_adapter_gate': True,
              'all_other_finite_counter_guards_remain_explicit_obligations': True,
              'proof_inputs': pins}
    output = HERE/'normal31_geometry.json'
    assert not output.exists()
    output.write_bytes(encoded(report))
    print(json.dumps({'normal_fifths_reusable': len(named_fifths),
                      'normal_H6_routes': dict(source_routes), 'unmatched_H6': len(unmatched),
                      'new_frames': frames, 'swapped_four': swapped,
                      'output': meta(output)}), flush=True)


if __name__ == '__main__':
    main()
