"""Construct the 3-or-94 continuation from the public universal H8 theorem.

The root geometry is regenerated in domains.py. Returned leaves
are checked at the actual occupied sets; no discovery oracle is imported.
"""
from functools import lru_cache
from pathlib import Path
import gzip
import json
import sys

HERE = Path(__file__).resolve().parent
CASE = HERE.parent
sys.path.insert(0, str(CASE))
sys.path.insert(0, str(HERE))

from three_or94 import domains as d
from delayed_counter import response as dual
from normal_universal.strategy import NormalFamily
from three_round.verify import ORIENTED, cells, check_cert, unique_object

if not __debug__:
    raise RuntimeError('Run the continuation with Python assertions enabled.')


@lru_cache(maxsize=1)
def outside_keys():
    return frozenset(d.outside_roots())


@lru_cache(maxsize=1)
def endpoint_keys():
    return frozenset(d.endpoint_roots())


def pull_back(certificate, f):
    """Pull support cells back through a checked coordinatewise permutation.

    In particular F94 has order four. This routine uses f, not the false
    assumption that f equals its inverse. Coordinate slicing axes are fixed.
    """
    assert f in (d.F3, d.F94)
    axis, masks = certificate
    assert type(axis) is int and axis in range(3)
    assert len(masks) == 5 and all(type(m) is int and 0 <= m < 1 << 25 for m in masks)
    result = [0] * 5
    for p in d.BOARD:
        canonical = ORIENTED[axis][f[p]]
        if masks[canonical % 5] >> (canonical // 5) & 1:
            actual = ORIENTED[axis][p]
            result[actual % 5] |= 1 << (actual // 5)
    return [axis, result]


def source_response(x, o, f, family, required=None):
    """A companion response, with both cell and support transports checked."""
    assert d.image(o, f) == d.Q
    canonical_x = d.image(x, f)
    d.universal_member(canonical_x)
    requested = None if required is None else f[required]
    canonical_reply, canonical = family.find(canonical_x, requested)
    reply = d.inverse(f)[canonical_reply]
    assert reply in d.BOARD - x - o
    if required is not None:
        assert reply == required
    certificate = pull_back(canonical, f)
    check_cert(set(x), set(o) | {reply}, certificate)
    return reply, certificate


def _check_root(node):
    """Check the initial dual state and the stronger live-incidence bound."""
    x, o, _, _ = dual.validate_dual(node)
    hole = node['hole']
    assert (tuple(sorted(x)), hole) in outside_keys()
    assert len(x) == len(o) == 7 and o == d.C | {hole}
    assert node['r'] == d.R and node['s'] == d.S
    assert all(line & o or len(line & x) <= 2 for line in d.LINES)


def outside_start(x7, hole, family):
    """Supply both completions for any of the 7,520 post-O7 roots."""
    x = frozenset(x7)
    assert (tuple(sorted(x)), hole) in outside_keys()
    o = d.C | {hole}
    normal_reply, normal = family.find(x | {d.R}, hole)
    assert normal_reply == hole
    companion_reply, companion = source_response(
        x | {d.S}, d.C | {d.R}, d.companion_map(x), family, hole)
    assert companion_reply == hole
    node = {'mode': 'dual', 'x': sorted(x), 'o': sorted(o), 'r': d.R, 's': d.S,
            'r_certificate': normal, 's_certificate': companion,
            'hole': hole}
    _check_root(node)
    return node


def advance(node, xp):
    """One unrestricted actual X move, followed by the constructed O reply."""
    assert node['mode'] in ('dual', 'counter')
    if node['mode'] == 'counter':
        assert len(node['o']) == 8
        reply, child = dual.settle_counter(node, xp)
        assert len(child['o']) == 9
        return reply, child
    _check_root(node)
    reply, child = dual.advance(node, xp)
    # Every live line had at most two X marks before this move, so no X8
    # move creates a four. The general adapter's repeated-block arm is unused.
    assert child['mode'] in ('OWIN', 'handoff', 'counter')
    assert len(child['o']) == 8
    return reply, child


def endpoint_response(x7, xp, family):
    """All X8 replies after one of the eight forced O7=93 blocks."""
    x = frozenset(x7)
    assert tuple(sorted(x)) in endpoint_keys()
    o = d.C | {d.R}
    assert type(xp) is int and xp in d.BOARD - x - o
    xx = x | {xp}
    assert not d.won(xx)
    if xp != d.S:
        assert d.S in d.BOARD - xx - o and d.won(o | {d.S})
        return d.S, {'mode': 'OWIN', 'x': sorted(xx), 'o': sorted(o | {d.S})}
    reply, certificate = source_response(xx, o, d.companion_map(x), family)
    final = o | {reply}
    return reply, {'mode': 'OWIN' if d.won(final) else 'handoff',
                   'x': sorted(xx), 'o': sorted(final), 'certificate': certificate}


def quiet_start(x7):
    """At a quiet post-X7 position with X31, play O7=93."""
    x = frozenset(x7)
    d.quiet_member(x)
    o = d.C | {d.R}
    assert not d.won(x) and not d.won(o) and not d.finishers(x, o)
    return d.R, {'mode': 'companion', 'x': sorted(x), 'o': sorted(o)}


def companion_response(node, xp, family):
    """A checked O8 handoff for every legal continuation of quiet_start."""
    assert node['mode'] == 'companion'
    x, o = frozenset(node['x']), frozenset(node['o'])
    d.quiet_member(x)
    assert o == d.C | {d.R}
    assert type(xp) is int and xp in d.BOARD - x - o
    xx = x | {xp}
    assert not d.won(xx)
    holes = d.finishers(xx, o)
    assert len(holes) <= 1
    required = next(iter(holes)) if holes else None
    reply, certificate = source_response(xx, o, d.companion_map(x), family, required)
    final = o | {reply}
    return reply, {'mode': 'OWIN' if d.won(final) else 'handoff',
                   'x': sorted(xx), 'o': sorted(final), 'certificate': certificate}


def collision_data(path=HERE / 'collisions.json.gz'):
    """Read bounded data only; acceptance still needs an actual check_cert."""
    with gzip.open(path, 'rb') as source:
        raw = source.read((1 << 20) + 1)
    assert len(raw) <= 1 << 20, 'Oversized collision archive'
    def reject_constant(value):
        raise ValueError('Nonfinite JSON constant: ' + value)
    data = json.loads(raw, object_pairs_hook=unique_object, parse_constant=reject_constant)
    assert set(data) == {'format', 'count', 'max_round', 'roots'}
    assert data['format'] == 'five-cube-three-or94-collisions-v1'
    assert type(data['count']) is int and data['count'] == 96
    assert type(data['max_round']) is int and data['max_round'] == 8
    assert isinstance(data['roots'], list) and len(data['roots']) == 96
    return data


class CollisionFamily:
    """Literal actual-position defenses for X8=93 after a forced O7."""
    def __init__(self, path=HERE / 'collisions.json.gz'):
        self.rows = {}
        expected = {(tuple(sorted(set(x) | {d.R})), tuple(sorted(d.C | {h})))
                    for x, h in d.four_roots()}
        for row in collision_data(path)['roots']:
            assert set(row) == {'x', 'o', 'reply', 'certificate'}
            x, o = cells(row['x']), cells(row['o'])
            key = tuple(sorted(x)), tuple(sorted(o))
            assert key in expected and key not in self.rows
            q = row['reply']
            assert type(q) is int and q in d.BOARD - x - o
            self.rows[key] = q, row['certificate']
        assert set(self.rows) == expected

    def find(self, x, o):
        reply, certificate = self.rows[tuple(sorted(x)), tuple(sorted(o))]
        assert reply in d.BOARD - x - o
        check_cert(set(x), set(o) | {reply}, certificate)
        return reply, certificate


def four_start(x7):
    """Block the unique four at any of the 96 inner marker roots."""
    x = frozenset(x7)
    h, = d.finishers(x, d.C)
    assert (tuple(sorted(x)), h) in d.four_roots()
    o = d.C | {h}
    assert h in d.BOARD - x - d.C and not d.finishers(x, o)
    return h, {'mode': 'inner_four', 'x': sorted(x), 'o': sorted(o), 'hole': h}


def four_response(node, xp, family, collisions):
    """Every actual X8 after four_start, including the occupied endpoint."""
    assert node['mode'] == 'inner_four'
    x, o = frozenset(node['x']), frozenset(node['o'])
    h = node['hole']
    assert (tuple(sorted(x)), h) in d.four_roots() and o == d.C | {h}
    assert type(xp) is int and xp in d.BOARD - x - o
    xx = x | {xp}
    assert not d.won(xx)
    if xp == d.R:
        reply, certificate = collisions.find(xx, o)
    else:
        virtual_o = d.C | {d.R}
        assert not xx & virtual_o and d.finishers(xx, virtual_o) == {h}
        virtual_reply, certificate = source_response(
            xx, virtual_o, d.companion_map(x), family, required=h)
        assert virtual_reply == h and o | {d.R} == virtual_o | {h}
        reply = d.R
    assert reply in d.BOARD - xx - o
    final = o | {reply}
    check_cert(set(xx), set(final), certificate)
    return reply, {'mode': 'OWIN' if d.won(final) else 'handoff',
                   'x': sorted(xx), 'o': sorted(final), 'certificate': certificate}


def inner_start(x7):
    """Complete first reply for all 474,600 X31-owned marker positions."""
    x = frozenset(x7)
    d.inner_member(x)
    return four_start(x) if d.finishers(x, d.C) else quiet_start(x)


def inner_response(node, xp, family, collisions):
    """Complete O8 response following inner_start."""
    if node['mode'] == 'inner_four':
        return four_response(node, xp, family, collisions)
    assert node['mode'] == 'companion'
    return companion_response(node, xp, family)
