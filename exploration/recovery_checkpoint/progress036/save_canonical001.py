#!/usr/bin/env python3
"""Save an authenticated, resumable canonical replay snapshot without new claims."""
from pathlib import Path
import argparse
import gzip
import io
import json
import sys
import tarfile

HERE = Path(__file__).resolve().parent
HELPER = HERE.parent / 'second123_canonical'
sys.path.insert(0, str(HELPER))
import recover_canonical as r


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--target', type=Path, required=True)
    args = parser.parse_args()
    target = args.target.resolve()
    plan, state = r.read_plan(target), r.read_state(target)
    assert len(state['passed']) == 31 and 'second123' not in state['passed']
    assert set(state['failed']) <= {'second123'}
    r.validate_inputs(target, plan)
    files = {name: r.local(target, name).read_bytes() for name in plan['files']}
    for gate in r.GATES:
        if gate['id'] not in state['passed']:
            continue
        actual = r.validate_receipt(target, gate, plan, state)
        assert actual == state['passed'][gate['id']]['receipt']
        files[gate['receipt']] = r.local(target, gate['receipt']).read_bytes()
    for name in ('plan.json', 'state.json', 'selected_files.json'):
        path = r.state_path(target) / name
        files[str(path.relative_to(target))] = path.read_bytes()
    assert r.read_state(target) == state and r.read_plan(target) == plan
    assert len([name for name in files if name.startswith(r.CANONICAL)]) == 166
    archive = HERE / 'canonical31_snapshot001.tar.gz'
    with archive.open('xb') as stream:
        with gzip.GzipFile(fileobj=stream, mode='wb', filename='', mtime=0) as compressed:
            with tarfile.open(fileobj=compressed, mode='w|', format=tarfile.PAX_FORMAT) as tar:
                for name, raw in sorted(files.items()):
                    item = tarfile.TarInfo(name)
                    item.size, item.mode, item.mtime = len(raw), 0o644, 0
                    tar.addfile(item, io.BytesIO(raw))
    result = {'format': 'SECOND123-RESUMABLE-CANONICAL-SNAPSHOT-V1',
              'public_base': r.PUBLIC_REF, 'completed_gates': sorted(state['passed']),
              'completed_gate_count': 31, 'final_second123_gate_complete': False,
              'inventory_gate_complete': False, 'empty_board_solved': False,
              'every_saved_receipt_revalidated': True,
              'source_root_receipt': plan['source_root_receipt'],
              'archive': {'path': str(archive.relative_to(HERE.parents[2])),
                          **r.metadata(archive.read_bytes())},
              'files': {name: r.metadata(raw) for name, raw in sorted(files.items())},
              'restore': 'Restore only into the exact public base, verify every file and initializer against the sealed plan, then use the unchanged runner with --resume. The final ordinary gate and inventory must pass.'}
    report = HERE / 'canonical31_snapshot001.json'
    with report.open('xb') as stream:
        stream.write(r.encode(result))
    print(json.dumps({k: v for k, v in result.items() if k not in ('files', 'completed_gates')}, sort_keys=True))


if __name__ == '__main__':
    main()
