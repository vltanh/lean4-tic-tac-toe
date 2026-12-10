"""Exact source and earlier-prefix domains, with independently regenerated lines."""
if not __debug__:
    raise RuntimeError('Assertions are required.')

from itertools import product, combinations

BOARD = frozenset(range(125))
K = frozenset((4, 33, 62, 91))
A = frozenset((1, 120))
BASE = frozenset((1, 20, 104, 120, 124))
BEFORE = K | {0, 24}
INITIAL = frozenset((1, 20, 104, 120))
C = K | {0, 124}


def generate_lines():
    result = set()
    for direction in product((-1, 0, 1), repeat=3):
        if direction == (0, 0, 0):
            continue
        if next(q for q in direction if q) != 1:
            continue
        for start in product(range(5), repeat=3):
            if not all(0 <= start[i] + 4 * direction[i] < 5 for i in range(3)):
                continue
            cells = []
            for step in range(5):
                x, y, z = (start[i] + step * direction[i] for i in range(3))
                cells.append(25 * x + 5 * y + z)
            result.add(frozenset(cells))
    assert len(result) == 109
    return tuple(sorted(result, key=lambda line: tuple(sorted(line))))


LINES = generate_lines()
VARIABLES = sorted(BOARD - BASE - BEFORE)
PAIRS = [(VARIABLES[i], VARIABLES[j])
         for j in range(1, len(VARIABLES)) for i in range(j)]


def won(x):
    return any(line <= x for line in LINES)


def holes(x, o):
    return {next(iter(line - x)) for line in LINES
            if not line & o and len(line & x) == 4}


def live_max(x, o):
    return max((len(line & x) for line in LINES if not line & o), default=0)


def fork_sites(x, o):
    """Sites where the next X move creates at least two distinct holes."""
    triples = [line for line in LINES if not line & o and len(line & x) == 3]
    sites = set()
    for left, right in combinations(triples, 2):
        for p in (left & right) - x - o:
            if len(holes(x | {p}, o)) >= 2:
                sites.add(p)
    return sites


def geometry():
    assert len(VARIABLES) == 114 and len(PAIRS) == 6441
    assert live_max(BASE, BEFORE) == 2
    pair_lines = [sorted(line) for line in LINES
                  if not line & BEFORE and len(line & BASE) == 2]
    forced = []
    forks = []
    for index, pair in enumerate(PAIRS):
        x = BASE | set(pair)
        assert not won(x)
        h = holes(x, BEFORE)
        assert len(h) <= 1
        if h:
            q, = h
            assert q in BOARD - x - BEFORE
            forced.append({'index': index, 'pair': list(pair),
                           'x': sorted(x), 'hole': q})
        else:
            fs = fork_sites(x, BEFORE)
            if fs:
                forks.append({'index': index, 'pair': list(pair), 'sites': sorted(fs)})
        assert not any(won(BEFORE | {q}) for q in BOARD - x - BEFORE)
    assert len(forced) == 15 and not forks

    # This is the prospective earlier controller, conditional on completion
    # of this entire source and the already proved normal_six theorem.
    t_values = sorted(BOARD - INITIAL - K - {0, 24, 124})
    assert len(t_values) == 114
    routes = {'normal': 0, 'early124': 0, 'forced': 0}
    delayed = {}
    forced_bindings = 0
    for t in t_values:
        x5 = INITIAL | {t}
        assert not holes(x5, K) and not won(x5)
        for p in BOARD - x5 - K - {0}:
            x6 = x5 | {p}
            assert not won(x6)
            hs = holes(x6, K | {0})
            assert len(hs) <= 1
            if hs:
                h, = hs
                assert h not in (24, 124)
                actual_o6 = K | {0, h}
                assert live_max(x6, actual_o6) <= 2
                for z in BOARD - x6 - actual_o6:
                    x7 = x6 | {z}
                    assert not won(x7)
                    if z == 124:
                        virtual_o6 = BEFORE
                        assert BASE <= x7 and not x7 & virtual_o6
                        assert holes(x7, virtual_o6) == {h}
                        assert actual_o6 | {24} == virtual_o6 | {h}
                        delayed[tuple(sorted(x7))] = {'x': sorted(x7), 'hole': h}
                    else:
                        assert A <= x7 and not x7 & C
                        assert holes(x7, C) == {h}
                        assert actual_o6 | {124} == C | {h}
                    # Neither source may bypass its required block by an O win.
                    assert not any(won(virtual | {q})
                                   for virtual in (C if z != 124 else BEFORE,)
                                   for q in BOARD - x7 - virtual)
                    forced_bindings += 1
                routes['forced'] += 1
            elif p == 124:
                assert BASE <= x6 and not x6 & BEFORE
                assert live_max(x6, BEFORE) <= 3
                routes['early124'] += 1
            else:
                assert not x6 & C and live_max(x6, C) <= 3
                routes['normal'] += 1
    assert sum(routes.values()) == 114 * 115
    assert routes['forced'] == 12 and len(delayed) == 6

    result = {
        'base_x': sorted(BASE), 'before_o': sorted(BEFORE),
        'degree': 2, 'variables': len(VARIABLES), 'source_parents': len(PAIRS),
        'x_wins': 0, 'current_four_parents': forced, 'quiet_forks': forks,
        'base_pair_lines': pair_lines,
        'initial_t': t_values,
        'earlier_routes': routes, 'forced_retiming_bindings': forced_bindings,
        'delayed_124_states': list(delayed.values()),
        'excluded_initial_t': [0, 24, 124],
    }
    return result

XY = tuple(25*(p//5 % 5)+5*(p//25)+p % 5 for p in range(125))
MAPS = (tuple(range(125)), XY)
INITIAL_T = tuple(sorted(BOARD-INITIAL-K-{0,24,124}))
DEFERRED = frozenset((1427,1992,2084,2120,3780,3804,4045,4070,5352,5560,5774,6095,6100,6327,6439,6440))
MAX_ROUND = 10
SOURCE_MAX_ROUND = 8

def canonical_fifth(points):
    """The exact 114-root canonical fifth-move predicate."""
    if not isinstance(points,(list,tuple,set,frozenset)) or len(points) != 5:
        return False
    if any(type(p) is not int or p not in BOARD for p in points):
        return False
    x = frozenset(points)
    return len(x) == 5 and INITIAL <= x and not x & (K|{0,24,124})

def roots():
    return frozenset(frozenset(mapping[p] for p in INITIAL|{t})
                     for mapping in MAPS for t in INITIAL_T)
