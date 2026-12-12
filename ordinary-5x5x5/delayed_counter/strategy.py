"""Construct the delayed-counter strategy from public original certificates."""
from functools import lru_cache
import gzip
import hashlib
import json
from pathlib import Path
import sys

CASE = Path(__file__).resolve().parent.parent
HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(CASE))
from delayed_counter import domains as d
from delayed_counter.response import validate_dual
from three_round.verify import check_cert, unique_object, ORIENTED

SOURCE = CASE/'normal_expansion/pair_1_121.json.gz'
SOURCE_SHA256 = '9ca74b9541b0f1105bc271b46743bf02831295cdbb2931c526bda2cf3fa7e1ef'
SOURCE_ROWS = 44054


def reject_constant(value):
    raise ValueError(f'Non-finite JSON value: {value}')


def read_json(path, compressed=False):
    opener = gzip.open if compressed else open
    with opener(path, 'rt', encoding='utf-8') as source:
        text = source.read(16*1024*1024+1)
    assert len(text) <= 16*1024*1024
    return json.loads(text, object_pairs_hook=unique_object, parse_constant=reject_constant)


def load_source():
    assert hashlib.sha256(SOURCE.read_bytes()).hexdigest() == SOURCE_SHA256
    data = read_json(SOURCE, True)
    assert isinstance(data, dict) and set(data) == {'format', 'base_x', 'base_o', 'supports'}
    assert data['format'] == 'five-cube-support-family-v1'
    assert data['base_x'] == sorted(d.FAMILY_BASE) and data['base_o'] == sorted(d.Q)
    assert isinstance(data['supports'], list) and len(data['supports']) == SOURCE_ROWS
    return data


def transport_certificate(certificate):
    """Pull a normal-frame certificate back through the involution g."""
    axis, masks = certificate
    new_axis = (1, 0, 2)[axis]
    result = [0]*5
    for p in d.BOARD:
        q = ORIENTED[axis][p]
        if masks[q % 5] >> (q//5) & 1:
            mapped = ORIENTED[new_axis][d.g(p)]
            result[mapped % 5] |= 1 << (mapped//5)
    return [new_axis, result]


class NormalFamily:
    """Find a directly checked row in the hash-bound complete source family.

    Full source coverage is established by verify.py. This lookup imports no
    search oracle and accepts a row only after a fresh crossing check.
    """
    def __init__(self):
        self.by_reply = {}
        for occupied, axis, masks in load_source()['supports']:
            assert occupied == sorted(set(occupied)) and len(occupied) == 8
            o = frozenset(occupied)
            assert d.Q < o and len(o-d.Q) == 1 and not o & d.FAMILY_BASE
            assert type(axis) is int and axis in range(3)
            assert isinstance(masks, list) and len(masks) == 5
            assert all(type(m) is int and 0 <= m < 1 << 25 for m in masks)
            reply, = o-d.Q
            support = sum(1 << p for p in d.BOARD
                          if masks[ORIENTED[axis][p] % 5] >> (ORIENTED[axis][p]//5) & 1)
            self.by_reply.setdefault(reply, []).append((o, axis, masks, support))

    def find(self, x, required=None):
        x = frozenset(x)
        d.source_position(x)
        if required is not None:
            assert type(required) is int and required in d.BOARD-x-d.Q
            choices = [required]
        else:
            choices = sorted(self.by_reply.keys()-x)
        occupied_x = sum(1 << p for p in x)
        for reply in choices:
            for o, axis, masks, support in self.by_reply.get(reply, []):
                if support & occupied_x:
                    continue
                certificate = [axis, list(masks)]
                try:
                    check_cert(set(x), set(o), certificate)
                except AssertionError:
                    continue
                return reply, certificate
        raise ValueError('No source row covers this state; full verification or the source binding failed.')


@lru_cache(maxsize=1)
def collision_book():
    data = read_json(HERE/'occupied_endpoint.json')
    assert isinstance(data, dict) and set(data) == {'format', 'rows'}
    assert data['format'] == 'five-cube-delayed-occupied-endpoint-v1'
    assert isinstance(data['rows'], list) and len(data['rows']) == 48
    expected = set(d.occupied_roots())
    result = {}
    for row in data['rows']:
        assert isinstance(row, dict) and set(row) == {'x7', 'hole', 'reply', 'certificate'}
        assert isinstance(row['x7'], list) and row['x7'] == sorted(set(row['x7']))
        assert all(type(p) is int and p in d.BOARD for p in row['x7'])
        h, reply = row['hole'], row['reply']
        assert type(h) is int and type(reply) is int
        key = tuple(row['x7']), h
        assert key in expected and key not in result
        x = frozenset(row['x7']) | {d.S}
        o = d.Q-{d.S} | {h}
        assert reply in d.BOARD-x-o and not d.won(x)
        assert isinstance(row['certificate'], list)
        check_cert(set(x), set(o) | {reply}, row['certificate'])
        result[key] = reply, row['certificate']
    assert set(result) == expected
    return result


def start(x7, hole, family):
    """Return two checked defensive completions for any of the 3,780 roots."""
    x = frozenset(x7)
    assert (tuple(sorted(x)), hole) in set(d.roots())
    o = d.Q-{d.S} | {hole}
    normal_reply, normal = family.find(x | {d.R}, hole)
    companion_reply, canonical = family.find(d.image(x | {d.S}), d.g(hole))
    assert normal_reply == hole and companion_reply == d.g(hole)
    companion = transport_certificate(canonical)
    check_cert(set(x) | {d.S}, set(o) | {d.R}, companion)
    result = {'mode': 'dual', 'x': sorted(x), 'o': sorted(o), 'r': d.R, 's': d.S,
              'r_certificate': normal, 's_certificate': companion}
    validate_dual(result)
    return result


def endpoint_response(x7, xp, family):
    """One O8 response for an h=R root, after actual O7=R."""
    x = frozenset(x7)
    assert tuple(sorted(x)) in set(d.endpoint_roots())
    o = d.Q-{d.S} | {d.R}
    assert type(xp) is int and xp in d.BOARD-x-o
    xx = x | {xp}
    assert not d.won(xx)
    if xp != d.S:
        assert d.S in d.BOARD-xx-o and d.won(o | {d.S})
        return d.S, {'mode': 'OWIN', 'x': sorted(xx), 'o': sorted(o | {d.S})}
    reply, canonical = family.find(d.image(xx))
    reply, certificate = d.g(reply), transport_certificate(canonical)
    assert reply in d.BOARD-xx-o
    check_cert(set(xx), set(o) | {reply}, certificate)
    return reply, {'mode': 'handoff', 'x': sorted(xx), 'o': sorted(o | {reply}),
                   'certificate': certificate}


def occupied_response(x7, hole, xp, family):
    """One O8 response for any of the 48 roots with R already owned by X."""
    x = frozenset(x7)
    key = tuple(sorted(x)), hole
    assert key in set(d.occupied_roots())
    o = d.Q-{d.S} | {hole}
    assert type(xp) is int and xp in d.BOARD-x-o
    xx = x | {xp}
    assert not d.won(xx)
    if xp == d.S:
        reply, certificate = collision_book()[key]
    else:
        virtual_reply, certificate = family.find(xx, hole)
        assert virtual_reply == hole
        reply = d.S
    assert reply in d.BOARD-xx-o
    check_cert(set(xx), set(o) | {reply}, certificate)
    return reply, {'mode': 'OWIN' if d.won(o | {reply}) else 'handoff',
                   'x': sorted(xx), 'o': sorted(o | {reply}), 'certificate': certificate}
