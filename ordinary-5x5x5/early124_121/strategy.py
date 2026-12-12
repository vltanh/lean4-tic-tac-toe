"""Construct actual ordinary replies for the 118 stated early-124 roots."""
from functools import lru_cache
import gzip
from math import comb
from pathlib import Path
import struct

from delayed_counter.strategy import NormalFamily, read_json
from early124_121 import domains as d
from three_round import verify as v

HERE = Path(__file__).resolve().parent


def transport_certificate(certificate, corner=False):
    axis, masks = certificate
    new_axis = (1, 0, 2)[axis] if corner else axis
    motion = d.corner_motion if corner else d.normal_motion
    out = [0] * 5
    for p in d.BOARD:
        a = v.ORIENTED[axis][p]
        if masks[a % 5] >> (a // 5) & 1:
            b = v.ORIENTED[new_axis][motion(p)]
            out[b % 5] |= 1 << (b // 5)
    return [new_axis, out]


@lru_cache(maxsize=None)
def table_data(name):
    assert name in d.FRAMES
    base, before = d.FRAMES[name]
    data = read_json(HERE / 'tables' / (name + '.json.gz'), True)
    degree = len(before) + 1 - len(base)
    variables = sorted(d.BOARD - base - before)
    total = comb(len(variables), degree)
    assert data['base_x'] == sorted(base) and data['base_o'] == sorted(before)
    assert data['degree'] == degree and data['variables'] == variables
    assert data['total'] == total
    with gzip.open(HERE / 'tables' / (name + '.coverage.gz'), 'rb') as source:
        packed = source.read(total * 4 + 1)
    assert len(packed) == total * 4
    return data, struct.unpack('<' + str(total) + 'I', packed)


@lru_cache(maxsize=1)
def main4_books():
    data = read_json(HERE / 'late_main4.json.gz', True)
    assert set(data) == {'checked', 'unknown'} and data['unknown'] == []
    assert len(data['checked']) == 40
    result = {}
    for row in data['checked']:
        assert set(row) == {'index', 'variables', 'reply', 'book'}
        index = row['index']
        assert type(index) is int and index not in result
        result[index] = row
    return result


@lru_cache(maxsize=1)
def late_four_book():
    data = read_json(HERE / 'late_four.json.gz', True)
    assert set(data) == {'checked', 'unknown'} and data['unknown'] == []
    assert len(data['checked']) == 48
    expected, result = set(d.late_blocks()), {}
    for row in data['checked']:
        assert set(row) == {'x7', 'hole', 'reply', 'certificate'}
        assert row['x7'] == sorted(v.cells(row['x7']))
        assert type(row['hole']) is int and type(row['reply']) is int
        key = tuple(row['x7']), row['hole']
        assert key in expected and key not in result
        x, o = frozenset(row['x7']) | {93}, d.N6 | {row['hole']}
        assert not d.won(x) and row['reply'] in d.BOARD - x - o
        v.check_cert(set(x), set(o) | {row['reply']}, row['certificate'])
        result[key] = row['reply'], row['certificate']
    assert set(result) == expected
    return result


def table_certificate(name, x, before):
    x, before = frozenset(x), frozenset(before)
    base, expected_o = d.FRAMES[name]
    assert before == expected_o and base <= x
    assert len(x) == len(before) + 1 and not x & before and not d.won(x)
    data, coverage = table_data(name)
    ranks = {p: i for i, p in enumerate(data['variables'])}
    extra = sorted(x - base)
    assert len(extra) == data['degree'] and set(extra) <= set(ranks)
    index = sum(comb(ranks[p], j) for j, p in enumerate(extra, 1))
    token = coverage[index]
    if token == 0:
        assert name == 'early4_main'
        row = main4_books()[index]
        assert row['variables'] == extra
        assert row['book']['x'] == sorted(x)
        assert row['book']['o'] == sorted(before | {row['reply']})
        return row['reply'], row['book']
    assert 1 <= token <= len(data['supports'])
    occupied, axis, masks = data['supports'][token - 1]
    occupied = frozenset(occupied)
    assert before < occupied and len(occupied - before) == 1
    reply, = occupied - before
    assert reply in d.BOARD - x - before
    return reply, [axis, masks]


def normal_certificate(x, family=None, required=None):
    x = frozenset(x)
    assert len(x) == 8 and d.A <= x and not x & d.Q and not d.won(x)
    family = family or NormalFamily()
    q, certificate = family.find(d.image(x),
                                 None if required is None else d.normal_motion(required))
    q, certificate = d.normal_motion(q), transport_certificate(certificate)
    if required is not None:
        assert q == required
    v.check_cert(set(x), set(d.Q) | {q}, certificate)
    return q, certificate


def _wait(mode, x, o, **extra):
    assert len(x) == len(o) <= 7 and not x & o
    assert not d.won(x) and not d.won(o)
    return {'mode': mode, 'x': sorted(x), 'o': sorted(o), **extra}


def _answer(x, before, reply, certificate):
    assert type(reply) is int and reply in d.BOARD - x - before
    assert len(x) == len(before) + 1 <= 8 and not d.won(x)
    o = before | {reply}
    if isinstance(certificate, dict):
        v.verify_node(certificate, (set(x), set(o)))
        return reply, _wait('book', x, o, certificate=certificate)
    v.check_cert(set(x), set(o), certificate)
    return reply, {'mode': 'OWIN' if d.won(o) else 'handoff',
                   'x': sorted(x), 'o': sorted(o), 'certificate': certificate}


def _table_answer(name, x, before, corner=False):
    if not corner:
        q, certificate = table_certificate(name, x, before)
    else:
        q, certificate = table_certificate(name, d.image(x, d.corner_motion),
                                            d.image(before, d.corner_motion))
        assert isinstance(certificate, list)
        q, certificate = d.corner_motion(q), transport_certificate(certificate, True)
    return _answer(x, before, q, certificate)


def normal_seven(x):
    """Respond at every A-containing X7, with the exact N6 before O7."""
    x = frozenset(x)
    assert len(x) == 7 and d.A <= x and not x & d.N6 and not d.won(x)
    hs = d.holes(x, d.N6)
    assert len(hs) <= 1
    if 93 in x:
        return _table_answer('late93', x, d.N6)
    if not hs or hs == {93}:
        assert not d.holes(x, d.Q)
        return 93, _wait('normal_wait', x, d.Q)
    h, = hs
    assert (tuple(sorted(x)), h) in set(d.late_blocks())
    return h, _wait('late_wait', x, d.N6 | {h}, hole=h)


def after_four(x4):
    """Initialize the exact equal-turn state after the fixed O4 set."""
    x = frozenset(x4)
    assert len(x) == 4 and d.B <= x and not x & d.O4
    assert not d.won(x)
    return _wait('await_five', x, d.O4)


def start(x4):
    """Play O4=120 in each of the 118 stated roots before O4."""
    return 120, after_four(x4)


def advance(node, xp, family=None):
    """One legal ordinary O reply; handoff/OWIN modes are terminal here."""
    x, o = frozenset(node['x']), frozenset(node['o'])
    assert len(x) == len(o) and not x & o and not d.won(x) and not d.won(o)
    assert type(xp) is int and xp in d.BOARD - x - o
    xx = x | {xp}
    assert not d.won(xx)
    mode = node['mode']
    if mode == 'await_five':
        assert len(x) == 4 and o == d.O4 and d.B <= x
        q = (34 if 64 in xx else 64) if 4 in xx else 4
        return q, _wait('await_six', xx, o | {q})
    if mode == 'await_six':
        assert len(x) == 5 and d.B <= x
        if o == d.O5:
            hs = d.holes(xx, o)
            assert len(hs) <= 1
            if hs:
                h, = hs
                assert (tuple(sorted(xx)), h) in set(d.first_blocks())
                return h, _wait('first_block', xx, o | {h}, hole=h)
            if 91 not in xx:
                return 91, _wait('normal_counter', xx, d.N6)
            if 93 not in xx:
                return 93, _wait('table', xx, o | {93}, frame='early91_main')
            q = 33 if 63 in xx else 63
            return q, _wait('carrier63' if q == 33 else 'carrier_main', xx, o | {q})
        if o == d.O4 | {64}:
            if 91 not in xx:
                return 91, _wait('table', xx, o | {91}, frame='early4_main')
            if 93 not in xx:
                return 93, _wait('table', xx, o | {93}, frame='early4_91')
            assert xx == d.D | {91, 93}
            return 63, _wait('carrier4', xx, o | {63})
        assert o == d.O4 | {34} and d.D | {64} <= x
        if 93 not in xx:
            return 93, _wait('table', xx, o | {93}, frame='early4_64')
        assert xx == d.D | {64, 93}
        return 91, _wait('corner4', xx, o | {91})
    if mode == 'table':
        return _table_answer(node['frame'], xx, o, node.get('corner', False))
    if mode == 'book':
        book = node['certificate']
        assert book['x'] == sorted(x) and book['o'] == sorted(o)
        q, certificate = book['book'][str(xp)]
        return _answer(xx, o, q, certificate)
    if mode == 'normal_counter':
        assert o == d.N6
        if 33 in xx:
            return normal_seven(xx)
        return _answer(xx, o, 33, 'OWIN')
    if mode == 'normal_wait':
        assert o == d.Q
        q, certificate = normal_certificate(xx, family)
        return _answer(xx, o, q, certificate)
    if mode == 'late_wait':
        h = node['hole']
        assert (tuple(sorted(x)), h) in set(d.late_blocks()) and o == d.N6 | {h}
        if xp == 93:
            q, certificate = late_four_book()[tuple(sorted(x)), h]
        else:
            virtual_q, certificate = normal_certificate(xx, family, h)
            assert virtual_q == h
            q = 93
        return _answer(xx, o, q, certificate)
    if mode == 'first_block':
        h = node['hole']
        assert (tuple(sorted(x)), h) in set(d.first_blocks()) and o == d.O5 | {h}
        if xp == 91:
            virtual_q, certificate = table_certificate('early91_main', xx, d.O5 | {93})
            assert virtual_q == h and isinstance(certificate, list)
            return _answer(xx, o, 93, certificate)
        return 91, _wait('late_wait' if xp == 33 else 'first_counter', xx,
                         o | {91}, hole=h)
    if mode == 'first_counter':
        h = node['hole']
        assert o == d.N6 | {h} and 33 not in x
        if xp != 33:
            return _answer(xx, o, 33, 'OWIN')
        if 93 in x:
            q, certificate = late_four_book()[tuple(sorted(xx - {93})), h]
        else:
            virtual_q, certificate = normal_certificate(xx, family, h)
            assert virtual_q == h
            q = 93
        return _answer(xx, o, q, certificate)
    if mode == 'carrier_main':
        assert o == d.O5 | {63} and d.C <= xx
        q = next(p for p in (92, 90, 94) if p not in xx | o)
        label = {92: 'early91_axis_main', 90: 'early91_axis92', 94: 'early91_axis9290'}[q]
        return q, _wait('table', xx, o | {q}, frame=label)
    if mode in ('carrier63', 'carrier4'):
        if mode == 'carrier63':
            assert o == d.O5 | {33} and d.C | {63} <= xx
            labels = 'early91_axis63', 'early91_axis6392'
        else:
            assert x == d.D | {91, 93} and o == d.O4 | {64, 63}
            labels = 'early4_9193_axis', 'early4_9193_axis92'
        q = 92 if 92 not in xx else 90
        return q, _wait('table', xx, o | {q}, frame=labels[q == 90])
    assert mode == 'corner4'
    assert x == d.D | {64, 93} and o == d.O4 | {34, 91}
    q = 104 if 104 not in xx else 24
    return q, _wait('table', xx, o | {q}, frame='early4_64_93_h8', corner=q == 24)
