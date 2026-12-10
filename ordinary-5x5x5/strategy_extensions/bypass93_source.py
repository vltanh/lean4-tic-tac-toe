"""Actual O6/O7 defense for the early-O3=0 interception at ghost endpoint 93.

At X6 >= {1,4,91,93,120}, O5={0,31,33,62,124}, block the sole
remaining carrier in x=y with O6=90, or 94 if X already owns 90. The
complete literal books then supply permanent O7 defenses. Construction
replays all 6,441 normal and 113 exceptional positions afresh.
"""
if not __debug__:
    raise RuntimeError('Run this checker with assertions enabled.')

from functools import lru_cache
from itertools import combinations
from pathlib import Path
import argparse
import hashlib
import json
import time

from endpoint20_opposite_source import (
    BOARD, LINES, cells, won, prepare, matching, plan, advance as permanent_advance,
    local_game, defender, unique_object, reject_constant,
)

HERE = Path(__file__).resolve().parent
DATA = Path(__file__).with_suffix('.json')
FORMAT = 'five-cube-bypass93-v1'
BASE_X = frozenset({1, 4, 91, 93, 120})
BASE_O = frozenset({0, 31, 33, 62, 124})
VARIABLES = tuple(sorted(BOARD-BASE_X-BASE_O))
FRAMES = {
    'normal': (BASE_X, BASE_O | {90}),
    'early90': (BASE_X | {90}, BASE_O | {94}),
}


def proof_inputs(path=DATA):
    paths = (Path(__file__), HERE/'endpoint20_opposite_source.py', Path(path))
    return {p.name: hashlib.sha256(p.read_bytes()).hexdigest() for p in paths}


def holes(x, o):
    return {next(iter(line-x)) for line in LINES if not line & o and len(line & x) == 4}


def geometry():
    plane = frozenset(p for p in BOARD if p//25 == p//5 % 5)
    rich = frozenset({90, 91, 92, 93, 94})
    assert len(LINES) == 109 and len(VARIABLES) == 115
    assert BASE_X | BASE_O <= plane
    assert tuple(line for line in LINES if line <= plane and not line & BASE_O) == (rich,)
    assert all(line & BASE_O or len(line & BASE_X) <= 2 for line in LINES)
    for variable in VARIABLES:
        x = BASE_X | {variable}
        q = 94 if variable == 90 else 90
        assert q in BOARD-x-BASE_O
        assert not won(x) and not holes(x, BASE_O)
        assert all(line & (BASE_O | {q}) or len(line & plane) <= 1 for line in LINES)
    for label, (base, before) in FRAMES.items():
        assert base | before <= plane and not base & before
        assert all(line & before or len(line & plane) <= 1 for line in LINES)
        assert all(line & before or len(line & base) <= 1 for line in LINES)
    return {'initial_X6_positions': 115, 'normal_X7_positions': 6441,
            'early90_X7_positions': 113, 'initial_current_fours': 0,
            'source_current_fours': 0, 'latest_permanent_handoff': 7}


class Family:
    """Expose the ordinary adapter only after both complete finite books pass."""
    def __init__(self, path=DATA):
        before = proof_inputs(path)
        raw = Path(path).read_bytes()
        assert len(raw) <= 4 << 20
        data = json.loads(raw, object_pairs_hook=unique_object, parse_constant=reject_constant)
        assert isinstance(data, dict)
        assert set(data) == {'format', 'base_x', 'base_o', 'books'}
        assert data['format'] == FORMAT
        assert cells(data['base_x'], 5) == BASE_X and data['base_x'] == sorted(BASE_X)
        assert cells(data['base_o'], 5) == BASE_O and data['base_o'] == sorted(BASE_O)
        assert isinstance(data['books'], dict) and set(data['books']) == set(FRAMES)
        self.geometry_report = geometry()
        self.prepared, self.rows, self.selected = {}, {}, {}
        self.positions = {}
        local_game.cache_clear()
        defender.cache_clear()
        for label, (base, o6) in FRAMES.items():
            rows = data['books'][label]
            assert isinstance(rows, list) and 0 < len(rows) <= (6441 if label == 'normal' else 113)
            prepared = tuple(prepare(row, base, o6) for row in rows)
            literal = tuple(entry[0] for entry in prepared)
            assert len(set(literal)) == len(literal), 'Duplicate allocation'
            variables = tuple(sorted(BOARD-base-o6))
            positions = tuple(combinations(variables, 7-len(base)))
            assert len(positions) == (6441 if label == 'normal' else 113)
            selected, missing = {}, []
            for extra in positions:
                marks = frozenset(extra)
                for index, (row, local, groups, crossing, available) in enumerate(prepared):
                    if marks & (local | {row[0]}):
                        continue
                    if matching(crossing, available-marks) is not None:
                        selected[extra] = index
                        break
                else:
                    missing.append(extra)
            if missing:
                raise ValueError(f'Incomplete {label} book: {len(missing)} missing positions; first={missing[0]}')
            assert set(selected.values()) == set(range(len(prepared))), 'Unused allocation'
            self.prepared[label], self.rows[label] = prepared, literal
            self.selected[label], self.positions[label] = selected, positions
        self.fresh_local_games = local_game.cache_info().misses
        self.maximum_local_support = max(mask.bit_count() for rows in self.rows.values()
                                         for _, _, masks in rows for mask in masks)
        assert proof_inputs(path) == before, 'Proof inputs changed during replay'
        self.input_hashes = dict(before)
        self.input_bytes = len(raw)

    def respond(self, raw):
        """Make the actual preparatory O6 move at any legal initial X6."""
        x = cells(raw, 6)
        assert BASE_X <= x and not x & BASE_O and not won(x)
        variable, = x-BASE_X
        assert variable in VARIABLES and not holes(x, BASE_O)
        label, q = ('early90', 94) if variable == 90 else ('normal', 90)
        assert q in BOARD-x-BASE_O and not won(BASE_O | {q})
        return {'kind': 'bypass93_wait', 'reply': q, 'book': label,
                'x': sorted(x), 'o': sorted(BASE_O | {q})}

    def source(self, label, raw):
        assert label in FRAMES
        x = cells(raw, 7)
        base, before = FRAMES[label]
        assert base <= x and not x & before and not won(x) and not holes(x, before)
        extra = tuple(sorted(x-base))
        return plan(x, before, self.prepared[label][self.selected[label][extra]])

    def advance(self, state, xp):
        if state['kind'] == 'permanent':
            return permanent_advance(state, xp)
        assert state['kind'] == 'bypass93_wait'
        x, o = cells(state['x'], 6), cells(state['o'], 6)
        assert state == self.respond(x)
        assert type(xp) is int and xp in BOARD-x-o
        return self.source(state['book'], x | {xp})


@lru_cache(maxsize=1)
def family():
    return Family()


def respond(x6):
    return family().respond(x6)


def advance(state, xp):
    return family().advance(state, xp)


def verify(path=DATA):
    started = time.monotonic()
    source = Family(path)
    entries = {a: source.respond(BASE_X | {a}) for a in VARIABLES}
    assert len(entries) == 115
    assert sum(state['book'] == 'normal' for state in entries.values()) == 114
    actual_handoffs = later = 0
    for label, positions in source.positions.items():
        base, before = FRAMES[label]
        for extra in positions:
            x = base | set(extra)
            if label == 'normal':
                a, b = extra
                first = source.advance(entries[a], b)
                second = source.advance(entries[b], a)
                assert first == second
                actual_handoffs += 2
            else:
                b, = extra
                first = source.advance(entries[90], b)
                actual_handoffs += 1
            assert first['kind'] == 'permanent' and cells(first['x']) == x
            assert cells(first['o']) == before | {first['reply']}
            if extra in positions[:8]:
                for xp in sorted(BOARD-x-cells(first['o']))[:2]:
                    child = source.advance(first, xp)
                    assert cells(child['x']) == x | {xp}
                    assert cells(child['o']) == cells(first['o']) | {child['reply']}
                    later += 1
    assert actual_handoffs == 2*6441+113 == 12995 and later == 32
    state = entries[2]
    first = source.advance(state, 5)
    expected = json.dumps(first, sort_keys=True)
    first['components'][0][0].clear()
    assert json.dumps(source.advance(state, 5), sort_keys=True) == expected
    assert proof_inputs(path) == source.input_hashes
    return {'format': FORMAT, 'complete_source': True, **source.geometry_report,
            'source_positions': 6554, 'actual_initial_responses': 115,
            'actual_ordered_O7_handoffs': actual_handoffs, 'later_actual_replies': later,
            'allocations': {label: len(rows) for label, rows in source.rows.items()},
            'fresh_local_games': source.fresh_local_games,
            'maximum_local_support': source.maximum_local_support,
            'isolated_returned_policy_checks': 1, 'proof_inputs': source.input_hashes,
            'input_bytes': source.input_bytes, 'complete_third_root_claimed_here': False,
            'empty_board_solution_claimed': False,
            'seconds': round(time.monotonic()-started, 3)}


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--input', type=Path, default=DATA)
    parser.add_argument('--report', type=Path)
    args = parser.parse_args()
    text = json.dumps(verify(args.input), indent=2, sort_keys=True)+'\n'
    if args.report:
        args.report.write_text(text)
    print(text, end='')
