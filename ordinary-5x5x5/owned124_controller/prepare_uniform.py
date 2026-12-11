"""Bind the unchanged conditional geometry to its published uniform premise.

This validates hashes only. It does not replay or strengthen either theorem.
"""
if not __debug__:
    raise RuntimeError('Assertions required')
import hashlib
import json
from pathlib import Path

HERE = Path(__file__).resolve().parent
ROOT = next(p for p in HERE.parents if (p/'ordinary-5x5x5/FiveCube/Board.lean').is_file())
CASE = ROOT / 'ordinary-5x5x5'


def meta(path):
    raw = path.read_bytes()
    return {'bytes': len(raw), 'sha256': hashlib.sha256(raw).hexdigest()}


def main():
    replay = CASE / 'strategy_extensions/uniform_endpoint_exception_replay.json'
    receipt = json.loads(replay.read_text())
    assert receipt['format'] == 'uniform-endpoint-exception-v1'
    assert receipt['complete_exceptional_fifth_roots'] == 117
    paths = [Path(__file__), HERE / 'forced_contract.json', HERE / 'geometry.json', replay]
    for relative, expected in receipt['proof_inputs'].items():
        path = CASE / relative
        assert meta(path)['sha256'] == expected
        paths.append(path)
    pins = {str(p.relative_to(ROOT)): meta(p) for p in paths}
    report = {
        'format': 'OWNED124-UNIFORM-PREMISE-PINS-V1',
        'new_source_replayed': False,
        'new_owned124_completeness_claim': False,
        'conditional_geometry_unchanged': True,
        'published_uniform_premise': str(replay.relative_to(ROOT)),
        'completed_uniform_fifth_roots': 117,
        'recorded_replay_hashes_match': True,
        'proof_inputs': pins,
    }
    assert all(meta(ROOT / p) == m for p, m in pins.items())
    destination = HERE / 'uniform_premise_pins.json'
    assert not destination.exists()
    destination.write_text(json.dumps(report, sort_keys=True, separators=(',', ':')) + '\n')
    print(json.dumps({'files': len(pins), 'output': str(destination.relative_to(ROOT)), **meta(destination)}, sort_keys=True))


if __name__ == '__main__':
    main()
