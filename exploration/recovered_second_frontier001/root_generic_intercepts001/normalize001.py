"""Export literal original allocations without discovery-proof dependencies."""
from pathlib import Path
import hashlib
import json

HERE = Path(__file__).resolve().parent
candidate = json.loads((HERE/'pass001/candidate.json').read_text())
geometry = json.loads((HERE.parent/'components/generic_prefix001/normal_guards270.json').read_text())
assert candidate['candidate_only'] is True and candidate['unknown'] == []
assert set(candidate['direct']) == set(map(str, range(270))) and candidate['finite'] == {}
rows = []
for entry in geometry['entries']:
    q, cert = candidate['direct'][str(entry['index'])]
    rows.append({'index': entry['index'], 'x8': entry['x8'], 'before_o7': entry['before_o7'],
                 'reply': q, 'certificate': cert})
data = {'format': 'COMMON-NORMAL-270-H8-PURE-ORIGINALS-V1', 'base_x': [1,4,93,120],
        'fixed_before_o6': [0,31,33,62,91,124], 'rows': rows}
raw = (json.dumps(data, sort_keys=True, separators=(',', ':'), allow_nan=False)+'\n').encode()
target = HERE/'source_proof/originals.json'
with target.open('xb') as stream:
    stream.write(raw)
print(json.dumps({'path': str(target), 'bytes': len(raw), 'sha256': hashlib.sha256(raw).hexdigest()}))
