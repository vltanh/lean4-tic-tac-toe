"""Original source masks, compact uint32 coverage, and full fresh replay."""
if not __debug__:
    raise RuntimeError('Run with assertions enabled.')

from array import array
from io import BytesIO
import hashlib
import json
from math import comb
from pathlib import Path
import sys
import tarfile
import tempfile

from alternate_corner_normal import domains as d
from corner_normal.tables import bounded_runtime
from three_round import verify as v

HERE = Path(__file__).resolve().parent
FORMAT = 'five-cube-alternate-corner-normal-v1'
FRAMES = {
    'primary': (d.B | {93}, d.Q, 4, 6672876, 122, 36949),
    'companion': (frozenset((9, 93, 100, 120)), d.Q, 4, 6672876, 122, 40853),
    'inner': (d.B | {31, 93}, d.C, 2, 6441, 0, 449),
}
PART_BYTES = 2 << 20
PARTS = tuple('data.part'+str(i).zfill(2) for i in range(1, 10))
FILES = {'README.md', 'domains.py', 'strategy.py', 'sources.py', 'verify.py', 'round_bound.py'} | set(PARTS)
MEMBERS = {'literal.json'} | {name+suffix for name in FRAMES for suffix in ('.json', '.coverage')}


def reject_constant(value):
    raise ValueError('Nonfinite JSON number: '+value)


def parse_json(raw):
    return json.loads(raw, object_pairs_hook=v.unique_object, parse_constant=reject_constant)


def checked_files():
    path = HERE/'manifest.json'
    raw = path.read_bytes()
    data = parse_json(raw)
    if data.get('complete') is not True:
        raise RuntimeError('alternate_corner_normal is pending its frozen package and full replay.')
    assert set(data) == {'format', 'complete', 'base_x', 'base_o', 'raw_positions',
                         'winning_exclusions', 'nonwinning_positions', 'maximum_round',
                         'literal_collisions', 'sources', 'members', 'archive', 'files'}
    assert data['format'] == FORMAT and data['base_x'] == sorted(d.B) and data['base_o'] == sorted(d.C)
    assert data['raw_positions'] == 7160245 and data['winning_exclusions'] == 120
    assert data['nonwinning_positions'] == 7160125 and data['maximum_round'] == 10
    assert data['literal_collisions'] == 393 and set(data['sources']) == set(FRAMES)
    assert set(data['files']) == FILES and set(data['members']) == MEMBERS
    assert set(data['archive']) == {'bytes', 'sha256', 'parts'}
    assert data['archive']['parts'] == list(PARTS)
    assert type(data['archive']['bytes']) is int
    assert (len(PARTS)-1)*PART_BYTES < data['archive']['bytes'] <= len(PARTS)*PART_BYTES
    result = {'manifest.json': hashlib.sha256(raw).hexdigest()}
    for name, meta in data['files'].items():
        assert set(meta) == {'bytes', 'sha256'} and type(meta['bytes']) is int and meta['bytes'] > 0
        content = (HERE/name).read_bytes()
        digest = hashlib.sha256(content).hexdigest()
        assert len(content) == meta['bytes'] and digest == meta['sha256'], name
        if name in PARTS:
            assert 0 < len(content) <= PART_BYTES
            if name != PARTS[-1]:
                assert len(content) == PART_BYTES
        result[name] = digest
    for name, (base, before, degree, total, wins, rows) in FRAMES.items():
        assert data['sources'][name] == {'base_x': sorted(base), 'base_o': sorted(before),
                                        'degree': degree, 'total': total,
                                        'winning_exclusions': wins, 'supports': rows}
    return data, result


class Archive:
    def __init__(self, manifest):
        self.raw = {}
        compressed = b''.join((HERE/name).read_bytes() for name in PARTS)
        assert len(compressed) == manifest['archive']['bytes']
        assert hashlib.sha256(compressed).hexdigest() == manifest['archive']['sha256']
        with tarfile.open(fileobj=BytesIO(compressed), mode='r:gz') as archive:
            members = archive.getmembers()
            assert len(members) == len(MEMBERS) and {m.name for m in members} == MEMBERS
            assert sum(m.size for m in members) <= 80 << 20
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


class Table:
    def __init__(self, name, archive):
        self.base, self.before, self.degree, total, excluded, rows = FRAMES[name]
        self.data = archive.json(name+'.json')
        required = {'base_x', 'base_o', 'degree', 'variables', 'supports', 'total'}
        assert required <= set(self.data) <= required | {'covered', 'seconds'}
        assert self.data['base_x'] == sorted(self.base) and self.data['base_o'] == sorted(self.before)
        assert self.data['degree'] == self.degree and self.data['total'] == total
        assert len(self.data['supports']) == rows
        self.variables = tuple(sorted(d.BOARD-self.base-self.before))
        assert self.data['variables'] == list(self.variables) and comb(len(self.variables), self.degree) == total
        self.rank = {p: i for i, p in enumerate(self.variables)}
        raw = archive.raw[name+'.coverage']
        assert len(raw) == 4*total
        self.tokens = array('I')
        assert self.tokens.itemsize == 4
        self.tokens.frombytes(raw)
        if sys.byteorder != 'little':
            self.tokens.byteswap()
        wins = {sum(comb(self.rank[p], k) for k, p in enumerate(sorted(extra), 1))
                for extra in d.winning_extras(self.base, self.before, len(self.before)+1)}
        assert len(wins) == excluded
        assert {i for i, token in enumerate(self.tokens) if token == 0xffffffff} == wins
        assert all(token == 0xffffffff if i in wins else 1 <= token <= rows
                   for i, token in enumerate(self.tokens))

    def find(self, value):
        x = frozenset(v.cells(list(value)))
        assert self.base <= x and not x & self.before and len(x-self.base) == self.degree
        assert not d.won(x)
        index = sum(comb(self.rank[p], k) for k, p in enumerate(sorted(x-self.base), 1))
        token = self.tokens[index]
        assert 1 <= token <= len(self.data['supports'])
        final, axis, masks = self.data['supports'][token-1]
        final = frozenset(v.cells(final))
        assert self.before < final and len(final) == len(self.before)+1 and not final & x
        q, = final-self.before
        certificate = [axis, list(masks)]
        v.check_cert(set(x), set(final), certificate)
        return q, certificate


def literal_rows(archive):
    data = archive.json('literal.json')
    assert set(data) == {'format', 'rows'} and data['format'] == FORMAT+'-literal'
    assert isinstance(data['rows'], list) and len(data['rows']) == 393
    result = {}
    for row in data['rows']:
        assert set(row) == {'x', 'o', 'reply', 'certificate'}
        x, o = frozenset(v.cells(row['x'])), frozenset(v.cells(row['o']))
        assert row['x'] == sorted(x) and row['o'] == sorted(o)
        assert len(x) == 8 and len(o) == 7 and d.B | {31, 93} <= x and d.C < o
        assert not x & o and not d.won(x) and (x, o) not in result
        q = row['reply']
        assert type(q) is int and q in d.BOARD-x-o
        result[x, o] = (q, row['certificate'])
    return result


def verify_sources(*, compiler='c++', replay=True):
    from bulk_verify.verify import verify_many
    with bounded_runtime():
        manifest, _ = checked_files()
        archive = Archive(manifest)
        # Domain and token validation is separate from the fresh native proof.
        for name in FRAMES:
            table = Table(name, archive)
            del table
        literal = literal_rows(archive)
        if replay:
            for (x, o), (q, certificate) in literal.items():
                v.check_cert(set(x), set(o | {q}), certificate)
            with tempfile.TemporaryDirectory(prefix='alternate-corner-sources-') as temporary:
                directory = Path(temporary)
                pairs = []
                for name in FRAMES:
                    jp, cp = directory/(name+'.json'), directory/(name+'.coverage')
                    jp.write_bytes(archive.raw[name+'.json'])
                    cp.write_bytes(archive.raw[name+'.coverage'])
                    pairs.append((jp, cp))
                verify_many(pairs, compiler=compiler, audit_hall=True)
    return {'primary_h8_nonwinning': 6672754, 'companion_h8_nonwinning': 6672754,
            'both_inner_h7': 6441, 'literal_collisions': 393,
            'fresh_table_hall_and_matchings': 13351949 if replay else 0,
            'original_supports': 78251, 'source_coverage_replayed': replay}

