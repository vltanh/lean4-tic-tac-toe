"""A ten-cell defense for eight full carriers, with one four-cell target.

The proof uses a fixed first response, 36 unordered two-mark positions,
and four six-cell exceptions.  Every final leaf supplies disjoint pairs.
It does not search a full-cube game or load a saved outcome table.
"""
from itertools import combinations, permutations, product
import json

from forcing_q3 import LINES, LINE_INDEX, planes


POINTS = (0, 5, 6, 8, 11, 12, 13, 15, 16, 18)
TARGETS = tuple(map(frozenset, (
    (1, 2, 3), (4, 5, 6), (7, 8, 9), (0, 1, 7),
    (2, 4, 8), (3, 6, 9), (0, 2, 5, 9), (3, 5, 8),
)))
PORT = frozenset((3, 8))
REFLECT = (0, 7, 9, 8, 6, 5, 4, 1, 3, 2)


def pairing(x, o):
    """Return an explicit disjoint-pair certificate, or None."""
    live = [target - x for target in TARGETS if not target & o]
    if any(len(target) < 2 for target in live):
        return None
    slots = [target for target in sorted(live, key=lambda t: (len(t), sorted(t)))
             for _ in range(2)]
    owner = {}

    def assign(i, seen):
        for point in sorted(slots[i]):
            if point in seen:
                continue
            seen.add(point)
            if point not in owner or assign(owner[point], seen):
                owner[point] = i
                return True
        return False

    if not all(assign(i, set()) for i in range(len(slots))):
        return None
    pairs = [frozenset(point for point, index in owner.items()
                       if index // 2 == i) for i in range(len(live))]
    assert all(len(pair) == 2 for pair in pairs)
    assert sum(map(len, pairs)) == len(set().union(set(), *pairs))
    assert not set().union(set(), *pairs) & (x | o)
    assert all(target & o or any(pair <= target for pair in pairs)
               for target in TARGETS)
    return pairs


def response_to_pairs(x, o):
    assert not any(target <= x for target in TARGETS)
    for reply in sorted(set(range(10)) - x - o):
        pairs = pairing(x, o | {reply})
        if pairs is not None:
            return reply, pairs
    return None


def local_certificate():
    assert {frozenset(REFLECT[v] for v in target) for target in TARGETS} == set(TARGETS)
    assert tuple(REFLECT[REFLECT[v]] for v in range(10)) == tuple(range(10))
    assert {REFLECT[v] for v in PORT} == PORT
    # O replies at3 unless X first took3, in which case O replies at8.
    # Reflection makes the latter case another position with O at3.
    # The same response always blocks the extra target PORT.
    direct = {}; deferred = {}
    for pair in combinations(sorted(set(range(10)) - {3}), 2):
        x, o = set(pair), {3}
        leaf = response_to_pairs(x, o)
        if leaf is not None:
            direct[pair] = leaf
            continue
        holes = {next(iter(target - x)) for target in TARGETS
                 if not target & o and len(target - x) == 1}
        assert len(holes) == 1
        reply = next(iter(holes))
        assert reply not in x | o
        next_o = o | {reply}
        later = {}
        for xp in sorted(set(range(10)) - x - next_o):
            leaf = response_to_pairs(x | {xp}, next_o)
            assert leaf is not None
            later[xp] = leaf
        assert len(later) == 6
        deferred[pair] = (reply, later)
    assert set(deferred) == {(0, 7), (2, 8), (4, 5), (8, 9)}
    assert len(direct) == 32 and len(deferred) == 4
    return direct, deferred


def planar_images():
    """The sixteen images under the full line-preserving plane group."""
    seen = set()
    for rank in permutations(range(5)):
        if any(rank[4-v] != 4-rank[v] for v in range(5)):
            continue
        for swap, flip_x, flip_y in product((False, True), repeat=3):
            def transform(p):
                x, y = rank[p // 5], rank[p % 5]
                if flip_x:
                    x = 4-x
                if flip_y:
                    y = 4-y
                if swap:
                    x, y = y, x
                return 5*x+y
            points = tuple(map(transform, POINTS))
            targets = tuple(sorted(tuple(sorted(points[v] for v in target))
                                   for target in TARGETS))
            port = tuple(sorted(points[v] for v in PORT))
            key = targets, port
            if key not in seen:
                seen.add(key)
                yield {'points': points, 'targets': targets, 'port': port}


def geometric_buffers():
    for name, embed in planes():
        for local in planar_images():
            def f(p):
                return embed(p // 5, p % 5)
            targets = [sorted(map(f, target)) for target in local['targets']]
            carriers = []
            for target in targets:
                rows = [i for i, line in enumerate(LINES) if set(target) <= line]
                assert len(rows) == 1
                carriers.append(rows[0])
            assert len(set(carriers)) == 8
            port = sorted(map(f, local['port']))
            assert len([i for i in carriers if set(port) <= LINES[i]]) == 1
            yield {'kind': 'planar_buffer', 'plane': name, 'lines': carriers,
                   'targets': targets, 'port': port}


def check():
    direct, deferred = local_certificate()
    images = list(planar_images())
    assert len(images) == 16
    cubes = list(geometric_buffers())
    keys = {tuple(sorted((line, tuple(target))
                         for line, target in zip(g['lines'], g['targets'])))
            for g in cubes}
    assert len(keys) == len(cubes) == 336
    for g in cubes:
        assert sorted(map(len, g['targets'])) == [3]*7+[4]
        assert len({p for target in g['targets'] for p in target}) == 10
    return {'cells': 10, 'carriers': 8, 'triples': 7, 'four_cell_targets': 1,
            'additional_protected_pair': sorted(PORT),
            'unordered_two_X_positions': len(direct)+len(deferred),
            'immediate_pairing_cases': len(direct),
            'six_cell_exceptions': len(deferred),
            'third_reply_leaves': sum(len(row[1]) for row in deferred.values()),
            'latest_local_pairing_round': 3,
            'planar_images': len(images), 'cube_images': len(cubes),
            'full_cube_opening_claim': False}


if __name__ == '__main__':
    if not __debug__:
        raise SystemExit('Run this checker with assertions enabled.')
    print(json.dumps(check(), indent=2))
