"""Finite code-readiness checks; this never issues a completed source receipt."""
if not __debug__:
    raise RuntimeError('Assertions required')
from collections import Counter
from pathlib import Path
import argparse
import hashlib
import json
import resource
import subprocess
import tempfile
if __package__:
    from . import source as s
    from . import finalize
else:
    import source as s
    import finalize


def rejects(call):
    try:
        call()
    except (AssertionError, s.MissingSourceContract):
        return
    raise AssertionError('Invalid or incomplete boundary was accepted.')


def run():
    pins = s.code_inputs()
    pins[str(Path(__file__).resolve().relative_to(s.ROOT))] = s.meta(Path(__file__))
    saved = s.runtime_state()
    with s.bounded_runtime():
        assert s.v.local_setup is s.replay.local_setup
        assert s.v.defender is s.proof.lift_response.defender is s.response.defender
        assert s.proof.lift_response.setup is s.response.setup
        assert resource.getrlimit(resource.RLIMIT_AS)[0] <= 512 << 20
        assert s.v.defender(()) is True
        assert s.v.defender((1,)) is False
        assert s.v.defender((3,)) is True
    assert s.runtime_state() == saved
    class Exit(Exception):
        pass
    try:
        with s.bounded_runtime():
            with s.bounded_runtime():
                raise Exit()
    except Exit:
        pass
    assert s.runtime_state() == saved

    reports = {}
    with tempfile.TemporaryDirectory(prefix='owned124-boundary-') as temporary:
        tmp = Path(temporary)
        exe = tmp / 'source_check'
        subprocess.run(['g++', '-O3', '-std=c++20', '-I', str(s.CASE),
                        str(s.HERE / 'source_check.cpp'), '-o', str(exe)], check=True)
        malformed = tmp / 'short.coverage'
        malformed.write_bytes(b'\x00' * (4 * s.d.TOTAL - 1))
        rejects(lambda: s.binary(malformed))
        malformed = tmp / 'duplicate.json'
        malformed.write_text('{"x":1,"x":2}\n')
        rejects(lambda: s.read(malformed))
        for ghost in (41, 83):
            frame = s.d.Frame(ghost)
            flags = frame.flags()
            target = tmp / f'ghost{ghost}.flags'
            result = subprocess.run([str(exe), '--geometry-only', str(ghost), str(target)],
                                    check=True, capture_output=True, text=True)
            native = json.loads(result.stdout)
            assert native['complete_source'] is False and native['certificate_replay'] is False
            assert target.read_bytes() == flags
            assert Counter(flags) == {0: s.d.SAFE, 1: s.d.WINS, 2: s.d.FOURS}
            count = 0
            for index, x in frame.positions():
                assert frame.index_of(x) == index and 4 not in x
                if index % 997 == 0 or flags[index]:
                    assert frame.decode(index) == x
                count += 1
            assert count == s.d.TOTAL
            rejects(lambda: frame.index_of(frame.base | {4, frame.variables[0], frame.variables[1]}))
            assert not (s.folder(ghost) / 'verified.json').exists()
            rejects(lambda: s.Family(ghost))
            seed = s.HERE.parent / f'seed{ghost}_001'
            for name in ('table.json', 'table.coverage'):
                path = seed / name
                pins[str(path.relative_to(s.ROOT))] = s.meta(path)
            before_exists = s.folder(ghost).exists()
            rejects(lambda: finalize.normalize(ghost, seed / 'table.json', seed / 'table.coverage'))
            assert s.folder(ghost).exists() == before_exists
            reports[str(ghost)] = {**native,
                'classification_sha256': hashlib.sha256(flags).hexdigest(),
                'all_colex_positions_bound': count,
                'incomplete_candidate_rejected_without_output': True,
                'default_unreceipted_Family_rejected': True}
    assert s.runtime_state() == saved
    assert all(s.meta(s.ROOT / name) == pin for name, pin in pins.items())
    return {'format': 'OWNED124-PRIMARY-CHECKER-READINESS-V2',
            'complete_source': False, 'source_replayed': False,
            'runtime_restored_after_normal_and_nested_exception': True,
            'malformed_binary_and_duplicate_JSON_rejected': True,
            'native_and_Python_geometry': reports,
            'proof_inputs': dict(sorted(pins.items()))}


if __name__ == '__main__':
    parser = argparse.ArgumentParser()
    parser.add_argument('--report', type=Path, default=s.HERE / 'readiness_v2.json')
    args = parser.parse_args()
    assert args.report.name != 'verified.json'
    report = run()
    raw = (json.dumps(report, sort_keys=True, separators=(',', ':')) + '\n').encode()
    if args.report.exists():
        assert args.report.read_bytes() == raw
    else:
        args.report.write_bytes(raw)
    print(json.dumps({'report': str(args.report), 'complete_source': False,
                      'sha256': hashlib.sha256(raw).hexdigest()}, sort_keys=True), flush=True)
