"""Independent replay of uniform double-interception forced-line defenses.

Only literal target subsets are read. The board, 109 winning lines, local
Maker-first games, disjointness, symmetry, and all line coverage are checked
afresh. No optimizer, source strategy book, or saved outcome is imported.
This is a conditional family after X7, not an empty-board game solution.
"""
from functools import cache
from itertools import combinations, product
from math import comb
from pathlib import Path
import json


BOARD = frozenset(range(125))
BASE_X = frozenset({1, 4, 93, 120})
BASE_O = frozenset({0, 31, 33, 62, 91, 124})


def point(x, y, z):
    return 25*x + 5*y + z


def lines():
    """Construct every ordinary length-five straight line, independently."""
    result = set()
    for direction in product((-1, 0, 1), repeat=3):
        if not any(direction) or next(c for c in direction if c) < 0:
            continue
        for start in product(range(5), repeat=3):
            row = [tuple(s + k*d for s, d in zip(start, direction))
                   for k in range(5)]
            if all(0 <= c < 5 for p in row for c in p):
                result.add(frozenset(point(*p) for p in row))
    return tuple(sorted(result, key=lambda row: tuple(sorted(row))))


LINES = lines()


def exchange(p):
    """Exchange the first two coordinates; leave the third unchanged."""
    return point((p//5) % 5, p//25, p % 5)


def bits(mask):
    while mask:
        bit = mask & -mask
        yield bit
        mask -= bit


def paired_terminal(targets, active):
    """Construct two different reserved cells per target, when possible."""
    if active.bit_count() < 2*len(targets):
        return False
    owners = {}

    def augment(copy, seen):
        for bit in bits(targets[copy//2]):
            if bit in seen:
                continue
            seen.add(bit)
            if bit not in owners or augment(owners[bit], seen):
                owners[bit] = copy
                return True
        return False

    if not all(augment(copy, set()) for copy in range(2*len(targets))):
        return False
    # Replay the actual witness, rather than trusting a numerical matching
    # status. Distinct reserved pairs give the usual mate-response defense.
    pairs = [0 for _ in targets]
    counts = [0 for _ in targets]
    for bit, copy in owners.items():
        assert bit & targets[copy//2]
        pairs[copy//2] |= bit
        counts[copy//2] += 1
    assert all(count == 2 for count in counts)
    assert all(pair.bit_count() == 2 for pair in pairs)
    assert sum(pair.bit_count() for pair in pairs) == len(owners)
    return True


@cache
def defender(targets):
    """Exact local Maker-first minimax on the remaining target masks.

    Maker removes his chosen bit from every target. Breaker then deletes
    every target containing her chosen bit. The recursion checks every
    Maker move and an actual legal Breaker reply. No graph classification
    or previously recorded game result is used.
    """
    if not targets:
        return True
    if any(target.bit_count() < 2 for target in targets):
        return False  # Maker has already won, or can win immediately.
    active = 0
    for target in targets:
        active |= target
    if paired_terminal(targets, active):
        return True
    for move in bits(active):
        after = tuple(sorted({target & ~move for target in targets}))
        if 0 in after:
            return False
        singletons = {target for target in after if target.bit_count() == 1}
        # Two different immediate wins cannot both be blocked. One forces
        # Breaker's reply; otherwise every relevant free reply is tried.
        if len(singletons) > 1:
            return False
        replies = singletons if singletons else bits(active & ~move)
        if not any(defender(tuple(target for target in after
                                  if not target & reply)) for reply in replies):
            return False
    return True


def local_defense(targets):
    support = sorted({p for target in targets for p in target})
    index = {p: i for i, p in enumerate(support)}
    masks = tuple(sorted({sum(1 << index[p] for p in target) for target in targets}))
    assert defender(masks), 'A literal local target game has no defense.'
    return len(support)


def integer_list(raw, minimum=0):
    assert isinstance(raw, list) and len(raw) >= minimum
    assert all(type(p) is int and p in BOARD for p in raw)
    assert len(raw) == len(set(raw))
    return frozenset(raw)


def unique_object(pairs):
    result = dict(pairs)
    assert len(result) == len(pairs), 'Duplicate JSON key'
    return result


def geometry():
    assert len(LINES) == 109 and all(len(line) == 5 for line in LINES)
    assert all(len(a & b) <= 1 for a, b in combinations(LINES, 2))
    assert not BASE_X & BASE_O and len(BASE_X) == 4 and len(BASE_O) == 6
    assert {exchange(p) for p in BOARD} == BOARD
    assert {exchange(p) for p in BASE_X} == BASE_X
    assert {exchange(p) for p in BASE_O} == BASE_O
    assert {frozenset(exchange(p) for p in line) for line in LINES} == set(LINES)
    live = {line for line in LINES if not line & BASE_O}
    stars = {line for line in live if line & BASE_X}
    assert len(live) == 68 and len(stars) == 14
    assert all(len(line & BASE_X) <= 1 for line in live)
    assert not any(line <= BASE_O for line in LINES)
    assert len(BOARD - BASE_X - BASE_O) == 115

    # With only three extra X marks, a live four must use one fixed mark
    # and all three extras. Two such lines would share those three extras,
    # contradicting the line-intersection check above. This enumerates
    # 14*4 roots, rather than all C(115,3) possible extra-mark sets.
    roots = set()
    for line in stars:
        assert len(line - BASE_X) == 4
        for hole in line - BASE_X:
            x = BASE_X | (line - {hole})
            o = BASE_O | {hole}
            assert len(x) == len(o) == 7 and not x & o
            assert not any(carrier <= x for carrier in LINES)
            fours = [carrier for carrier in live if len(carrier & x) == 4]
            assert fours == [line]
            assert line - x == {hole}
            assert max(len(carrier & x) for carrier in LINES
                       if not carrier & o) <= 2
            roots.add((x, hole))
    assert len(roots) == 56
    return live, stars, roots


def check_cover(line, components, live, hole=None):
    assert isinstance(components, list) and components
    assert hole is None or type(hole) is int and hole in line - BASE_X
    occupied = BASE_X | BASE_O | line
    assert len(occupied) == 14
    used, covered = set(), set()
    largest = 0
    for raw_component in components:
        assert isinstance(raw_component, list) and raw_component
        targets = [integer_list(raw, minimum=2) for raw in raw_component]
        assert len(set(targets)) == len(targets)
        support = set().union(*targets)
        assert not support & (occupied | used)
        for target in targets:
            containing = [carrier for carrier in LINES if target <= carrier]
            assert len(containing) == 1
            carrier, = containing
            assert carrier in live and carrier != line
            covered.add(carrier)
        largest = max(largest, local_defense(targets))
        used.update(support)
    if hole is None:
        assert covered == live - {line}, 'The common live-line obligation is incomplete.'
        assert len(covered) == 67
    # A uniform cover handles all four holes. A specified-hole cover only
    # needs the carriers still live after that actual block.
    holes = line - BASE_X if hole is None else {hole}
    for selected in holes:
        x, o = BASE_X | (line - {selected}), BASE_O | {selected}
        assert not used & (x | o)
        assert {carrier for carrier in LINES if not carrier & o} <= covered
    return len(used), largest


def check_data(data):
    live, stars, roots = geometry()
    assert set(data) == {'format', 'base_x', 'base_o', 'covers'}
    assert data['format'] == 'double-interception-forced-lines-v1'
    assert integer_list(data['base_x']) == BASE_X
    assert integer_list(data['base_o']) == BASE_O
    assert isinstance(data['covers'], list) and data['covers']
    certified = set()
    component_count = 0
    largest = 0
    used_counts = []
    uniform_count = 0
    for record in data['covers']:
        assert set(record) in ({'line', 'components'}, {'line', 'hole', 'components'})
        line = integer_list(record['line'])
        assert line in stars
        hole = record.get('hole')
        assert hole is None or type(hole) is int and hole in line - BASE_X
        image = frozenset(exchange(p) for p in line)
        assert image in stars and image != line
        used, maximum = check_cover(line, record['components'], live, hole)
        transformed = [[[exchange(p) for p in target] for target in component]
                       for component in record['components']]
        other_hole = None if hole is None else exchange(hole)
        assert check_cover(image, transformed, live, other_hole) == (used, maximum)
        holes = line - BASE_X if hole is None else {hole}
        block = {(BASE_X | (line - {h}), h) for h in holes}
        block |= {(frozenset(exchange(p) for p in x), exchange(h)) for x, h in block}
        assert len(block) == (8 if hole is None else 2)
        assert not certified & block
        certified.update(block)
        uniform_count += hole is None
        component_count += len(record['components'])
        largest = max(largest, maximum)
        used_counts.append(used)
    assert certified == roots
    return {
        'scope': 'all forced-four roots of the stated double-interception family',
        'base_x': sorted(BASE_X), 'base_o': sorted(BASE_O),
        'all_three_extra_mark_sets': comb(115, 3),
        'forced_four_roots': len(roots),
        'literal_covers': len(data['covers']),
        'uniform_literal_covers': uniform_count,
        'specified_hole_literal_covers': len(data['covers']) - uniform_count,
        'lines_per_uniform_cover': 67,
        'components_in_original_covers': component_count,
        'maximum_local_cells': largest,
        'free_cells_used_by_covers': used_counts,
        'permanent_maker_breaker_defense_after_o7': True,
        'quiet_roots_claimed': False,
        'empty_board_solution_claimed': False,
    }


@cache
def certified_contents(contents):
    """Cache by actual certificate bytes, so a changed file is rechecked."""
    data = json.loads(contents, object_pairs_hook=unique_object)
    report = check_data(data)
    immutable = tuple((tuple(record['line']), record.get('hole'),
                       tuple(tuple(tuple(target) for target in component)
                             for component in record['components']))
                      for record in data['covers'])
    return immutable, report


def certificate(filename=None):
    path = Path(filename) if filename else Path(__file__).with_suffix('.json')
    contents = path.read_text()
    records, report = certified_contents(contents)
    return records, dict(report, certificate_bytes=len(contents.encode()))


def forced_block_and_handoff(x, o, filename=None):
    """Return the actual O7 block and the ensuing permanent target defense.

    Input is exactly a promised X7/O6 position. The returned targets are
    expressed in the actual board orientation, ready for reply_after_x.
    """
    x, o = frozenset(x), frozenset(o)
    assert all(type(p) is int and p in BOARD for p in x | o)
    assert len(x) == 7 and o == BASE_O and BASE_X <= x and not x & o
    assert not any(line <= x for line in LINES)
    fours = [line for line in LINES if not line & o and len(line & x) == 4]
    assert len(fours) == 1, 'This adapter requires a live four.'
    line, = fours
    hole, = line - x
    assert hole in BOARD - x - o
    records, _ = certificate(filename)
    matches = []
    for original, selected, components in records:
        for mapping in (lambda p: p, exchange):
            image = frozenset(mapping(p) for p in original)
            if image != line or selected is not None and mapping(selected) != hole:
                continue
            targets = [[[mapping(p) for p in target] for target in component]
                       for component in components]
            matches.append(targets)
    assert len(matches) == 1
    components, = matches
    return {'reply': hole, 'x': sorted(x), 'o': sorted(o | {hole}),
            'components': components}


def reply_after_x(x, o, components):
    """Execute the handed-off Maker–Breaker defense after any later X move.

    The position must have followed the returned component defense so far.
    O's own completed lines are deliberately ignored. None means the board
    is full and X has not won; otherwise the result is a legal O cell.
    """
    x, o = frozenset(x), frozenset(o)
    assert all(type(p) is int and p in BOARD for p in x | o)
    assert not x & o and len(x) == len(o) + 1
    assert not any(line <= x for line in LINES)
    states = []
    for component in components:
        support = sorted({p for target in component for p in target})
        index = {p: i for i, p in enumerate(support)}
        residual = [set(target) - x for target in component if not set(target) & o]
        assert all(residual), 'A protected target was already completed.'
        masks = tuple(sorted({sum(1 << index[p] for p in target) for target in residual}))
        if not defender(masks):
            states.append((support, masks))
    # One X move can affect at most one of the disjoint components. If all
    # remain defensible, any extra O claim only makes their games easier.
    assert len(states) <= 1, 'The position is outside the promised defense invariant.'
    free = BOARD - x - o
    if not states:
        return min(free) if free else None
    support, masks = states[0]
    for i, cell in enumerate(support):
        if cell in free and defender(tuple(t for t in masks if not t & (1 << i))):
            return cell
    raise AssertionError('No local reply exists: the defense invariant was violated.')


def verify(filename=None, adapter=True):
    _, report = certificate(filename)
    if adapter:
        _, _, roots = geometry()
        checked = 0
        for x, hole in roots:
            plan = forced_block_and_handoff(x, BASE_O, filename)
            assert plan['reply'] == hole and set(plan['x']) == x
            assert set(plan['o']) == BASE_O | {hole}
            used = {p for component in plan['components'] for target in component for p in target}
            assert not used & (x | set(plan['o']))
            # Check every possible first X move after this actual handoff.
            for move in BOARD - x - set(plan['o']):
                xx = x | {move}
                reply = reply_after_x(xx, plan['o'], plan['components'])
                assert reply in BOARD - xx - set(plan['o'])
                after = set(plan['o']) | {reply}
                for component in plan['components']:
                    remaining = [set(t) - xx for t in component if not set(t) & after]
                    assert all(remaining)
                    local_defense(remaining)
                checked += 1
        assert checked == 56*111
        report['actual_handoffs_checked'] = len(roots)
        report['all_first_x_moves_checked'] = checked
    return report


if __name__ == '__main__':
    if not __debug__:
        raise SystemExit('Run with Python assertions enabled.')
    print(json.dumps(verify(), indent=2))
