"""Constructive ordinary replies from the independently replayed public data."""
from functools import lru_cache
import array
import gzip
import json
from math import comb
from pathlib import Path
import sys

from early33_121 import domains as d
from three_round.verify import BOARD, ORIENTED, check_cert, won

HERE = Path(__file__).resolve().parent


def read_json(path):
    with gzip.open(path, 'rt') as source:
        return json.load(source)


@lru_cache(maxsize=3)
def table(name):
    base, before, degree = d.FRAMES[name]
    data = read_json(HERE / (name + '.json.gz'))
    assert data['base_x'] == sorted(base) and data['base_o'] == sorted(before)
    assert data['degree'] == degree and data['variables'] == sorted(BOARD - base - before)
    coverage = array.array('I')
    with gzip.open(HERE / (name + '.coverage.gz'), 'rb') as source:
        coverage.frombytes(source.read())
    if sys.byteorder != 'little':
        coverage.byteswap()
    assert len(coverage) == comb(len(data['variables']), degree)
    return data, coverage, {p: i for i, p in enumerate(data['variables'])}


@lru_cache(maxsize=1)
def later_books():
    data = read_json(HERE / 'main.late.json.gz')
    assert len(data) == 32
    return data


def transport(kind, certificate):
    if certificate == 'OWIN':
        return certificate
    axis, masks = certificate
    layer = [p for p in BOARD if ORIENTED[axis][p] % 5 == 0]
    choices = [a for a in range(3) if len({
        ORIENTED[a][d.motion(kind, p)] % 5 for p in layer}) == 1]
    assert len(choices) == 1
    target, result = choices[0], [0] * 5
    for p in BOARD:
        old = ORIENTED[axis][p]
        if masks[old % 5] >> (old // 5) & 1:
            new = ORIENTED[target][d.motion(kind, p)]
            result[new % 5] |= 1 << (new // 5)
    return [target, result]


def handoff(x, o, reply, certificate):
    assert reply in BOARD - x - o and not won(x)
    final = o | {reply}
    check_cert(set(x), set(final), certificate)
    return reply, {'mode': 'OWIN' if won(final) else 'handoff',
                   'x': sorted(x), 'o': sorted(final), 'certificate': certificate}


def start(x):
    """Play O5 from any of the 117 stated post-X5 roots."""
    x = frozenset(x)
    reply = d.five_choice(x)
    return reply, {'mode': 'await_x6', 'x': sorted(x),
                   'o': sorted(d.O4 | {reply})}


def seven_reply(x, o, frame, kind):
    x, o = frozenset(x), frozenset(o)
    base, before, degree = d.FRAMES[frame]
    canonical = d.image(kind, x)
    assert len(x) == 7 and len(o) == 6 and not x & o and not won(x)
    assert d.image(kind, o) == before and base <= canonical
    data, coverage, rank = table(frame)
    extra = sorted(canonical - base)
    assert len(extra) == degree
    index = sum(comb(rank[p], k) for k, p in enumerate(extra, 1))
    token = coverage[index]
    if token == 0xfffffffe:
        assert frame == 'main'
        row = later_books()[str(index)]
        assert row['x'] == sorted(canonical) and row['o'] == sorted(before)
        assert row['unknown'] == []
        q = row['reply']
        assert q in BOARD - canonical - before
        reply = d.motion(kind, q)
        return reply, {'mode': 'late', 'x': sorted(x), 'o': sorted(o | {reply}),
                       'index': index, 'motion': kind}
    assert 1 <= token <= len(data['supports'])
    final, axis, masks = data['supports'][token - 1]
    q, = set(final) - before
    return handoff(x, o, d.motion(kind, q), transport(kind, [axis, masks]))


def advance(node, xp):
    """Consume the next actual X move and return O's actual response."""
    x, o = frozenset(node['x']), frozenset(node['o'])
    assert type(xp) is int and xp in BOARD - x - o
    assert not won(x) and not won(o)
    actual = x | {xp}
    assert not won(actual)
    if node['mode'] == 'await_x6':
        reply, frame, kind = d.six_choice(actual, o)
        return reply, {'mode': 'await_x7', 'x': sorted(actual),
                       'o': sorted(o | {reply}), 'frame': frame, 'motion': kind}
    if node['mode'] == 'await_x7':
        return seven_reply(actual, o, node['frame'], node['motion'])
    assert node['mode'] == 'late'
    kind = node['motion']
    row = later_books()[str(node['index'])]
    assert row['certificate']['x'] == sorted(d.image(kind, x))
    assert row['certificate']['o'] == sorted(d.image(kind, o))
    reply, certificate = row['certificate']['book'][str(d.motion(kind, xp))]
    return handoff(actual, o, d.motion(kind, reply), transport(kind, certificate))
