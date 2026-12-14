"""Frozen original allocations and fresh proof of the prefix's small sources."""
if not __debug__:
    raise RuntimeError('Run with assertions enabled.')

from array import array
import hashlib
import json
from math import comb
from pathlib import Path
import shutil
import subprocess
import sys
import tarfile
import tempfile

from alternate_corner_prefix import domains as d
from corner_normal.tables import bounded_runtime
from three_round import verify as v

HERE = Path(__file__).resolve().parent
CASE = HERE.parent
FORMAT = 'five-cube-alternate-corner-prefix-v1'
WIN, LATE = 0xffffffff, 0xfffffffe
OUTER_BEFORE = d.K | {0, 24}
STARTUP = frozenset((1, 24, 104, 120, 124))
STARTUP_BEFORE = d.K | {0, 100}
STARTUP_LATE = {
    frozenset((1, 24, 48, 72, 104, 120, 124)): 96,
    frozenset((1, 24, 72, 96, 104, 120, 124)): 48,
}
FRAMES = {
    'outer124': (d.B | {124}, OUTER_BEFORE, 3, 246905, 3),
    'outer110': (frozenset((19, 100, 105, 115, 120, 124)), OUTER_BEFORE | {110}, 2, 6216, 0),
    'outer94': (frozenset((19, 44, 69, 100, 119, 120, 124)), OUTER_BEFORE | {94}, 1, 111, 0),
    'outer16': (frozenset((15, 17, 18, 19, 100, 120, 124)), OUTER_BEFORE | {16}, 1, 111, 0),
    'startup': (STARTUP, STARTUP_BEFORE, 2, 6441, 0),
    **{'startup'+str(h): (x, STARTUP_BEFORE | {h}, 1, 111, 0)
       for x, h in STARTUP_LATE.items()},
}
FILES = {'README.md', 'domains.py', 'strategy.py', 'setup.py', 'sources.py',
         'verify.py', 'data.tar.gz'}
MEMBERS = {name+suffix for name in FRAMES for suffix in ('.json', '.coverage')}


def reject_constant(value):
    raise ValueError('Nonfinite JSON number: '+value)


def parse_json(raw):
    return json.loads(raw, object_pairs_hook=v.unique_object, parse_constant=reject_constant)


def checked_files():
    raw = (HERE/'manifest.json').read_bytes()
    data = parse_json(raw)
    if data.get('complete') is not True:
        raise RuntimeError('alternate_corner_prefix awaits its frozen outer source and complete replay.')
    assert set(data) == {'format', 'complete', 'initial_roots', 'maximum_round',
                         'outer_deferred_parents', 'sources', 'members', 'files'}
    assert data['format'] == FORMAT and data['initial_roots'] == 6783 and data['maximum_round'] == 10
    assert type(data['outer_deferred_parents']) is int and 0 <= data['outer_deferred_parents'] <= 114
    assert set(data['sources']) == set(FRAMES) and set(data['files']) == FILES
    assert set(data['members']) == MEMBERS
    result = {'manifest.json': hashlib.sha256(raw).hexdigest()}
    for name, meta in data['files'].items():
        assert set(meta) == {'bytes', 'sha256'} and type(meta['bytes']) is int and meta['bytes'] > 0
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
            assert sum(m.size for m in members) <= 64 << 20
            for member in members:
                assert member.isfile() and '/' not in member.name and '\\' not in member.name
                assert 0 < member.size <= 32 << 20
                with archive.extractfile(member) as incoming:
                    raw = incoming.read(member.size+1)
                meta = manifest['members'][member.name]
                assert set(meta) == {'bytes', 'sha256'}
                assert len(raw) == member.size == meta['bytes']
                assert hashlib.sha256(raw).hexdigest() == meta['sha256']
                self.raw[member.name] = raw

    def json(self, name):
        return parse_json(self.raw[name])


def decode(index, variables, degree):
    result, limit = set(), len(variables)-1
    for k in range(degree, 0, -1):
        while comb(limit, k) > index:
            limit -= 1
        result.add(variables[limit])
        index -= comb(limit, k)
        limit -= 1
    assert index == 0
    return frozenset(result)


class Table:
    def __init__(self, name, archive):
        assert name in FRAMES
        self.name = name
        self.base, self.before, self.degree, total, wins = FRAMES[name]
        self.data = archive.json(name+'.json')
        assert set(self.data) == {'base_x', 'base_o', 'degree', 'variables', 'supports', 'total'}
        assert self.data['base_x'] == sorted(self.base) and self.data['base_o'] == sorted(self.before)
        assert self.data['degree'] == self.degree and self.data['total'] == total
        self.variables = tuple(sorted(d.BOARD-self.base-self.before))
        self.rank = {p: i for i, p in enumerate(self.variables)}
        assert self.data['variables'] == list(self.variables)
        assert comb(len(self.variables), self.degree) == total
        assert len(self.data['supports']) == archive.manifest['sources'][name]['supports']
        raw = archive.raw[name+'.coverage']
        assert len(raw) == 4*total
        self.tokens = array('I')
        assert self.tokens.itemsize == 4
        self.tokens.frombytes(raw)
        if sys.byteorder != 'little':
            self.tokens.byteswap()
        winning = d.winning_extras(self.base, self.before, len(self.before)+1)
        assert len(winning) == wins
        excluded = {sum(comb(self.rank[p], k) for k, p in enumerate(sorted(extra), 1))
                    for extra in winning}
        assert {i for i, token in enumerate(self.tokens) if token == WIN} == excluded
        self.late = {i for i, token in enumerate(self.tokens) if token == LATE}
        if name == 'outer124':
            assert len(self.late) == archive.manifest['outer_deferred_parents']
        elif name == 'startup':
            expected = {sum(comb(self.rank[p], k) for k, p in enumerate(sorted(x-self.base), 1))
                        for x in STARTUP_LATE}
            assert self.late == expected and len(self.late) == 2
        else:
            assert not self.late
        assert all(i in excluded or i in self.late or 1 <= token <= len(self.data['supports'])
                   for i, token in enumerate(self.tokens))

    def index(self, value):
        x = frozenset(v.cells(list(value)))
        assert self.base <= x and not x & self.before and len(x-self.base) == self.degree
        return sum(comb(self.rank[p], k) for k, p in enumerate(sorted(x-self.base), 1))

    def token(self, x):
        return self.tokens[self.index(x)]

    def decode(self, index):
        assert type(index) is int and 0 <= index < len(self.tokens)
        return self.base | decode(index, self.variables, self.degree)

    def find(self, value):
        x = frozenset(v.cells(list(value)))
        assert not d.won(x)
        token = self.token(x)
        assert 1 <= token <= len(self.data['supports'])
        final, axis, masks = self.data['supports'][token-1]
        final = frozenset(v.cells(final))
        assert self.before < final and len(final) == len(self.before)+1 and not final & x
        q, = final-self.before
        certificate = [axis, list(masks)]
        v.check_cert(set(x), set(final), certificate)
        return q, certificate


def outer_bindings(parent, children):
    assert parent.name == 'outer124' and set(children) == {'outer110', 'outer94', 'outer16'}
    result = {}
    for index in parent.late:
        x = parent.decode(index)
        assert not d.won(x)
        matches = []
        for name, child in children.items():
            if child.base <= x and not x & child.before and len(x-child.base) == child.degree-1:
                h, = child.before-parent.before
                assert child.before == parent.before | {h}
                assert h in d.BOARD-x-parent.before and d.holes(x, parent.before) == {h}
                matches.append((name, h))
        assert len(matches) == 1
        result[index] = matches[0]
    return result


def startup_bindings(parent, children):
    assert parent.name == 'startup' and set(children) == {48, 96}
    assert {parent.decode(i) for i in parent.late} == set(STARTUP_LATE)
    for x, h in STARTUP_LATE.items():
        child = children[h]
        assert child.base == x and child.before == parent.before | {h} and child.degree == 1
        assert h in d.BOARD-x-parent.before and d.holes(x, parent.before) == {h}


def verify_sources(*, compiler='c++', replay=True):
    from bulk_verify import verify as bulk
    with bounded_runtime():
        manifest, _ = checked_files()
        archive = Archive(manifest)
        loaded = {name: Table(name, archive) for name in FRAMES}
        later = outer_bindings(loaded['outer124'], {name: loaded[name] for name in ('outer110', 'outer94', 'outer16')})
        startup_bindings(loaded['startup'], {h: loaded['startup'+str(h)] for h in (48, 96)})
        actual_replies = 0
        for index, (name, h) in later.items():
            x = loaded['outer124'].decode(index)
            child = loaded[name]
            assert child.before == OUTER_BEFORE | {h}
            for p in d.BOARD-x-child.before:
                xx = x | {p}
                assert not d.won(xx) and child.base <= xx
                assert len(xx-child.base) == child.degree
                assert 1 <= child.token(xx) <= len(child.data['supports'])
                actual_replies += 1
        assert actual_replies == 111*len(later)
        for x, h in STARTUP_LATE.items():
            child = loaded['startup'+str(h)]
            assert len(child.variables) == 111
            assert all(not d.won(x | {p}) for p in child.variables)
        if replay:
            assert shutil.which(compiler) is not None
            with tempfile.TemporaryDirectory(prefix='alternate-prefix-sources-') as temporary:
                directory = Path(temporary)
                executable = directory/'check'
                subprocess.run([compiler, '-O3', '-std=c++20', '-DFIVECUBE_BULK_ALLOW_DEFERRED',
                                str(CASE/'bulk_verify/check.cpp'), '-o', str(executable)], check=True)
                for name, table in loaded.items():
                    path = directory/'table.json'
                    path.write_bytes(archive.raw[name+'.json'])
                    data, total = bulk.load_table(path)
                    assert data == table.data and total == FRAMES[name][3]
                    normalized, coverage = directory/'table.txt', directory/'coverage.bin'
                    bulk.write_normalized(data, normalized)
                    coverage.write_bytes(archive.raw[name+'.coverage'])
                    print('FRESH SOURCE', name, total, flush=True)
                    subprocess.run([str(executable), str(normalized), str(coverage), '--audit-hall'], check=True)
    return {'outer_nonwinning': 246902, 'outer_winning_exclusions': 3,
            'outer_direct_h7': 246902-len(later), 'outer_deferred_h7': len(later),
            'outer_h8_source_positions': 6438, 'outer_actual_h8_bindings': actual_replies,
            'startup_h7_positions': 6441, 'startup_direct_h7': 6439,
            'startup_deferred_h7': 2, 'startup_h8_positions': 222,
            'maximum_source_round': 8, 'source_coverage_replayed': replay}
