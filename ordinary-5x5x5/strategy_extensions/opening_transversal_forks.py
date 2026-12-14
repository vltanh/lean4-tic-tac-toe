"""Uniform counter creation for every quiet main X5 position.

This is a geometric reduction, not a permanent defense. The two returned
virtual completions are four-free, but still require Maker--Breaker proofs.
No game-tree census or response archive supplies the universal argument.
"""
from itertools import combinations, product
from math import comb
import json

if not __debug__:
    raise RuntimeError('Run the independent geometric checker with assertions enabled.')

from threat_closure_geometry import BOARD, LINES, O4, point, xyz

B = frozenset((1, 120))
OLD = frozenset((33, 91))
LIVE = tuple(line for line in LINES if not line & O4)
PIVOTS = frozenset((31, 41, 43, 81, 83, 93))


def arm(pivot, old):
    result, = (line for line in LINES if {pivot, old} <= line)
    return result


FORKS = {p: (arm(p, 33), arm(p, 91)) for p in PIVOTS}
SUPPORTS = {p: (a | b) - OLD for p, (a, b) in FORKS.items()}
USABLE = tuple(sorted(PIVOTS - {31}))


def max_live(x, o):
    return max((len(line & x) for line in LINES if not line & o), default=0)


def triples(x, o):
    return tuple(line for line in LINES if not line & o and len(line & x) == 3)


def holes(x, o):
    return {next(iter(line - x)) for line in LINES
            if not line & o and len(line & x) == 4}


def cells(values, size=None):
    raw = tuple(values)
    assert all(type(p) is int and p in BOARD for p in raw)
    result = frozenset(raw)
    assert len(raw) == len(result) and (size is None or len(result) == size)
    return result


def start(x5):
    """Play O5 at a fork avoiding all X and the sole possible old triple."""
    x5 = cells(x5, 5)
    assert B <= x5 and not x5 & O4 and max_live(x5, O4) <= 3
    old_triples = triples(x5, O4)
    assert len(old_triples) <= 1
    avoid = x5 | (old_triples[0] if old_triples else frozenset())
    choices = [p for p in USABLE if not SUPPORTS[p] & avoid]
    assert len(choices) >= 2
    pivot = choices[0]
    assert pivot in BOARD - x5 - O4
    return pivot, {
        'kind': 'await_X6', 'x': sorted(x5), 'o': sorted(O4 | {pivot}),
        'pivot': pivot, 'initial_x': sorted(x5),
        'old_triple': sorted(old_triples[0]) if old_triples else None,
    }


def select_counter(x, o, pivot):
    """Choose a third O mark so both virtual endpoint completions are quiet."""
    assert max_live(x, o) <= 3
    a, b = FORKS[pivot]
    assert all(len(line & o) == 2 for line in (a, b))
    free_support = SUPPORTS[pivot] - {pivot}
    dangerous = {p for line in triples(x, o) for p in line & free_support}
    assert len(dangerous) <= 2
    options = [line for line in (a, b)
               if not line & x and len((line - o) & dangerous) <= 1]
    assert options
    selected = options[0]
    available = selected - o
    assert len(available) == 3 and not available & x
    bad = available & dangerous
    reply = next(iter(bad)) if bad else sorted(available)[1]
    pair, final_o = available - {reply}, o | {reply}
    assert len(pair) == 2 and not pair & (x | final_o)
    assert selected - pair <= final_o and len(selected & final_o) == 3
    virtuals = []
    for u in sorted(pair):
        v, = pair - {u}
        xx, oo = x | {u}, final_o | {v}
        assert not xx & oo and len(xx) == len(oo)
        assert max_live(xx, oo) <= 3
        virtuals.append({'x': sorted(xx), 'o': sorted(oo)})
    return reply, {
        'kind': 'counter_sources_pending', 'x': sorted(x), 'o': sorted(final_o),
        'pivot': pivot, 'counter_line': sorted(selected), 'pair': sorted(pair),
        'virtual_completions': virtuals,
        'permanent_defense_claimed': False,
    }


def advance(state, xp):
    """Make the actual O6 or O7 setup move; stop at the two source obligations."""
    kind = state['kind']
    assert kind in ('await_X6', 'after_exterior_block'), \
        'The returned counter still needs two permanent Maker--Breaker sources.'
    x, o = cells(state['x']), cells(state['o'])
    assert len(x) == len(o) and not x & o
    assert type(xp) is int and xp in BOARD - x - o
    xx, pivot = x | {xp}, state['pivot']
    if kind == 'await_X6':
        assert len(x) == 5 and x == cells(state['initial_x'], 5)
        assert o == O4 | {pivot} and max_live(xx, o) <= 4
        hs = holes(xx, o)
        assert len(hs) <= 1
        if hs:
            h, = hs
            old = cells(state['old_triple'], 5)
            assert xp in old and old - xx == {h}
            assert not old & SUPPORTS[pivot]
            oo = o | {h}
            assert h in BOARD - xx - o and max_live(xx, oo) <= 2
            return h, {
                'kind': 'after_exterior_block', 'x': sorted(xx), 'o': sorted(oo),
                'pivot': pivot, 'blocked_line': sorted(old),
            }
        return select_counter(xx, o, pivot)
    assert len(x) == 6
    blocked = cells(state['blocked_line'], 5)
    assert len(blocked & x) == 4 and len(x - blocked) == 2
    assert not blocked & SUPPORTS[pivot] and max_live(x, o) <= 2
    assert max_live(xx, o) <= 3
    return select_counter(xx, o, pivot)


def verify_geometry():
    assert len(BOARD) == 125 and len(LINES) == 109 and len(LIVE) == 78
    assert O4 == {4, 33, 62, 91}
    assert not any(B <= line for line in LINES)
    assert all(len(a & b) <= 1 for a, b in combinations(LINES, 2))
    stars = tuple(line for line in LIVE if line & B)
    assert len(stars) == 8 and all(len(line & B) <= 1 for line in LIVE)
    assert all(not (a & b) - B for a, b in combinations(stars, 2))
    # At least four extra marks would be needed for two live triples.
    assert min(6 - len(a & B) - len(b & B) - bool((a & b) - B)
               for a, b in combinations(LIVE, 2)) == 4

    a, b = xyz(33), xyz(91)
    mixed = {point(*(a[i] if bit[i] == 0 else b[i] for i in range(3)))
             for bit in product((0, 1), repeat=3)} - OLD
    assert mixed == PIVOTS
    assert all(len(SUPPORTS[p]) == 7 and not SUPPORTS[p] & O4 for p in PIVOTS)
    assert all(not SUPPORTS[p] & SUPPORTS[q] for p, q in combinations(PIVOTS, 2))
    assert [p for p in PIVOTS if 1 in SUPPORTS[p]] == [31]
    assert not any(120 in SUPPORTS[p] for p in PIVOTS)
    # No live line can join the two arms away from their O-owned pivot.
    for p, (left, right) in FORKS.items():
        assert left & right == {p}
        assert left & O4 == {33} and right & O4 == {91}
        lfree, rfree = left - {33, p}, right - {91, p}
        assert len(lfree) == len(rfree) == 3
        assert not any(line & lfree and line & rfree for line in LIVE)

    hits = {line: sum(bool(line & SUPPORTS[p]) for p in USABLE) for line in LIVE}
    assert max(hits[line] for line in LIVE if 1 in line) == 1
    assert max(hits[line] for line in LIVE if 120 in line) == 2
    assert max(hits[line] for line in LIVE if not line & B) == 3
    exceptional = {line for line in LIVE if not line & B and hits[line] == 3}
    assert exceptional == {
        frozenset((15, 41, 67, 93, 119)),
        frozenset((23, 43, 63, 83, 103)),
        frozenset((75, 81, 87, 93, 99)),
    }
    # A star triple uses two of T's three marks; a nonstar triple uses all
    # three. Hence excluding L-hit forks and remaining T loses at most3 of5.
    assert min(5 - 3, 5 - 1 - 1, 5 - 2 - 1, 5 - 3) == 2

    reset_frames = 0
    for line in LIVE:
        for h in line - B:
            fixed = B | (line - {h})
            k = 6 - len(fixed)
            assert k in (0, 1)
            o = O4 | {h}
            variables = BOARD - fixed - o
            assert max(len(other & fixed) + min(k, len(other & variables))
                       for other in LINES if not other & o) <= 2
            reset_frames += 1
    return {
        'quiet_main_X5_positions': comb(119, 3) - 32,
        'mixed_vertex_forks': len(PIVOTS), 'usable_forks': len(USABLE),
        'guaranteed_clean_forks_avoiding_old_triple': 2,
        'maximum_X5_triples': 1,
        'star1_maximum_forks_met': 1, 'star120_maximum_forks_met': 2,
        'nonstar_maximum_forks_met': 3,
        'symbolic_six_X_reset_frames': reset_frames,
        'latest_counter_creation': 'O7', 'maximum_exterior_forced_blocks': 1,
        'virtual_completions_per_counter': 2,
        'virtual_completion_maximum_live_X': 3,
        'three_extra_X_sets_enumerated': False,
        'permanent_defenses_supplied': False,
        'empty_board_solution_claimed': False,
    }


def verify_fixtures():
    """Exercise actual turn order for each possible old triple carrier."""
    starts = {frozenset((1, 31, 41, 43, 120))}
    for line in LIVE:
        if line & B:
            first = sorted(line - B)[:2]
            for extra in sorted(BOARD - O4 - B - line):
                x = B | set(first) | {extra}
                if max_live(x, O4) <= 3:
                    starts.add(frozenset(x)); break
        else:
            starts.add(B | frozenset(sorted(line)[:3]))
    counts = {'roots': 0, 'direct_counters': 0, 'delayed_counters': 0}
    for x5 in starts:
        pivot, five = start(x5)
        chosen = SUPPORTS[pivot] - {pivot}
        old = triples(x5, O4)
        moves = chosen | ((old[0] - x5) if old else frozenset())
        moves |= {next(p for p in BOARD - x5 - set(five['o']) - chosen)}
        for xp in moves:
            reply, node = advance(five, xp)
            assert reply in BOARD - x5 - set(five['o']) - {xp}
            if node['kind'] == 'after_exterior_block':
                for x7 in chosen:
                    response, counter = advance(node, x7)
                    assert counter['kind'] == 'counter_sources_pending'
                    assert response in BOARD - set(node['x']) - set(node['o']) - {x7}
                    counts['delayed_counters'] += 1
            else:
                assert node['kind'] == 'counter_sources_pending'
                counts['direct_counters'] += 1
        counts['roots'] += 1
    return counts


def verify_virtual_obstruction():
    """Four-freedom alone does not make the returned source MB-defensible."""
    pivot, five = start((1, 35, 60, 90, 120))
    assert pivot == 41
    reply, counter = advance(five, 25)
    assert reply == 37 and counter['pair'] == [29, 45]
    bad, = (node for node in counter['virtual_completions'] if 45 in node['x'])
    x, o = cells(bad['x']), cells(bad['o'])
    assert x == {1, 25, 35, 45, 60, 90, 120}
    assert o == {4, 29, 33, 37, 41, 62, 91} and max_live(x, o) == 3
    assert 30 in BOARD - x - o
    assert holes(x | {30}, o) == {0, 40}
    four_lines = {line for line in LINES if not line & o and len(line & (x | {30})) == 4}
    assert four_lines == {
        frozenset((0, 30, 60, 90, 120)),
        frozenset((25, 30, 35, 40, 45)),
    }
    return {'initial_X5': [1, 35, 60, 90, 120], 'X6': 25,
            'virtual_X': sorted(x), 'virtual_O': sorted(o),
            'next_Maker_move': 30, 'two_unblockable_holes': [0, 40],
            'four_free_is_not_a_permanent_MB_proof': True}


def verify():
    result = verify_geometry()
    result['actual_turn_fixtures'] = verify_fixtures()
    result['losing_virtual_completion'] = verify_virtual_obstruction()
    return result


if __name__ == '__main__':
    print(json.dumps(verify(), indent=2))
