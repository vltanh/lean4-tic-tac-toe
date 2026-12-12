"""Run one complete canonical gate and byte-compare its committed receipt."""
if not __debug__:
    raise RuntimeError('Assertions required')
import argparse
import difflib
import json
import os
from pathlib import Path
import subprocess
import sys
import tempfile

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[1]


def gates():
    raw = json.loads((HERE / 'gate_manifest.json').read_bytes())
    assert raw['format'] == 'SECOND30-CANONICAL-CI-GATES-V1'
    items = raw['gates']
    assert len(items) == 39
    assert [(name, g.get('module')) for name, g in items.items() if g['mode'] == 'module'] == [
        ('early33_controller', 'recovered_second_1_30.winning_attack.early33_controller.verify')]
    assert sum(g['mode'] == 'file' for g in items.values()) == 38
    assert all(g['mode'] == 'module' or 'module' not in g for g in items.values())
    assert len({g['receipt'] for g in items.values()}) == 39
    return items


def run(name, gate):
    expected_path = (ROOT / gate['receipt']).resolve()
    entry = (ROOT / gate['entry']).resolve()
    assert expected_path.is_relative_to(HERE) and expected_path.is_file()
    assert entry.is_relative_to(HERE) and entry.is_file()
    expected = expected_path.read_bytes()
    env = dict(os.environ)
    env.update(PYTHONPATH=str(ROOT / 'ordinary-5x5x5'), PYTHONNOUSERSITE='1',
               PYTHONDONTWRITEBYTECODE='1', PYTHONHASHSEED='0')
    env.pop('PYTHONOPTIMIZE', None)
    with tempfile.TemporaryDirectory(prefix='second30-ci-', dir=ROOT) as temp:
        actual_path = expected_path if name == 'early33_controller' else Path(temp) / 'verified.json'
        args = [str(actual_path) if x == '{receipt}' else x for x in gate['args']]
        if name != 'early33_controller' and '{receipt}' not in gate['args']:
            args += ['--report', str(actual_path)]
        if gate['mode'] == 'module':
            module = gate['module']
            assert name == 'early33_controller'
            assert gate['entry'] == 'ordinary-5x5x5/' + module.replace('.', '/') + '.py'
            command = [sys.executable, '-B', '-u', '-m', module, *args]
        else:
            assert gate['mode'] == 'file' and 'module' not in gate
            command = [sys.executable, '-B', '-u', str(entry), *args]
        print(json.dumps({'gate': name, 'command': command}), flush=True)
        subprocess.run(command, cwd=ROOT, env=env, check=True)
        actual = actual_path.read_bytes()
        if actual != expected:
            sys.stderr.writelines(difflib.unified_diff(
                expected.decode().splitlines(keepends=True), actual.decode().splitlines(keepends=True),
                fromfile='committed canonical receipt', tofile='fresh canonical replay'))
            raise SystemExit('Deterministic receipt differs: ' + name)
    print(json.dumps({'gate': name, 'full_replay_passed': True, 'receipt_identical': True}), flush=True)


if __name__ == '__main__':
    available = gates()
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('gate', choices=sorted(available))
    args = parser.parse_args()
    run(args.gate, available[args.gate])
