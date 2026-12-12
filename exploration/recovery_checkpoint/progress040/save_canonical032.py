#!/usr/bin/env python3
"""Preserve all 32 complete canonical gates and their exact public release."""
from pathlib import Path
import argparse
import gzip
import io
import json
import sys
import tarfile

HERE = Path(__file__).resolve().parent
HELPER = HERE.parent/'second123_canonical'
sys.path.insert(0, str(HELPER))
import recover_canonical as r


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--target', type=Path, required=True)
    target = parser.parse_args().target.resolve()
    plan, state = r.read_plan(target), r.read_state(target)
    assert len(state['passed']) == 32 and 'second123' in state['passed'] and state['failed'] == {}
    r.validate_inputs(target, plan)
    files = {name: r.local(target, name).read_bytes() for name in plan['files']}
    for gate in r.GATES:
        actual = r.validate_receipt(target, gate, plan, state)
        assert actual == state['passed'][gate['id']]['receipt']
        files[gate['receipt']] = r.local(target, gate['receipt']).read_bytes()
    files[r.CANONICAL+'release.json'] = r.local(target, r.CANONICAL+'release.json').read_bytes()
    for name in ('plan.json', 'state.json', 'selected_files.json'):
        path = r.state_path(target)/name
        files[str(path.relative_to(target))] = path.read_bytes()
    assert r.read_state(target) == state and r.read_plan(target) == plan
    assert len([name for name in files if name.startswith(r.CANONICAL)]) == 168
    archive = HERE/'canonical32_snapshot001.tar.gz'
    with archive.open('xb') as stream:
        with gzip.GzipFile(fileobj=stream, mode='wb', filename='', mtime=0) as compressed:
            with tarfile.open(fileobj=compressed, mode='w|', format=tarfile.PAX_FORMAT) as tar:
                for name, raw in sorted(files.items()):
                    item = tarfile.TarInfo(name)
                    item.size, item.mode, item.mtime = len(raw), 0o644, 0
                    tar.addfile(item, io.BytesIO(raw))
    result = {'format': 'SECOND123-COMPLETE-CANONICAL-SNAPSHOT-V1',
              'public_base': r.PUBLIC_REF, 'completed_gates': sorted(state['passed']),
              'completed_gate_count': 32, 'final_second123_gate_complete': True,
              'inventory_gate_complete': False, 'empty_board_solved': False,
              'every_saved_receipt_revalidated': True,
              'source_root_receipt': plan['source_root_receipt'],
              'archive': {'path': str(archive.relative_to(HERE.parents[2])),
                          **r.metadata(archive.read_bytes())},
              'files': {name: r.metadata(raw) for name, raw in sorted(files.items())},
              'restore': 'Restore into the exact public base and revalidate every file, initializer and receipt against the sealed plan. All32 source/composition gates are complete; the separate canonical inventory gate must still pass.'}
    with (HERE/'canonical32_snapshot001.json').open('xb') as stream:
        stream.write(r.encode(result))
    print(json.dumps({k:v for k,v in result.items() if k not in ('files','completed_gates')},sort_keys=True))


if __name__ == '__main__':
    main()
