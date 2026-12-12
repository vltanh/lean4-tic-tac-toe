"""Normalize candidate originals; discovery files are not cold-proof inputs."""
from pathlib import Path
import hashlib
import json

HERE = Path(__file__).resolve().parent
def read(path):
    return json.loads(path.read_text())
candidate = read(HERE/'pass001/candidate.json')
geometry = read(HERE.parent/'components/generic_prefix001/guards.json')
assert candidate['candidate_only'] is True and candidate['unknown'] == []
assert set(candidate['direct']) == set(map(str, range(72))) and candidate['finite'] == {}
rows = []
for entry in geometry['entries']:
    q, cert = candidate['direct'][str(entry['index'])]
    rows.append({'index': entry['index'], 'x7': entry['x7'], 'reply': q, 'certificate': cert})
data = {'format': 'COMMON-LEFT-72-H7-PURE-ORIGINALS-V1', 'base_x': [1, 93],
        'before_o6': [0, 31, 33, 62, 91, 124], 'rows': rows}
raw = (json.dumps(data, sort_keys=True, separators=(',', ':'), allow_nan=False)+'\n').encode()
target = HERE/'source_proof/originals.json'
with target.open('xb') as stream:
    stream.write(raw)
print(json.dumps({'path': str(target), 'bytes': len(raw), 'sha256': hashlib.sha256(raw).hexdigest()}))
