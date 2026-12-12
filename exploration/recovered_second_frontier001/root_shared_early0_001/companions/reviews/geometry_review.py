"""Independent finite geometry review; no source completeness is inferred."""
if not __debug__:
    raise RuntimeError('Assertions required')
from collections import Counter
from itertools import combinations, product
from math import comb
from pathlib import Path
import hashlib
import json

HERE = Path(__file__).resolve().parent
ROOT = next(p for p in HERE.parents if (p/'ordinary-5x5x5/FiveCube/Board.lean').is_file())
PARENT = HERE.parent.parent
BOARD = frozenset(range(125))
BASE = frozenset((0, 1, 120))
BEFORE = frozenset((4, 31, 33, 62, 91))
FRAMES = {
    'main60': (BASE, BEFORE | {60}),
    'force90': (BASE | {60}, BEFORE | {90}),
    'force30': (BASE | {60, 90}, BEFORE | {30}),
}


def encoded(value):
    return (json.dumps(value, sort_keys=True, separators=(',', ':'), allow_nan=False)+'\n').encode()


def meta(path):
    raw = Path(path).read_bytes()
    return {'bytes': len(raw), 'sha256': hashlib.sha256(raw).hexdigest()}


def lines():
    result = set()
    # Endpoints determine an integral unit direction along each nonconstant axis.
    for p, q in combinations(product(range(5), repeat=3), 2):
        delta = tuple(b-a for a, b in zip(p, q))
        if not all(d in (-4, 0, 4) for d in delta):
            continue
        step = tuple(d//4 for d in delta)
        result.add(frozenset(25*(p[0]+k*step[0])+5*(p[1]+k*step[1])+p[2]+k*step[2]
                             for k in range(5)))
    assert len(result) == 109
    assert all(len(a & b) <= 1 for a, b in combinations(result, 2))
    return tuple(sorted(result, key=lambda row: tuple(sorted(row))))


LINES = lines()


def won(x):
    return any(line <= x for line in LINES)


def holes(x, o):
    return {next(iter(line-x)) for line in LINES if not line & o and len(line & x) == 4}


def frame_census(base, before):
    variables = tuple(sorted(BOARD-base-before))
    degree = 7-len(base)
    live = [sum(1 << p for p in line) for line in LINES if not line & before]
    fixed = sum(1 << p for p in base)
    flags = bytearray(comb(len(variables), degree))
    counts = Counter()
    forced = []
    for ranks in combinations(range(len(variables)), degree):
        index = sum(comb(rank, j+1) for j, rank in enumerate(ranks))
        x = fixed | sum(1 << variables[rank] for rank in ranks)
        pieces = [(line, (line & x).bit_count()) for line in live]
        if any(n == 5 for line, n in pieces):
            kind = 1
        else:
            current = {line & ~x for line, n in pieces if n == 4}
            if current:
                assert len(current) == 1
                kind = 2
                forced.append([index, next(iter(current)).bit_length()-1])
            else:
                pairs = [line & ~x for line, n in pieces if n == 3]
                kind = 3 if any(a != b and a & b for a, b in combinations(pairs, 2)) else 0
        flags[index] = kind
        counts[kind] += 1
    return {
        'base_X7': sorted(base), 'before_O6': sorted(before), 'degree': degree,
        'variables': len(variables), 'raw_H7': len(flags),
        'counts': {name: counts[i] for i, name in enumerate(('quiet', 'win', 'four', 'fork'))},
        'forced_indices_and_holes': forced,
        'classification_sha256': hashlib.sha256(flags).hexdigest(),
    }


def run():
    report_path = PARENT/'main_geometry001.json'
    prior = json.loads(report_path.read_text())
    assert prior['geometry_only'] is True and prior['complete_ordinary_controller'] is False
    assert prior['complete_earlier_prefix'] is False
    for name, pin in prior['proof_inputs'].items():
        assert meta(ROOT/name) == pin
    variables = sorted(BOARD-BASE-BEFORE)
    assert len(variables) == 117
    routes = Counter()
    forced = {}
    wins = []
    bindings = hashlib.sha256()
    for triple in combinations(variables, 3):
        x = BASE | frozenset(triple)
        if won(x):
            wins.append(sorted(x))
            continue
        current = holes(x, BEFORE)
        assert len(current) <= 1
        if current:
            q, = current
            forced[x] = q
            name = {60: 'main60', 90: 'force90', 30: 'force30'}.get(q, 'retime')
        else:
            q, name = (90, 'force90') if 60 in x else (60, 'main60')
        assert q in BOARD-x-BEFORE
        assert not holes(x, BEFORE | {q}) and not won(BEFORE | {q})
        if name != 'retime':
            target, before = FRAMES[name]
            assert target <= x and before == BEFORE | {q}
        else:
            assert not x & {60, 90} and q not in (30, 60, 90)
        routes['accepted_H6'] += 1
        routes['route_'+name] += 1
        bindings.update(encoded([sorted(x), q, name]))
    swaps = Counter()
    swapped_rows = []
    for x, h in sorted(forced.items(), key=lambda row: tuple(sorted(row[0]))):
        actual_o = BEFORE | {h}
        for p in sorted(BOARD-x-actual_o):
            xx = x | {p}
            assert not won(xx)
            if h in (30, 60, 90):
                name = {30: 'force30', 60: 'main60', 90: 'force90'}[h]
                base, virtual_o = FRAMES[name]
                assert base <= xx and virtual_o == actual_o
                swaps['compatible_'+name] += 1
            else:
                name, q = ('force90', 90) if p == 60 else ('main60', 60)
                base, virtual_o = FRAMES[name]
                assert base <= xx and not xx & virtual_o
                assert holes(xx, virtual_o) == {h}
                assert q in BOARD-xx-actual_o and actual_o | {q} == virtual_o | {h}
                swaps['forced_swap_'+name] += 1
                swapped_rows.append([sorted(x), h, p, q, name])
    root_rows = [{'x6': sorted(x), 'forced_O6': h}
                 for x, h in sorted(forced.items(), key=lambda row: tuple(sorted(row[0])))]
    assert wins == prior['excluded_genuine_X6_wins'] == [[0, 1, 30, 60, 90, 120]]
    assert routes == prior['route_counts'] and routes['accepted_H6'] == 260129
    assert len(forced) == prior['single_four_H6'] == 386
    assert swaps == prior['forced_seventh_counts']
    assert root_rows == prior['forced_H6_roots']
    assert bindings.hexdigest() == prior['binding_sha256']
    assert hashlib.sha256(encoded(swapped_rows)).hexdigest() == prior['forced_retiming_sha256']
    companions = {name: frame_census(*FRAMES[name]) for name in ('force90', 'force30')}
    for name, census in companions.items():
        wanted = prior['required_sources'][name]
        assert all(census[k] == value for k, value in wanted.items())
        assert census['counts']['win'] == census['counts']['fork'] == 0
    paths = [Path(__file__), PARENT/'main_geometry.py', report_path]
    pins = {str(p.relative_to(ROOT)): meta(p) for p in paths}
    pins.update(prior['proof_inputs'])
    result = {
        'format': 'SHARED-EARLY0-COMPANIONS-GEOMETRY-REVIEW-V1',
        'geometry_only': True, 'complete_source': False, 'complete_ordinary_controller': False,
        'independent_winning_lines': 109, 'raw_H6': 260130, 'accepted_H6': 260129,
        'current_four_H6': 386, 'route_counts': dict(sorted(routes.items())),
        'forced_seventh_counts': dict(sorted(swaps.items())),
        'root_binding_sha256': bindings.hexdigest(),
        'forced_retiming_sha256': hashlib.sha256(encoded(swapped_rows)).hexdigest(),
        'companion_frames': companions, 'proof_inputs': dict(sorted(pins.items())),
    }
    output = HERE/'geometry_review001.json'
    with output.open('xb') as stream:
        stream.write(encoded(result))
    print(json.dumps({'report': str(output.relative_to(ROOT)), 'pin': meta(output),
                      'frames': {k: v['counts'] for k, v in companions.items()},
                      'forced_seventh_counts': result['forced_seventh_counts']}, sort_keys=True), flush=True)


if __name__ == '__main__':
    run()
