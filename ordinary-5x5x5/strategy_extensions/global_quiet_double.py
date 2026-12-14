"""Move six permanent defenses obtained by adjoining a disjoint pair.

The six uniform forced-line covers already defend every C-live carrier
other than their distinguished line L, using no cell of L. If X owns only
two of L's four non-anchor cells, the other two form a disjoint defensive
pair. This proves 72 complete six-round positions and every next X move.
No new support archive or search result is used.
"""
from functools import cache
from itertools import combinations
import json

from opening_transport_double import (
    BOARD, LINES, BASE_X, BASE_O, certificate, exchange, geometry,
    local_defense, reply_after_x,
)


def won(marks):
    return any(line <= marks for line in LINES)


@cache
def uniform_covers():
    records, _ = certificate()
    result = {}
    for line, hole, components in records:
        if hole is not None:
            continue
        for mapping in (lambda p: p, exchange):
            image = frozenset(mapping(p) for p in line)
            transformed = tuple(tuple(tuple(sorted(mapping(p) for p in target))
                                      for target in component)
                                for component in components)
            assert image not in result
            result[image] = transformed
    assert len(result) == 12
    return result


def check_permanent(x, o, components):
    """Check literal current residual targets, with X to move next."""
    x, o = frozenset(x), frozenset(o)
    assert not x & o and x | o <= BOARD and len(x) == len(o)
    assert not won(x)
    used, targets = set(), []
    largest = 0
    for component in components:
        assert component
        edges = [frozenset(t) for t in component]
        assert all(len(t) >= 2 for t in edges)
        assert len(edges) == len(set(edges))
        support = set().union(*edges)
        assert support <= BOARD and not support & (x | o | used)
        assert all(any(t <= line for line in LINES) for t in edges)
        largest = max(largest, local_defense(edges))
        used |= support
        targets.extend(edges)
    assert all(line & o or any(t <= line for t in targets) for line in LINES)
    return len(used), largest


def six_round_handoff(x6):
    """Return a permanent defense after O6 for one of the 72 proved roots."""
    x6 = frozenset(x6)
    assert len(x6) == 6 and BASE_X <= x6 and not x6 & BASE_O
    assert all(type(p) is int and p in BOARD for p in x6)
    extra = x6 - BASE_X
    matches = [(line, comps) for line, comps in uniform_covers().items()
               if extra <= line]
    assert len(matches) == 1, 'The two extra marks must lie on a uniform B-star.'
    line, comps = matches[0]
    pair = line - x6
    assert len(pair) == 2 and not pair & BASE_O
    components = [[list(t) for t in component] for component in comps]
    components.append([sorted(pair)])
    check_permanent(x6, BASE_O, components)
    return {'x': sorted(x6), 'o': sorted(BASE_O), 'components': components}


def after_next_x(plan, move):
    """Give the actual O reply and a new permanent residual handoff."""
    x, o = frozenset(plan['x']), frozenset(plan['o'])
    assert type(move) is int and move in BOARD - x - o
    xx = x | {move}
    reply = reply_after_x(xx, o, plan['components'])
    assert reply in BOARD - xx - o
    oo = o | {reply}
    remaining = []
    for component in plan['components']:
        rows = {tuple(sorted(set(t) - xx)) for t in component if not set(t) & oo}
        if rows:
            remaining.append([list(t) for t in sorted(rows)])
    check_permanent(xx, oo, remaining)
    return {'reply': reply, 'x': sorted(xx), 'o': sorted(oo),
            'components': remaining}


def respond(x7):
    """Apply the pair extension whenever two extra X marks share such a star."""
    x7 = frozenset(x7)
    assert all(type(p) is int and p in BOARD for p in x7)
    assert len(x7) == 7 and BASE_X <= x7 and not x7 & BASE_O
    extra = x7 - BASE_X
    for pair in combinations(sorted(extra), 2):
        if any(set(pair) <= line for line in uniform_covers()):
            plan = six_round_handoff(BASE_X | set(pair))
            move, = x7 - set(plan['x'])
            result = after_next_x(plan, move)
            assert set(result['x']) == x7
            return result
    raise ValueError('This position is outside the pair-extension theorem.')


def verify():
    live, stars, _ = geometry()
    assert len(live) == 68 and set(uniform_covers()) <= stars
    six = set()
    seven = set()
    histories = 0
    largest = 0
    for line in uniform_covers():
        assert len(line & BASE_X) == 1
        for extra in combinations(sorted(line - BASE_X), 2):
            x6 = BASE_X | set(extra)
            assert x6 not in six
            six.add(x6)
            plan = six_round_handoff(x6)
            _, size = check_permanent(x6, BASE_O, plan['components'])
            largest = max(largest, size)
            for move in BOARD - x6 - BASE_O:
                result = after_next_x(plan, move)
                assert len(result['x']) == len(result['o']) == 7
                seven.add(frozenset(result['x']))
                histories += 1
    assert len(six) == 72 and histories == 72 * 113
    quiet = {x for x in seven if all(len(line & x) < 4 for line in live)}
    forced = seven - quiet
    assert len(seven) == 7986 and len(quiet) == 7938 and len(forced) == 48
    return {
        'uniform_source_covers': 6,
        'star_lines_after_symmetry': len(uniform_covers()),
        'permanent_six_round_roots': len(six),
        'all_next_X_histories': histories,
        'distinct_seven_X_positions': len(seven),
        'quiet_seven_X_positions': len(quiet),
        'forced_seven_X_positions': len(forced),
        'largest_local_game': largest,
        'new_support_archives': 0,
        'empty_board_solution_claimed': False,
    }


if __name__ == '__main__':
    if not __debug__:
        raise SystemExit('Run with Python assertions enabled.')
    print(json.dumps(verify(), indent=2))
