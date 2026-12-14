"""Constructive ordinary continuations at the stated seventh-X row cuts.

The complete row_public_reuse_verify.py gate is the prerequisite. Every
returned permanent-defense certificate is checked at its actual position.
"""
from array import array
from collections import OrderedDict
import gzip
import json
from math import comb
from pathlib import Path
import shutil
import sys
import tarfile
import tempfile

if not __debug__:
    raise RuntimeError('Run the independently checked strategy with assertions enabled.')

HERE = Path(__file__).resolve().parent
CASE = HERE.parent
sys.path.insert(0, str(CASE))
from three_round import verify as v
from first_diagonal.domains import table_domains
from bulk_verify.verify import reject_constant
from strategy_extensions import row_public_reuse_domains as d


def read_json(path):
    opener = gzip.open if str(path).endswith('.gz') else open
    with opener(path, 'rt') as source:
        return json.load(source, object_pairs_hook=v.unique_object,
                         parse_constant=reject_constant)


def prepare_tables(directory):
    """Copy only the eleven original published table/coverage pairs."""
    directory = Path(directory)
    source = CASE / 'first_diagonal'
    main = 'body124-122-default31'
    for suffix in ('.json', '.coverage'):
        with gzip.open(source / ('main'+suffix+'.gz'), 'rb') as incoming:
            with (directory / (main+suffix)).open('wb') as target:
                shutil.copyfileobj(incoming, target)
    wanted = {name+suffix for name in d.TABLE_NAMES if name != main
              for suffix in ('.json', '.coverage')}
    found = set()
    with tarfile.open(source / 'small_tables.tar.gz', 'r:gz') as archive:
        for member in archive:
            if member.name not in wanted:
                continue
            assert member.isfile() and member.name not in found
            found.add(member.name)
            with archive.extractfile(member) as incoming:
                with (directory / member.name).open('wb') as target:
                    shutil.copyfileobj(incoming, target)
    assert found == wanted


class Table:
    def __init__(self, name, directory):
        self.data = read_json(Path(directory) / (name+'.json'))
        self.x, self.o, self.degree, total, _ = table_domains()[name]
        self.x, self.o = frozenset(self.x), frozenset(self.o)
        assert self.data['base_x'] == sorted(self.x)
        assert self.data['base_o'] == sorted(self.o)
        assert self.data['degree'] == self.degree
        assert self.data['variables'] == sorted(v.BOARD-self.x-self.o)
        assert self.data['total'] == total
        self.rank = {p: i for i, p in enumerate(self.data['variables'])}
        raw = (Path(directory) / (name+'.coverage')).read_bytes()
        assert len(raw) == 4*total
        self.coverage = array('I')
        self.coverage.frombytes(raw)
        if sys.byteorder != 'little':
            self.coverage.byteswap()
        assert self.coverage.itemsize == 4 and len(self.coverage) == total

    def lookup(self, x, o):
        x, o = frozenset(x), frozenset(o)
        assert self.x <= x and o == self.o and not x & o
        assert len(x) == len(o)+1 and not v.won(x)
        extra = sorted(x-self.x)
        assert len(extra) == self.degree
        index = sum(comb(self.rank[p], i) for i, p in enumerate(extra, 1))
        token = self.coverage[index]
        assert 1 <= token <= len(self.data['supports'])
        final, axis, masks = self.data['supports'][token-1]
        final = frozenset(final)
        q, = final-o
        assert final == o | {q} and q in v.BOARD-x-o
        return q, [axis, masks]


def terminal(x, o, q, cert):
    x, o = frozenset(x), frozenset(o)
    assert len(x) == len(o)+1 and q in v.BOARD-x-o and not v.won(x)
    final = o | {q}
    v.check_cert(set(x), set(final), cert)
    return q, {'mode': 'OWIN' if v.won(final) else 'handoff',
               'x': sorted(x), 'o': sorted(final), 'certificate': cert}


def transport(kind, cert):
    if kind == 0 or cert == 'OWIN':
        return cert
    axis, masks = cert
    layer = {p for p in v.BOARD if v.ORIENTED[axis][p] % 5 == 0}
    choices = [a for a in range(3) if len({v.ORIENTED[a][d.motion(kind, p)] % 5
                                         for p in layer}) == 1]
    assert len(choices) == 1
    target, result = choices[0], [0]*5
    for p in v.BOARD:
        old = v.ORIENTED[axis][p]
        if masks[old % 5] >> (old // 5) & 1:
            new = v.ORIENTED[target][d.motion(kind, p)]
            result[new % 5] |= 1 << (new // 5)
    return [target, result]


class FirstDiagonalFamily:
    """Bounded lazy access to the published row tables and literal guards."""
    def __init__(self, directory=None):
        self.temporary = None
        if directory is None:
            self.temporary = tempfile.TemporaryDirectory(prefix='row-public-tables-')
            directory = self.temporary.name
            prepare_tables(directory)
        self.directory = Path(directory)
        self.cache = OrderedDict()
        rows = read_json(CASE/'first_diagonal/guards.json.gz')
        assert isinstance(rows, list) and len(rows) == 48
        self.guards = {}
        for row in rows:
            key = (tuple(row['line']), row['forced_o7'])
            assert key not in self.guards
            self.guards[key] = row

    def close(self):
        self.cache.clear()
        if self.temporary is not None:
            self.temporary.cleanup()
            self.temporary = None

    def table(self, name):
        assert name in d.TABLE_NAMES
        if name in self.cache:
            self.cache.move_to_end(name)
        else:
            while len(self.cache) >= 2:
                self.cache.popitem(last=False)
            self.cache[name] = Table(name, self.directory)
        return self.cache[name]

    def start_cut(self, x, o):
        x, o = frozenset(x), frozenset(o)
        axis, = [q for q in d.AXES if o == d.O5 | {q}]
        q, mode, detail = d.canonical_plan(axis, x)
        node = {'mode': mode, 'axis': axis, 'detail': detail,
                'x': sorted(x), 'o': sorted(o | {q})}
        if mode == 'guard':
            node['hole'] = q
        assert q in v.BOARD-x-o and not v.won(o | {q})
        return q, node

    def advance(self, node, xp):
        x, o = frozenset(node['x']), frozenset(node['o'])
        assert len(x) == len(o) and type(xp) is int and xp in v.BOARD-x-o
        assert not v.won(x) and not v.won(o)
        xx = x | {xp}
        assert not v.won(xx)
        mode = node['mode']
        if mode == 'corner':
            assert len(xx) == 8
            q = d.first_free(xx, o, (24, 100, 104))
            return q, {'mode': 'table', 'detail': f'collision9-122-5-{q}',
                       'axis': 122, 'x': sorted(xx), 'o': sorted(o | {q})}
        if mode == 'guard':
            h = node['hole']
            if xp == 31:
                row = self.guards[(tuple(node['detail']), h)]
                assert row['x'] == sorted(xx) and row['o'] == sorted(o)
                return terminal(xx, o, row['reply'], row['certificate'])
            virtual = (o-{h}) | {31}
            q, cert = self.table('body124-122-default31').lookup(xx, virtual)
            assert q == h and virtual | {q} == o | {31}
            return terminal(xx, o, 31, cert)
        assert mode == 'table'
        q, cert = self.table(node['detail']).lookup(xx, o)
        return terminal(xx, o, q, cert)


class Family:
    def __init__(self, directory=None):
        self.diagonal = FirstDiagonalFamily(directory)
        self.rows = {}

    def close(self):
        self.rows.clear()
        self.diagonal.close()

    def row(self, axis):
        if axis not in self.rows:
            if axis == 121:
                from forced_fifth121 import strategy as source
                self.rows[axis] = (source, source.Family())
            else:
                from forced_fifth_neighbors import strategy as source
                self.rows[axis] = (source, source.Family(axis))
        return self.rows[axis]


def wrapped(kind, child):
    x, o = d.image(kind, child['x']), d.image(kind, child['o'])
    assert len(x) == len(o) and not x & o and not v.won(x)
    if child['mode'] in ('handoff', 'OWIN'):
        cert = transport(kind, child['certificate'])
        v.check_cert(set(x), set(o), cert)
        assert child['mode'] != 'OWIN' or v.won(o)
        return {'mode': child['mode'], 'x': sorted(x), 'o': sorted(o),
                'certificate': cert}
    return {'mode': 'delegated', 'motion': kind, 'child': child,
            'x': sorted(x), 'o': sorted(o)}


def start_cut(x, o, family):
    """Play actual O7 from exactly one of the 44,630 stated row cuts."""
    x, o = frozenset(x), frozenset(o)
    source, axis, kind = d.select(x, o)
    if source == 'row':
        # Retiming O5=h and O6=0 yields exactly the actual O6 set.
        module, _ = family.row(axis)
        base = d.ROW-{axis}
        a, b = sorted(x-base)
        if axis == 121:
            q5, node = module.initial()
            q6, node = module.advance(node, a, None)
            q7, child = module.advance(node, b, None)
        else:
            q5, node = module.initial(axis)
            q6, node = module.advance(node, a)
            q7, child = module.advance(node, b)
        assert q5 == axis and q6 == 0 and set(node['o']) == o
        assert set(child['x']) == x and set(child['o']) == o | {q7}
        result = wrapped(0, child)
    else:
        q, child = family.diagonal.start_cut(d.image(kind, x), d.image(kind, o))
        q7, result = d.motion(kind, q), wrapped(kind, child)
    assert q7 in v.BOARD-x-o
    assert result['x'] == sorted(x) and result['o'] == sorted(o | {q7})
    result['source'], result['axis'] = source, axis
    return q7, result


def advance(node, xp, family):
    assert node['mode'] == 'delegated'
    x, o = frozenset(node['x']), frozenset(node['o'])
    assert type(xp) is int and xp in v.BOARD-x-o
    kind, child = node['motion'], node['child']
    assert d.image(kind, child['x']) == x and d.image(kind, child['o']) == o
    if node['source'] == 'row':
        module, row_family = family.row(node['axis'])
        q, next_child = module.advance(child, d.motion(kind, xp), row_family)
    else:
        q, next_child = family.diagonal.advance(child, d.motion(kind, xp))
    reply, result = d.motion(kind, q), wrapped(kind, next_child)
    assert reply in v.BOARD-x-o-{xp}
    assert result['x'] == sorted(x | {xp}) and result['o'] == sorted(o | {reply})
    if result['mode'] == 'delegated':
        result['source'], result['axis'] = node['source'], node['axis']
    return reply, result
