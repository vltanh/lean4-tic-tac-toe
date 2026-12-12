"""Bind the full diagnostic complement and freshly admitted repair originals."""
from pathlib import Path
import hashlib
import json
import struct
import subprocess

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
REPAIR = HERE.parent / 'winning_attack/global_left001/pass001'


def meta(path):
    raw = path.read_bytes()
    return {'bytes': len(raw), 'sha256': hashlib.sha256(raw).hexdigest()}


source = HERE / 'tail_census001.json'
data = json.loads(source.read_text())
assert data['candidate_only'] is True and data['complete_source'] is False
assert data['scanned_rows'] == data['rows'] == 665338
assert data['missing'] == 31358 and data['covered'] == 153443608
ids = data['uncovered_indices']
assert ids == sorted(set(ids)) and len(ids) == data['missing']
pool = REPAIR / 'originals.bin'
assert meta(pool) == {'bytes':1182, 'sha256':'92689d40bb7613714cfd23f8c0782c78a3bee935a50d6b062e7f2ea18003de45'}
tail = HERE / 'tail_indices001.bin'
with tail.open('xb') as stream:
    stream.write(b'D5TAIL1\0' + struct.pack('<Q', len(ids)))
    stream.write(struct.pack('<'+'Q'*len(ids), *ids))
inputs = {str(path.relative_to(ROOT)): meta(path) for path in
          (Path(__file__), HERE / 'mark_tail.cpp', HERE / 'candidate_union.cpp',
           HERE / 'candidate_rows.hpp', source, pool, tail)}
subprocess.run(['g++', '-O3', '-std=c++20', str(HERE / 'mark_tail.cpp'),
                '-o', str(HERE / 'mark_tail')], check=True)
out = HERE / 'tail_after_pass001.json'
assert not out.exists()
subprocess.run([str(HERE / 'mark_tail'), str(tail), str(pool), str(out)], check=True)
assert all(meta(ROOT / name) == pin for name,pin in inputs.items())
record = {'candidate_only': True, 'complete_source': False, 'inputs': inputs,
          'output': {'path': str(out.relative_to(ROOT)), **meta(out)}}
with (HERE / 'tail_after_pass001_inputs.json').open('x') as stream:
    stream.write(json.dumps(record, sort_keys=True, indent=2) + '\n')
result = json.loads(out.read_text())
print(json.dumps({key:value for key,value in result.items() if key not in ('remaining_indices','row_gains')},sort_keys=True))
