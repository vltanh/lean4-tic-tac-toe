"""Ordinary responses for the twenty remaining clean fifth-move fours.

The normal post-O7 branch adopts clean_forced_companions without an extra
move. Interceptions use literal actual H8 or complete H9 response tables.
"""
import gzip
import json
from math import comb
from pathlib import Path
import sys

if not __debug__:
    raise RuntimeError('Run the independently checked strategy with assertions enabled.')

HERE = Path(__file__).resolve().parent
CASE = HERE.parent
sys.path.insert(0, str(CASE))
from forced_fifth_clean import domains as d
from three_round import verify as v
from clean_forced_companions import strategy as clean
from delayed_counter.response import defensive_response

FORMAT = 'five-cube-forced-fifth-clean-v1'
LABELS = ('a', 'b', 'ac', 'bc')
HOLES = d.all_holes()


class Root:
    def __init__(self, hole):
        cfg = d.root_for_hole(hole)
        self.hole, self.index = hole, cfg['index']
        self.x5, self.o5 = cfg['x5'], cfg['o5']
        self.priority = cfg['priority']
        self.frames = {label: cfg['frames'][label] for label in LABELS}
        self.main_o = cfg['frames']['main'][1]

    def initial(self):
        assert not d.clean.won(self.x5) and self.hole in d.BOARD-self.x5-d.O4
        return self.hole, {'mode': 'prefix', 'hole': self.hole,
                           'x': sorted(self.x5), 'o': sorted(self.o5)}


def initial(hole):
    """Return the unique actual O5 block of this exact X5 four."""
    return Root(hole).initial()


def reject_constant(value):
    raise ValueError(f'Non-finite JSON number: {value}')


def load_archive(directory=HERE):
    with gzip.open(Path(directory)/'strategy.json.gz', 'rb') as source:
        raw = source.read((64 << 20)+1)
    assert len(raw) <= 64 << 20
    data = json.loads(raw, object_pairs_hook=v.unique_object,
                      parse_constant=reject_constant)
    assert isinstance(data, dict) and set(data) == {'format', 'roots'}
    assert data['format'] == FORMAT
    assert isinstance(data['roots'], dict) and set(data['roots']) == set(map(str, HOLES))
    return data


def decode(index, variables, degree):
    assert type(index) is int and 0 <= index < comb(len(variables), degree)
    remaining, upper, extra = index, len(variables)-1, []
    for k in range(degree, 0, -1):
        while comb(upper, k) > remaining:
            upper -= 1
        extra.append(variables[upper])
        remaining -= comb(upper, k)
        upper -= 1
    assert remaining == 0
    return frozenset(extra)


def index_of(x, table):
    base, o = frozenset(table['base_x']), frozenset(table['base_o'])
    assert base <= x and not x & o
    extra = sorted(x-base)
    assert len(extra) == table['degree']
    rank = {p: i for i, p in enumerate(table['variables'])}
    return sum(comb(rank[p], k) for k, p in enumerate(extra, 1))


def terminal(x, o, certificate, hole):
    x, o = frozenset(x), frozenset(o)
    assert len(x) == len(o) and not x & o and not v.won(x)
    if v.won(o):
        return {'mode': 'OWIN', 'hole': hole, 'x': sorted(x), 'o': sorted(o)}
    v.check_cert(set(x), set(o), certificate)
    return {'mode': 'handoff', 'hole': hole,
            'x': sorted(x), 'o': sorted(o), 'certificate': certificate}


class Family:
    def __init__(self, hole, directory=HERE, *, archive=None, clean_family=None):
        self.root = Root(hole)
        self.archive = load_archive(directory) if archive is None else archive
        self.data = self.archive['roots'][str(hole)]
        assert set(self.data) == {'root_x', 'root_o', 'priority', 'frames'}
        assert self.data['root_x'] == sorted(self.root.x5)
        assert self.data['root_o'] == sorted(self.root.o5)
        assert self.data['priority'] == list(self.root.priority)
        assert set(self.data['frames']) == set(LABELS)
        self._clean = clean_family

    @property
    def clean(self):
        if self._clean is None:
            self._clean = clean.Family()
        return self._clean

    def direct(self, x, o, table, token):
        assert type(token) is int and 1 <= token <= len(table['supports'])
        final, axis, masks = table['supports'][token-1]
        final = frozenset(final)
        assert o < final and len(final) == len(o)+1 and not final & x
        reply, = final-o
        return reply, terminal(x, final, [axis, masks], self.root.hole)

    def eighth(self, x, o):
        assert len(x) == 8 and len(o) == 7 and not x & o and not v.won(x)
        labels = [label for label, (base, other, _) in self.root.frames.items()
                  if other == o and base <= x]
        assert len(labels) == 1
        label, = labels
        row = self.data['frames'][label]
        index = index_of(x, row['table'])
        token = row['coverage'][index]
        if token:
            return self.direct(x, o, row['table'], token)
        late = row['late'][str(index)]
        reply = late['reply8']
        assert type(reply) is int and reply in v.BOARD-x-o
        assert late['table']['base_x'] == sorted(x)
        assert late['table']['base_o'] == sorted(o | {reply})
        assert not v.won(o | {reply})
        return reply, {'mode': 'ninth', 'hole': self.root.hole,
                       'frame': label, 'index': index,
                       'x': sorted(x), 'o': sorted(o | {reply})}

    def ninth(self, node, x, o):
        late = self.data['frames'][node['frame']]['late'][str(node['index'])]
        table = late['table']
        assert node['x'] == table['base_x'] and o == frozenset(table['base_o'])
        return self.direct(x, o, table, late['coverage'][index_of(x, table)])

    def main_advance(self, node, xp):
        """Adopt the exact source position and immediately answer actual X."""
        x, o = frozenset(node['x']), frozenset(node['o'])
        if node['mode'] == 'main':
            source = clean.start(x, self.root.hole, self.clean)
        else:
            assert node['mode'] == 'clean'
            source = node['source']
        assert source['x'] == sorted(x) and source['o'] == sorted(o)
        if source['mode'] == 'handoff':
            # Both inner points can already be owned at O7. Following the
            # permanent certificate for this actual X8 preserves its guarantee.
            assert len(x) == 7
            reply, certificate = defensive_response(x | {xp}, o, xp, source['certificate'])
            return reply, terminal(x | {xp}, o | {reply}, certificate, self.root.hole)
        reply, child = clean.advance(source, xp, self.clean)
        assert set(child['x']) == x | {xp} and set(child['o']) == o | {reply}
        assert len(child['o']) <= 10
        if child['mode'] in ('handoff', 'OWIN'):
            return reply, terminal(child['x'], child['o'], child.get('certificate'), self.root.hole)
        assert child['mode'] in ('dual', 'counter', 'only31', 'only93', 'one_shadow')
        return reply, {'mode': 'clean', 'hole': self.root.hole,
                       'x': child['x'], 'o': child['o'], 'source': child}


def advance(node, xp, family=None):
    """Accept one legal actual X move; return O's actual reply and next state.

The two prefix replies need no Family. Supply Family(hole) from X8 onward.
Normal roots delegate at their exact equal-turn post-O7 occupied sets.
"""
    root = Root(node['hole'])
    x, o = frozenset(v.cells(node['x'])), frozenset(v.cells(node['o']))
    assert len(x) == len(o) and not x & o and not v.won(x) and not v.won(o)
    assert type(xp) is int and xp in v.BOARD-x-o
    xx = x | {xp}
    assert not v.won(xx)
    if node['mode'] == 'prefix':
        assert root.x5 <= x and root.o5 <= o and len(xx) in (6, 7)
        reply = next(p for p in root.priority if p not in xx | o)
        oo = o | {reply}
        mode = 'prefix' if len(xx) == 6 else ('main' if oo == root.main_o else 'eighth')
        return reply, {'mode': mode, 'hole': root.hole, 'x': sorted(xx), 'o': sorted(oo)}
    assert family is not None and family.root.hole == root.hole
    if node['mode'] == 'eighth':
        return family.eighth(xx, o)
    if node['mode'] == 'ninth':
        assert len(xx) == 9
        return family.ninth(node, xx, o)
    assert node['mode'] in ('main', 'clean')
    if node['mode'] == 'main':
        assert len(x) == 7 and o == root.main_o
    return family.main_advance(node, xp)
