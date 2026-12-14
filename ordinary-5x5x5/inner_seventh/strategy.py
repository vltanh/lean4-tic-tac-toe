"""Full X31-only controller, with normal_companion as an explicit premise."""
from functools import lru_cache
from pathlib import Path
import gzip
import json
import sys

if not __debug__:
    raise RuntimeError('Run with assertions enabled.')

HERE = Path(__file__).resolve().parent
CASE = HERE.parent
sys.path.insert(0, str(CASE))
from inner_seventh import domains as d
from three_round import verify as v


def load_guards(path=HERE/'guards.json.gz'):
    def reject_constant(value):
        raise ValueError('Nonfinite JSON constant: '+value)
    with gzip.open(path, 'rb') as source:
        raw = source.read((8 << 20)+1)
    assert len(raw) <= 8 << 20
    data = json.loads(raw, object_pairs_hook=v.unique_object, parse_constant=reject_constant)
    assert isinstance(data, dict) and set(data) == {'format', 'quiet', 'collisions', 'doubles'}
    assert data['format'] == 'five-cube-inner-seventh-guards-v1'
    quiet = {tuple(row['x7']) for row in d.quiet_guards()}
    collisions = {(tuple(sorted(set(row['x7']) | {93})), tuple(sorted(d.C | {row['hole']})))
                  for row in d.current_fours() if row['hole'] != 93}
    doubles = {(tuple(row['x8']), tuple(sorted(d.C | {h})))
               for row in d.double_fours() for h in row['holes']}
    result = {}
    for name, expected, size in (('quiet', quiet, 18), ('collisions', collisions, 4710),
                                 ('doubles', doubles, 36)):
        rows = data[name]
        assert isinstance(rows, list) and len(rows) == size
        indexed = {}
        for row in rows:
            assert isinstance(row, dict)
            assert set(row) == ({'x', 'reply', 'certificate'} if name == 'quiet'
                                else {'x', 'o', 'reply', 'certificate'})
            x = v.cells(row['x'])
            assert row['x'] == sorted(x) and len(x) == (7 if name == 'quiet' else 8)
            o = set(d.C) if name == 'quiet' else v.cells(row['o'])
            if name != 'quiet':
                assert row['o'] == sorted(o) and len(o) == 7
            key = tuple(sorted(x)) if name == 'quiet' else (tuple(sorted(x)), tuple(sorted(o)))
            assert key in expected and key not in indexed and not x & o and not d.won(x)
            q = row['reply']
            assert type(q) is int and q in d.BOARD-x-o
            assert isinstance(row['certificate'], list)
            indexed[key] = row
        assert set(indexed) == expected
        result[name] = indexed
    return result


@lru_cache(maxsize=16384)
def pull_back(axis, masks):
    result = [0]*5
    for p in d.BOARD:
        target = v.ORIENTED[axis][d.F3[p]]
        if masks[target % 5] >> (target//5) & 1:
            q = v.ORIENTED[axis][p]
            result[q % 5] |= 1 << (q//5)
    return axis, tuple(result)


def terminal(x, o, certificate):
    x, o = frozenset(x), frozenset(o)
    assert len(x) == len(o) and not x & o and not d.won(x)
    v.check_cert(set(x), set(o), certificate)
    return {'mode': 'OWIN' if d.won(o) else 'handoff',
            'x': sorted(x), 'o': sorted(o), 'certificate': certificate}


class Family:
    def __init__(self, path=HERE/'guards.json.gz'):
        self.guards = load_guards(path)
        self._source = None

    @property
    def source(self):
        if self._source is None:
            from normal_companion.strategy import CompanionFamily
            self._source = CompanionFamily()
        return self._source

    def literal(self, kind, x, o):
        key = tuple(sorted(x)) if kind == 'quiet' else (tuple(sorted(x)), tuple(sorted(o)))
        assert key in self.guards[kind]
        row = self.guards[kind][key]
        q, certificate = row['reply'], row['certificate']
        assert q in d.BOARD-x-o
        v.check_cert(set(x), set(o) | {q}, certificate)
        return q, [certificate[0], list(certificate[1])]

    def source_response(self, x8, required=None):
        x = frozenset(x8)
        assert len(x) == 8 and d.B <= x and not x & d.O and not d.won(x)
        assert len(d.holes(x, d.O)) <= 1
        canonical = d.image(x)
        assert d.CANONICAL <= canonical and not canonical & d.Q
        demanded = None if required is None else d.F3[required]
        q, certificate = self.source.find(canonical, required=demanded)
        q = d.F3[q]
        axis, masks = pull_back(certificate[0], tuple(certificate[1]))
        actual = [axis, list(masks)]
        assert q in d.BOARD-x-d.O and (required is None or q == required)
        v.check_cert(set(x), set(d.O) | {q}, actual)
        return q, actual


def start(x7, family):
    """Choose actual O7 from any nonwinning X7 containing {1,31,120}."""
    x = d.position(x7)
    hs = d.holes(x, d.C)
    assert len(hs) <= 1
    if tuple(sorted(x)) in family.guards['quiet']:
        assert not hs
        q, certificate = family.literal('quiet', x, d.C)
        return q, terminal(x, d.C | {q}, certificate)
    if not hs or hs == {93}:
        return 93, {'mode': 'normal', 'x': sorted(x), 'o': sorted(d.O)}
    h, = hs
    assert h != 93
    return h, {'mode': 'commuted', 'x': sorted(x), 'o': sorted(d.C | {h}), 'hole': h}


def advance(node, xp, family):
    """Answer actual X8 and return a permanent handoff or actual O win."""
    x, o = d.position(node['x']), frozenset(v.cells(node['o']))
    assert len(o) == 7 and not x & o and not d.won(o)
    assert type(xp) is int and xp in d.BOARD-x-o
    xx = x | {xp}
    assert not d.won(xx)
    mode = node['mode']
    if mode == 'normal':
        assert o == d.O and tuple(sorted(x)) not in family.guards['quiet']
        assert d.holes(x, d.C) <= {93}
        q, certificate = family.source_response(xx)
    else:
        assert mode == 'commuted'
        h = node['hole']
        assert type(h) is int and h != 93 and o == d.C | {h}
        assert d.holes(x, d.C) == {h}
        if xp == 93:
            q, certificate = family.literal('collisions', xx, o)
        elif len(d.holes(xx, d.O)) > 1:
            q, certificate = family.literal('doubles', xx, o)
        else:
            source_q, certificate = family.source_response(xx, required=h)
            assert source_q == h and o | {93} == d.O | {h}
            q = 93
    assert q in d.BOARD-xx-o
    return q, terminal(xx, o | {q}, certificate)
