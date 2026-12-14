"""Complete 115-position collision family for the two diagonal endpoints.

The input contains only slice supports. Every local game and every actual
position's crossing matching is checked before a Family object is exposed.
"""
if not __debug__:
    raise RuntimeError('Run the collision checker with assertions enabled.')

from functools import lru_cache
from itertools import combinations
from pathlib import Path
import hashlib
import json
import time

from endpoint20_opposite_source import (BOARD, LINES, cells, won, prepare,
    matching, plan, advance, local_game, unique_object, reject_constant)

BASE_X = frozenset({1, 4, 31, 93, 120})
BASE_O = frozenset({0, 33, 62, 91, 124})
VARIABLES = tuple(sorted(BOARD-BASE_X-BASE_O))
FORMAT = 'opposite-general-collision-v1'
DATA = Path(__file__).with_suffix('.json')
DEPENDENCY = Path(__file__).with_name('endpoint20_opposite_source.py')


class Family:
    def __init__(self, path=DATA, *, text=None):
        raw = Path(path).read_bytes() if text is None else text
        if isinstance(raw, str):
            raw = raw.encode()
        assert isinstance(raw, bytes) and len(raw) <= 1 << 20
        self.input_sha256 = hashlib.sha256(raw).hexdigest()
        self.input_bytes = len(raw)
        data = json.loads(raw, object_pairs_hook=unique_object, parse_constant=reject_constant)
        assert isinstance(data, dict) and set(data) == {'format', 'base_x', 'base_o', 'supports'}
        assert data['format'] == FORMAT
        assert cells(data['base_x'], 5) == BASE_X and data['base_x'] == sorted(BASE_X)
        assert cells(data['base_o'], 5) == BASE_O and data['base_o'] == sorted(BASE_O)
        assert len(VARIABLES) == 115 and not won(BASE_X) and not won(BASE_O)
        assert isinstance(data['supports'], list) and 0 < len(data['supports']) <= 115
        local_game.cache_clear()
        self.prepared = tuple(prepare(row, BASE_X, BASE_O) for row in data['supports'])
        self.rows = tuple(entry[0] for entry in self.prepared)
        assert len(set(self.rows)) == len(self.rows)
        self.selected, missing = {}, []
        for variable in VARIABLES:
            x = BASE_X | {variable}
            assert len(x) == 6 and not won(x)
            for i, (row, local, groups, crossing, available) in enumerate(self.prepared):
                if variable == row[0] or variable in local:
                    continue
                if matching(crossing, available-{variable}) is not None:
                    self.selected[variable] = i
                    break
            else:
                missing.append(variable)
        if missing:
            raise ValueError('Uncovered collision variables: '+str(missing))
        assert set(self.selected) == set(VARIABLES)
        assert set(self.selected.values()) == set(range(len(self.rows)))
        self.fresh_local_games = local_game.cache_info().misses
        self.maximum_local_support = max(mask.bit_count() for _, _, masks in self.rows for mask in masks)
        if text is None:
            assert hashlib.sha256(Path(path).read_bytes()).hexdigest() == self.input_sha256

    def respond(self, raw):
        x = cells(raw, 6)
        assert BASE_X <= x and not x & BASE_O and not won(x)
        variable, = x-BASE_X
        return plan(x, BASE_O, self.prepared[self.selected[variable]])


@lru_cache(maxsize=1)
def family():
    return Family()


def respond(x6):
    return family().respond(x6)


def geometry():
    assert len(LINES) == 109
    assert all(len(left & right) <= 1 for left, right in combinations(LINES, 2))
    plane = frozenset(p for p in BOARD if p//25 == p//5 % 5)
    assert BASE_X | BASE_O <= plane
    assert all(line & BASE_O or len(line & plane) <= 1 for line in LINES)
    assert all(line & BASE_O or len(line & BASE_X) <= 1 for line in LINES)
    for variable in VARIABLES:
        x = BASE_X | {variable}
        assert all(line & BASE_O or len(line & x) <= 2 for line in LINES)
    return {'source_positions': 115, 'maximum_initial_X_incidence': 2}


def verify():
    started = time.monotonic()
    source_hash = hashlib.sha256(Path(__file__).read_bytes()).hexdigest()
    dependency_hash = hashlib.sha256(DEPENDENCY.read_bytes()).hexdigest()
    incidence = geometry()
    source = Family()
    later = 0
    for variable in VARIABLES:
        x = BASE_X | {variable}
        state = source.respond(x)
        assert cells(state['x']) == x and cells(state['o']) == BASE_O | {state['reply']}
        for xp in sorted(BOARD-x-cells(state['o']))[:2]:
            child = advance(state, xp)
            assert cells(child['x']) == x | {xp}
            assert cells(child['o']) == cells(state['o']) | {child['reply']}
            later += 1
    assert later == 230
    first = source.respond(BASE_X | {20})
    expected = json.dumps(first, sort_keys=True)
    first['components'][0][0].clear()
    assert json.dumps(source.respond(BASE_X | {20}), sort_keys=True) == expected
    assert hashlib.sha256(Path(__file__).read_bytes()).hexdigest() == source_hash
    assert hashlib.sha256(DEPENDENCY.read_bytes()).hexdigest() == dependency_hash
    return {'format': FORMAT, 'complete_collision_source': True, **incidence,
            'allocations': len(source.rows), 'fresh_local_games': source.fresh_local_games,
            'maximum_local_support': source.maximum_local_support,
            'actual_O6_responses': 115, 'later_actual_responses': later,
            'isolated_returned_policy_checks': 1, 'input_bytes': source.input_bytes,
            'input_sha256': source.input_sha256, 'reader_sha256': source_hash,
            'generic_reader_dependency_sha256': dependency_hash,
            'complete_opposite_B4_source_claimed': False,
            'empty_board_solution_claimed': False,
            'seconds': round(time.monotonic()-started, 3)}


if __name__ == '__main__':
    print(json.dumps(verify(), indent=2, sort_keys=True))
