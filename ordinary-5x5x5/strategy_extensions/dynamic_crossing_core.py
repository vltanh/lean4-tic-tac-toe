"""Elementary dynamic defenses for the theta and K4 crossing cores.

All proof tables list one O reply and permanent disjoint pairs after every
first X move.  Verification uses containment and disjointness only.  The
available-cell constructor retains the existing private/forced-edge peeling
and replaces its final Hall obstruction by a checked dynamic component.
"""
from functools import cache
from itertools import combinations, product
from pathlib import Path
import json
import sys

if not __debug__:
    raise RuntimeError('Run the dynamic crossing checker with assertions enabled.')

HERE = Path(__file__).resolve().parent
sys.path[:0] = [str(HERE), str(HERE.parent)]
import square_crossing_hall as theta
import outer20_crossing_hall as k4

BOARD = theta.BOARD
MODELS = {72: theta, 20: k4}


def theta_targets(lengths):
    """Three paths, with one private cell at each internal vertex."""
    first, last, inside = [], [], []
    edge, private = 0, sum(lengths)
    for length in lengths:
        assert type(length) is int and length >= 1
        first.append(edge)
        last.append(edge+length-1)
        for j in range(length-1):
            inside.append((edge+j, edge+j+1, private))
            private += 1
        edge += length
    return (tuple(first), tuple(last), *inside)


def support(targets):
    return frozenset(p for target in targets for p in target)


def check_pairs(pairs, free):
    used = set()
    for pair in pairs:
        assert isinstance(pair, (list, tuple)) and len(pair) == 2
        assert all(type(p) is int for p in pair)
        cells = set(pair)
        assert len(cells) == 2 and cells <= free and not cells & used
        used |= cells
    return frozenset(used)


@cache
def check_kernel(name):
    """Verify every first reply directly; no minimax or outcome flag is used."""
    kernel = KERNELS[name]
    targets, rows = kernel['targets'], kernel['replies']
    cells = support(targets)
    assert cells == frozenset(range(len(rows)))
    assert all(len(target) == len(set(target)) == 3 for target in targets)
    assert len(set(map(frozenset, targets))) == len(targets)
    assert all(len(set(a) & set(b)) <= 1 for a, b in combinations(targets, 2))
    assert max(sum(p in t for t in targets) for p in cells) <= 2
    if name.startswith('theta_'):
        lengths = tuple(map(int, name.split('_')[1:]))
        assert targets == theta_targets(lengths)
    for x, (y, pairs) in enumerate(rows):
        assert type(y) is int and y in cells-{x}
        check_pairs(pairs, cells-{x, y})
        assert all(y in target or any(set(pair) <= set(target)-{x} for pair in pairs)
                   for target in targets)
    return True


def check_dynamic(component, free):
    assert isinstance(component, dict) and set(component) == {'kernel', 'cells', 'targets'}
    name, mapping = component['kernel'], component['cells']
    assert name in KERNELS and check_kernel(name)
    assert isinstance(mapping, list) and len(mapping) == len(KERNELS[name]['replies'])
    assert all(type(p) is int for p in mapping)
    assert len(set(mapping)) == len(mapping) and set(mapping) <= free
    expected = [sorted(mapping[p] for p in target) for target in KERNELS[name]['targets']]
    assert component['targets'] == expected
    return frozenset(mapping)


def dynamic_reply(component, xp):
    """A first move in the component leaves only the returned disjoint pairs."""
    check_dynamic(component, frozenset(component['cells']))
    mapping = component['cells']
    assert type(xp) is int and xp in mapping
    local = mapping.index(xp)
    y, pairs = KERNELS[component['kernel']]['replies'][local]
    result = [[mapping[p] for p in pair] for pair in pairs]
    yp = mapping[y]
    check_pairs(result, frozenset(mapping)-{xp, yp})
    assert all(yp in target or any(set(pair) <= set(target)-{xp} for pair in result)
               for target in component['targets'])
    return yp, result


def check_components(plan, free):
    """Check the disjoint supports of static pairs and the optional core."""
    assert isinstance(plan, dict) and set(plan) == {'pairs', 'dynamic'}
    used = check_pairs(plan['pairs'], free)
    dynamic = plan['dynamic']
    if dynamic is not None:
        active = check_dynamic(dynamic, free)
        assert not used & active
        used |= active
    return used


def targets(plan):
    return tuple(map(frozenset, plan['pairs'])) + (() if plan['dynamic'] is None
        else tuple(map(frozenset, plan['dynamic']['targets'])))


def check_crossing(plan, free, reply):
    """Fresh actual-cell disjointness and containment for every live carrier."""
    check_components(plan, free)
    model = MODELS[reply]
    assigned = targets(plan)
    assert all(any(target <= line for target in assigned) for line in model.CROSS)
    return plan


def _strict_matching(adjacent, demand):
    """An independent tiny matching for the feasible cycle/theta/K4 cases."""
    vertices = [i for i in sorted(adjacent) for _ in range(demand[i])]
    slots = [tuple(sorted(adjacent[i].values())) for i in vertices]
    owner = {}
    def place(slot, seen):
        for p in slots[slot]:
            if p in seen:
                continue
            seen.add(p)
            if p not in owner or place(owner[p], seen):
                owner[p] = slot
                return True
        return False
    assert all(place(i, set()) for i in range(len(slots)))
    return {p: vertices[slot] for p, slot in owner.items()}


def _theta_mapping(adjacent, chosen):
    hubs = sorted(i for i, neighbors in adjacent.items() if len(neighbors) == 3)
    assert len(hubs) == 2
    first, last = hubs
    paths = []
    for neighbor in sorted(adjacent[first]):
        vertices, points = [first, neighbor], [adjacent[first][neighbor]]
        while vertices[-1] not in hubs:
            previous, current = vertices[-2:]
            assert len(adjacent[current]) == 2
            following = next(j for j in adjacent[current] if j != previous)
            points.append(adjacent[current][following])
            vertices.append(following)
        assert vertices[-1] == last
        paths.append((tuple(points), tuple(vertices)))
    paths.sort(key=lambda path: (len(path[0]), path[0]))
    lengths = tuple(len(points) for points, _ in paths)
    name = 'theta_'+'_'.join(map(str, lengths))
    assert name in KERNELS
    mapping = [p for points, _ in paths for p in points]
    internal = [i for _, path in paths for i in path[1:-1]]
    assert len(set(internal)) == len(internal)
    assert set(internal) | set(hubs) == set(adjacent)
    for i in internal:
        assert len(chosen[i]) == 1
        mapping.append(chosen[i][0])
    return name, mapping


def _dynamic_component(model, adjacent, chosen):
    """Map a strict residual topology to one of the four literal kernels."""
    hubs = [i for i, neighbors in adjacent.items() if len(neighbors) == 3]
    if len(hubs) == 2:
        name, mapping = _theta_mapping(adjacent, chosen)
    else:
        assert model is k4 and len(hubs) == 4 and set(adjacent) == k4.CORE
        name = 'K4'
        mapping = sorted(k4.CORE_POINTS)
        for i in sorted(adjacent):
            if len(adjacent[i]) == 2:
                assert len(chosen[i]) == 1
                mapping.append(chosen[i][0])
    component = {'kernel': name, 'cells': mapping,
        'targets': [sorted(mapping[p] for p in target) for target in KERNELS[name]['targets']]}
    expected = {frozenset(neighbors.values()) | (frozenset(chosen[i])
                if len(neighbors) == 2 else frozenset())
                for i, neighbors in adjacent.items()}
    assert set(map(frozenset, component['targets'])) == expected
    check_dynamic(component, frozenset(mapping))
    return component


def crossing_components(free, reply=72):
    """Certify crossing targets for an arbitrary available set, or return None.

    reply selects O7=72 (theta) or O7=20 (K4), using the x-axis slices.
    None means that this constructor supplies no certificate.  It is not an
    assertion that the ordinary position, or another crossing allocation,
    is lost.  Existing theta_pairs/k4_pairs keep their original exact APIs.
    """
    assert type(reply) is int and reply in MODELS
    model, free = MODELS[reply], frozenset(free)
    assert all(type(p) is int for p in free) and free <= BOARD-model.BASE-model.O
    chosen = [list(sorted(set(model.PRIVATE[i]) & free))[:2]
              for i in range(len(model.CROSS))]
    demand = {i: 2-len(chosen[i]) for i in range(len(model.CROSS))}
    adjacent = {i: {} for i in range(len(model.CROSS))}
    for p, (i, j) in model.SHARED.items():
        if p in free:
            adjacent[i][j] = p
            adjacent[j][i] = p

    def give(i, p):
        if demand[i]:
            assert p in model.CROSS[i] & free
            chosen[i].append(p)
            demand[i] -= 1

    while True:
        if any(demand[i] > len(neighbors) for i, neighbors in adjacent.items()):
            return None
        candidates = [i for i, neighbors in adjacent.items()
                      if demand[i] == 0 or demand[i] == len(neighbors)]
        if not candidates:
            break
        i = min(candidates)
        needed = demand[i]
        for j, p in tuple(adjacent[i].items()):
            give(i if needed else j, p)
            del adjacent[j][i]
        assert demand[i] == 0
        del adjacent[i]

    edge_count = sum(map(len, adjacent.values()))//2
    if sum(demand.values()) <= edge_count:
        for p, i in _strict_matching(adjacent, demand).items():
            give(i, p)
        assert not any(demand.values())
        return check_crossing({'pairs': chosen, 'dynamic': None}, free, reply)

    # Every surviving degree-two vertex has one already selected private
    # cell.  A degree-three vertex can be protected by its three shared
    # cells alone: any previously selected private cell is simply unused.
    assert adjacent and set(adjacent) <= model.CORE
    assert all(0 < demand[i] < len(neighbors) for i, neighbors in adjacent.items())
    component = _dynamic_component(model, adjacent, chosen)
    pairs = [pair for i, pair in enumerate(chosen) if i not in adjacent]
    assert all(len(pair) == 2 for pair in pairs)
    return check_crossing({'pairs': pairs, 'dynamic': component}, free, reply)


def advance(plan, xp, free):
    """Play the crossing component policy, including moves outside its support.

    free is the current set of globally free cells, including xp.  Return
    (actual O reply, residual component plan).  Other independent components
    should handle their own touched moves before this function is called.
    """
    free = frozenset(free)
    check_components(plan, free)
    assert type(xp) is int and xp in free
    old_targets = targets(plan)
    pairs = [list(pair) for pair in plan['pairs']]
    component = plan['dynamic']
    touched = [i for i, pair in enumerate(pairs) if xp in pair]
    assert len(touched) <= 1
    if touched:
        pair = pairs.pop(touched[0])
        yp, = set(pair)-{xp}
    elif component is not None and xp in component['cells']:
        yp, new_pairs = dynamic_reply(component, xp)
        pairs.extend(new_pairs)
        component = None
    elif pairs:
        yp = pairs.pop(0)[0]
    elif component is not None:
        # An outside X move lets O act early.  Any table row still suffices:
        # its pairs avoid the hypothetical X cell and therefore protect
        # subsets of the original targets even while that cell remains free.
        yp, new_pairs = dynamic_reply(component, component['cells'][0])
        pairs.extend(new_pairs)
        component = None
    else:
        yp = min(free-{xp}, default=None)
    assert yp is None or yp in free-{xp}
    remaining = free-{xp}-({yp} if yp is not None else set())
    result = {'pairs': pairs, 'dynamic': component}
    check_components(result, remaining)
    new_targets = targets(result)
    assert all(yp in target or any(new <= target-{xp} for new in new_targets)
               for target in old_targets)
    return yp, result


def _terminal_topologies(model):
    points = sorted(model.CORE_POINTS)
    for bits in range(1 << len(points)):
        selected = tuple(p for k, p in enumerate(points) if bits >> k & 1)
        adjacent = {i: {} for i in model.CORE}
        for p in selected:
            i, j = model.SHARED[p]
            adjacent[i][j] = p
            adjacent[j][i] = p
        adjacent = {i: neighbors for i, neighbors in adjacent.items() if neighbors}
        if any(len(neighbors) < 2 for neighbors in adjacent.values()):
            continue
        yield selected, adjacent


def verify():
    for name in KERNELS:
        check_kernel(name)
    counts, dynamic_shapes = {}, {}
    for reply, model in MODELS.items():
        profiles = dynamic = 0
        for selected, adjacent in _terminal_topologies(model):
            vertices = sorted(adjacent)
            for values in product(*(range(1, len(adjacent[i])) for i in vertices)):
                demand = dict(zip(vertices, values))
                expected = sum(values) <= len(selected)
                # Abstract private labels audit every strict terminal demand
                # profile, separately from its actual-cell embedding below.
                chosen = {i: [125+i] if demand[i] == 1 else [] for i in adjacent}
                if expected:
                    assigned = _strict_matching(adjacent, demand)
                    assert len(assigned) == sum(values)
                else:
                    component = _dynamic_component(model, adjacent, chosen)
                    name = component['kernel']
                    dynamic_shapes[name] = dynamic_shapes.get(name, 0)+1
                    dynamic += 1
                profiles += 1
        counts[str(reply)] = {'terminal_profiles_checked': profiles,
                             'static_terminal_failures_repaired': dynamic}
    assert counts == {'72': {'terminal_profiles_checked': 8, 'static_terminal_failures_repaired': 1},
                      '20': {'terminal_profiles_checked': 48, 'static_terminal_failures_repaired': 11}}
    assert dynamic_shapes == {'theta_3_3_4': 3, 'theta_2_5_5': 2, 'theta_1_6_6': 2, 'K4': 5}

    # Embed every failed terminal profile into actual board cells.  For a
    # proper K4 theta, remove one cell of the omitted hub-to-hub path.  Its
    # internal vertices peel from the cut outward using one private cell
    # each, leaving exactly the required theta topology.
    actual_dynamic, first_replies, outside_replies, complete_traces = 0, 0, 0, 0
    for reply, model in MODELS.items():
        full_adjacent = {i: {} for i in model.CORE}
        for p in model.CORE_POINTS:
            i, j = model.SHARED[p]
            full_adjacent[i][j] = p
            full_adjacent[j][i] = p
        for selected, adjacent in _terminal_topologies(model):
            vertices = sorted(adjacent)
            for values in product(*(range(1, len(adjacent[i])) for i in vertices)):
                demand = dict(zip(vertices, values))
                if sum(values) <= len(selected):
                    continue
                removed = set(model.CORE_POINTS)-set(selected)
                free = set(model.CORE_POINTS)
                if removed:
                    assert model is k4 and any(set(path) == removed for path in k4.PATH_POINTS.values())
                    free.remove(min(removed))
                for i in range(len(model.CROSS)):
                    if i not in model.CORE:
                        assert len(model.PRIVATE[i]) >= 2
                        free.update(sorted(model.PRIVATE[i])[:2])
                    else:
                        needed = 2-demand[i] if i in adjacent else 1
                        buffers = sorted((model.CROSS[i]-model.BASE-model.O)-model.CORE_POINTS)
                        assert len(buffers) >= needed
                        free.update(buffers[:needed])
                plan = crossing_components(free, reply)
                assert plan is not None and plan['dynamic'] is not None
                expected = _dynamic_component(model, adjacent,
                    {i: [125+i] if demand[i] == 1 else [] for i in adjacent})['kernel']
                assert plan['dynamic']['kernel'] == expected
                static = model.theta_pairs(free) if reply == 72 else model.k4_pairs(free)
                assert static is None and model.general_pairs(free) is None
                actual_dynamic += 1
                for xp in plan['dynamic']['cells']:
                    yp, after = advance(plan, xp, free)
                    assert after['dynamic'] is None and yp in free-{xp}
                    first_replies += 1
                outside = min(BOARD-free)
                advance(plan, outside, free | {outside})
                outside_replies += 1
                for order in ('low', 'high'):
                    remaining, current = set(free), plan
                    while remaining:
                        xp = min(remaining) if order == 'low' else max(remaining)
                        yp, current = advance(current, xp, remaining)
                        remaining.remove(xp)
                        if yp is not None:
                            remaining.remove(yp)
                        else:
                            assert not remaining
                    assert not targets(current)
                    complete_traces += 1
    assert actual_dynamic == 12 and outside_replies == 12 and complete_traces == 24
    # Perturb complete availability to exercise peeling, including rejected
    # states.  Static positives must remain positive; returned dynamic plans
    # are already checked for exact actual-cell containment and disjointness.
    comparisons = 0
    for reply, model in MODELS.items():
        full = BOARD-model.BASE-model.O
        examples = [full, frozenset(), frozenset(model.SHARED), full-set(model.SHARED)]
        examples += [full-{p} for p in sorted(full)]
        examples += [full-set(pair) for pair in combinations(sorted(model.SHARED), 2)]
        for free in examples:
            static = model.theta_pairs(free) if reply == 72 else model.k4_pairs(free)
            plan = crossing_components(free, reply)
            assert static is None or plan is not None
            comparisons += 1
    return {'kernels': {name: {'targets': len(kernel['targets']),
                              'cells': len(kernel['replies']),
                              'literal_first_reply_rows': len(kernel['replies'])}
                        for name, kernel in KERNELS.items()},
            'terminal_profiles': counts, 'dynamic_shapes_instantiated': dynamic_shapes,
            'actual_static_failures_repaired': actual_dynamic,
            'actual_first_replies_checked': first_replies,
            'outside_moves_checked': outside_replies,
            'complete_component_policy_traces': complete_traces,
            'availability_regression_examples': comparisons,
            'maximum_dynamic_cells': max(len(k['replies']) for k in KERNELS.values()),
            'minimax_used': False, 'saved_outcomes_used': False,
            'static_matcher_apis_changed': False,
            'complete_outer_source_claimed': False, 'empty_board_solution_claimed': False}


# Literal first-X response tables follow.  They are checked above by plain
# containment and disjointness; table-discovery code is not imported.

KERNELS = {
    'theta_3_3_4': {
        'targets': ((0, 3, 6), (2, 5, 9), (0, 1, 10), (1, 2, 11), (3, 4, 12), (4, 5, 13), (6, 7, 14), (7, 8, 15), (8, 9, 16)),
        'replies': (
            (2, ((3, 6), (1, 10), (4, 12), (5, 13), (7, 14), (8, 15), (9, 16))),
            (0, ((5, 9), (2, 11), (3, 12), (4, 13), (6, 14), (7, 15), (8, 16))),
            (0, ((5, 9), (1, 11), (3, 12), (4, 13), (6, 14), (7, 15), (8, 16))),
            (0, ((2, 9), (1, 11), (4, 12), (5, 13), (6, 14), (7, 15), (8, 16))),
            (0, ((2, 9), (1, 11), (3, 12), (5, 13), (6, 14), (7, 15), (8, 16))),
            (0, ((2, 9), (1, 11), (3, 12), (4, 13), (6, 14), (7, 15), (8, 16))),
            (0, ((2, 5), (1, 11), (3, 12), (4, 13), (7, 14), (8, 15), (9, 16))),
            (0, ((2, 5), (1, 11), (3, 12), (4, 13), (6, 14), (8, 15), (9, 16))),
            (0, ((2, 5), (1, 11), (3, 12), (4, 13), (6, 14), (7, 15), (9, 16))),
            (0, ((2, 5), (1, 11), (3, 12), (4, 13), (6, 14), (7, 15), (8, 16))),
            (0, ((2, 5), (1, 11), (3, 12), (4, 13), (6, 14), (7, 15), (8, 9))),
            (0, ((5, 9), (1, 2), (3, 12), (4, 13), (6, 14), (7, 15), (8, 16))),
            (0, ((2, 9), (1, 11), (3, 4), (5, 13), (6, 14), (7, 15), (8, 16))),
            (0, ((2, 9), (1, 11), (3, 12), (4, 5), (6, 14), (7, 15), (8, 16))),
            (0, ((2, 5), (1, 11), (3, 12), (4, 13), (6, 7), (8, 15), (9, 16))),
            (0, ((2, 5), (1, 11), (3, 12), (4, 13), (6, 14), (7, 8), (9, 16))),
            (0, ((2, 5), (1, 11), (3, 12), (4, 13), (6, 14), (7, 15), (8, 9))),
        ),
    },
    'theta_2_5_5': {
        'targets': ((0, 2, 7), (1, 6, 11), (0, 1, 12), (2, 3, 13), (3, 4, 14), (4, 5, 15), (5, 6, 16), (7, 8, 17), (8, 9, 18), (9, 10, 19), (10, 11, 20)),
        'replies': (
            (1, ((2, 7), (3, 13), (4, 14), (5, 15), (6, 16), (8, 17), (9, 18), (10, 19), (11, 20))),
            (0, ((6, 11), (2, 13), (3, 14), (4, 15), (5, 16), (7, 17), (8, 18), (9, 19), (10, 20))),
            (0, ((1, 11), (3, 13), (4, 14), (5, 15), (6, 16), (7, 17), (8, 18), (9, 19), (10, 20))),
            (0, ((1, 11), (2, 13), (4, 14), (5, 15), (6, 16), (7, 17), (8, 18), (9, 19), (10, 20))),
            (0, ((1, 11), (2, 13), (3, 14), (5, 15), (6, 16), (7, 17), (8, 18), (9, 19), (10, 20))),
            (0, ((1, 11), (2, 13), (3, 14), (4, 15), (6, 16), (7, 17), (8, 18), (9, 19), (10, 20))),
            (0, ((1, 11), (2, 13), (3, 14), (4, 15), (5, 16), (7, 17), (8, 18), (9, 19), (10, 20))),
            (0, ((1, 6), (2, 13), (3, 14), (4, 15), (5, 16), (8, 17), (9, 18), (10, 19), (11, 20))),
            (0, ((1, 6), (2, 13), (3, 14), (4, 15), (5, 16), (7, 17), (9, 18), (10, 19), (11, 20))),
            (0, ((1, 6), (2, 13), (3, 14), (4, 15), (5, 16), (7, 17), (8, 18), (10, 19), (11, 20))),
            (0, ((1, 6), (2, 13), (3, 14), (4, 15), (5, 16), (7, 17), (8, 18), (9, 19), (11, 20))),
            (0, ((1, 6), (2, 13), (3, 14), (4, 15), (5, 16), (7, 17), (8, 18), (9, 19), (10, 20))),
            (0, ((1, 6), (2, 13), (3, 14), (4, 15), (5, 16), (7, 17), (8, 18), (9, 19), (10, 11))),
            (0, ((1, 11), (2, 3), (4, 14), (5, 15), (6, 16), (7, 17), (8, 18), (9, 19), (10, 20))),
            (0, ((1, 11), (2, 13), (3, 4), (5, 15), (6, 16), (7, 17), (8, 18), (9, 19), (10, 20))),
            (0, ((1, 11), (2, 13), (3, 14), (4, 5), (6, 16), (7, 17), (8, 18), (9, 19), (10, 20))),
            (0, ((1, 11), (2, 13), (3, 14), (4, 15), (5, 6), (7, 17), (8, 18), (9, 19), (10, 20))),
            (0, ((1, 6), (2, 13), (3, 14), (4, 15), (5, 16), (7, 8), (9, 18), (10, 19), (11, 20))),
            (0, ((1, 6), (2, 13), (3, 14), (4, 15), (5, 16), (7, 17), (8, 9), (10, 19), (11, 20))),
            (0, ((1, 6), (2, 13), (3, 14), (4, 15), (5, 16), (7, 17), (8, 18), (9, 10), (11, 20))),
            (0, ((1, 6), (2, 13), (3, 14), (4, 15), (5, 16), (7, 17), (8, 18), (9, 19), (10, 11))),
        ),
    },
    'theta_1_6_6': {
        'targets': ((0, 1, 7), (0, 6, 12), (1, 2, 13), (2, 3, 14), (3, 4, 15), (4, 5, 16), (5, 6, 17), (7, 8, 18), (8, 9, 19), (9, 10, 20), (10, 11, 21), (11, 12, 22)),
        'replies': (
            (1, ((6, 12), (2, 14), (3, 15), (4, 16), (5, 17), (7, 18), (8, 19), (9, 20), (10, 21), (11, 22))),
            (0, ((2, 13), (3, 14), (4, 15), (5, 16), (6, 17), (7, 18), (8, 19), (9, 20), (10, 21), (11, 12))),
            (0, ((1, 13), (3, 14), (4, 15), (5, 16), (6, 17), (7, 18), (8, 19), (9, 20), (10, 21), (11, 12))),
            (0, ((1, 13), (2, 14), (4, 15), (5, 16), (6, 17), (7, 18), (8, 19), (9, 20), (10, 21), (11, 12))),
            (0, ((1, 13), (2, 14), (3, 15), (5, 16), (6, 17), (7, 18), (8, 19), (9, 20), (10, 21), (11, 12))),
            (0, ((1, 13), (2, 14), (3, 15), (4, 16), (6, 17), (7, 18), (8, 19), (9, 20), (10, 21), (11, 12))),
            (0, ((1, 13), (2, 14), (3, 15), (4, 16), (5, 17), (7, 18), (8, 19), (9, 20), (10, 21), (11, 12))),
            (0, ((1, 13), (2, 14), (3, 15), (4, 16), (5, 6), (8, 18), (9, 19), (10, 20), (11, 21), (12, 22))),
            (0, ((1, 13), (2, 14), (3, 15), (4, 16), (5, 6), (7, 18), (9, 19), (10, 20), (11, 21), (12, 22))),
            (0, ((1, 13), (2, 14), (3, 15), (4, 16), (5, 6), (7, 18), (8, 19), (10, 20), (11, 21), (12, 22))),
            (0, ((1, 13), (2, 14), (3, 15), (4, 16), (5, 6), (7, 18), (8, 19), (9, 20), (11, 21), (12, 22))),
            (0, ((1, 13), (2, 14), (3, 15), (4, 16), (5, 6), (7, 18), (8, 19), (9, 20), (10, 21), (12, 22))),
            (0, ((1, 13), (2, 14), (3, 15), (4, 16), (5, 6), (7, 18), (8, 19), (9, 20), (10, 21), (11, 22))),
            (0, ((1, 2), (3, 14), (4, 15), (5, 16), (6, 17), (7, 18), (8, 19), (9, 20), (10, 21), (11, 12))),
            (0, ((1, 13), (2, 3), (4, 15), (5, 16), (6, 17), (7, 18), (8, 19), (9, 20), (10, 21), (11, 12))),
            (0, ((1, 13), (2, 14), (3, 4), (5, 16), (6, 17), (7, 18), (8, 19), (9, 20), (10, 21), (11, 12))),
            (0, ((1, 13), (2, 14), (3, 15), (4, 5), (6, 17), (7, 18), (8, 19), (9, 20), (10, 21), (11, 12))),
            (0, ((1, 13), (2, 14), (3, 15), (4, 16), (5, 6), (7, 18), (8, 19), (9, 20), (10, 21), (11, 12))),
            (0, ((1, 13), (2, 14), (3, 15), (4, 16), (5, 6), (7, 8), (9, 19), (10, 20), (11, 21), (12, 22))),
            (0, ((1, 13), (2, 14), (3, 15), (4, 16), (5, 6), (7, 18), (8, 9), (10, 20), (11, 21), (12, 22))),
            (0, ((1, 13), (2, 14), (3, 15), (4, 16), (5, 6), (7, 18), (8, 19), (9, 10), (11, 21), (12, 22))),
            (0, ((1, 13), (2, 14), (3, 15), (4, 16), (5, 6), (7, 18), (8, 19), (9, 20), (10, 11), (12, 22))),
            (0, ((1, 13), (2, 14), (3, 15), (4, 16), (5, 6), (7, 18), (8, 19), (9, 20), (10, 21), (11, 12))),
        ),
    },
    'K4': {
        'targets': ((2, 8, 12), (2, 7, 14), (9, 12, 15), (3, 10, 13), (4, 10, 16), (5, 13, 17), (0, 3, 7), (0, 11, 18), (1, 4, 8), (1, 6, 19), (5, 9, 20), (6, 11, 21)),
        'replies': (
            (3, ((2, 12), (7, 14), (9, 15), (10, 16), (13, 17), (11, 18), (4, 8), (1, 19), (5, 20), (6, 21))),
            (3, ((2, 12), (7, 14), (9, 15), (10, 16), (13, 17), (0, 18), (4, 8), (6, 19), (5, 20), (11, 21))),
            (3, ((8, 12), (7, 14), (9, 15), (10, 16), (13, 17), (0, 18), (1, 4), (6, 19), (5, 20), (11, 21))),
            (8, ((2, 14), (12, 15), (10, 13), (4, 16), (5, 17), (0, 7), (11, 18), (1, 19), (9, 20), (6, 21))),
            (3, ((2, 12), (7, 14), (9, 15), (10, 16), (13, 17), (0, 18), (1, 8), (6, 19), (5, 20), (11, 21))),
            (3, ((2, 8), (7, 14), (12, 15), (10, 16), (13, 17), (0, 18), (1, 4), (6, 19), (9, 20), (11, 21))),
            (3, ((2, 12), (7, 14), (9, 15), (10, 16), (13, 17), (0, 18), (4, 8), (1, 19), (5, 20), (11, 21))),
            (3, ((8, 12), (2, 14), (9, 15), (10, 16), (13, 17), (0, 18), (1, 4), (6, 19), (5, 20), (11, 21))),
            (3, ((2, 12), (7, 14), (9, 15), (10, 16), (13, 17), (0, 18), (1, 4), (6, 19), (5, 20), (11, 21))),
            (3, ((2, 8), (7, 14), (12, 15), (10, 16), (13, 17), (0, 18), (1, 4), (6, 19), (5, 20), (11, 21))),
            (3, ((2, 12), (7, 14), (9, 15), (4, 16), (13, 17), (0, 18), (1, 8), (6, 19), (5, 20), (11, 21))),
            (3, ((2, 12), (7, 14), (9, 15), (10, 16), (13, 17), (0, 18), (4, 8), (1, 19), (5, 20), (6, 21))),
            (3, ((2, 8), (7, 14), (9, 15), (10, 16), (13, 17), (0, 18), (1, 4), (6, 19), (5, 20), (11, 21))),
            (3, ((2, 8), (7, 14), (12, 15), (10, 16), (5, 17), (0, 18), (1, 4), (6, 19), (9, 20), (11, 21))),
            (2, ((12, 15), (3, 13), (10, 16), (5, 17), (0, 7), (11, 18), (4, 8), (1, 19), (9, 20), (6, 21))),
            (3, ((2, 8), (7, 14), (9, 12), (10, 16), (13, 17), (0, 18), (1, 4), (6, 19), (5, 20), (11, 21))),
            (3, ((2, 12), (7, 14), (9, 15), (4, 10), (13, 17), (0, 18), (1, 8), (6, 19), (5, 20), (11, 21))),
            (3, ((2, 8), (7, 14), (12, 15), (10, 16), (5, 13), (0, 18), (1, 4), (6, 19), (9, 20), (11, 21))),
            (0, ((2, 12), (7, 14), (9, 15), (3, 10), (4, 16), (13, 17), (1, 8), (6, 19), (5, 20), (11, 21))),
            (1, ((8, 12), (2, 14), (9, 15), (3, 10), (4, 16), (13, 17), (0, 7), (11, 18), (5, 20), (6, 21))),
            (3, ((2, 8), (7, 14), (12, 15), (10, 16), (13, 17), (0, 18), (1, 4), (6, 19), (5, 9), (11, 21))),
            (3, ((2, 12), (7, 14), (9, 15), (10, 16), (13, 17), (0, 18), (4, 8), (1, 19), (5, 20), (6, 11))),
        ),
    },
}

if __name__ == '__main__':
    print(json.dumps(verify(), indent=2))
