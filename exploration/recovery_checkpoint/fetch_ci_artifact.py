"""Materialize a connector-provided Actions ZIP in a new research folder."""
import base64
import hashlib
import io
import json
from pathlib import Path, PurePosixPath
import stat
import sys
import urllib.request
import zipfile

request = json.loads(base64.b64decode(sys.argv[1]))
root = Path(request['root']).resolve()
root.mkdir(parents=True, exist_ok=True)
try:
    with urllib.request.urlopen(request['url'], timeout=60) as response:
        raw = response.read(64 << 20)
        assert response.read(1) == b'', 'Artifact exceeds the size bound.'
except Exception as error:
    print(json.dumps({'download_failed': type(error).__name__}))
    raise SystemExit(1)

files = 0
with zipfile.ZipFile(io.BytesIO(raw)) as archive:
    for member in archive.infolist():
        name = PurePosixPath(member.filename)
        assert not name.is_absolute() and '..' not in name.parts
        assert not stat.S_ISLNK(member.external_attr >> 16)
        target = root.joinpath(*name.parts).resolve()
        target.relative_to(root)
        if member.is_dir():
            target.mkdir(parents=True, exist_ok=True)
            continue
        assert member.file_size <= 32 << 20
        content = archive.read(member)
        target.parent.mkdir(parents=True, exist_ok=True)
        if target.exists():
            assert target.read_bytes() == content, ('Conflicting artifact', str(target))
        else:
            with target.open('xb') as output:
                output.write(content)
        files += 1
print(json.dumps({'artifact_id': request['artifact_id'], 'files': files,
                  'zip_bytes': len(raw), 'zip_sha256': hashlib.sha256(raw).hexdigest()}))
