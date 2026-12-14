"""Constructive complete seventh-move continuation with X93 and free31.

Prerequisites: the normal_universal gate and verify.py.  Start after
X7, with O6=C, B contained in X,31 empty, and X not already winning. Every
later X8 is answered by a permanent O8 defense. The actual source handoff is
independently checked again when this adapter returns it.
"""
from pathlib import Path
import gzip
import json
import sys

if not __debug__:
    raise RuntimeError('Run the independently checked strategy with assertions enabled.')

HERE = Path(__file__).resolve().parent
CASE = HERE.parent
sys.path.insert(0, str(CASE))
from three_round import verify as v

B = frozenset((1, 93, 120))
C = frozenset((0, 4, 33, 62, 91, 124))
Q = C | {31}
LINES = tuple(map(frozenset, v.LINES))


def holes(x, o):
    return {next(iter(e-x)) for e in LINES if not e & o and len(e & x) == 4}


class CollisionFamily:
    def __init__(self, path=HERE/'collisions.json.gz'):
        with gzip.open(path, 'rt') as source:
            data = json.load(source, object_pairs_hook=v.unique_object)
        assert data['format'] == 'five-cube-main-prefix31-complete-v1'
        self.rows = {}
        for row in data['roots']:
            x, o = v.cells(row['x']), v.cells(row['o'])
            key = tuple(sorted(x)), tuple(sorted(o))
            assert key not in self.rows
            self.rows[key] = row['reply'], row['certificate']
        assert len(self.rows) == 4710

    def find(self, x, o):
        q, certificate = self.rows[tuple(sorted(x)), tuple(sorted(o))]
        assert type(q) is int and q in v.BOARD-x-o
        v.check_cert(set(x), set(o) | {q}, certificate)
        return q, certificate


def start(x7):
    x = frozenset(x7)
    assert len(x) == 7 and B <= x <= v.BOARD
    assert not x & C and 31 not in x and not v.won(x)
    hs = holes(x, C)
    assert len(hs) <= 1
    if not hs or hs == {31}:
        q, mode = 31, 'normal'
    else:
        q, = hs
        mode = 'commuted'
    assert q in v.BOARD-x-C and not holes(x, C | {q})
    return q, {'mode': mode, 'x': sorted(x), 'o': sorted(C | {q}), 'reply7': q}


def advance(node, xp, normal_family, collision_family):
    x, o = frozenset(node['x']), frozenset(node['o'])
    assert len(x) == len(o) == 7 and B <= x and not x & o
    assert type(xp) is int and xp in v.BOARD-x-o
    xx = x | {xp}
    assert not v.won(xx)
    if node['mode'] == 'normal':
        assert o == Q and node['reply7'] == 31
        q, cert = normal_family.find(xx)
    else:
        assert node['mode'] == 'commuted'
        h = node['reply7']
        assert o == C | {h} and h != 31 and holes(x, C) == {h}
        if xp == 31:
            q, cert = collision_family.find(xx, o)
        else:
            assert not xx & Q and holes(xx, Q) == {h}
            virtual_q, cert = normal_family.find(xx, required=h)
            assert virtual_q == h and o | {31} == Q | {h}
            q = 31
    assert q in v.BOARD-xx-o
    v.check_cert(set(xx), set(o) | {q}, cert)
    return q, cert
