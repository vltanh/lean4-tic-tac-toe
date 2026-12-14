"""Construct actual ordinary replies from the early-91 certificates."""
from functools import lru_cache
import array
import gzip
import json
from math import comb
from pathlib import Path
import sys

from early91_121 import domains as d
from three_round import verify as v

HERE = Path(__file__).resolve().parent


def _object(pairs):
    value = dict(pairs)
    assert len(value) == len(pairs), 'Duplicate JSON key'
    return value


def read_json(path):
    opener = gzip.open if path.suffix == '.gz' else open
    with opener(path, 'rt') as source:
        return json.load(source, object_pairs_hook=_object)


@lru_cache(maxsize=4)
def table(name):
    assert name in d.FRAMES
    base, before, degree = d.FRAMES[name]
    data = read_json(HERE / (name + '.json.gz'))
    variables = sorted(d.BOARD - base - before)
    total = comb(len(variables), degree)
    assert data['base_x'] == sorted(base) and data['base_o'] == sorted(before)
    assert data['degree'] == degree and data['variables'] == variables
    assert data['total'] == total
    with gzip.open(HERE / (name + '.coverage.gz'), 'rb') as source:
        packed = source.read(4 * total + 1)
    assert len(packed) == 4 * total
    coverage = array.array('I'); coverage.frombytes(packed)
    assert coverage.itemsize == 4
    if sys.byteorder != 'little':
        coverage.byteswap()
    return data, coverage


@lru_cache(maxsize=1)
def later_books():
    return read_json(HERE / 'main24.late.json.gz')


def transport(flags, certificate):
    if certificate == 'OWIN':
        return certificate
    axis, masks = certificate
    layer = [p for p in d.BOARD if v.ORIENTED[axis][p] % 5 == 0]
    targets = [a for a in range(3) if len({
        v.ORIENTED[a][d.motion(flags, p)] % 5 for p in layer}) == 1]
    assert len(targets) == 1
    target, result = targets[0], [0] * 5
    for p in d.BOARD:
        old = v.ORIENTED[axis][p]
        if masks[old % 5] >> (old // 5) & 1:
            new = v.ORIENTED[target][d.motion(flags, p)]
            result[new % 5] |= 1 << (new // 5)
    return [target, result]


def _state(mode, x, o, **extra):
    assert not x & o and len(x) == len(o) <= 7
    assert not d.won(x) and not d.won(o)
    return {'mode': mode, 'x': sorted(x), 'o': sorted(o), **extra}


def _handoff(x, before, reply, certificate):
    assert type(reply) is int and reply in d.BOARD - x - before
    assert len(x) == len(before) + 1 <= 8 and not d.won(x)
    final = before | {reply}
    v.check_cert(set(x), set(final), certificate)
    return reply, {'mode': 'OWIN' if d.won(final) else 'handoff',
                   'x': sorted(x), 'o': sorted(final), 'certificate': certificate}


def _table_answer(x, before, name, flags):
    base, expected_o, degree = d.FRAMES[name]
    canonical = d.image(flags, x)
    assert d.image(flags, before) == expected_o and base <= canonical
    assert len(x) == len(before) + 1 and not x & before and not d.won(x)
    extra = canonical - base
    assert len(extra) == degree
    data, coverage = table(name)
    index = d.index_of(extra, data['variables'])
    token = coverage[index]
    if token == 0xfffffffe:
        assert name == 'main24' and len(canonical & d.H) < 2
        row = later_books()[str(index)]
        assert row['index'] == index and row['variables'] == sorted(extra)
        assert row['x'] == sorted(canonical) and row['o'] == sorted(expected_o)
        assert row['unknown'] == []
        q = row['reply']; reply = d.motion(flags, q)
        assert q in d.BOARD - canonical - expected_o
        assert row['certificate']['x'] == sorted(canonical)
        assert row['certificate']['o'] == sorted(expected_o | {q})
        return reply, _state('late', x, before | {reply}, index=index, motion=flags)
    assert 1 <= token <= len(data['supports'])
    final, axis, masks = data['supports'][token - 1]
    final = frozenset(final)
    assert expected_o < final and len(final - expected_o) == 1
    q, = final - expected_o
    return _handoff(x, before, d.motion(flags, q), transport(flags, [axis, masks]))


def start(x6):
    """Return O6 and a state for any of the 6,670 stated post-X6 roots."""
    x = frozenset(v.cells(list(x6)))
    q, mode, flags = d.six_choice(x)
    return q, _state(mode, x, d.O5 | {q}, motion=flags)


def advance(node, xp):
    """Consume a legal actual X move and return the next actual O reply."""
    x, o = frozenset(node['x']), frozenset(node['o'])
    assert len(x) == len(o) and not x & o and not d.won(x) and not d.won(o)
    assert type(xp) is int and xp in d.BOARD - x - o
    xx = x | {xp}
    assert not d.won(xx)
    mode = node['mode']
    if mode == 'await_corner':
        assert len(x) == 6 and len(o - d.O5) == 1 and d.O5 < o
        h, = o - d.O5
        assert h in d.H and x == d.B | (d.H - {h})
        assert not d.holes(xx, o)
        q = d.first_corner(xx, o); flags = d.orientation(q)
        frame = f'force{d.motion(flags, h)}'
        return q, _state('await_force', xx, o | {q}, frame=frame, motion=flags)
    if mode == 'await_main':
        assert len(x) == 6 and d.B <= x
        flags = node['motion']
        canonical = d.image(flags, xx)
        assert d.image(flags, o) == d.O5 | {24}
        if len(canonical & d.H) == 2:
            h, = d.H - canonical
            assert d.holes(canonical, d.O5 | {24}) == {h}
            q = d.motion(flags, h)
            return q, _state('await_force', xx, o | {q}, frame=f'force{h}', motion=flags)
        assert len(canonical & d.H) < 2
        return _table_answer(xx, o, 'main24', flags)
    if mode == 'await_force':
        assert len(x) == 7
        return _table_answer(xx, o, node['frame'], node['motion'])
    assert mode == 'late' and len(x) == 7
    flags = node['motion']; row = later_books()[str(node['index'])]
    book = row['certificate']
    assert book['x'] == sorted(d.image(flags, x))
    assert book['o'] == sorted(d.image(flags, o))
    q, certificate = book['book'][str(d.motion(flags, xp))]
    assert not isinstance(certificate, dict)
    return _handoff(xx, o, d.motion(flags, q), transport(flags, certificate))
