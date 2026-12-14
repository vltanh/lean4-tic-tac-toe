"""Original companion masks, exact exceptions, and fresh independent replay."""
from functools import lru_cache
import gzip
import hashlib
import io
import json
from pathlib import Path
import struct
import subprocess
import sys
import tarfile

if not __debug__:
    raise RuntimeError('Run the independent checker with assertions enabled.')

HERE = Path(__file__).resolve().parent
CASE = HERE.parent
sys.path.insert(0, str(CASE))
from clean_forced_companions import domains as d
from three_round import verify as v
from bulk_verify import verify as bulk


def reject_constant(value):
    raise ValueError('Non-finite JSON value: ' + value)


def parse(raw):
    return json.loads(raw, object_pairs_hook=v.unique_object, parse_constant=reject_constant)


def load_inputs(directory=HERE):
    directory = Path(directory)
    with gzip.open(directory / 'tables.tar.gz', 'rb') as source:
        raw = source.read((8 << 20) + 1)
    assert len(raw) <= 8 << 20
    expected = {f'frame_{i}.{suffix}' for i in range(4, 16) for suffix in ('json', 'coverage')}
    with tarfile.open(fileobj=io.BytesIO(raw), mode='r:') as archive:
        members = archive.getmembers()
        assert len(members) == 25 and {m.name for m in members} == expected | {'manifest.json'}
        assert all(m.isfile() and 0 <= m.size <= 1 << 20 for m in members)
        files = {m.name: archive.extractfile(m).read() for m in members}
    manifest = parse(files.pop('manifest.json'))
    assert manifest['format'] == 'five-cube-clean-companion-inputs-v1'
    assert manifest['canonical_good'] == 73251 and manifest['actual_good_via_XY'] == 146502
    assert manifest['canonical_winning_exclusions'] == 1332
    assert manifest['canonical_double_four_exclusions'] == 9 and manifest['supports'] == 5576
    assert set(manifest['files']) == expected
    for name, blob in files.items():
        record = manifest['files'][name]
        assert set(record) == {'sha256', 'bytes'}
        assert type(record['bytes']) is int and len(blob) == record['bytes']
        assert hashlib.sha256(blob).hexdigest() == record['sha256']
    tables, coverages = {}, {}
    supports = 0
    for number, frame in d.frames().items():
        data = parse(files[f'frame_{number}.json'])
        assert set(data) == {'base_x', 'base_o', 'degree', 'variables', 'covered', 'total', 'supports', 'seconds'}
        assert data['base_x'] == sorted(frame['base']) and data['base_o'] == sorted(d.Q)
        assert type(data['degree']) is int and data['degree'] == 2
        assert data['variables'] == list(frame['variables'])
        assert type(data['total']) is int and data['total'] == 6216
        assert type(data['covered']) is int and data['covered'] == frame['target']
        assert isinstance(data['supports'], list) and data['supports']
        for final, axis, masks in data['supports']:
            occupied = v.cells(final)
            assert final == sorted(occupied) and occupied == d.Q | {frame['reply']}
            assert type(axis) is int and axis in range(3)
            assert isinstance(masks, list) and len(masks) == 5
            assert all(type(m) is int and 0 <= m < 1 << 25 for m in masks)
        blob = files[f'frame_{number}.coverage']
        assert len(blob) == 4 * 6216
        tokens = struct.unpack('<6216I', blob)
        used = set()
        for index, token in enumerate(tokens):
            if index in frame['wins']:
                assert token == d.WIN
            elif index in frame['doubles']:
                assert token == d.DOUBLE
            else:
                assert 1 <= token <= len(data['supports'])
                used.add(token)
        assert used == set(range(1, len(data['supports']) + 1))
        tables[number], coverages[number] = data, tokens
        supports += len(data['supports'])
    assert supports == 5576
    return files, tables, coverages


@lru_cache(maxsize=16384)
def pullback(swapped, axis, masks):
    transform = tuple(d.F[d.XY[p] if swapped else p] for p in range(125))
    target = (1, 0, 2)[axis] if swapped else axis
    result = [0] * 5
    for p in d.BOARD:
        old = v.ORIENTED[axis][transform[p]]
        if masks[old % 5] >> (old // 5) & 1:
            new = v.ORIENTED[target][p]
            result[new % 5] |= 1 << (new // 5)
    return target, tuple(result)


def check_transports():
    checked = 0
    for swapped in (False, True):
        transform = tuple(d.F[d.XY[p] if swapped else p] for p in range(125))
        assert d.image(d.BOARD, transform) == d.BOARD
        assert {d.image(e, transform) for e in d.LINES} == set(d.LINES)
        assert d.image(d.COMPANION_O, transform) == d.Q
        inverse = {q: p for p, q in enumerate(transform)}
        for axis in range(3):
            for p in d.BOARD:
                old = v.ORIENTED[axis][p]
                masks = [0] * 5
                masks[old % 5] = 1 << (old // 5)
                target, image = pullback(swapped, axis, tuple(masks))
                actual = {q for q in d.BOARD if image[v.ORIENTED[target][q] % 5]
                          >> (v.ORIENTED[target][q] // 5) & 1}
                assert actual == {inverse[p]}
                checked += 1
    assert checked == 750
    return checked


class CompanionFamily:
    def __init__(self, directory=HERE):
        self.directory = Path(directory)
        self.files, self.tables, self.coverages = load_inputs(self.directory)

    def find(self, x8, h):
        x = d.cells(x8, 8)
        assert type(h) is int and h in d.roots()
        root = d.roots()[h]
        assert root['x5'] | {d.S} <= x and not x & d.COMPANION_O
        assert not d.won(x) and d.holes(x, d.COMPANION_O) == {h}
        frame = d.frames()[root['frame']]
        canonical = d.image(x, root['transform'])
        index = d.pair_index(frame, canonical)
        assert index not in frame['wins'] | frame['doubles']
        token = self.coverages[root['frame']][index]
        final, axis, masks = self.tables[root['frame']]['supports'][token - 1]
        assert set(final) == d.Q | {frame['reply']}
        target, image = pullback(root['swapped'], axis, tuple(masks))
        certificate = [target, list(image)]
        v.check_cert(set(x), set(d.COMPANION_O) | {h}, certificate)
        return h, certificate


class Exceptions:
    def __init__(self, directory=HERE):
        with gzip.open(Path(directory) / 'exceptions.json.gz', 'rb') as source:
            raw = source.read((1 << 20) + 1)
        assert len(raw) <= 1 << 20
        data = parse(raw)
        assert set(data) == {'format', 'rows'} and data['format'] == 'five-cube-clean-companion-exceptions-v1'
        assert isinstance(data['rows'], list) and len(data['rows']) == 18
        self.rows = {}
        expected = d.bad_virtuals()
        for row in data['rows']:
            assert set(row) == {'x8', 'hole', 'reply', 'certificate'}
            x = d.cells(row['x8'], 8)
            h, q = row['hole'], row['reply']
            assert type(h) is int and type(q) is int
            key = tuple(sorted(x)), h
            assert key in expected and key not in self.rows
            assert q == expected[key]['other_hole']
            assert not x & (d.C | {h}) and d.holes(x, d.C | {h}) == {q}
            self.rows[key] = q, row['certificate']
        assert set(self.rows) == set(expected)

    def find(self, x8, h):
        x = d.cells(x8, 8)
        q, certificate = self.rows[tuple(sorted(x)), h]
        assert q in d.BOARD - x - d.C - {h}
        v.check_cert(set(x), set(d.C) | {h, q}, certificate)
        return q, certificate


def replay_tables(family, work, compiler='c++'):
    work = Path(work)
    executable, normalized, binary = work / 'check', work / 'table.txt', work / 'coverage.bin'
    subprocess.run([compiler, '-O3', '-std=c++20', '-DFIVECUBE_BULK_ALLOW_DEFERRED',
                    str(CASE / 'bulk_verify/check.cpp'), '-o', str(executable)], check=True)
    good = wins = doubles = 0
    for number, frame in d.frames().items():
        path = work / 'input.json'
        path.write_bytes(family.files[f'frame_{number}.json'])
        data, total = bulk.load_table(path)
        assert data == family.tables[number] and total == 6216
        bulk.write_normalized(data, normalized)
        binary.write_bytes(family.files[f'frame_{number}.coverage'])
        # load_inputs has already bound every mixed token to its independently
        # regenerated double-four exclusion. None is treated as a proved leaf.
        subprocess.run([str(executable), str(normalized), str(binary), '--fresh-matchings'], check=True)
        good += frame['target']
        wins += len(frame['wins'])
        doubles += len(frame['doubles'])
        v.local_setup.cache_clear()
    assert (good, wins, doubles) == (73251, 1332, 9)
    return {'canonical_good': good, 'actual_good_via_XY': 2 * good,
            'canonical_winning_exclusions': wins, 'canonical_double_four_exclusions': doubles,
            'original_supports': 5576, 'fresh_actual_matchings': good}
