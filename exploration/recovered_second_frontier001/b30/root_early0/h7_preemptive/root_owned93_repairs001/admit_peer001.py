"""Bind the cold-checked peer singleton for fresh admission by the merger."""
from pathlib import Path
import hashlib
import json

ROOT = next(p for p in Path(__file__).resolve().parents
            if (p / 'ordinary-5x5x5/FiveCube/Board.lean').is_file())
HERE = Path(__file__).resolve().parent
PEER = ROOT / 'exploration/recovered_second_frontier001/b30/adversarial/early0_owned93_2848/complete001'


def meta(p):
    raw = p.read_bytes()
    return {'bytes': len(raw), 'sha256': hashlib.sha256(raw).hexdigest()}


def read(p):
    return json.loads(p.read_text())


assert __debug__
release, receipt, source = [read(PEER / n) for n in
                            ('release.json', 'verified.json', 'source.json')]
assert release['complete_assigned_subset'] is True
assert receipt['complete_assigned_subset'] is True
assert receipt['no_virtual_OWIN'] is True
assert receipt['fresh_every_actual_terminal'] is True
assert receipt['indices'] == source['indices'] == [2848]
assert source['base_x'] == [0, 1, 30, 91, 93]
assert source['before_o6'] == [4, 24, 31, 33, 62, 120]
assert set(source['direct']) == {'2848'} and source['entries'] == {}
pins = {}
for mapping in (release['files'], release['transitive_proof_inputs'],
                receipt['proof_inputs']):
    for name, pin in mapping.items():
        assert meta(ROOT / name) == pin, ('Changed cold peer input', name)
        assert name not in pins or pins[name] == pin
        pins[name] = pin
for p in (Path(__file__), PEER / 'release.json'):
    pins[str(p.relative_to(ROOT))] = meta(p)
candidate = {'candidate_only': True, 'complete_source': False,
             'direct': source['direct'], 'entries': {}, 'inputs': pins,
             'scope': 'One cold-checked original for fresh actual admission; no whole-frame claim.'}
out = HERE / 'peer_candidate001.json'
raw = json.dumps(candidate, sort_keys=True, separators=(',', ':')) + '\n'
with out.open('x') as stream:
    stream.write(raw)
print(json.dumps({'file': str(out.relative_to(ROOT)), **meta(out)}, sort_keys=True))
