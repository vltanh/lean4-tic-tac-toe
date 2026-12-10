"""Four complete outer-source fork defenses and a nine-cell planar kernel.

This does not certify the complete 6,441-position square family.  The four
fork roots have literal permanent defenses; the other roots remain separate
obligations.  No archive, optimizer, or saved crossing matching is read.
"""
if not __debug__:
    raise RuntimeError('Run this proof with Python assertions enabled.')

from itertools import combinations, product
from math import comb
from pathlib import Path
import json
import sys

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
sys.path.insert(0, str(HERE.parent))
from threat_closure_geometry import BOARD, LINES
from threat_closure_replay import (check_policy, policy_from_certificate,
                                  policy_reply, won)

B = frozenset((19, 20, 24, 120, 124))
BEFORE = frozenset((0, 4, 33, 62, 91, 100))
FACE = frozenset(p for p in BOARD if p // 5 % 5 == 4)
PIVOT = 72
ARMS = (frozenset((46, 98)), frozenset((48, 96)))

# Axis 0 means five planes of constant x.  Each mask is on a 5-by-5 slice.
MASKS = {
    (46, 48): (6764992, 22270999, 9242427, 12605373, 6536144),
    (46, 96): (15144384, 21290071, 1411899, 12597181, 13335376),
    (48, 98): (15022528, 7066647, 1902395, 21263485, 6536144),
    (96, 98): (13056448, 7066647, 8751931, 22050109, 7151568),
}

# One additional example validates the row-23 transport.  It is not a book
# for the other 6,436 square-family positions.
Q23_EXTRA = frozenset((2, 5))
Q23_MASKS = (472512, 7052311, 10027899, 21263485, 10877840)

SQUARE_LINES = tuple(
    [frozenset(5*y + z for z in range(5)) for y in range(5)]
    + [frozenset(5*y + z for y in range(5)) for z in range(5)]
    + [frozenset(6*i for i in range(5)),
       frozenset(4 + 4*i for i in range(5))])
CORE_TARGETS = tuple(
    [frozenset(3*y + z for z in range(3)) for y in range(3)]
    + [frozenset(3*y + z for y in range(3)) for z in range(3)])

# Canonical first two marks are X0, O1.  These seven leaves protect all six
# rows/columns by ordinary disjoint pairs after the second O reply.
CORE_LEAVES = {
    2: (5, ((3, 6), (7, 8))),
    3: (6, ((4, 5), (2, 8))),
    4: (3, ((6, 7), (2, 5))),
    5: (3, ((6, 7), (2, 8))),
    6: (3, ((7, 8), (2, 5))),
    7: (6, ((3, 4), (2, 8))),
    8: (6, ((3, 4), (2, 5))),
}


def cells(values):
    values = tuple(values)
    if (any(type(p) is not int or p not in BOARD for p in values)
            or len(set(values)) != len(values)):
        raise ValueError('Expected distinct board cells.')
    return frozenset(values)


def four_holes(x, o):
    return {next(iter(line - x)) for line in LINES
            if not line & o and len(line & x) == 4}


def fork_sites(x, o):
    triples = [line for line in LINES if not line & o and len(line & x) == 3]
    return set().union(*(a & b - x - o for a, b in combinations(triples, 2)))


def classify_geometry():
    """Check the small incidences used in the exact square-family proof.

    Every outside-face triple needs both variable marks.  Two such triples
    would share those two marks, and a mixed face/outside intersection would
    be an already-owned variable mark.  Thus a free fork must use two of the
    six face carriers checked below.  No 6,441-position replay is required.
    """
    assert len(B) == 5 and len(BEFORE) == 6 and not B & BEFORE
    assert B & FACE == {20, 24, 120, 124} and not BEFORE & FACE
    live = [line for line in LINES if not line & BEFORE]
    assert max(len(line & B) for line in live) == 2
    rich = [line for line in live if len(line & B) == 2]
    assert len(rich) == 6 and all(line <= FACE for line in rich)
    assert all(len(line & B) <= 1 for line in live if not line <= FACE)
    intersections = [(a, b, a & b - B - BEFORE)
                     for a, b in combinations(rich, 2) if a & b - B - BEFORE]
    assert len(intersections) == 1
    a, b, meet = intersections[0]
    assert meet == {PIVOT}
    assert {a - B - meet, b - B - meet} == set(ARMS)
    expected = {tuple(sorted((a, b))) for a, b in product(*ARMS)}
    assert set(MASKS) == expected and len(expected) == 4
    for pair in expected:
        x = B | set(pair)
        assert not won(x) and not four_holes(x, BEFORE)
        assert fork_sites(x, BEFORE) == {PIVOT}
    four_roots = {frozenset(pair)
                  for line in rich for pair in combinations(sorted(line - B), 2)}
    assert len(four_roots) == 18
    assert all(len(four_holes(B | pair, BEFORE)) == 1 for pair in four_roots)
    total = comb(len(BOARD - B - BEFORE), 2)
    assert total == 6441
    return {'square_positions': total, 'current_fours': len(four_roots),
            'quiet_positions': total - len(four_roots),
            'quiet_fork_positions': len(expected),
            'face_carriers': len(rich), 'carrier_pairs': comb(len(rich), 2)}


def core_first_reply(first):
    """Normalize an arbitrary first move of the nine-cell row/column game."""
    if type(first) is not int or first not in range(9):
        raise ValueError('Expected a cell of the 3-by-3 core.')
    y, z = divmod(first, 3)
    rows = [y] + [i for i in range(3) if i != y]
    cols = [z] + [i for i in range(3) if i != z]
    # Canonical-to-physical map; it sends canonical X0 to the real first move.
    mapping = tuple(3*rows[i] + cols[j] for i in range(3) for j in range(3))
    return mapping[1], mapping


def core_second_reply(mapping, second):
    if (len(mapping) != 9 or set(mapping) != set(range(9))
            or type(second) is not int or second not in range(9)):
        raise ValueError('Malformed core position.')
    canonical = mapping.index(second)
    if canonical not in CORE_LEAVES:
        raise ValueError('The second move is already occupied.')
    reply, pairs = CORE_LEAVES[canonical]
    return mapping[reply], tuple(tuple(mapping[p] for p in pair) for pair in pairs)


def verify_core():
    count = 0
    for first in range(9):
        reply1, mapping = core_first_reply(first)
        assert reply1 != first and mapping[0] == first
        assert {frozenset(mapping[p] for p in edge) for edge in CORE_TARGETS} == set(CORE_TARGETS)
        for second in set(range(9)) - {first, reply1}:
            reply2, pairs = core_second_reply(mapping, second)
            x, o = {first, second}, {reply1, reply2}
            assert len(x) == len(o) == 2 and not x & o
            used = set()
            for pair in pairs:
                assert len(set(pair)) == 2 and not set(pair) & (x | o | used)
                used.update(pair)
            assert all(edge & o or any(set(pair) <= edge for pair in pairs)
                       for edge in CORE_TARGETS)
            count += 1
    assert count == 63
    return count


def planar_core_allocations(x, o):
    """All generated 3-by-3 cores with disjoint pairs for remaining lines.

    Each result is a mask, the chosen row and column triples, and its pairs.
    This is a sufficient construction, not a characterization of all local
    defenses or a claim of minimum support size.
    """
    x, o = frozenset(x), frozenset(o)
    if not x | o <= set(range(25)) or x & o:
        raise ValueError('Expected a disjoint planar position.')
    free = set(range(25)) - x - o
    rows = [i for i in range(5) if not SQUARE_LINES[i] & o]
    cols = [j for j in range(5) if not SQUARE_LINES[5+j] & o]
    results = []
    for yy in combinations(rows, 3):
        for zz in combinations(cols, 3):
            core = frozenset(5*y + z for y in yy for z in zz)
            if not core <= free:
                continue
            handled = set(yy) | {5+j for j in zz}
            tails = [line for i, line in enumerate(SQUARE_LINES)
                     if not line & o and i not in handled]
            choices = [tuple(combinations(sorted(line & free - core), 2))
                       for line in tails]
            if any(not choices_for_line for choices_for_line in choices):
                continue

            def extend(index, used, pairs):
                if index == len(choices):
                    results.append((sum(1 << p for p in used), yy, zz, tuple(pairs)))
                    return
                for pair in choices[index]:
                    if not set(pair) & used:
                        extend(index + 1, used | set(pair), pairs + [pair])

            extend(0, set(core), [])
    return tuple(results)


def planar_core_covers(x, o):
    return tuple(sorted({row[0] for row in planar_core_allocations(x, o)}))


def verify_planar_cores():
    counts = []
    for x, o in (({19, 20, 24}, {0, 4}), (set(), {12, 22})):
        allocations = planar_core_allocations(x, o)
        masks = set()
        for mask, yy, zz, pairs in allocations:
            core = {5*y + z for y in yy for z in zz}
            targets = [{5*y + z for z in zz} for y in yy]
            targets += [{5*y + z for y in yy} for z in zz]
            used = set(core)
            for pair in pairs:
                assert len(set(pair)) == 2 and not set(pair) & (used | x | o)
                used.update(pair)
                targets.append(set(pair))
            assert len(core) == 9 and not core & (x | o)
            assert mask == sum(1 << p for p in used) and mask.bit_count() == 11
            assert all(line & o or any(target <= line for target in targets)
                       for line in SQUARE_LINES)
            masks.add(mask)
        counts.append(len(masks))
    assert counts == [29, 40]
    return counts


def start(x7):
    """Return the actual O7 move and a complete permanent defense."""
    x7 = cells(x7)
    extra = tuple(sorted(x7 - B))
    if len(x7) != 7 or not B <= x7 or x7 & BEFORE or extra not in MASKS:
        raise ValueError('This book covers exactly the four stated fork roots.')
    state = policy_from_certificate(x7, BEFORE | {PIVOT}, [0, list(MASKS[extra])])
    return PIVOT, state


def advance(state, xp):
    """Execute the full component defense; stop on a genuine ordinary O win."""
    if state.get('kind') != 'permanent' or type(xp) is not int:
        raise ValueError('Expected a live permanent-defense position and a cell.')
    reply, result = policy_reply(state, xp)
    if won(set(result['o'])):
        result = {'kind': 'OWIN', 'x': result['x'], 'o': result['o']}
    return reply, result


def q23_example():
    """One complete literal example with the setup cell 20 already X-owned."""
    return 23, policy_from_certificate(B | Q23_EXTRA, BEFORE | {23},
                                       [0, list(Q23_MASKS)])


def verify():
    geometry = classify_geometry()
    core_histories = verify_core()
    core_counts = verify_planar_cores()
    later = 0
    for pair in MASKS:
        x7 = B | set(pair)
        reply, state = start(x7)
        assert reply == PIVOT and set(state['x']) == x7
        assert set(state['o']) == BEFORE | {reply} and not won(x7)
        check_policy(state)
        for xp in BOARD - x7 - BEFORE - {reply}:
            yp, child = advance(state, xp)
            assert yp in BOARD - x7 - BEFORE - {reply, xp}
            assert set(child['x']) == x7 | {xp}
            assert set(child['o']) == BEFORE | {reply, yp}
            assert not won(set(child['x']))
            if child['kind'] == 'OWIN':
                assert won(set(child['o']))
            else:
                check_policy(child)
            later += 1
    assert later == 444
    reply, example = q23_example()
    assert reply == 23 and set(example['x']) == B | Q23_EXTRA
    check_policy(example)
    return dict(geometry, complete_fork_roots=4, actual_later_replies=later,
                core_two_move_histories=core_histories,
                eleven_cell_planar_allocations=core_counts,
                row23_examples=1, complete_square_family=False)


if __name__ == '__main__':
    print(json.dumps(verify(), sort_keys=True))
