"""Fresh permanent defense for the endpoint20 opposite counter source.

An input is only a list of slice supports. Family() checks every local game
and all 6,441 actual-position matchings before exposing a complete controller.
No source coverage map, solver outcome, or transported matching is accepted.
"""
if not __debug__:
    raise RuntimeError('Run this checker with assertions enabled.')

from collections import Counter
from functools import cache, lru_cache
from itertools import combinations, product
from math import comb
from pathlib import Path
import argparse
import hashlib
import json
import time

BOARD = frozenset(range(125))
BASE_X = frozenset({1, 4, 20, 31, 120})
BASE_O = frozenset({0, 33, 62, 91, 93, 124})
COLLISION_X = frozenset({1, 4, 20, 31, 93, 120})
COLLISION_O = frozenset({0, 33, 62, 91, 124})
VARIABLES = tuple(sorted(BOARD-BASE_X-BASE_O))
PAIRS = tuple(combinations(VARIABLES, 2))
DATA = Path(__file__).with_suffix('.json')
FORMAT = 'endpoint20-opposite-source-v1'


def xyz(p):
    return p//25, p//5 % 5, p % 5


def fresh_lines():
    lines = set()
    for direction in product((-1, 0, 1), repeat=3):
        if next((d for d in direction if d), 0) != 1:
            continue
        for start in product(range(5), repeat=3):
            if all(0 <= a+4*d < 5 for a, d in zip(start, direction)):
                lines.add(frozenset(25*(start[0]+t*direction[0])
                    +5*(start[1]+t*direction[1])+start[2]+t*direction[2]
                    for t in range(5)))
    assert len(lines) == 109
    return tuple(sorted(lines, key=lambda line: tuple(sorted(line))))


LINES = fresh_lines()


def won(marks):
    return any(line <= marks for line in LINES)


def cells(raw, size=None):
    assert isinstance(raw, (list, tuple, set, frozenset))
    assert all(type(p) is int and p in BOARD for p in raw)
    result = frozenset(raw)
    assert len(result) == len(raw) and (size is None or len(result) == size)
    return result


def bits(points):
    return sum(1 << p for p in points)


def bit_moves(mask):
    while mask:
        low = mask & -mask
        mask -= low
        yield low


@cache
def defender(edges):
    """Exact Maker-first local game, including every Maker move."""
    if not edges:
        return True
    if any(edge.bit_count() < 2 for edge in edges):
        return False
    active = 0
    for edge in edges:
        active |= edge
    for xp in bit_moves(active):
        shortened = tuple(sorted({edge & ~xp for edge in edges}))
        threats = {edge for edge in shortened if edge.bit_count() == 1}
        if len(threats) > 1:
            return False
        replies = threats if threats else bit_moves(active & ~xp)
        if not any(defender(tuple(edge for edge in shortened if not edge & yp))
                   for yp in replies):
            return False
    return True


def game_key(edges):
    points = sorted({p for edge in edges for p in edge})
    rank = {p: i for i, p in enumerate(points)}
    return tuple(sorted({bits(rank[p] for p in edge) for edge in edges}))


@lru_cache(maxsize=8192)
def local_game(key):
    """Keep completed answers; bound the recursive cache between games."""
    defender.cache_clear()
    result = defender(key)
    defender.cache_clear()
    return result


def matching(crossing, available):
    """Return actual disjoint reserved pairs, or None if none exist."""
    slots = [tuple(sorted(line & available)) for line in crossing for _ in (0, 1)]
    if any(len(slot) < 2 for slot in slots):
        return None
    owner = {}

    def augment(slot, seen):
        for p in slots[slot]:
            if p in seen:
                continue
            seen.add(p)
            if p not in owner or augment(owner[p], seen):
                owner[p] = slot
                return True
        return False

    if not all(augment(i, set()) for i in range(len(slots))):
        return None
    inverse = {slot: p for p, slot in owner.items()}
    assert set(inverse) == set(range(len(slots)))
    result = tuple(frozenset({inverse[2*i], inverse[2*i+1]})
                   for i in range(len(crossing)))
    assert all(len(pair) == 2 and pair <= line & available
               for pair, line in zip(result, crossing))
    assert sum(map(len, result)) == len(set().union(*result)) if result else True
    return result


def prepare(row, base_x, before):
    assert isinstance(row, list) and len(row) == 3
    q, axis, masks = row
    assert type(q) is int and q in BOARD-base_x-before
    assert type(axis) is int and axis in range(3)
    assert isinstance(masks, list) and len(masks) == 5
    assert all(type(mask) is int and 0 <= mask < 1 << 25 for mask in masks)
    other = [a for a in range(3) if a != axis]
    local = frozenset(p for p in BOARD if masks[xyz(p)[axis]] >>
                      (5*xyz(p)[other[0]]+xyz(p)[other[1]]) & 1)
    o = before | {q}
    assert not local & (base_x | o)
    groups, crossing = [[] for _ in range(5)], []
    for line in LINES:
        if line & o:
            continue
        layers = {xyz(p)[axis] for p in line}
        if len(layers) == 1:
            target = line & local
            assert len(target) >= 2
            groups[next(iter(layers))].append(target)
        else:
            crossing.append(line)
    groups = tuple(tuple(sorted(set(group), key=lambda t: tuple(sorted(t))))
                   for group in groups if group)
    for group in groups:
        assert local_game(game_key(group)), 'A fresh local game has no defense.'
    available = BOARD-base_x-o-local
    assert matching(crossing, available) is not None
    return (q, axis, tuple(masks)), local, groups, tuple(crossing), available


def check_state(state):
    x, o = cells(state['x']), cells(state['o'])
    assert len(x) == len(o) and not x & o and not won(x)
    used, targets = set(), []
    for raw in state['components']:
        assert isinstance(raw, list) and raw
        group = tuple(cells(edge) for edge in raw)
        assert len(set(group)) == len(group) and all(len(edge) >= 2 for edge in group)
        support = set().union(*group)
        assert not support & (x | o | used)
        assert local_game(game_key(group))
        used |= support
        targets.extend(group)
    assert all(line & o or any(target <= line for target in targets) for line in LINES)


def plan(x, before, prepared):
    row, local, groups, crossing, _ = prepared
    q = row[0]
    assert q in BOARD-x-before and not local & (x | before | {q})
    pairs = matching(crossing, BOARD-x-before-{q}-local)
    assert pairs is not None
    components = [[sorted(target) for target in group] for group in groups]
    components += [[sorted(pair)] for pair in pairs]
    result = {'kind': 'permanent', 'reply': q, 'x': sorted(x),
              'o': sorted(before | {q}), 'components': components}
    check_state(result)
    assert not won(cells(result['o']))
    return result


def unique_object(pairs):
    result = dict(pairs)
    assert len(result) == len(pairs), 'Duplicate JSON key'
    return result


def reject_constant(value):
    raise ValueError('Nonfinite JSON value: '+value)


class UncoveredSource(ValueError):
    def __init__(self, missing):
        self.missing = tuple(missing)
        super().__init__(f'Incomplete endpoint20 source: {len(missing)} uncovered roots.')


class Family:
    """A complete source controller exists only after its full finite gate."""
    def __init__(self, path=DATA, *, text=None):
        raw = Path(path).read_bytes() if text is None else text
        if isinstance(raw, str):
            raw = raw.encode()
        assert isinstance(raw, bytes) and len(raw) <= 1 << 20
        self.input_sha256 = hashlib.sha256(raw).hexdigest()
        self.input_bytes = len(raw)
        data = json.loads(raw, object_pairs_hook=unique_object, parse_constant=reject_constant)
        assert set(data) == {'format', 'base_x', 'base_o', 'supports', 'collision'}
        assert data['format'] == FORMAT
        assert cells(data['base_x'], 5) == BASE_X and data['base_x'] == sorted(BASE_X)
        assert cells(data['base_o'], 6) == BASE_O and data['base_o'] == sorted(BASE_O)
        assert isinstance(data['supports'], list) and data['supports']
        assert len(VARIABLES) == 114 and len(PAIRS) == comb(114, 2) == 6441
        local_game.cache_clear()
        defender.cache_clear()
        self.prepared = tuple(prepare(row, BASE_X, BASE_O) for row in data['supports'])
        self.rows = tuple(entry[0] for entry in self.prepared)
        assert len(set(self.rows)) == len(self.rows), 'Duplicate support allocation'
        self._collision = prepare(data['collision'], COLLISION_X, COLLISION_O)
        plan(COLLISION_X, COLLISION_O, self._collision)
        self.selected, missing = {}, []
        for pair in PAIRS:
            extra = frozenset(pair)
            x = BASE_X | extra
            assert len(x) == 7 and not won(x)
            for i, (row, local, groups, crossing, available) in enumerate(self.prepared):
                if extra & (local | {row[0]}):
                    continue
                if matching(crossing, available-extra) is not None:
                    self.selected[pair] = i
                    break
            else:
                missing.append(pair)
        if missing:
            raise UncoveredSource(missing)
        assert len(self.selected) == 6441
        self.used_allocations = len(set(self.selected.values()))
        self.maximum_local_support = max(mask.bit_count() for _, _, masks in self.rows
                                         for mask in masks)
        self.fresh_local_games = local_game.cache_info().misses
        if text is None:
            assert hashlib.sha256(Path(path).read_bytes()).hexdigest() == self.input_sha256

    def respond(self, raw):
        x = cells(raw, 7)
        assert BASE_X <= x and not x & BASE_O and not won(x)
        return plan(x, BASE_O, self.prepared[self.selected[tuple(sorted(x-BASE_X))]])

    def collision(self, raw=COLLISION_X):
        assert cells(raw, 6) == COLLISION_X
        return plan(COLLISION_X, COLLISION_O, self._collision)


@lru_cache(maxsize=1)
def family():
    return Family()


def respond(x7):
    return family().respond(x7)


def collision(x6=COLLISION_X):
    return family().collision(x6)


def advance(state, xp):
    """Continue a permanent policy, accepting only actual ordinary wins."""
    assert state['kind'] == 'permanent'
    check_state(state)
    x, o = cells(state['x']), cells(state['o'])
    assert not won(o) and type(xp) is int and xp in BOARD-x-o
    xx = x | {xp}
    assert not won(xx)
    groups = [tuple(cells(edge) for edge in raw) for raw in state['components']]
    touched = [i for i, group in enumerate(groups) if any(xp in edge for edge in group)]
    assert len(touched) <= 1
    shortened = [tuple(edge-{xp} for edge in group) for group in groups]
    free = BOARD-xx-o
    if not free:
        assert not touched and xx | o == BOARD
        return {'kind': 'DRAW', 'reply': None, 'x': sorted(xx), 'o': sorted(o), 'components': []}
    if touched:
        group = shortened[touched[0]]
        candidates = sorted(set().union(*group) & free)
        q = next(p for p in candidates
                 if local_game(game_key(tuple(edge for edge in group if p not in edge))))
    else:
        q = min(free)
    remaining = [sorted({tuple(sorted(edge)) for edge in group if q not in edge})
                 for group in shortened]
    child = {'kind': 'OWIN' if won(o | {q}) else 'permanent', 'reply': q,
             'x': sorted(xx), 'o': sorted(o | {q}),
             'components': [[list(edge) for edge in group] for group in remaining if group]}
    check_state(child)
    return child


def geometry():
    assert len(LINES) == 109 and all(len(line) == 5 for line in LINES)
    assert all(len(a & b) <= 1 for a, b in combinations(LINES, 2))
    plane = frozenset(p for p in BOARD if xyz(p)[0] == xyz(p)[1])
    assert COLLISION_O <= plane and BASE_X-plane == {20}
    assert all(line & COLLISION_O or len(line & plane) <= 1 for line in LINES)
    rich = tuple(line for line in LINES if not line & BASE_O and len(line & BASE_X) == 2)
    assert set(rich) == {frozenset({4, 8, 12, 16, 20}),
                         frozenset({20, 45, 70, 95, 120})}
    assert all(line & BASE_O or len(line & BASE_X) <= 2 for line in LINES)
    counts = Counter()
    forced = []
    for pair in PAIRS:
        x = BASE_X | set(pair)
        assert not won(x)
        fours = [line for line in LINES if not line & BASE_O and len(line & x) == 4]
        if fours:
            assert len(fours) == 1 and fours[0] in rich
            h, = fours[0]-x
            assert all(line & (BASE_O | {h}) or len(line & x) <= 2 for line in LINES)
            forced.append((pair, h))
            counts['current_fours'] += 1
        else:
            targets = [line-x for line in LINES if not line & BASE_O and len(line & x) == 3]
            assert all(not a & b for a, b in combinations(targets, 2)), 'A quiet fork exists'
            counts['quiet_positions'] += 1
    assert counts == {'current_fours': 6, 'quiet_positions': 6435}
    assert not won(COLLISION_X) and not won(COLLISION_O)
    return {'positions': len(PAIRS), **counts, 'quiet_forks': 0,
            'rich_carriers': [sorted(line) for line in rich],
            'forced': [[list(pair), h] for pair, h in forced]}


def verify(path=DATA):
    started = time.monotonic()
    incidence = geometry()
    source = Family(path)
    replies = 0
    for pair in PAIRS:
        x = BASE_X | set(pair)
        state = source.respond(x)
        assert cells(state['x']) == x and cells(state['o']) == BASE_O | {state['reply']}
        holes = {next(iter(line-x)) for line in LINES if not line & BASE_O and len(line & x) == 4}
        assert not holes or holes == {state['reply']}
        if holes or pair in PAIRS[:6]:
            for xp in sorted(BOARD-x-cells(state['o']))[:2]:
                child = advance(state, xp)
                assert cells(child['x']) == x | {xp}
                assert cells(child['o']) == cells(state['o']) | {child['reply']}
                replies += 1
    collision_replies = 0
    actual = source.collision()
    for xp in sorted(BOARD-COLLISION_X-cells(actual['o'])):
        child = advance(actual, xp)
        assert cells(child['x']) == COLLISION_X | {xp}
        assert cells(child['o']) == cells(actual['o']) | {child['reply']}
        collision_replies += 1
    assert collision_replies == 113
    for respond_here, x in ((source.respond, BASE_X | set(PAIRS[0])),
                            (source.collision, COLLISION_X)):
        first = respond_here(x)
        expected = json.dumps(first, sort_keys=True)
        first['components'][0][0].clear()
        assert json.dumps(respond_here(x), sort_keys=True) == expected
    return {'format': FORMAT, 'complete_source': True, **incidence,
            'allocations': len(source.rows), 'used_allocations': source.used_allocations,
            'fresh_local_games': source.fresh_local_games,
            'maximum_local_support': source.maximum_local_support,
            'actual_source_responses': 6441, 'source_later_replies': replies,
            'collision_roots': 1, 'collision_later_replies': collision_replies,
            'isolated_returned_policy_checks': 2,
            'input_bytes': source.input_bytes, 'input_sha256': source.input_sha256,
            'ordinary_prefix_claimed_here': False, 'empty_board_solution_claimed': False,
            'seconds': round(time.monotonic()-started, 3)}


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--input', type=Path, default=DATA)
    args = parser.parse_args()
    print(json.dumps(verify(args.input), indent=2, sort_keys=True))
