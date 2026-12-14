"""Strict, hash-bound loading of the finite original-mask proof data."""
if not __debug__:
    raise RuntimeError('This proof requires Python assertions.')
from pathlib import Path
import hashlib
import json
import zlib

HERE = Path(__file__).resolve().parent
CASE = HERE.parent
MAX_COMPRESSED = 2 << 20
MAX_RAW = 16 << 20
PACKAGE_FILES = {'README.md', 'domains.py', 'data.py', 'strategy.py', 'verify.py', 'proof.json.gz'}


def unique_object(pairs):
    result = dict(pairs)
    assert len(result) == len(pairs), 'Duplicate JSON object key'
    return result


def reject_constant(value):
    raise ValueError('Non-finite JSON value: ' + value)


def parse(raw):
    return json.loads(raw, object_pairs_hook=unique_object, parse_constant=reject_constant)


def digest(path):
    raw = path.read_bytes()
    return {'bytes': len(raw), 'sha256': hashlib.sha256(raw).hexdigest()}


def load():
    manifest = parse((HERE/'manifest.json').read_bytes())
    assert manifest['format'] == 'FIVECUBE-INITIAL0-CORNER-ROOTS-V1'
    assert manifest['complete'] is True
    assert set(manifest['files']) == PACKAGE_FILES
    for name, expected in manifest['files'].items():
        assert digest(HERE/name) == expected, 'Changed package file: ' + name
    dependencies = {'three_round/verify.py', 'four_round/verify.py',
                    'bulk_verify/verify.py', 'bulk_verify/check.cpp',
                    'matching_reduction/hall_components.hpp'}
    assert set(manifest['dependencies']) == dependencies
    for name, expected in manifest['dependencies'].items():
        assert digest(CASE/name) == expected, 'Changed checker dependency: ' + name
    compressed = (HERE/'proof.json.gz').read_bytes()
    assert len(compressed) <= MAX_COMPRESSED
    decoder = zlib.decompressobj(16 + zlib.MAX_WBITS)
    raw = decoder.decompress(compressed, MAX_RAW + 1)
    assert len(raw) <= MAX_RAW and decoder.eof
    assert not decoder.unconsumed_tail and not decoder.unused_data
    assert manifest['uncompressed'] == {'bytes': len(raw),
            'sha256': hashlib.sha256(raw).hexdigest()}
    value = parse(raw)
    assert set(value) == {'format', 'families'}
    assert value['format'] == manifest['format']
    assert set(value['families']) == {'star', 'square'}
    return value, manifest
