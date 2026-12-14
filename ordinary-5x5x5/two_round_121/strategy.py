"""Compose the public ordinary controllers from the stated two-round root."""
from importlib import import_module

from two_round_121 import domains as d
from three_round.verify import BOARD, ORIENTED, check_cert, won

SOURCES = {'early124': 'early124_121', 'early33': 'early33_121',
           'early91': 'early91_121', 'six': 'six_121', 'opposite': 'opposite_121'}


def source(name):
    return import_module(SOURCES[name] + '.strategy')


def transport(kind, certificate):
    if certificate == 'OWIN' or not kind:
        return certificate
    axis, masks = certificate
    # The common rank permutation changes layers and within-layer cells,
    # while leaving the normal coordinate of the slicing axis unchanged.
    result = [0] * 5
    for p in BOARD:
        old = ORIENTED[axis][p]
        if masks[old % 5] >> (old // 5) & 1:
            new = ORIENTED[axis][d.motion(kind, p)]
            result[new % 5] |= 1 << (new // 5)
    return [axis, result]


def wrap(name, kind, child):
    x, o = d.image(kind, child['x']), d.image(kind, child['o'])
    assert len(x) == len(o) <= 12 and not x & o and not won(x)
    if child['mode'] == 'OWIN':
        assert won(o)
        return {'mode': 'OWIN', 'x': sorted(x), 'o': sorted(o)}
    if child['mode'] == 'handoff':
        certificate = transport(kind, child['certificate'])
        check_cert(set(x), set(o), certificate)
        return {'mode': 'handoff', 'x': sorted(x), 'o': sorted(o),
                'certificate': certificate}
    assert not won(o)
    return {'mode': 'delegated', 'x': sorted(x), 'o': sorted(o),
            'source': name, 'motion': kind, 'child': child}


def start():
    """Initialize the exact post-O2 root; X makes the next actual move."""
    return {'mode': 'await_x3', 'x': sorted(d.X2), 'o': sorted(d.O2)}


def advance(node, xp, family=None):
    """Return an actual O reply and its continuation or permanent defense."""
    x, o = frozenset(node['x']), frozenset(node['o'])
    assert len(x) == len(o) and not x & o and not won(x) and not won(o)
    assert type(xp) is int and xp in BOARD - x - o
    actual, mode = x | {xp}, node['mode']
    assert not won(actual)
    if mode == 'await_x3':
        assert x == d.X2 and o == d.O2
        q = d.third_reply(xp)
        return q, {'mode': 'await_x4', 'third': xp,
                   'x': sorted(actual), 'o': sorted(o | {q})}
    if mode == 'await_x4':
        a = node['third']
        assert x == d.X2 | {a} and o == d.O2 | {d.third_reply(a)}
        q, route, kind = d.fourth_reply(a, xp)
        final = o | {q}
        if route == 'early124':
            child = source('early124').after_four(d.image(kind, actual))
            result = wrap('early124', kind, child)
            assert set(result['x']) == actual and set(result['o']) == final
            return q, result
        return q, {'mode': 'normal_x5' if route == 'normal' else 'opposite_x5',
                   'x': sorted(actual), 'o': sorted(final)}
    if mode == 'opposite_x5':
        assert x == d.OPPOSITE_X4 and o == d.OPPOSITE_O4
        q, child = source('opposite').start(actual)
        return q, wrap('opposite', 0, child)
    if mode == 'normal_x5':
        assert len(x) == 4 and d.X2 <= x and o == d.NORMAL_O4
        if 93 not in actual:
            assert 93 in BOARD - actual - o and won(o | {93})
            return 93, {'mode': 'OWIN', 'x': sorted(actual), 'o': sorted(o | {93})}
        if 33 in actual:
            q, child = source('early33').start(actual)
            return q, wrap('early33', 0, child)
        return 33, {'mode': 'normal_x6', 'x': sorted(actual), 'o': sorted(o | {33})}
    if mode == 'normal_x6':
        assert len(x) == 5 and d.A <= x and o == d.NORMAL_O4 | {33}
        name = 'early91' if 91 in actual else 'six'
        q, child = (source(name).start(actual) if name == 'early91'
                    else source(name).six_reply(actual))
        return q, wrap(name, 0, child)
    assert mode == 'delegated'
    name, kind, child = node['source'], node['motion'], node['child']
    assert d.image(kind, child['x']) == x and d.image(kind, child['o']) == o
    moved = d.motion(kind, xp)
    q, child = (source(name).advance(child, moved, family) if name in ('six', 'early124')
                else source(name).advance(child, moved))
    reply, result = d.motion(kind, q), wrap(name, kind, child)
    assert reply in BOARD - actual - o
    assert set(result['x']) == actual and set(result['o']) == o | {reply}
    return reply, result
