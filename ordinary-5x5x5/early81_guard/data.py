"""Strict, bounded loading of the twelve original proof-data members."""
if not __debug__:
    raise RuntimeError('Assertions are required.')

import gzip
import hashlib
import io
import tarfile
import tempfile
from pathlib import Path
from .proof import HERE, read, meta

MEMBERS = frozenset({
    'early81_ghost41/table.json', 'early81_ghost41/table.coverage',
    'early81_ghost83_extension/pair_seed.json',
    'early81_ghost83_extension/pair_seed.coverage',
    'early81_ghost83_extension/table.json',
    'early81_ghost83_extension/table.coverage',
    'special104/proof.json', 'small_interceptions/proof.json',
    'interception104_owns31/proof.json',
    'interception104_take31/table.json',
    'interception104_take31/table.coverage',
    'interception104_take31/late.json',
})
_temporary = None
_root = None


def root():
    global _temporary, _root
    manifest = read(HERE/'manifest.json')
    assert manifest['format'] == 'EARLY81-GUARD-MANIFEST-V1'
    assert manifest['fifth_roots'] == 116 and manifest['maximum_round'] == 10
    assert manifest['fixed_x4'] == [0, 1, 81, 91]
    assert manifest['before_o4'] == [4, 33, 43, 62] and manifest['reply5'] == 20
    assert set(manifest['members']) == MEMBERS and len(MEMBERS) == 12
    assert meta(HERE/'data.tar.gz') == manifest['archive']
    if _root is not None:
        assert all(meta(_root/name) == pin for name, pin in manifest['members'].items())
        return _root
    with gzip.open(HERE/'data.tar.gz', 'rb') as source:
        raw = source.read((8 << 20)+1)
    assert len(raw) <= 8 << 20
    assert len(raw) == manifest['uncompressed_tar_bytes']
    extracted = {}
    with tarfile.open(fileobj=io.BytesIO(raw), mode='r:') as archive:
        for item in archive:
            assert item.name in MEMBERS and item.name not in extracted
            assert item.isfile() and not item.issym() and not item.islnk()
            pin = manifest['members'][item.name]
            assert item.size == pin['bytes'] and item.size <= 2 << 20
            stream = archive.extractfile(item)
            assert stream is not None
            content = stream.read(item.size+1)
            assert len(content) == item.size
            assert hashlib.sha256(content).hexdigest() == pin['sha256']
            extracted[item.name] = content
    assert set(extracted) == MEMBERS
    temporary = tempfile.TemporaryDirectory(prefix='fivecube-early81-')
    destination = Path(temporary.name)
    try:
        for name, content in extracted.items():
            path = destination/name
            path.parent.mkdir(parents=True, exist_ok=True)
            path.write_bytes(content)
    except BaseException:
        temporary.cleanup()
        raise
    _temporary, _root = temporary, destination
    return _root
