"""Independent replay of every normal hole93 root and all future X play.

No discovery library or coverage array is used. A literal O8 certificate
handles X8=31; all other legal X8 choices permit an actual O8 win at31.
"""
from argparse import ArgumentParser
from itertools import combinations, product
from pathlib import Path
import gzip
import hashlib
import json
import resource
import sys
from time import monotonic

if not __debug__:
    raise RuntimeError('Run the independent checker with assertions enabled.')

HERE = Path(__file__).resolve().parent
CASE = HERE.parent
sys.path.insert(0, str(CASE))
from three_round import verify as v
from endpoint93 import strategy as s

BOARD = frozenset(range(125))
A = frozenset((1, 120))
C = frozenset((0, 4, 33, 62, 91, 124))
O7 = C | {93}


def geometry():
    result = set()
    for direction in product((-1, 0, 1), repeat=3):
        if next((d for d in direction if d), 0) != 1:
            continue
        for start in product(range(5), repeat=3):
            if all(0 <= a + 4 * b < 5 for a, b in zip(start, direction)):
                line = frozenset(sum((start[j] + t * direction[j]) * (25, 5, 1)[j]
                                     for j in range(3)) for t in range(5))
                assert line not in result
                result.add(line)
    assert len(result) == 109 and result == {frozenset(line) for line in v.LINES}
    assert all(len(a & b) <= 1 for a, b in combinations(result, 2))
    return tuple(sorted(result, key=lambda line: tuple(sorted(line))))


def bounded_games():
    raw = v.defender
    completed, calls = {}, 0
    def exact(edges):
        nonlocal calls
        if edges not in completed:
            answer = raw(edges)
            if len(completed) >= 16384:
                completed.clear()
            completed[edges] = answer
            calls += 1
            if calls % 128 == 0:
                raw.cache_clear()
        return completed[edges]
    v.defender = exact
    return raw


def roots(lines):
    live = [line for line in lines if 93 in line and not line & C]
    assert len(live) == 4 and all(not line & A for line in live)
    result = {}
    for line in live:
        required = A | (line - {93})
        assert len(required) == 6
        variables = BOARD - required - C - {31, 93}
        assert len(variables) == 111
        for p in variables:
            x7 = required | {p}
            assert not any(e <= x7 for e in lines)
            holes = {next(iter(e - x7)) for e in lines
                     if not e & C and len(e & x7) == 4}
            assert holes == {93}
            key = tuple(sorted(x7 | {31}))
            assert key not in result
            result[key] = x7
    assert len(result) == 444
    assert sum(bool(x & {3, 37, 57, 94}) for x in result.values()) == 16
    return result


def exercise_interface(path, free_roots, occupied_roots):
    """Run the actual response functions on all 49,728 X8 histories."""
    family = s.EndpointFamily(path)
    count = direct = wins = 0
    raw = bounded_games()
    try:
        for source in list(free_roots) + occupied_roots:
            x = frozenset(source)
            q7, node = s.start(x)
            assert q7 == 93 and set(node['o']) == O7
            for xp in BOARD - x - O7:
                q, child = s.advance(node, xp, family)
                xx, oo = set(child['x']), set(child['o'])
                assert q in BOARD - x - O7 - {xp}
                assert xx == x | {xp} and oo == O7 | {q}
                if child['mode'] == 'OWIN':
                    assert any(line <= oo for line in s.LINES)
                    wins += 1
                else:
                    assert child['mode'] == 'handoff' and 31 in xx
                    # advance checks this actual certificate independently.
                    assert len(xx) == len(oo) == 8
                    direct += 1
                count += 1
    finally:
        v.defender = raw
        v.local_setup.cache_clear()
        raw.cache_clear()
    assert (count, direct, wins) == (49728, 888, 48840)
    return {'actual_x8_choices': count, 'handoff_histories': direct, 'o_win_histories': wins}


def verify(path=HERE / 'collisions.json.gz'):
    resource.setrlimit(resource.RLIMIT_AS, (512 << 20, 512 << 20))
    start = monotonic()
    lines = geometry()
    expected = roots(lines)
    with gzip.open(path, 'rb') as source:
        raw_data = source.read((2 << 20) + 1)
    assert len(raw_data) <= 2 << 20
    def reject_constant(value):
        raise ValueError('Nonfinite JSON constant: ' + value)
    data = json.loads(raw_data, object_pairs_hook=v.unique_object, parse_constant=reject_constant)
    assert set(data) == {'format', 'count', 'max_round', 'roots'}
    assert data['format'] == 'five-cube-normal-hole93-complete-v1'
    assert type(data['count']) is int and data['count'] == 444
    assert type(data['max_round']) is int and data['max_round'] == 8
    assert isinstance(data['roots'], list) and len(data['roots']) == 444
    seen = set()
    raw = bounded_games()
    try:
        for index, row in enumerate(data['roots']):
            assert set(row) == {'x', 'o', 'reply', 'certificate'}
            x, o = v.cells(row['x']), v.cells(row['o'])
            key = tuple(sorted(x))
            assert key in expected and key not in seen and o == O7
            seen.add(key)
            q = row['reply']
            assert type(q) is int and q in BOARD - x - o
            assert len(x) == 8 and len(o) == 7 and not x & o and not v.won(x)
            v.check_cert(x, o | {q}, row['certificate'])
            if index % 128 == 0:
                v.local_setup.cache_clear()
    finally:
        v.defender = raw
        v.local_setup.cache_clear()
        raw.cache_clear()
    assert seen == set(expected)
    ordinary_wins = collisions = 0
    for x7 in expected.values():
        assert len(x7) == 7 and not x7 & O7 and {31, 93}.isdisjoint(x7)
        assert not any(e <= O7 for e in lines)
        assert all(e & O7 or len(e & x7) <= 3 for e in lines)
        for xp in BOARD - x7 - O7:
            xx = x7 | {xp}
            assert not any(e <= xx for e in lines)
            if xp == 31:
                assert tuple(sorted(xx)) in seen
                collisions += 1
            else:
                assert 31 in BOARD - xx - O7 and any(e <= O7 | {31} for e in lines)
                ordinary_wins += 1
    assert (ordinary_wins, collisions) == (48840, 444)
    occupied_roots = []
    occupied_responses = 0
    for line in lines:
        if 93 not in line or line & C:
            continue
        x7 = A | {31} | (line - {93})
        assert len(x7) == 7 and not x7 & O7
        assert {next(iter(e - x7)) for e in lines
                if not e & C and len(e & x7) == 4} == {93}
        assert all(e & O7 or len(e & x7) <= 2 for e in lines)
        occupied_roots.append(sorted(x7))
        for xp in BOARD - x7 - O7:
            xx = x7 | {xp}
            assert tuple(sorted(xx)) in seen and not any(e <= xx for e in lines)
            occupied_responses += 1
    assert len(occupied_roots) == 4 and occupied_responses == 444
    adapter = exercise_interface(path, expected.values(), occupied_roots)
    result = {'format': 'five-cube-normal-hole93-verified-v1',
              'x7_base': sorted(A), 'o6': sorted(C), 'forced_o7': 93,
              'empty_at_x7': [93], 'roots': 448,
              'endpoint_free_roots': 444, 'occupied31_roots': occupied_roots,
              'new_roots_beyond_marker_and_first_sources': 432,
              'actual_x8_choices': ordinary_wins + collisions + occupied_responses,
              'ordinary_o8_wins': ordinary_wins, 'distinct_direct_o8_defenses': collisions,
              'literal_defense_histories': collisions + occupied_responses,
              'adapter': adapter,
              'max_round': 8, 'earlier_opening_claim': False,
              'sha256': hashlib.sha256(path.read_bytes()).hexdigest(),
              'seconds': round(monotonic() - start, 3)}
    print(json.dumps(result, indent=2), flush=True)
    print('VERIFIED all 448 hole93 roots and 49,728 actual X8 choices through O8;',
          '444 distinct literal defenses.', flush=True)
    return result


if __name__ == '__main__':
    parser = ArgumentParser()
    parser.add_argument('--archive', type=Path, default=HERE / 'collisions.json.gz')
    parser.add_argument('--report', type=Path)
    args = parser.parse_args()
    result = verify(args.archive)
    if args.report:
        args.report.write_text(json.dumps(result, indent=2) + '\n')
