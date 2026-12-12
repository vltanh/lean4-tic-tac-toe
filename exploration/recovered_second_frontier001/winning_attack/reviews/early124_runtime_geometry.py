"""Independent finite timing check; no certificate/source/controller replay."""
from collections import Counter
from itertools import combinations
from pathlib import Path
import hashlib
import json
import sys

sys.dont_write_bytecode = True
HERE = Path(__file__).resolve().parent
ROOT = next(p for p in HERE.parents if (p / 'ordinary-5x5x5/FiveCube/Board.lean').is_file())
sys.path.insert(0, str(ROOT))
from exploration.recovered_second_frontier001.root_early124.controller_proof import domains as d
from exploration.recovered_second_frontier001.root_early124.guards import domains as gd

BOARD = frozenset(range(125))
coords = {p: (p // 25, p // 5 % 5, p % 5) for p in BOARD}
# Opposite endpoints, rather than the implementation's start/direction generator.
LINES = set()
for a, b in combinations(BOARD, 2):
    delta = tuple(v - u for u, v in zip(coords[a], coords[b]))
    if all(t in (-4, 0, 4) for t in delta):
        LINES.add(frozenset(sum((coords[a][j] + k * delta[j] // 4) * (25, 5, 1)[j]
                               for j in range(3)) for k in range(5)))
assert len(LINES) == 109 and LINES == set(d.LINES) == set(gd.LINES)

def won(x):
    return any(line <= x for line in LINES)

def holes(x, o):
    return {next(iter(line - x)) for line in LINES if not line & o and len(line & x) == 4}

def safe(x, o):
    assert not x & o and not won(x) and not won(o)

def pending(x, o):
    safe(x, o)
    assert len(x) == len(o) and not holes(x, o)

B = frozenset((1, 123, 124))
O4 = frozenset((0, 31, 62, 120))
O5 = O4 | {4}
N6 = O5 | {91}
A = B | {33}
Q = N6 | {93}
C = B | {91, 93}
D = B | {4}
SPECS = {
    'late93': (A | {93}, N6),
    'early91_main': (B | {91}, O5 | {93}),
    'early4_main': (D, O4 | {64, 91}),
    'early4_91': (D | {91}, O4 | {64, 93}),
    'early4_64': (D | {64}, O4 | {34, 93}),
    'early91_axis_main': (C, O5 | {63, 92}),
    'early91_axis92': (C | {92}, O5 | {63, 90}),
    'early91_axis9290': (C | {92, 90}, O5 | {63, 94}),
    'early91_axis63': (C | {63}, O5 | {33, 92}),
    'early91_axis6392': (C | {63, 92}, O5 | {33, 90}),
    'early4_9193_axis': (D | {91, 93}, O4 | {64, 63, 92}),
    'early4_9193_axis92': (D | {91, 92, 93}, O4 | {64, 63, 90}),
    'early4_64_93_h8': (D | {64, 93}, O4 | {34, 91, 104}),
    'first_h3_collision': (frozenset((1, 33, 63, 91, 93, 123, 124)),
                            frozenset((0, 3, 4, 31, 62, 120))),
}
assert SPECS == d.SPECS
count = Counter()

def before_reply(name, x, before):
    base, expected = SPECS[name]
    assert base <= x and before == expected and len(x) == len(before) + 1
    safe(x, before)
    count['source_calls_' + name] += 1

def table_pending(name, x, after):
    base, expected = SPECS[name]
    assert base <= x and after == expected
    pending(x, after)
    count['pending_' + name] += 1

first = {}
for extra in combinations(sorted(BOARD - B - O5), 3):
    x = B | frozenset(extra)
    hs = holes(x, O5)
    if hs:
        assert len(hs) == 1 and not won(x)
        first[tuple(sorted(x))] = next(iter(hs))
assert first == d.first_blocks() and len(first) == 36

late = {}
for line in LINES:
    if line & Q:
        continue
    for h in line - A:
        x = A | (line - {h})
        if len(x) == 7 and 93 not in x:
            safe(x, N6)
            assert holes(x, N6) == {h}
            late[tuple(sorted(x))] = h
assert late == d.late_blocks() and len(late) == 48
guard_keys = {(tuple(row['x']), tuple(row['before'])) for row in gd.census()['entries']}
assert len(guard_keys) == 48

def guard(x, before):
    assert (tuple(sorted(x)), tuple(sorted(before))) in guard_keys
    safe(x, before)
    count['exact_guard_bindings'] += 1

def universal_exchange(x, actual_before, h):
    assert len(x) == 8 and A <= x
    safe(x, Q)
    assert holes(x, Q) == {h}
    assert 93 in BOARD - x - actual_before
    assert Q | {h} == actual_before | {93}
    old_x = d.image(x, d.NORMAL_MOTION)
    assert {1, 93, 120} <= old_x and not won(old_x)
    assert not old_x & frozenset((0, 4, 31, 33, 62, 91, 124))
    count['forced_universal_exchanges'] += 1

for raw, h in first.items():
    x6 = frozenset(raw)
    actual_before = O5 | {h}
    pending(x6, actual_before)
    if h not in (3, 33, 63, 93):
        assert not x6 & {33, 91, 93}
    for p in sorted(BOARD - x6 - actual_before):
        x7 = x6 | {p}
        safe(x7, actual_before)
        count['first_block_X7_bindings'] += 1
        if h in (3, 33, 63, 93):
            if p != 91:
                if h == 33:
                    assert 91 in BOARD - x7 - actual_before
                    assert won(actual_before | {91})
                    count['first_carrier_actual_wins'] += 1
                elif h == 93:
                    assert A <= x7 and actual_before | {91} == Q
                    pending(x7, Q)
                    count['first_carrier_normal_waits'] += 1
                else:
                    before_reply('late93', x7, N6)
                    assert holes(x7, N6) == {h}
                    assert N6 | {h} == actual_before | {91}
                    count['first_carrier_h_91_exchanges'] += 1
            elif h == 93:
                before_reply('early91_main', x7, actual_before)
            elif h == 3:
                before_reply('first_h3_collision', x7, actual_before)
            else:
                label = 'early91_axis_main' if h == 63 else 'early91_axis63'
                table_pending(label, x7, actual_before | {92})
        elif p == 91:
            source_before = O5 | {93}
            before_reply('early91_main', x7, source_before)
            assert holes(x7, source_before) == {h}
            assert source_before | {h} == actual_before | {93}
            count['first_ordinary_h_93_exchanges'] += 1
        elif p == 33:
            assert late[tuple(sorted(x7))] == h
            pending(x7, actual_before | {91})
            count['first_to_late_waits'] += 1
        else:
            o7 = actual_before | {91}
            pending(x7, o7)
            assert 33 in BOARD - x7 - o7 and won(o7 | {33})
            count['first_counter_states'] += 1
            count['first_counter_safe_declines'] += len(BOARD - x7 - o7) - 1
            if 93 in x7:
                guard(x7 | {33}, o7)
            else:
                universal_exchange(x7 | {33}, o7, h)

for raw, h in late.items():
    x7 = frozenset(raw)
    actual_before = N6 | {h}
    pending(x7, actual_before)
    for p in sorted(BOARD - x7 - actual_before):
        x8 = x7 | {p}
        count['late_block_X8_bindings'] += 1
        if p == 93:
            guard(x8, actual_before)
        else:
            universal_exchange(x8, actual_before, h)

# Endpoint/corner selector safety, without any source query.
for pair in combinations(sorted(BOARD - C - O5 - {63}), 2):
    x7 = C | frozenset(pair)
    o6 = O5 | {63}
    q = next(p for p in (92, 90, 94) if p not in x7 | o6)
    label = {92: 'early91_axis_main', 90: 'early91_axis92', 94: 'early91_axis9290'}[q]
    table_pending(label, x7, o6 | {q})
    count['carrier_main_X7_states'] += 1

for mode, x6, o6, labels in (
    ('carrier63', C | {63}, O5 | {33}, ('early91_axis63', 'early91_axis6392')),
    ('carrier4', D | {91, 93}, O4 | {64, 63}, ('early4_9193_axis', 'early4_9193_axis92')),
):
    pending(x6, o6)
    for p in sorted(BOARD - x6 - o6):
        x7 = x6 | {p}
        q = 92 if 92 not in x7 else 90
        table_pending(labels[q == 90], x7, o6 | {q})
        count[mode + '_X7_states'] += 1

xy = tuple(25 * coords[p][1] + 5 * coords[p][0] + coords[p][2] for p in BOARD)
assert xy == d.CORNER_MOTION
for motion in (xy, d.NORMAL_MOTION):
    assert set(motion) == BOARD and all(motion[motion[p]] == p for p in BOARD)
    assert {frozenset(motion[p] for p in e) for e in LINES} == LINES
x6, o6 = D | {64, 93}, O4 | {34, 91}
pending(x6, o6)
assert d.image(x6, xy) == x6 and d.image(o6, xy) == o6
assert xy[24] == 104 and xy[104] == 24
for p in sorted(BOARD - x6 - o6):
    x7 = x6 | {p}
    q = 104 if 104 not in x7 else 24
    motion = xy if q == 24 else tuple(range(125))
    table_pending('early4_64_93_h8', d.image(x7, motion), d.image(o6 | {q}, motion))
    count['corner_X7_bindings'] += 1

for pair in combinations(sorted(BOARD - D - O4 - {64}), 2):
    x6 = D | frozenset(pair)
    safe(x6, O4 | {64})
    assert not holes(x6, O4 | {64})
    count['early4_O64_no_first_four'] += 1
for p in sorted(BOARD - D - {64} - O4 - {34}):
    x6 = D | {64, p}
    safe(x6, O4 | {34})
    assert not holes(x6, O4 | {34})
    count['early4_O34_no_first_four'] += 1

assert count['first_block_X7_bindings'] == 36 * 113
assert count['late_block_X8_bindings'] == 48 * 111
assert count['carrier_main_X7_states'] == 6441
assert count['carrier63_X7_states'] == count['carrier4_X7_states'] == count['corner_X7_bindings'] == 113
result = {'format': 'EARLY124-RUNTIME-INDEPENDENT-GEOMETRY-V1', 'pass': True,
          'lines': 109, 'first_block_roots': 36, 'late_block_roots': 48,
          'counts': dict(sorted(count.items())), 'source_replay': False,
          'controller_replay': False, 'whole_family_completeness_claim': False,
          'check_code_sha256': hashlib.sha256(Path(__file__).read_bytes()).hexdigest()}
print(json.dumps(result, sort_keys=True, separators=(',', ':')))
