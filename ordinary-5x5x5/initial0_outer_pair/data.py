"""Strict, bounded loading of the original-mask proof and exact source pins."""
if not __debug__:
    raise RuntimeError('Run this proof with assertions enabled.')

from array import array
import hashlib
import io
import json
from pathlib import Path, PurePosixPath
import sys
import tarfile
import zlib

HERE = Path(__file__).resolve().parent
CASE = HERE.parent
sys.path.insert(0,str(CASE))
from three_round import verify as v
from initial0_outer_pair import domains as d

FORMAT = 'FIVECUBE-INITIAL0-OUTER-PAIR-V1'
FILES = frozenset(('README.md','domains.py','data.py','strategy.py','verify.py','proof.tar.gz'))
MEMBERS = ('source.json','source.coverage') + tuple(
    f'reserves/parent_{i}.json' for i in sorted(d.DEFERRED))
MAX_COMPRESSED = 1 << 20
MAX_RAW = 2 << 20

# Generated once from named public proof inputs, not discovered at replay.
DEPENDENCIES = (
    'both_inner/domains.py',
    'both_inner/manifest.json',
    'both_inner/strategy.py',
    'both_inner/table.coverage.gz',
    'both_inner/table.json.gz',
    'both_inner/verify.py',
    'bulk_verify/check.cpp',
    'bulk_verify/verify.py',
    'clean_forced_companions/domains.py',
    'clean_forced_companions/exceptions.json.gz',
    'clean_forced_companions/manifest.json',
    'clean_forced_companions/strategy.py',
    'clean_forced_companions/tables.py',
    'clean_forced_companions/tables.tar.gz',
    'clean_forced_companions/verify.py',
    'corner_normal/companion.coverage.gz',
    'corner_normal/companion.json.gz',
    'corner_normal/domains.py',
    'corner_normal/inner.coverage.gz',
    'corner_normal/inner.json.gz',
    'corner_normal/manifest.json',
    'corner_normal/primary.coverage.gz',
    'corner_normal/primary.json.gz',
    'corner_normal/strategy.py',
    'corner_normal/tables.py',
    'corner_normal/verify.py',
    'delayed_counter/domains.py',
    'delayed_counter/five_blocks.cpp',
    'delayed_counter/occupied_endpoint.json',
    'delayed_counter/response.py',
    'delayed_counter/strategy.py',
    'delayed_counter/verify.py',
    'endpoint93/collisions.json.gz',
    'endpoint93/strategy.py',
    'endpoint93/verify.py',
    'four_round/handoffs.txt',
    'four_round/sixth-move-handoffs.txt',
    'four_round/verify.py',
    'inner_seventh/domains.py',
    'inner_seventh/guards.json.gz',
    'inner_seventh/strategy.py',
    'inner_seventh/verify.py',
    'matching_reduction/hall_components.hpp',
    'nonstar_companions/domains.py',
    'nonstar_companions/proof.json.gz',
    'nonstar_companions/strategy.py',
    'nonstar_companions/tables.py',
    'nonstar_companions/verify.py',
    'normal_companion/check.cpp',
    'normal_companion/proof.py',
    'normal_companion/rows.hpp',
    'normal_companion/strategy.py',
    'normal_companion/supports.json',
    'normal_companion/supports_00.bin.gz',
    'normal_companion/supports_01.bin.gz',
    'normal_companion/supports_02.bin.gz',
    'normal_companion/supports_03.bin.gz',
    'normal_companion/supports_04.bin.gz',
    'normal_companion/supports_05.bin.gz',
    'normal_companion/supports_06.bin.gz',
    'normal_companion/supports_07.bin.gz',
    'normal_companion/supports_08.bin.gz',
    'normal_companion/verify.py',
    'normal_diverse/table.json.gz',
    'normal_eight/table.json.gz',
    'normal_expansion/pair_1_121.json.gz',
    'normal_expansion/pair_1_122.json.gz',
    'normal_seven/pair_7_117.json.gz',
    'normal_seven/pair_7_65.json.gz',
    'normal_seventh/collisions.json.gz',
    'normal_seventh/strategy.py',
    'normal_seventh/verify.py',
    'normal_six/domains.py',
    'normal_six/strategy.py',
    'normal_six/verify.py',
    'normal_transfer/table.json.gz',
    'normal_universal/check.cpp',
    'normal_universal/hall.hpp',
    'normal_universal/proof.py',
    'normal_universal/repairs.json.gz',
    'normal_universal/rows.hpp',
    'normal_universal/strategy.py',
    'normal_universal/verify.py',
    'three_round/lift_response.py',
    'three_round/pack.py',
    'three_round/strategy.json.gz',
    'three_round/verify.py',
)


def parse(raw):
    def reject(value):
        raise ValueError('Non-finite JSON value: '+value)
    return json.loads(raw,object_pairs_hook=v.unique_object,parse_constant=reject)


def digest(path):
    h = hashlib.sha256()
    with path.open('rb') as incoming:
        while block := incoming.read(1 << 20):
            h.update(block)
    return {'bytes':path.stat().st_size,'sha256':h.hexdigest()}


def theorem():
    return {'x_count':5,'canonical_initial_base':sorted(d.INITIAL),
            'o4':sorted(d.K),'excluded_fifth_cells':[0,24,124],
            'canonical_roots':114,'physical_roots':228,
            'orientations':['identity','XY'],'maximum_round':10}


def source_theorem():
    return {'base_x':sorted(d.BASE),'before_o':sorted(d.BEFORE),'degree':2,
            'positions':6441,'direct_positions':6425,'deferred_positions':16,
            'deferred_indices':sorted(d.DEFERRED),'later_replies':1776,
            'allocations':571,'winning_exclusions':0,'current_fours':15,
            'maximum_round':8}


def checked_manifest():
    manifest = parse((HERE/'manifest.json').read_bytes())
    assert set(manifest) == {'format','complete','theorem','source','premise','files','dependencies','archive'}
    assert manifest['format'] == FORMAT and manifest['complete'] is True
    assert manifest['theorem'] == theorem() and manifest['source'] == source_theorem()
    assert manifest['premise'] == {'package':'normal_six','maximum_round':10,
            'scope':'all nonwinning seven-X supersets of {1,120}, O6={0,4,33,62,91,124}',
            'default_full_archive_replay':False}
    assert set(manifest['files']) == FILES
    assert set(manifest['dependencies']) == set(DEPENDENCIES)
    for name,meta in manifest['files'].items():
        assert set(meta) == {'bytes','sha256'} and type(meta['bytes']) is int and meta['bytes'] > 0
        assert digest(HERE/name) == meta, 'Changed package file: '+name
    for name,meta in manifest['dependencies'].items():
        parts = PurePosixPath(name).parts
        assert len(parts) == 2 and '..' not in parts and '\\' not in name
        assert not name.endswith('.md')
        assert set(meta) == {'bytes','sha256'} and type(meta['bytes']) is int and meta['bytes'] > 0
        assert digest(CASE/name) == meta, 'Changed public proof input: '+name
    archive = manifest['archive']
    assert set(archive) == {'uncompressed','members'}
    assert set(archive['uncompressed']) == {'bytes','sha256'}
    assert type(archive['uncompressed']['bytes']) is int and 0 < archive['uncompressed']['bytes'] <= MAX_RAW
    assert set(archive['members']) == set(MEMBERS)
    for meta in archive['members'].values():
        assert set(meta) == {'bytes','sha256'} and type(meta['bytes']) is int and 0 < meta['bytes'] <= MAX_RAW
    return manifest


def load():
    manifest = checked_manifest()
    compressed = (HERE/'proof.tar.gz').read_bytes()
    assert len(compressed) <= MAX_COMPRESSED
    decoder = zlib.decompressobj(16+zlib.MAX_WBITS)
    raw = decoder.decompress(compressed,MAX_RAW+1)
    assert len(raw) <= MAX_RAW and decoder.eof
    assert not decoder.unconsumed_tail and not decoder.unused_data
    assert manifest['archive']['uncompressed'] == {
        'bytes':len(raw),'sha256':hashlib.sha256(raw).hexdigest()}
    incoming = {}
    with tarfile.open(fileobj=io.BytesIO(raw),mode='r:') as archive:
        members = archive.getmembers()
        assert tuple(member.name for member in members) == MEMBERS
        assert all(member.isfile() and not member.issym() and not member.islnk() for member in members)
        for member in members:
            meta = manifest['archive']['members'][member.name]
            assert member.size == meta['bytes']
            with archive.extractfile(member) as handle:
                value = handle.read(MAX_RAW+1)
            assert len(value) == member.size
            assert hashlib.sha256(value).hexdigest() == meta['sha256']
            incoming[member.name] = value
    table = parse(incoming['source.json'])
    assert set(table) == {'base_x','base_o','degree','variables','supports','total','covered'}
    assert table['base_x'] == sorted(d.BASE) and table['base_o'] == sorted(d.BEFORE)
    assert table['degree'] == 2 and table['variables'] == d.VARIABLES
    assert table['total'] == 6441 and table['covered'] == 6425
    assert isinstance(table['supports'],list) and len(table['supports']) == 571
    tokens = array('I'); tokens.frombytes(incoming['source.coverage'])
    if sys.byteorder != 'little':
        tokens.byteswap()
    assert len(incoming['source.coverage']) == 6441*4 and len(tokens) == 6441
    assert all(t == 0 or 1 <= t <= len(table['supports']) for t in tokens)
    assert {i for i,t in enumerate(tokens) if not t} == d.DEFERRED
    books = {}
    for index in sorted(d.DEFERRED):
        book = parse(incoming[f'reserves/parent_{index}.json'])
        assert set(book) == {'x','o','book','unknown'} and book['unknown'] == []
        x = d.BASE|set(d.PAIRS[index]); o = frozenset(v.cells(book['o']))
        assert book['x'] == sorted(x) and book['o'] == sorted(o)
        q, = o-d.BEFORE
        assert q in d.BOARD-x-d.BEFORE and o == d.BEFORE|{q}
        hs = d.holes(x,d.BEFORE)
        assert len(hs) <= 1 and (not hs or hs == {q})
        assert not d.won(x) and not d.won(o)
        assert isinstance(book['book'],dict)
        assert set(book['book']) == {str(p) for p in d.BOARD-x-o}
        assert len(book['book']) == 111
        for p,entry in book['book'].items():
            assert isinstance(entry,list) and len(entry) == 2
            reply,cert = entry
            assert type(reply) is int and reply in d.BOARD-x-o-{int(p)}
            assert isinstance(cert,list) and len(cert) == 2
            assert type(cert[0]) is int and cert[0] in range(3)
            assert isinstance(cert[1],list) and len(cert[1]) == 5
            assert all(type(m) is int and 0 <= m < 1 << 25 for m in cert[1])
        books[index] = book
    return table,tokens,books,manifest
