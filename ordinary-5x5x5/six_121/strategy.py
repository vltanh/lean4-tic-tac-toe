"""Constructive ordinary replies using only public, independently checked data."""
from functools import lru_cache
import gzip
import json
from math import comb
from pathlib import Path
import struct

from delayed_counter import domains as d
from delayed_counter.response import advance as dual_advance, settle_counter
from delayed_counter.strategy import (NormalFamily, endpoint_response,
                                      occupied_response, read_json, start,
                                      transport_certificate)
from six_121 import domains as s
from three_round.verify import check_cert

HERE = Path(__file__).resolve().parent


@lru_cache(maxsize=1)
def first_block_book():
    data = read_json(HERE / 'first_block.json')
    assert isinstance(data, dict) and set(data) == {'format', 'rows'}
    assert data['format'] == 'five-cube-six-121-first-block-v1'
    assert isinstance(data['rows'], list) and len(data['rows']) == 32
    expected, result = set(s.first_blocks()), {}
    for row in data['rows']:
        assert isinstance(row, dict) and set(row) == {'x6', 'hole', 'reply', 'certificate'}
        assert isinstance(row['x6'], list) and row['x6'] == sorted(set(row['x6']))
        assert all(type(p) is int and p in d.BOARD for p in row['x6'])
        h, reply = row['hole'], row['reply']
        assert type(h) is int and type(reply) is int
        key = tuple(row['x6']), h
        assert key in expected and key not in result
        x, o = frozenset(row['x6']) | {91}, s.O5 | {h}
        assert len(x) == 7 and len(o) == 6 and not d.won(x)
        assert reply in d.BOARD - x - o
        check_cert(set(x), set(o) | {reply}, row['certificate'])
        result[key] = reply, row['certificate']
    assert set(result) == expected
    return result


@lru_cache(maxsize=1)
def double_endpoint_data():
    # Full schema/local-game/matching validation is in the default verifier.
    # A returned individual row is checked again at the actual occupied sets.
    table = read_json(HERE / 'double_endpoint.json.gz', True)
    assert table['base_x'] == sorted(s.DOUBLE_BASE)
    assert table['base_o'] == sorted(s.O6) and table['degree'] == 2
    assert table['variables'] == sorted(d.BOARD - s.DOUBLE_BASE - s.O6)
    assert table['total'] == table['covered'] == 6441
    assert len(table['supports']) == 570
    with gzip.open(HERE / 'double_endpoint.coverage.gz', 'rb') as source:
        packed = source.read(6441 * 4 + 1)
    assert len(packed) == 6441 * 4
    return table, struct.unpack('<6441I', packed)


def _handoff(x, before, reply, certificate):
    assert reply in d.BOARD - x - before and not d.won(x)
    o = before | {reply}
    check_cert(set(x), set(o), certificate)
    return reply, {'mode': 'OWIN' if d.won(o) else 'handoff',
                   'x': sorted(x), 'o': sorted(o), 'certificate': certificate}


def _wait(mode, x, o, **extra):
    assert len(x) == len(o) and not x & o and not d.won(x) and not d.won(o)
    return {'mode': mode, 'x': sorted(x), 'o': sorted(o), **extra}


def double_endpoint_reply(x):
    x = frozenset(x)
    assert len(x) == 7 and s.DOUBLE_BASE <= x and not x & s.O6
    table, coverage = double_endpoint_data()
    ranks = {p: i for i, p in enumerate(table['variables'])}
    positions = sorted(ranks[p] for p in x - s.DOUBLE_BASE)
    assert len(positions) == 2
    index = sum(comb(p, k) for k, p in enumerate(positions, 1))
    token = coverage[index]
    assert 1 <= token <= len(table['supports'])
    occupied, axis, masks = table['supports'][token - 1]
    o = frozenset(occupied)
    assert s.O6 < o and len(o - s.O6) == 1
    reply, = o - s.O6
    return _handoff(x, s.O6, reply, [axis, masks])


def seven_reply(x, family=None):
    """Respond to any of the 7,160,237 stated nonwinning X7 sets."""
    x = frozenset(x)
    assert len(x) == 7 and s.A <= x and not x & s.O6 and not d.won(x)
    holes = d.finishers(x, s.O6)
    assert len(holes) <= 1
    h = next(iter(holes), None)
    xr, xs = s.R in x, s.S in x
    if xr and xs:
        assert h is None
        return double_endpoint_reply(x)
    if xr or xs:
        reflected = xs
        if h is not None:
            canonical_x = d.image(x) if reflected else x
            canonical_h = d.g(h) if reflected else h
            assert (tuple(sorted(canonical_x)), canonical_h) in set(d.occupied_roots())
            return h, _wait('occupied_wait', x, s.O6 | {h}, hole=h,
                            reflected=reflected)
        reply = s.R if reflected else s.S
        return reply, _wait('normal_wait', x, s.O6 | {reply}, reflected=reflected)
    if h == s.R:
        assert tuple(sorted(x)) in set(d.endpoint_roots())
        return s.R, _wait('endpoint_wait', x, s.O6 | {s.R})
    if h is not None and h != s.S:
        family = family or NormalFamily()
        return h, start(x, h, family)
    # No live four survives O7=S. The actual counter then forces R.
    assert not d.finishers(x, s.Q)
    return s.S, _wait('force_r', x, s.Q)


def six_reply(x):
    """Respond before O6 when X6 contains A and cell 91 is free."""
    x = frozenset(x)
    assert len(x) == 6 and s.A <= x and not x & (s.O5 | {91})
    assert not d.won(x)
    holes = d.finishers(x, s.O5)
    assert len(holes) <= 1
    h = next(iter(holes), None)
    if h is None or h == 91:
        assert not d.finishers(x, s.O6)
        return 91, _wait('await_seven', x, s.O6)
    assert (tuple(sorted(x)), h) in set(s.first_blocks())
    return h, _wait('first_block', x, s.O5 | {h}, hole=h)


def advance(node, xp, family=None):
    """Play one actual O reply while this finite controller is active.

    A returned handoff is a permanent component defense; its later play is
    supplied by the ordinary public handoff theorem. An OWIN node is terminal.
    The imported dual/counter nodes retain their public unrestricted adapter.
    """
    x, o = frozenset(node['x']), frozenset(node['o'])
    assert type(xp) is int and xp in d.BOARD - x - o
    assert not d.won(x) and not d.won(o)
    mode = node['mode']
    if mode == 'dual':
        return dual_advance(node, xp)
    if mode == 'counter':
        return settle_counter(node, xp)
    xx = x | {xp}
    assert not d.won(xx)
    if mode == 'await_seven':
        assert len(x) == 6 and o == s.O6 and not d.finishers(x, o)
        return seven_reply(xx, family)
    if mode == 'first_block':
        h = node['hole']
        assert (tuple(sorted(x)), h) in set(s.first_blocks()) and o == s.O5 | {h}
        if xp == 91:
            reply, certificate = first_block_book()[tuple(sorted(x)), h]
            return _handoff(xx, o, reply, certificate)
        assert 91 in d.BOARD - xx - o
        oo = o | {91}
        if xp in (s.R, s.S):
            return 91, _wait('occupied_wait', xx, oo, hole=h, reflected=xp == s.S)
        family = family or NormalFamily()
        return 91, start(xx, h, family)
    family = family or NormalFamily()
    if mode == 'occupied_wait':
        reflected = node['reflected']
        if reflected:
            reply, child = occupied_response(d.image(x), d.g(node['hole']), d.g(xp), family)
            return _handoff(xx, o, d.g(reply), transport_certificate(child['certificate']))
        return occupied_response(x, node['hole'], xp, family)
    if mode == 'endpoint_wait':
        return endpoint_response(x, xp, family)
    if mode == 'normal_wait':
        reflected = node['reflected']
        canonical = d.image(xx) if reflected else xx
        assert (d.image(o) if reflected else o) == s.Q
        reply, certificate = family.find(canonical)
        if reflected:
            reply, certificate = d.g(reply), transport_certificate(certificate)
        return _handoff(xx, o, reply, certificate)
    assert mode == 'force_r' and o == s.Q and not x & {s.R, s.S}
    if xp != s.R:
        assert s.R in d.BOARD - xx - o and d.won(o | {s.R})
        return s.R, {'mode': 'OWIN', 'x': sorted(xx), 'o': sorted(o | {s.R})}
    reply, certificate = family.find(xx)
    return _handoff(xx, o, reply, certificate)
