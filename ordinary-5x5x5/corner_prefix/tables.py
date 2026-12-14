"""Frozen inputs and fresh complete table replay for the corner prefix."""
if not __debug__:
    raise RuntimeError('Run with assertions enabled.')

import hashlib
from contextlib import contextmanager
from itertools import combinations
import json
from math import comb
from pathlib import Path
import shutil
import struct
import subprocess
import tarfile
import tempfile

from corner_prefix import domains as d
from corner_normal.tables import bounded_runtime
from three_round import verify as v

HERE = Path(__file__).resolve().parent
CASE = HERE.parent
FORMAT = 'five-cube-corner-prefix-v1'
WIN, LATE = 0xffffffff, 0xfffffffe
FRAMES = {
    'main': (d.B, d.E7, 3, 234136, 5),
    'guard112': (d.B | {93}, d.E6 | {112}, 2, 6216, 0),
    'guard118': (d.B | {93, 112}, d.E6 | {118}, 1, 111, 0),
    **d.later_domains()[0],
}
FILES = {'README.md', 'domains.py', 'strategy.py', 'tables.py', 'verify.py', 'data.tar.gz'}
MEMBERS = {'literal.json', 'late10.json'} | {name+suffix for name in FRAMES for suffix in ('.json', '.coverage')}


def reject_constant(value):
    raise ValueError('Nonfinite JSON number: '+value)


def parse_json(raw):
    return json.loads(raw, object_pairs_hook=v.unique_object, parse_constant=reject_constant)


def checked_files():
    path = HERE/'manifest.json'
    raw = path.read_bytes()
    data = parse_json(raw)
    if data.get('complete') is not True:
        raise RuntimeError('corner_prefix is pending its frozen main sources and complete replay.')
    assert set(data) == {'format', 'complete', 'initial_roots', 'canonical_roots',
                         'maximum_round', 'main_maximum_round', 'ninth_round_deferred',
                         'tenth_round_books', 'sources', 'files'}
    assert data['format'] == FORMAT and data['initial_roots'] == 117
    assert data['canonical_roots'] == 113 and data['maximum_round'] == 10
    assert data['main_maximum_round'] == 10 and set(data['files']) == FILES
    assert data['ninth_round_deferred'] == 34 and data['tenth_round_books'] == 17
    assert set(data['sources']) == set(FRAMES)
    result = {'manifest.json': hashlib.sha256(raw).hexdigest()}
    for name, meta in data['files'].items():
        assert set(meta) == {'bytes', 'sha256'}
        assert type(meta['bytes']) is int and meta['bytes'] > 0
        content = (HERE/name).read_bytes()
        digest = hashlib.sha256(content).hexdigest()
        assert len(content) == meta['bytes'] and digest == meta['sha256'], name
        result[name] = digest
    for name, (base, before, degree, total, wins) in FRAMES.items():
        row = data['sources'][name]
        assert set(row) == {'base_x', 'base_o', 'degree', 'total', 'winning_exclusions', 'supports'}
        assert row['base_x'] == sorted(base) and row['base_o'] == sorted(before)
        assert row['degree'] == degree and row['total'] == total and row['winning_exclusions'] == wins
        assert type(row['supports']) is int and 0 < row['supports'] < LATE
    return data, result


class Archive:
    def __init__(self, manifest):
        self.manifest, self.raw = manifest, {}
        with tarfile.open(HERE/'data.tar.gz', 'r:gz') as archive:
            members = archive.getmembers()
            assert len(members) == len(MEMBERS) and {m.name for m in members} == MEMBERS
            assert sum(m.size for m in members) <= 128 << 20
            for member in members:
                assert member.isfile() and '/' not in member.name and '\\' not in member.name
                assert 0 < member.size <= 32 << 20
                with archive.extractfile(member) as incoming:
                    raw = incoming.read(member.size+1)
                assert len(raw) == member.size
                self.raw[member.name] = raw

    def json(self, name):
        return parse_json(self.raw[name])


def exact_wins(base, before, variables, degree):
    rank = {p: i for i, p in enumerate(variables)}
    result = set()
    for line in d.LINES:
        if line & before:
            continue
        need = line-base
        if len(need) > degree:
            continue
        for fill in combinations(sorted(set(variables)-need), degree-len(need)):
            extra = need | frozenset(fill)
            assert len(extra) == degree and d.won(base | extra)
            result.add(sum(comb(rank[p], k) for k, p in enumerate(sorted(extra), 1)))
    return result


def decode(index, variables, degree):
    remaining, upper, ranks = index, len(variables)-1, []
    for k in range(degree, 0, -1):
        p = upper
        while comb(p, k) > remaining:
            p -= 1
        ranks.append(p)
        remaining -= comb(p, k)
        upper = p-1
    assert remaining == 0
    return frozenset(variables[p] for p in ranks)


class Table:
    def __init__(self, name, archive, late_rows=None):
        assert name in FRAMES
        self.name = name
        self.base, self.before, self.degree, total, excluded = FRAMES[name]
        self.data = archive.json(name+'.json')
        assert set(self.data) == {'base_x', 'base_o', 'degree', 'variables', 'supports', 'total'}
        assert self.data['base_x'] == sorted(self.base) and self.data['base_o'] == sorted(self.before)
        assert self.data['degree'] == self.degree and self.data['total'] == total
        self.variables = tuple(sorted(d.BOARD-self.base-self.before))
        assert self.data['variables'] == list(self.variables)
        assert comb(len(self.variables), self.degree) == total
        assert len(self.data['supports']) == archive.manifest['sources'][name]['supports']
        self.rank = {p: i for i, p in enumerate(self.variables)}
        raw = archive.raw[name+'.coverage']
        assert len(raw) == 4*total
        self.tokens = struct.unpack('<'+str(total)+'I', raw)
        wins = exact_wins(self.base, self.before, self.variables, self.degree)
        assert len(wins) == excluded
        assert {i for i, token in enumerate(self.tokens) if token == WIN} == wins
        self.late = {} if late_rows is None else late_rows
        if name == 'main':
            assert not self.late
            for x, (label, h) in d.later_domains()[1].items():
                i = sum(comb(self.rank[p], k) for k, p in enumerate(sorted(x-self.base), 1))
                assert i not in self.late and i not in wins
                self.late[i] = (label, h)
            assert len(self.late) == 1690
        assert {i for i, token in enumerate(self.tokens) if token == LATE} == set(self.late)
        for i, token in enumerate(self.tokens):
            if i in wins:
                assert token == WIN
            elif i in self.late:
                assert token == LATE
            else:
                assert 1 <= token <= len(self.data['supports'])

    def index(self, x):
        x = d.cells(x)
        assert self.base <= x and not x & self.before
        assert len(x-self.base) == self.degree and not d.won(x)
        return sum(comb(self.rank[p], k) for k, p in enumerate(sorted(x-self.base), 1))

    def find(self, x):
        x = d.cells(x)
        token = self.tokens[self.index(x)]
        assert 1 <= token <= len(self.data['supports'])
        final, axis, masks = self.data['supports'][token-1]
        final = d.cells(final)
        assert self.before < final and len(final) == len(self.before)+1 and not final & x
        q, = final-self.before
        certificate = [axis, list(masks)]
        v.check_cert(set(x), set(final), certificate)
        return q, certificate


def load_late10(archive):
    data = archive.json('late10.json')
    assert set(data) == {'format', 'books', 'bindings'} and data['format'] == FORMAT+'-late10'
    books, bindings = data['books'], data['bindings']
    assert isinstance(books, dict) and set(books) == {str(i) for i in range(17)}
    assert isinstance(bindings, list) and len(bindings) == 34
    states = set()
    for book in books.values():
        assert set(book) == {'x', 'o', 'book', 'unknown'} and book['unknown'] == []
        x, o = d.cells(book['x']), d.cells(book['o'])
        assert book['x'] == sorted(x) and book['o'] == sorted(o)
        assert len(x) == len(o) == 9 and not x & o and not d.won(x) and not d.won(o)
        assert (x, o) not in states
        states.add((x, o))
        indexed = v.indexed_book(book['book'])
        assert set(indexed) == d.BOARD-x-o and len(indexed) == 107
        assert all(isinstance(entry, list) and len(entry) == 2 and not isinstance(entry[1], dict)
                   for entry in indexed.values())
    result, used = {}, set()
    for row in bindings:
        assert set(row) == {'table', 'index', 'x', 'o', 'reply', 'book'}
        name, index = row['table'], row['index']
        assert name in d.later_domains()[0] and type(index) is int
        base, before, degree, total, _ = FRAMES[name]
        assert 0 <= index < total
        variables = tuple(sorted(d.BOARD-base-before))
        x, o = d.cells(row['x']), d.cells(row['o'])
        assert x == base | decode(index, variables, degree) and o == before
        assert row['x'] == sorted(x) and row['o'] == sorted(o)
        q = row['reply']
        assert type(q) is int and q in d.BOARD-x-o and d.holes(x, o) == {q}
        key = row['book']
        assert key in books and books[key]['x'] == sorted(x) and books[key]['o'] == sorted(o | {q})
        assert index not in result.setdefault(name, {})
        result[name][index] = row
        used.add(key)
    assert used == set(books) and sum(map(len, result.values())) == 34
    return books, result


@contextmanager
def isolated_books():
    names = ('cache', 'nodes', 'terminals', 'max_round', 'verified_nodes')
    original = {name: getattr(v, name) for name in names}
    v.cache, v.nodes, v.terminals, v.max_round, v.verified_nodes = set(), 0, 0, 0, {}
    try:
        yield
    finally:
        for name, value in original.items():
            setattr(v, name, value)


def load_literal(archive):
    data = archive.json('literal.json')
    assert set(data) == {'format', 'rows'} and data['format'] == FORMAT+'-literal'
    assert isinstance(data['rows'], list) and len(data['rows']) == 15
    expected, result = d.literal_domain(), {}
    for row in data['rows']:
        assert set(row) == {'x', 'o', 'forced7', 'reply', 'certificate'}
        x, o = d.cells(row['x']), d.cells(row['o'])
        key = (x, o)
        assert key in expected and key not in result and row['forced7'] == expected[key]
        assert row['x'] == sorted(x) and row['o'] == sorted(o)
        q = row['reply']
        assert type(q) is int and q in d.BOARD-x-o and not d.won(x)
        result[key] = (q, row['certificate'])
    assert set(result) == set(expected)
    return result


def _verify_sources(*, compiler='c++', replay=True):
    manifest, _ = checked_files()
    archive = Archive(manifest)
    books, late = load_late10(archive)
    loaded = {name: Table(name, archive, late.get(name, {})) for name in FRAMES}
    literal = load_literal(archive)
    result = {'main_positions': 234136, 'main_wins': 5, 'main_nonwinning': 234131,
              'main_direct_quiet': 232441, 'main_forced_later_parents': 1690,
              'ninth_round_tables': 55, 'ninth_round_positions': 94285,
              'ninth_round_direct': 94251, 'ninth_round_deferred': 34,
              'tenth_round_books': 17, 'tenth_round_replies': 1819,
              'guard_positions': 6327, 'literal_positions': 15,
              'source_coverage_replayed': replay, 'maximum_main_round': 10}
    if not replay:
        return result
    from bulk_verify import verify as bulk
    assert shutil.which(compiler) is not None
    with bounded_runtime():
        with isolated_books():
            for book in books.values():
                v.verify_node(book, (set(book['x']), set(book['o'])))
            assert v.nodes == 17 and v.terminals == 1819 and v.max_round == 10
        for (x, o), (q, certificate) in literal.items():
            v.check_cert(set(x), set(o | {q}), certificate)
        with tempfile.TemporaryDirectory(prefix='corner-prefix-check-') as temporary:
            directory = Path(temporary)
            executable = directory/'check'
            subprocess.run([compiler, '-O3', '-std=c++20', '-DFIVECUBE_BULK_ALLOW_DEFERRED',
                            str(CASE/'bulk_verify/check.cpp'), '-o', str(executable)], check=True)
            for name, table in loaded.items():
                source_path = directory/'source.json'
                source_path.write_bytes(archive.raw[name+'.json'])
                data, total = bulk.load_table(source_path)
                assert data == table.data and total == FRAMES[name][3]
                normalized, coverage = directory/'table.txt', directory/'coverage.bin'
                bulk.write_normalized(data, normalized)
                coverage.write_bytes(archive.raw[name+'.coverage'])
                print('FRESH SOURCE', name, total, flush=True)
                subprocess.run([str(executable), str(normalized), str(coverage), '--audit-hall'], check=True)
    return result


def verify_sources(*, compiler='c++', replay=True):
    # Include archive decompression and JSON parsing in the resource bound.
    with bounded_runtime():
        return _verify_sources(compiler=compiler, replay=replay)
