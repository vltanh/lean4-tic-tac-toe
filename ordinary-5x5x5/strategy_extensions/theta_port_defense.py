"""A short theta buffer may also protect one exterior two-cell target.

Four literal response tables prove the 18-cell component.  At most three
local X/O rounds lead to permanent pairs.  No crossing minimax or external
outcome theorem is used.  The same checked component is embedded at any
of six actual ports in the O7=72 crossing geometry.
"""
from functools import cache
from pathlib import Path
import json
import sys

if not __debug__:
    raise RuntimeError('Run the theta-port checker with assertions enabled.')

HERE = Path(__file__).resolve().parent
sys.path[:0] = [str(HERE), str(HERE.parent)]
import square_crossing_hall as geometry
import dynamic_crossing_core as old_core
import dynamic_slice_defense as planar
from three_round.verify import local_setup
from four_round.verify import defender, covers_twice

BOARD, LINES = geometry.BOARD, geometry.LINES
PORTS = (21, 23, 61, 63, 101, 103)
FIXTURES = (
    ((48, 76, 78), (13049280, 23240247, 361341, 16282805, 6551962)),
    ((26, 51, 53), (12819338, 24304661, 364405, 16266429, 15167952)),
)


def residual(targets, x, y):
    return tuple(sorted({tuple(sorted(set(target)-{x})) for target in targets if y not in target}))


@cache
def check_tables():
    expected = tuple(sorted(tuple(sorted(target)) for target in
        old_core.KERNELS['theta_3_3_4']['targets']+((10, 17),)))
    assert NODES['root']['targets'] == expected
    seen, depth, rows = set(), {}, 0
    for name, node in NODES.items():
        active = old_core.support(node['targets'])
        assert set(node['table']) == active
        assert all(len(target) in (2, 3) for target in node['targets'])
        longest = 1
        for x, (y, continuation) in node['table'].items():
            assert x in active and y in active-{x}
            shortened = residual(node['targets'], x, y)
            if isinstance(continuation, str):
                assert continuation in seen
                assert NODES[continuation]['targets'] == shortened
                longest = max(longest, 1+depth[continuation])
            else:
                old_core.check_pairs(continuation, active-{x, y})
                assert all(any(set(pair) <= set(target) for pair in continuation)
                           for target in shortened)
            rows += 1
        seen.add(name)
        depth[name] = longest
    assert rows == 62 and depth['root'] == 3
    return rows


def component_targets(component):
    mapping = component['cells']
    return tuple(frozenset(mapping[p] for p in target)
                 for target in NODES[component['node']]['targets'])


def check_component(component, free):
    assert check_tables() == 62
    assert isinstance(component, dict) and set(component) == {'node', 'cells'}
    assert component['node'] in NODES
    mapping = component['cells']
    assert isinstance(mapping, list) and len(mapping) == len(set(mapping)) == 18
    assert all(type(p) is int and p in BOARD for p in mapping)
    active = old_core.support(component_targets(component))
    assert active <= free
    return active


def targets(plan):
    return tuple(map(frozenset, plan['pairs'])) + (() if plan['component'] is None
        else component_targets(plan['component']))


def check_plan(plan, free):
    assert isinstance(plan, dict) and set(plan) == {'pairs', 'component'}
    used = old_core.check_pairs(plan['pairs'], free)
    if plan['component'] is not None:
        active = check_component(plan['component'], free)
        assert not active & used
        used |= active
    return used


def structure(port):
    assert type(port) is int and port in PORTS
    vertex, = set(geometry.SHARED[port]) & geometry.CORE
    leaf, = set(geometry.SHARED[port])-geometry.CORE
    internal = {i for i in geometry.CORE if sum(i in endpoints
        for p, endpoints in geometry.SHARED.items() if p in geometry.CORE_POINTS) == 2}
    assert vertex in internal
    demand = {i: (1 if i in internal else 0) if i in geometry.CORE else 2
              for i in range(len(geometry.CROSS))}
    demand[vertex], demand[leaf] = 0, 1
    return vertex, leaf, internal, demand


def embedding(vertex, leaf, chosen, port):
    path = next(path for path in geometry.PATHS if vertex in path[1:-1])
    assert len(path) == 4 and vertex in (path[1], path[-2])
    first = path[0] if path[1] == vertex else path[-1]
    oriented = [tuple(old if old[0] == first else reversed(old)) for old in geometry.PATHS]
    oriented.sort(key=lambda p: (vertex not in p[1:-1], len(p), p))
    assert tuple(len(p)-1 for p in oriented) == (3, 3, 4) and oriented[0][1] == vertex
    edge_points = {frozenset(endpoints): p for p, endpoints in geometry.SHARED.items()}
    mapping = [edge_points[frozenset((a, b))] for path in oriented for a, b in zip(path, path[1:])]
    for path in oriented:
        for i in path[1:-1]:
            if i == vertex:
                mapping.append(port)
            else:
                assert len(chosen[i]) == 1
                mapping.append(chosen[i][0])
    assert len(chosen[leaf]) == 1
    mapping.append(chosen[leaf][0])
    assert len(mapping) == len(set(mapping)) == 18
    return {'node': 'root', 'cells': mapping}


def crossing_plan(free, port):
    """Freshly assign the 46-cell crossing defense, or return None."""
    free = frozenset(free)
    assert all(type(p) is int for p in free) and free <= BOARD-geometry.BASE-geometry.O
    vertex, leaf, internal, demand = structure(port)
    fixed = geometry.CORE_POINTS | {port}
    if not fixed <= free:
        return None
    indices = [i for i in range(len(geometry.CROSS)) for _ in range(demand[i])]
    slots = [sorted((geometry.CROSS[i] & free)-fixed) for i in indices]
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
    if not all(place(slot, set()) for slot in range(len(slots))):
        return None
    chosen = {i: [] for i in range(len(geometry.CROSS))}
    for p, slot in owner.items():
        chosen[indices[slot]].append(p)
    component = embedding(vertex, leaf, chosen, port)
    expected = {frozenset(geometry.CROSS[i] & geometry.CORE_POINTS)
                | ({port} if i == vertex else frozenset(chosen[i]))
                for i in geometry.CORE}
    expected.add(frozenset(chosen[leaf]) | {port})
    assert set(component_targets(component)) == expected
    pairs = [sorted(chosen[i]) for i in range(len(geometry.CROSS))
             if i not in geometry.CORE and i != leaf]
    plan = {'pairs': pairs, 'component': component}
    assert len(check_plan(plan, free)) == 46
    assert all(any(target <= line for target in targets(plan)) for line in geometry.CROSS)
    return plan


def crossing_advance(plan, xp, free):
    """Respond inside a pair/table component, or act early after an outside move."""
    free = frozenset(free)
    check_plan(plan, free)
    assert type(xp) is int and xp in free
    old_targets = targets(plan)
    pairs = [list(pair) for pair in plan['pairs']]
    component = plan['component']
    touched = [i for i, pair in enumerate(pairs) if xp in pair]
    active = frozenset() if component is None else check_component(component, free)
    if touched:
        assert len(touched) == 1
        yp, = set(pairs.pop(touched[0]))-{xp}
    elif xp in active or (not pairs and component is not None):
        mapping = component['cells']
        node = NODES[component['node']]
        local_x = mapping.index(xp) if xp in active else min(node['table'])
        y, continuation = node['table'][local_x]
        yp = mapping[y]
        if isinstance(continuation, str):
            component = {'node': continuation, 'cells': list(mapping)}
        else:
            pairs.extend([[mapping[p] for p in pair] for pair in continuation])
            component = None
    elif pairs:
        yp = pairs.pop(0)[0]
    else:
        yp = min(free-{xp}, default=None)
    assert yp is None or yp in free-{xp}
    result = {'pairs': pairs, 'component': component}
    check_plan(result, free-{xp}-({yp} if yp is not None else set()))
    assert all(yp in target or any(new <= target-{xp} for new in targets(result))
               for target in old_targets)
    return yp, result


def check_policy(state):
    assert state['kind'] == 'theta_port_permanent'
    x, o = planar.cells(state['x']), planar.cells(state['o'])
    assert len(x) == len(o) and not x & o and not planar.won(x)
    used, assigned = set(), []
    for group in state['local_components']:
        edges = tuple(planar.cells(target) for target in group)
        active = old_core.support(edges)
        assert not active & (x | o | used) and len(set(edges)) == len(edges)
        assert defender(planar.masks(edges))
        used.update(active)
        assigned.extend(edges)
    check_plan(state['crossing_plan'], BOARD-x-o-used)
    assigned.extend(targets(state['crossing_plan']))
    assert all(line & o or any(target <= line for target in assigned) for line in LINES)
    return True


def from_allocation(x7, row):
    """Play actual O7=72 and adopt the explicitly tagged full-board defense."""
    x = planar.cells(x7)
    assert len(x) == 7 and geometry.BASE <= x and not x & geometry.O
    assert isinstance(row, dict) and set(row) == {'reply', 'certificate', 'crossing', 'port'}
    assert row['reply'] == 72 and row['crossing'] == 'theta-port-v1'
    assert type(row['reply']) is int
    cert = row['certificate']
    assert isinstance(cert, list) and len(cert) == 2 and type(cert[0]) is int and cert[0] == 0
    masks = cert[1]
    assert isinstance(masks, list) and len(masks) == 5
    assert all(type(m) is int and 0 <= m < 1 << 25 for m in masks)
    local, cross = local_setup(geometry.O, 0, tuple(masks))
    assert set(map(frozenset, cross)) == set(geometry.CROSS) and not local & (x | geometry.O)
    plan = crossing_plan(BOARD-x-geometry.O-local, row['port'])
    assert plan is not None
    groups = [[] for _ in range(5)]
    for line in LINES:
        if not line & geometry.O and len({p//25 for p in line}) == 1:
            groups[next(iter(line))//25].append(sorted(line & local))
    state = {'kind': 'theta_port_permanent', 'reply': 72, 'x': sorted(x), 'o': sorted(geometry.O),
             'local_components': [list(map(list, sorted(set(map(tuple, group)))))
                                  for group in groups if group], 'crossing_plan': plan}
    check_policy(state)
    return state


def advance(state, xp):
    """Make exactly one actual O reply and preserve a complete carrier defense."""
    check_policy(state)
    x, o = planar.cells(state['x']), planar.cells(state['o'])
    assert not planar.won(o) and type(xp) is int and xp in BOARD-x-o
    xx = x | {xp}
    assert not planar.won(xx)
    groups = [[set(target) for target in group] for group in state['local_components']]
    local_active = planar.support(groups)
    plan = state['crossing_plan']
    cross_active = check_plan(plan, BOARD-x-o-local_active)
    touched = [i for i, group in enumerate(groups) if any(xp in target for target in group)]
    assert len(touched) <= 1 and not (touched and xp in cross_active)
    available = BOARD-xx-o
    if not available:
        assert not local_active and not cross_active
        return {'kind': 'DRAW', 'reply': None, 'x': sorted(xx), 'o': sorted(o)}
    if touched:
        reduced = [target-{xp} for target in groups[touched[0]]]
        candidates = sorted(set().union(*reduced) & available)
        yp = next(p for p in candidates if defender(planar.masks(target for target in reduced if p not in target)))
    elif xp in cross_active:
        yp, plan = crossing_advance(plan, xp, BOARD-x-o)
    else:
        outside = available-local_active-cross_active
        if outside:
            yp = min(outside)
        elif cross_active:
            yp, plan = crossing_advance(plan, xp, BOARD-x-o)
        else:
            yp = min(available)
    assert yp in available
    oo = o | {yp}
    if planar.won(oo):
        return {'kind': 'OWIN', 'reply': yp, 'x': sorted(xx), 'o': sorted(oo)}
    groups = [[sorted(target-{xp}) for target in group if yp not in target] for group in groups]
    result = {'kind': 'theta_port_permanent', 'reply': yp, 'x': sorted(xx), 'o': sorted(oo),
              'local_components': [group for group in groups if group], 'crossing_plan': plan}
    check_policy(result)
    return result


def verify():
    rows = check_tables()
    # Every actual port is attached to an internal vertex of a length-three
    # path.  The tempting central long-path port64 is excluded explicitly.
    mapped_rows, outside_moves = 0, 0
    for port in PORTS:
        vertex, leaf, _, _ = structure(port)
        assert any(len(path) == 4 and vertex in path[1:-1] for path in geometry.PATHS)
        full = BOARD-geometry.BASE-geometry.O
        plan = crossing_plan(full, port)
        assert plan is not None
        for node in NODES:
            component = {'node': node, 'cells': list(plan['component']['cells'])}
            active = check_component(component, full)
            single = {'pairs': [], 'component': component}
            for xp in active:
                yp, after = crossing_advance(single, xp, active)
                assert yp in active-{xp}
                mapped_rows += 1
            outside = min(full-active)
            crossing_advance(single, outside, active | {outside})
            outside_moves += 1
    assert 64 not in PORTS
    assert mapped_rows == 6*62 and outside_moves == 6*4
    completed, replies, traces = 0, 0, []
    for extra, masks in FIXTURES:
        x = geometry.BASE | set(extra)
        row = {'reply': 72, 'certificate': [0, list(masks)], 'crossing': 'theta-port-v1', 'port': 21}
        state = from_allocation(x, row)
        local, cross = local_setup(geometry.O, 0, masks)
        free = BOARD-x-geometry.O-local
        assert len(local) == 64 and len(check_plan(state['crossing_plan'], free)) == 46
        assert not covers_twice(cross, free) and old_core.crossing_components(free, 72) is None
        for xp in sorted(BOARD-x-geometry.O):
            result = advance(state, xp)
            assert planar.cells(result['x']) == x | {xp}
            assert planar.cells(result['o']) == geometry.O | {result['reply']}
            assert result['kind'] in ('theta_port_permanent', 'OWIN')
            replies += 1
        for ordering in ('low', 'high', 'middle'):
            current, turns = state, 0
            while current['kind'] == 'theta_port_permanent':
                remaining = sorted(BOARD-planar.cells(current['x'])-planar.cells(current['o']))
                xp = remaining[0] if ordering == 'low' else remaining[-1] if ordering == 'high' else remaining[len(remaining)//2]
                current = advance(current, xp)
                turns += 1
            assert current['kind'] in ('OWIN', 'DRAW')
            traces.append({'extra': list(extra), 'ordering': ordering,
                           'actual_rounds': turns, 'result': current['kind']})
        completed += 1
    assert completed == 2 and replies == 222
    return {'literal_component_tables': len(NODES), 'literal_response_rows': rows,
            'component_cells': 18, 'component_targets': 10, 'maximum_local_rounds_to_pairs': 3,
            'actual_ports': list(PORTS), 'actual_mapped_table_replies': mapped_rows,
            'outside_component_moves_checked': outside_moves,
            'complete_literal_source_positions': completed,
            'planar_cells_per_fixture': 64, 'crossing_cells_per_fixture': 46,
            'static_and_previous_dynamic_constructor_fail_on_both': True,
            'all_next_X_replies_checked': replies, 'complete_actual_policy_traces': traces,
            'crossing_minimax_used': False, 'literature_outcome_theorem_used': False,
            'complete_outer_source_claimed': False, 'empty_board_solution_claimed': False}


# Literal tables: every branch is checked by target containment and pair
# disjointness, or by an exact transition to an earlier table in this list.

NODES = {
    'after_force': {
        'targets': ((2, 5, 9), (3, 4, 12), (3, 6), (4, 5, 13), (6, 7, 14), (7, 8, 15), (8, 9, 16)),
        'table': {
            2: (3, ((4, 13), (5, 9), (6, 14), (7, 15), (8, 16))),
            3: (6, ((2, 9), (5, 13), (4, 12), (7, 15), (8, 16))),
            4: (3, ((2, 9), (5, 13), (6, 14), (7, 15), (8, 16))),
            5: (3, ((2, 9), (4, 13), (6, 14), (7, 15), (8, 16))),
            6: (3, ((2, 5), (4, 13), (8, 15), (7, 14), (9, 16))),
            7: (3, ((2, 5), (4, 13), (6, 14), (9, 16), (8, 15))),
            8: (3, ((2, 5), (4, 13), (6, 14), (7, 15), (9, 16))),
            9: (3, ((2, 5), (4, 13), (6, 14), (7, 15), (8, 16))),
            12: (3, ((2, 5), (4, 13), (6, 14), (7, 15), (8, 9))),
            13: (3, ((2, 9), (4, 5), (6, 14), (7, 15), (8, 16))),
            14: (3, ((2, 5), (4, 13), (6, 7), (8, 15), (9, 16))),
            15: (3, ((2, 5), (4, 13), (6, 14), (7, 8), (9, 16))),
            16: (3, ((2, 5), (4, 13), (6, 14), (7, 15), (8, 9))),
        },
    },
    'after_0_10': {
        'targets': ((1, 2, 11), (2, 5, 9), (3, 4, 12), (3, 6), (4, 5, 13), (6, 7, 14), (7, 8, 15), (8, 9, 16)),
        'table': {
            1: (2, ((4, 12), (3, 6), (5, 13), (7, 14), (8, 15), (9, 16))),
            2: (3, ((1, 11), (4, 13), (5, 9), (6, 14), (7, 15), (8, 16))),
            3: (6, ((1, 11), (2, 9), (5, 13), (4, 12), (7, 15), (8, 16))),
            4: (3, ((1, 11), (2, 9), (5, 13), (6, 14), (7, 15), (8, 16))),
            5: (3, ((1, 11), (2, 9), (4, 13), (6, 14), (7, 15), (8, 16))),
            6: (3, ((1, 11), (2, 5), (4, 13), (8, 15), (7, 14), (9, 16))),
            7: (3, ((1, 11), (2, 5), (4, 13), (6, 14), (9, 16), (8, 15))),
            8: (3, ((1, 11), (2, 5), (4, 13), (6, 14), (7, 15), (9, 16))),
            9: (3, ((1, 11), (2, 5), (4, 13), (6, 14), (7, 15), (8, 16))),
            11: (2, ((4, 12), (3, 6), (5, 13), (7, 14), (8, 15), (9, 16))),
            12: (3, ((1, 11), (2, 5), (4, 13), (6, 14), (7, 15), (8, 9))),
            13: (3, ((1, 11), (2, 9), (4, 5), (6, 14), (7, 15), (8, 16))),
            14: (3, ((1, 11), (2, 5), (4, 13), (6, 7), (8, 15), (9, 16))),
            15: (3, ((1, 11), (2, 5), (4, 13), (6, 14), (7, 8), (9, 16))),
            16: (3, ((1, 11), (2, 5), (4, 13), (6, 14), (7, 15), (8, 9))),
        },
    },
    'after_10_17': {
        'targets': ((0, 1), (0, 3, 6), (1, 2, 11), (2, 5, 9), (3, 4, 12), (4, 5, 13), (6, 7, 14), (7, 8, 15), (8, 9, 16)),
        'table': {
            0: (1, 'after_force'),
            1: (0, ((5, 9), (2, 11), (3, 12), (4, 13), (6, 14), (7, 15), (8, 16))),
            2: (0, ((1, 11), (3, 12), (4, 13), (5, 9), (6, 14), (7, 15), (8, 16))),
            3: (0, ((1, 11), (2, 9), (5, 13), (4, 12), (6, 14), (7, 15), (8, 16))),
            4: (0, ((1, 11), (2, 9), (3, 12), (5, 13), (6, 14), (7, 15), (8, 16))),
            5: (0, ((1, 11), (2, 9), (3, 12), (4, 13), (6, 14), (7, 15), (8, 16))),
            6: (0, ((1, 11), (2, 5), (3, 12), (4, 13), (8, 15), (7, 14), (9, 16))),
            7: (0, ((1, 11), (2, 5), (3, 12), (4, 13), (6, 14), (9, 16), (8, 15))),
            8: (0, ((1, 11), (2, 5), (3, 12), (4, 13), (6, 14), (7, 15), (9, 16))),
            9: (0, ((1, 11), (2, 5), (3, 12), (4, 13), (6, 14), (7, 15), (8, 16))),
            11: (0, ((1, 2), (5, 9), (3, 12), (4, 13), (6, 14), (7, 15), (8, 16))),
            12: (0, ((1, 11), (2, 9), (3, 4), (5, 13), (6, 14), (7, 15), (8, 16))),
            13: (0, ((1, 11), (2, 9), (3, 12), (4, 5), (6, 14), (7, 15), (8, 16))),
            14: (0, ((1, 11), (2, 5), (3, 12), (4, 13), (6, 7), (8, 15), (9, 16))),
            15: (0, ((1, 11), (2, 5), (3, 12), (4, 13), (6, 14), (7, 8), (9, 16))),
            16: (0, ((1, 11), (2, 5), (3, 12), (4, 13), (6, 14), (7, 15), (8, 9))),
        },
    },
    'root': {
        'targets': ((0, 1, 10), (0, 3, 6), (1, 2, 11), (2, 5, 9), (3, 4, 12), (4, 5, 13), (6, 7, 14), (7, 8, 15), (8, 9, 16), (10, 17)),
        'table': {
            0: (10, 'after_0_10'),
            1: (0, ((5, 9), (2, 11), (3, 12), (4, 13), (6, 14), (7, 15), (8, 16), (10, 17))),
            2: (0, ((1, 11), (3, 12), (4, 13), (5, 9), (6, 14), (7, 15), (8, 16), (10, 17))),
            3: (0, ((1, 11), (2, 9), (5, 13), (4, 12), (6, 14), (7, 15), (8, 16), (10, 17))),
            4: (0, ((1, 11), (2, 9), (3, 12), (5, 13), (6, 14), (7, 15), (8, 16), (10, 17))),
            5: (0, ((1, 11), (2, 9), (3, 12), (4, 13), (6, 14), (7, 15), (8, 16), (10, 17))),
            6: (0, ((1, 11), (2, 5), (3, 12), (4, 13), (8, 15), (7, 14), (9, 16), (10, 17))),
            7: (0, ((1, 11), (2, 5), (3, 12), (4, 13), (6, 14), (9, 16), (8, 15), (10, 17))),
            8: (0, ((1, 11), (2, 5), (3, 12), (4, 13), (6, 14), (7, 15), (9, 16), (10, 17))),
            9: (0, ((1, 11), (2, 5), (3, 12), (4, 13), (6, 14), (7, 15), (8, 16), (10, 17))),
            10: (17, 'after_10_17'),
            11: (0, ((1, 2), (5, 9), (3, 12), (4, 13), (6, 14), (7, 15), (8, 16), (10, 17))),
            12: (0, ((1, 11), (2, 9), (3, 4), (5, 13), (6, 14), (7, 15), (8, 16), (10, 17))),
            13: (0, ((1, 11), (2, 9), (3, 12), (4, 5), (6, 14), (7, 15), (8, 16), (10, 17))),
            14: (0, ((1, 11), (2, 5), (3, 12), (4, 13), (6, 7), (8, 15), (9, 16), (10, 17))),
            15: (0, ((1, 11), (2, 5), (3, 12), (4, 13), (6, 14), (7, 8), (9, 16), (10, 17))),
            16: (0, ((1, 11), (2, 5), (3, 12), (4, 13), (6, 14), (7, 15), (8, 9), (10, 17))),
            17: (10, ((0, 3), (1, 11), (2, 9), (4, 12), (5, 13), (6, 14), (7, 15), (8, 16))),
        },
    },
}


if __name__ == '__main__':
    print(json.dumps(verify(), indent=2))
