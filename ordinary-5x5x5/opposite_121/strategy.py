"""Actual replies for the opposite-corner position, from public proof data."""
from functools import lru_cache
import gzip
import json
from math import comb
from pathlib import Path
import struct

from opposite_121 import domains as d
from three_round.verify import BOARD, ORIENTED, check_cert, won

HERE = Path(__file__).resolve().parent


@lru_cache(maxsize=2)
def table(name):
    base, before, degree = d.FRAMES[name]
    with gzip.open(HERE / (name + '.json.gz'), 'rt') as source:
        data = json.load(source)
    assert data['base_x'] == sorted(base) and data['base_o'] == sorted(before)
    assert data['degree'] == degree and data['variables'] == sorted(BOARD - base - before)
    with gzip.open(HERE / (name + '.coverage.gz'), 'rb') as source:
        raw = source.read(4 * 6441 + 1)
    assert len(raw) == 4 * 6441
    return data, struct.unpack('<6441I', raw), {p: i for i, p in enumerate(data['variables'])}


def transport(kind, certificate):
    if certificate == 'OWIN':
        return certificate
    axis, masks = certificate
    layer = [p for p in BOARD if ORIENTED[axis][p] % 5 == 0]
    targets = [a for a in range(3) if len({
        ORIENTED[a][d.motion(kind, p)] % 5 for p in layer}) == 1]
    assert len(targets) == 1
    target, result = targets[0], [0] * 5
    for p in BOARD:
        old = ORIENTED[axis][p]
        if masks[old % 5] >> (old // 5) & 1:
            new = ORIENTED[target][d.motion(kind, p)]
            result[new % 5] |= 1 << (new // 5)
    return [target, result]


def start(x):
    """Play O5 after any legal X5 move from the stated post-O4 position."""
    x = frozenset(x)
    reply = d.five_choice(x)
    return reply, {'mode': 'await_x6', 'x': sorted(x), 'o': sorted(d.O4 | {reply})}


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
    assert 1 <= token <= len(data['supports'])
    final, axis, masks = data['supports'][token - 1]
    q, = set(final) - before
    reply = d.motion(kind, q)
    certificate = transport(kind, [axis, masks])
    assert reply in BOARD - x - o
    final_o = o | {reply}
    check_cert(set(x), set(final_o), certificate)
    return reply, {'mode': 'OWIN' if won(final_o) else 'handoff',
                   'x': sorted(x), 'o': sorted(final_o), 'certificate': certificate}


def advance(node, xp):
    """Consume an actual X move and return the ordinary O response."""
    x, o = frozenset(node['x']), frozenset(node['o'])
    assert type(xp) is int and xp in BOARD - x - o
    assert not won(x) and not won(o)
    actual = x | {xp}
    assert not won(actual)
    if node['mode'] == 'await_x6':
        reply, frame, kind = d.six_choice(actual, o)
        final = o | {reply}
        if frame is None:
            assert won(final)
            return reply, {'mode': 'OWIN', 'x': sorted(actual), 'o': sorted(final)}
        return reply, {'mode': 'await_x7', 'x': sorted(actual), 'o': sorted(final),
                       'frame': frame, 'motion': kind}
    assert node['mode'] == 'await_x7'
    return seven_reply(actual, o, node['frame'], node['motion'])
