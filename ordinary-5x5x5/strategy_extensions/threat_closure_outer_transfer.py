"""A two-source selector and an exact limitation of untouched-component repair.

This file supplies valid virtual source inputs, not defenses of the outer
positions. The five new outer carriers still require a sound repair.
"""
from collections import Counter
from itertools import combinations
import json
from pathlib import Path
import sys

if not __debug__:
    raise RuntimeError('Run the outer-transfer checker with assertions enabled.')

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
sys.path.insert(0, str(HERE.parent))
from threat_closure_geometry import BOARD, LINES
from threat_closure_inner_body import (
    BASE as BASE31, O7 as INNER31, R, FIXTURES, cells, holes, mapped,
)
from threat_closure_corners import mapped_slice
from threat_closure_replay import won, policy_from_certificate, check_policy
from opening_transversal_screened import obstruction
from four_round.verify import defender

B = frozenset((1, 120))
O4 = frozenset((4, 33, 62, 91))
DIAGONAL = frozenset((0, 31, 93, 124))
BASE93 = B | {93}
INNER93 = frozenset((0, 4, 31, 33, 62, 91, 124))
JOIN = {0: frozenset((0, 30, 60, 90, 120)),
        124: frozenset((120, 121, 122, 123, 124))}


def outer_o(endpoint):
    assert type(endpoint) is int and endpoint in (0, 124)
    return O4 | (DIAGONAL-{endpoint})


def select_virtual(x8, endpoint):
    """Return an admissible complete-source input; no actual O move is made."""
    x = cells(x8, 8)
    o = outer_o(endpoint)
    assert B | {endpoint} <= x and not x & o and not won(x)
    primary = (x-{endpoint}) | {93}
    assert (o-{93}) | {endpoint} == INNER93 and not primary & INNER93
    if not won(primary):
        marker, source, virtual, virtual_o = 93, 'normal_universal', primary, INNER93
        canonical_x, canonical_o = primary, INNER93
    else:
        wins = [line for line in LINES if line <= primary]
        assert len(wins) == 1 and 93 in wins[0]
        ray = wins[0]
        four = ray-{93}
        assert not four & BASE31
        rest = primary-BASE93-four
        assert len(rest) == 1
        virtual = (x-{endpoint}) | {31}
        assert virtual == BASE31 | four | rest and not virtual & INNER31
        # The four old marks lie on a now O-blocked93-ray. Every surviving
        # carrier gets at most one fixed anchor, one ray mark, and the one
        # remaining X mark. The companion's stronger input conditions follow.
        for line in LINES:
            if not line & INNER31:
                assert len(line & BASE31) <= 1 and len(line & four) <= 1
                assert len(line & virtual) <= 3
        assert not won(virtual) and not holes(virtual, INNER31)
        marker, source, virtual_o = 31, 'normal_companion', INNER31
        canonical_x, canonical_o = mapped(virtual), mapped(INNER31)
    assert x | o == virtual | virtual_o
    return {'source': source, 'source_marker': marker,
            'virtual_x': sorted(virtual), 'virtual_o': sorted(virtual_o),
            'canonical_x': sorted(canonical_x), 'canonical_o': sorted(canonical_o),
            'actual_outer_defense_claimed': False}


def residual_degrees(base, o, omitted=None):
    carriers = [line for line in LINES if not line & o and line != omitted]
    free = BOARD-base-o
    assert len(carriers) == 64 and len(free) == 115
    return dict(sorted(Counter(sum(p in line for line in carriers) for p in free).items()))


def untouched_component_counterexample():
    """This reservation cannot be completed by appending disjoint targets."""
    normalized_x, normalized_reply, certificate = FIXTURES[1]
    x, reply = mapped(normalized_x), R[normalized_reply]
    old_o = INNER31 | {reply}
    original = policy_from_certificate(x, old_o, mapped_slice(certificate, R))
    check_policy(original)
    actual_x, actual_o = (x-{31}) | {0}, (old_o-{0}) | {31}
    assert actual_x == {0, 1, 3, 6, 11, 16, 92, 120} and reply == 21
    assert actual_o == {4, 21, 31, 33, 62, 91, 93, 124}
    assert holes(x, INNER31) == holes(actual_x, outer_o(0)) == {21}
    assert obstruction(x-{16}, INNER31) is None
    assert obstruction(actual_x-{16}, outer_o(0)) is None
    assert x | old_o == actual_x | actual_o

    newly_blocked = {line for line in LINES if not line & old_o and line & actual_o}
    new_lines = [line for line in LINES if not line & actual_o and line & old_o]
    assert len(newly_blocked) == 4 and all(31 in line for line in newly_blocked)
    assert len(new_lines) == 5 and all(0 in line for line in new_lines)
    kept, released = [], []
    for index, group in enumerate(original['components']):
        carriers = []
        for target in group:
            carrier, = [line for line in LINES if frozenset(target) <= line]
            carriers.append(carrier)
        if set(carriers) & newly_blocked:
            released.append(index)
        else:
            kept.append(group)
    used = frozenset(p for group in kept for target in group for p in target)
    assert len(released) == 3 and len(used) == 84 and not used & (actual_x | actual_o)
    targets = [frozenset(target) for group in kept for target in group]
    for group in kept:
        assert defender(tuple(sorted({sum(1 << p for p in target) for target in group})))
    assert all(not any(target <= line for target in targets) for line in new_lines)
    ports = [sorted(line-actual_x-actual_o-used) for line in new_lines]
    assert list(map(len, ports)) == [0, 0, 1, 1, 0]
    # Any new disjoint target protecting a new carrier must lie in its port.
    # Fewer than two free cells cannot form a Maker-first defensive target.
    assert any(len(port) < 2 for port in ports)
    return {'actual_x8': sorted(actual_x), 'actual_o8': sorted(actual_o),
            'forced_reply': reply, 'released_old_components': len(released),
            'retained_support_cells': len(used),
            'new_carriers': [sorted(line) for line in new_lines], 'free_ports': ports,
            'appending_disjoint_targets_with_retained_components_possible': False,
            'outer_game_loss_claimed': False}


def verify():
    assert all(len(a & b) <= 1 for a, b in combinations(LINES, 2))
    assert all(len(line & BASE93) <= 1 for line in LINES if not line & INNER93)
    assert all(len(line & BASE31) <= 1 for line in LINES if not line & INNER31)
    rays = [line for line in LINES if 93 in line and not line & INNER93]
    assert len(rays) == 4
    assert all((a-{93}).isdisjoint(b-{93}) for a, b in combinations(rays, 2))
    counts = {}
    for endpoint in (0, 124):
        o, base = outer_o(endpoint), B | {endpoint}
        actual_live = {line for line in LINES if not line & o}
        assert len(actual_live) == 65
        for marker, virtual_o in ((31, INNER31), (93, INNER93)):
            source_live = {line for line in LINES if not line & virtual_o}
            assert len(source_live) == 64
            assert len(actual_live-source_live) == 5 and len(source_live-actual_live) == 4
        fallbacks = set()
        for ray in rays:
            four = ray-{93}
            assert not four & (base | o)
            for line in LINES:
                if not line & INNER31:
                    assert len(line & BASE31) + len(line & four) + 1 <= 3
            choices = BOARD-base-o-four
            assert len(choices) == 111
            for extra in choices:
                x = base | four | {extra}
                assert not won(x)
                answer = select_virtual(x, endpoint)
                assert answer['source'] == 'normal_companion'
                assert answer['source_marker'] == 31
                fallbacks.add(x)
        assert len(fallbacks) == 444
        counts[str(endpoint)] = len(fallbacks)
        ordinary = (FIXTURES[0][0]-{93}) | {endpoint}
        answer = select_virtual(ordinary, endpoint)
        assert answer['source'] == 'normal_universal' and answer['source_marker'] == 93

    # A fixed 0->31 choice can fail even before the next X move.
    x7 = frozenset((0, 1, 2, 6, 56, 81, 120))
    assert obstruction(x7, outer_o(0)) is None
    assert obstruction((x7-{0}) | {31}, INNER31) == {
        'kind': 'current_four', 'line': [6, 31, 56, 81, 106]}
    degrees = {
        'inner31': residual_degrees(BASE31, INNER31),
        'inner93': residual_degrees(BASE93, INNER93),
        'outer0_minus_join': residual_degrees(B | {0}, outer_o(0), JOIN[0]),
        'outer124_minus_join': residual_degrees(B | {124}, outer_o(124), JOIN[124]),
    }
    assert degrees['inner31'] == degrees['inner93'] == {2: 43, 3: 64, 4: 8}
    assert degrees['outer0_minus_join'] == {2: 47, 3: 56, 4: 12}
    assert degrees['outer124_minus_join'] == {2: 49, 3: 52, 4: 14}
    return {'complete_virtual_input_selector': True,
            'source_dependencies': ['normal_universal', 'normal_companion'],
            'fallback_positions_by_outer_endpoint': counts,
            'large_source_replays_performed': False,
            'actual_outer_defense_claimed': False,
            'residual_free_cell_degrees': degrees,
            'bounded_repair_limitation': untouched_component_counterexample()}


if __name__ == '__main__':
    print(json.dumps(verify(), indent=2))
