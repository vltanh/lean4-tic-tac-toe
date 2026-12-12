#!/usr/bin/env python3
"""Authenticate, relocate and freshly replay the complete second123 package.

This helper never changes Git refs, the index, or existing public proof files.
`seal` requires the actual completed research outer receipt. `prepare` copies
only its authenticated new-package inputs, omitting every historical receipt.
All 32 canonical gates run as separate file invocations after initializer
presence and absence are frozen. The older public source contracts remain
explicit premises, not source archives replayed by this helper.
"""
if not __debug__:
    raise RuntimeError('Assertions must remain enabled')
import argparse
from contextlib import contextmanager
import fcntl
import hashlib
import json
import os
from pathlib import Path, PurePosixPath
import selectors
import signal
import subprocess
import sys
import tarfile
import time

from gates import (PUBLIC_REF, RESEARCH, CANONICAL, MODULE, FORMAT, GATES,
                   BY_ID, PUBLIC_PREMISES, OLD_PREMISE_PREFIXES)

HERE = Path(__file__).resolve().parent
OUTER = RESEARCH + 'root_opening123/verified.json'
STATE_DIR = '.second123_recovery'
PREFIX_OLD = 'exploration.recovered_second_frontier001.'
PUBLIC_DIR = 'ordinary-5x5x5'


def encode(value):
    return (json.dumps(value, sort_keys=True, separators=(',', ':'),
                       ensure_ascii=False, allow_nan=False) + '\n').encode('utf-8')


def read_json(raw):
    def unique(pairs):
        result = dict(pairs)
        assert len(result) == len(pairs), 'Duplicate JSON keys'
        return result
    def bad(value):
        raise ValueError('Nonfinite JSON: ' + value)
    return json.loads(raw, object_pairs_hook=unique, parse_constant=bad)


def metadata(raw):
    return {'bytes': len(raw), 'sha256': hashlib.sha256(raw).hexdigest(),
            'git_blob': hashlib.sha1(b'blob ' + str(len(raw)).encode() + b'\0' + raw).hexdigest()}


def checked(raw, pin, label):
    found = metadata(raw)
    assert set(pin) >= {'bytes', 'sha256'}, ('Missing byte pin', label)
    for key in ('bytes', 'sha256', 'git_blob'):
        if key in pin:
            assert found[key] == pin[key], ('Changed input', label, key)
    return raw


def local(root, name):
    item = PurePosixPath(name)
    assert str(item) == name and not item.is_absolute() and '..' not in item.parts, name
    path = (root / Path(*item.parts)).resolve()
    assert path.is_relative_to(root) and path.relative_to(root).as_posix() == name, name
    return path


def atomic(path, raw):
    path.parent.mkdir(parents=True, exist_ok=True)
    temporary = path.with_name(path.name + f'.tmp.{os.getpid()}')
    with temporary.open('xb') as stream:
        stream.write(raw)
        stream.flush()
        os.fsync(stream.fileno())
    os.replace(temporary, path)


def git_read(repo, ref, name):
    assert ref and not ref.startswith('-') and ':' not in ref
    local(repo, name)
    return subprocess.run(['git', '-C', str(repo), 'show', ref + ':' + name],
                          check=True, capture_output=True, timeout=60).stdout


def git_commit(repo, ref):
    assert ref and not ref.startswith('-') and ':' not in ref
    value = subprocess.check_output(['git', '-C', str(repo), 'rev-parse', '--verify',
                                     ref + '^{commit}'], timeout=30).decode().strip()
    assert len(value) == 40 and all(c in '0123456789abcdef' for c in value)
    return value


def git_tree(repo):
    assert git_commit(repo, PUBLIC_REF) == PUBLIC_REF
    result = {}
    raw = subprocess.check_output(['git', '-C', str(repo), 'ls-tree', '-rz', PUBLIC_REF], timeout=60)
    for row in raw.split(b'\0'):
        if not row:
            continue
        head, name = row.split(b'\t', 1)
        mode, kind, digest = head.decode().split()
        assert kind == 'blob' and mode in ('100644', '100755'), (mode, kind, name)
        result[name.decode()] = digest
    return result


class Reader:
    def __init__(self, root, ref=None):
        self.root = root.resolve()
        self.ref = git_commit(self.root, ref) if ref else None
    def read(self, name):
        return git_read(self.root, self.ref, name) if self.ref else local(self.root, name).read_bytes()


def emit(tag, value):
    print(tag + ' ' + json.dumps(value, sort_keys=True, separators=(',', ':'),
                                 ensure_ascii=False, allow_nan=False), flush=True)


def emit_file(target, name, reason):
    raw = local(target, name).read_bytes()
    emit('FIVECUBE_CANONICAL_FILE', {'path': name, 'content': raw.decode('utf-8'),
                                    **metadata(raw), 'reason': reason})


def substitute(text, old, new, count, label, changes):
    assert text.count(old) == count, ('Unexpected relocation shape', label, old, text.count(old))
    changes.append({'old': old, 'new': new, 'count': count})
    return text.replace(old, new)


def relocate(relative, raw):
    """Only explicit import/search-path changes; certificates are byte-identical."""
    if not relative.endswith('.py'):
        return raw, []
    text, changes = raw.decode('utf-8'), []
    paths = {
        'adversarial/normal_controller/controller.py': (
            ('sys.path.insert(0,str(d.ROOT))', 'sys.path.insert(0,str(d.CASE))', 1),
            ("sys.path[:0]=[str(d.ROOT),str(d.CASE),str(d.CASE/'strategy_extensions')]",
             "sys.path[:0]=[str(d.CASE),str(d.CASE/'strategy_extensions')]", 1),
        ),
        'root_early124/controller_proof/controller.py': (
            ('sys.path.insert(0,str(ROOT))', 'sys.path.insert(0,str(CASE))', 1),
        ),
        'winning_attack/offline_recovery001/controller/source.py': (
            ('sys.path.insert(0,str(d.ROOT))', "sys.path.insert(0,str(d.ROOT/'ordinary-5x5x5'))", 1),
        ),
        'root_opening123/strategy.py': (
            ('sys.path.insert(0,str(d.ROOT))', "sys.path.insert(0,str(d.ROOT/'ordinary-5x5x5'))", 1),
            ("path = ROOT/(MODULES[name].replace('.','/')+'.py')",
             "path = ROOT/'ordinary-5x5x5'/(MODULES[name].replace('.','/')+'.py')", 1),
        ),
        'root_opening123/verify.py': (
            ('sys.path.insert(0,str(ROOT))', "sys.path.insert(0,str(ROOT/'ordinary-5x5x5'))", 1),
        ),
        'root_opening123/prior_three.py': (
            ("sys.path[:0] = [str(d.ROOT),str(d.ROOT/'ordinary-5x5x5'),\n"
             "               str(d.ROOT/'exploration/recovered_next_global')]",
             "sys.path[:0] = [str(d.ROOT/'ordinary-5x5x5')]", 1),
            ('from exploration.recovered_third_1_91_120.opening_lifts import old_fourths as old',
             'from recovered_third_1_91_120.opening_lifts import old_fourths as old', 1),
            ('from owned124_lifts import source as owned',
             'from owned124_openings import source as owned', 1),
        ),
    }
    for old, new, count in paths.get(relative, ()):
        text = substitute(text, old, new, count, relative, changes)
    expected = {
        'adversarial/normal_controller/controller.py': 3,
        'root_early124/controller_proof/controller.py': 4,
        'winning_attack/offline_recovery001/controller/source.py': 2,
        'root_opening123/strategy.py': 1,
        'root_opening123/verify.py': 1,
    }
    count = expected.get(relative, 0)
    assert text.count(PREFIX_OLD) == count, ('Unlisted task import', relative, text.count(PREFIX_OLD))
    if count:
        text = substitute(text, PREFIX_OLD, MODULE, count, relative, changes)
    assert 'exploration.' not in text and 'exploration/' not in text, ('Research runtime reference', relative)
    compile(text, relative, 'exec')
    return text.encode('utf-8'), changes


def helpers():
    return {name: metadata((HERE / name).read_bytes())
            for name in ('gates.py', 'recover_canonical.py', 'make_public_release.py')}


def public_closure(public_repo, base):
    inputs, premises = {}, []
    for name, field in PUBLIC_PREMISES:
        raw = git_read(public_repo, PUBLIC_REF, name)
        report = read_json(raw)
        assert report[field] is True, ('Incomplete published premise', name)
        groups = [report['proof_inputs'], {name: metadata(raw)}]
        for group in groups:
            for path, pin in group.items():
                assert path.startswith(('ordinary-5x5x5/', 'TicTacToe/')), ('Nonpublic premise input', path)
                data = checked(local(public_repo, path).read_bytes(), pin, path)
                actual = metadata(data)
                assert actual['git_blob'] == base.get(path), ('Published premise differs from public base', path)
                assert path not in inputs or inputs[path] == actual, path
                inputs[path] = actual
        premises.append({'path': name, 'complete_field': field, **metadata(raw),
                         'proof_input_count': len(report['proof_inputs'])})
    return inputs, premises


def initializer_map(prepared, shared, public_repo, base):
    result = {}
    for path in set(prepared) | set(shared):
        if not path.endswith('.py'):
            continue
        for parent in PurePosixPath(path).parents:
            if str(parent) == '.':
                break
            name = str(parent / '__init__.py')
            if name in prepared:
                pin = prepared[name]
            elif name.startswith(CANONICAL):
                pin = None  # Preserve namespace ancestors; do not add new ones.
            elif name in base:
                raw = local(public_repo, name).read_bytes()
                assert metadata(raw)['git_blob'] == base[name], name
                pin = metadata(raw)
            else:
                assert not local(public_repo, name).exists(), ('Untracked ancestor initializer', name)
                pin = None
            assert name not in result or result[name] == pin
            result[name] = pin
    return dict(sorted(result.items()))


def seal(args):
    reader = Reader(args.source_repo, args.source_ref)
    public_repo = args.public_repo.resolve()
    base = git_tree(public_repo)
    # This read is mandatory: a draft, pending gate or source-only release is
    # never a substitute for the completed ordinary outer composition.
    outer_raw = reader.read(OUTER)
    outer = read_json(outer_raw)
    assert outer['format'] == 'SECOND123-ORDINARY-OPENING-COMPOSITION-VERIFIED-V1'
    assert outer['complete_second_position'] is True and outer['unresolved'] == []
    assert outer['root_X2'] == [1, 123] and outer['root_O2'] == [31, 62]
    assert outer['third_entry_bindings'] == 121 and outer['fourth_interface_bindings'] == 14399
    assert outer['all_source_contracts_complete'] is True
    assert outer['complete_first_position_claimed'] is False and outer['empty_board_claimed'] is False
    source_pins = dict(outer['proof_inputs'])
    source_pins[OUTER] = metadata(outer_raw)
    receipts = {g['research_receipt'] for g in GATES}
    gate_records, selected, old_inputs = {}, {}, {}
    shared, premises = public_closure(public_repo, base)
    for name, pin in sorted(source_pins.items()):
        raw = checked(reader.read(name), pin, name)
        actual = metadata(raw)
        if name.startswith(RESEARCH):
            if name in receipts:
                continue
            assert not name.endswith('verified.json'), ('Unplanned research receipt', name)
            relative = name[len(RESEARCH):]
            out, changes = relocate(relative, raw)
            dest = CANONICAL + relative
            selected[dest] = {'source_path': name, 'source_pin': actual,
                              'canonical_pin': metadata(out), 'changes': changes,
                              'unchanged': raw == out}
        elif name.startswith(('ordinary-5x5x5/', 'TicTacToe/')):
            assert actual['git_blob'] == base.get(name), ('Shared input is not in public base', name)
            assert name not in shared or shared[name] == actual, name
            shared[name] = actual
        else:
            assert name.startswith(OLD_PREMISE_PREFIXES), ('Unknown research dependency', name)
            old_inputs[name] = actual
    for gate in GATES:
        name = gate['research_receipt']
        assert name in source_pins, ('Gate receipt missing from authenticated closure', name)
        raw = checked(reader.read(name), source_pins[name], name)
        report = read_json(raw)
        assert report[gate['complete_field']] is True, ('Incomplete historical gate', gate['id'])
        for path, pin in report['proof_inputs'].items():
            assert path in source_pins, ('Gate input outside outer closure', gate['id'], path)
            assert {k: source_pins[path][k] for k in ('bytes', 'sha256')} == pin, (gate['id'], path)
        gate_records[gate['id']] = {'research_receipt_pin': metadata(raw),
                                  'semantic_baseline': {k: v for k, v in report.items() if k != 'proof_inputs'},
                                  'research_proof_inputs': report['proof_inputs']}
    assert len(gate_records) == 32
    planned_receipts = {g['receipt'] for g in GATES}
    prepared = {name: item['canonical_pin'] for name, item in selected.items()}
    for gate in GATES:
        assert gate['entry'] in selected, ('Missing verifier', gate['id'])
        assert gate['receipt'] not in selected
        dependent = set()
        for path in gate_records[gate['id']]['research_proof_inputs']:
            dest = CANONICAL + path[len(RESEARCH):] if path.startswith(RESEARCH) else path
            if dest in planned_receipts:
                dependent.add(next(g['id'] for g in GATES if g['receipt'] == dest))
        # A dependency's receipt closure may contain its own dependencies.
        allowed = set()
        def add(ident):
            if ident in allowed:
                return
            allowed.add(ident)
            for child in BY_ID[ident]['dependencies']:
                add(child)
        for ident in gate['dependencies']:
            add(ident)
        assert dependent <= allowed, ('Missing replay dependency', gate['id'], sorted(dependent-allowed))
    # All existing descendant initializers must have been bound by the source.
    for dest, item in selected.items():
        if not dest.endswith('.py'):
            continue
        for parent in PurePosixPath(item['source_path']).parents:
            name = str(parent / '__init__.py')
            if not name.startswith(RESEARCH):
                break
            if reader.ref:
                continue  # Authenticated source pins are the Git snapshot boundary.
            if local(reader.root, name).is_file():
                assert name in source_pins, ('Unbound source initializer', name)
    manifest = {'format': FORMAT, 'public_base': PUBLIC_REF,
                'source_mode': 'git_commit' if reader.ref else 'hash_bound_working_tree',
                'source_commit': reader.ref, 'source_root_receipt': {'path': OUTER, **metadata(outer_raw)},
                'complete_research_outer_receipt_authenticated': True,
                'canonical_receipts_complete': False, 'historical_receipts_to_omit': sorted(receipts),
                'source_proof_inputs': source_pins, 'files': selected,
                'shared_public_inputs': dict(sorted(shared.items())),
                'replaced_research_premise_inputs': old_inputs, 'existing_public_premises': premises,
                'initializer_state': initializer_map(prepared, shared, public_repo, base),
                'gates': GATES, 'gate_records': gate_records, 'helper_inputs': helpers()}
    path = args.output.resolve()
    assert not path.exists(), 'A sealed manifest is immutable; choose a new output'
    atomic(path, encode(manifest))
    emit('FIVECUBE_CANONICAL_SEALED', {'manifest': str(path), **metadata(path.read_bytes()),
                                     'files': len(selected), 'receipts_omitted': len(receipts),
                                     'gates': len(GATES), 'shared_inputs': len(shared),
                                     'complete_canonical_replay': False})


def validate_manifest(manifest):
    assert manifest['format'] == FORMAT and manifest['public_base'] == PUBLIC_REF
    assert manifest['complete_research_outer_receipt_authenticated'] is True
    assert manifest['gates'] == GATES and manifest['helper_inputs'] == helpers()
    assert set(manifest['gate_records']) == set(BY_ID)
    assert set(manifest['historical_receipts_to_omit']) == {g['research_receipt'] for g in GATES}


def extract_public(repo, target):
    assert not target.exists() or not any(target.iterdir()), 'New archive target must be empty'
    target.mkdir(parents=True, exist_ok=True)
    proc = subprocess.Popen(['git', '-C', str(repo), 'archive', '--format=tar', PUBLIC_REF], stdout=subprocess.PIPE)
    try:
        with tarfile.open(fileobj=proc.stdout, mode='r|') as archive:
            for member in archive:
                name = member.name.rstrip('/')
                if not name:
                    continue
                path = local(target, name)
                assert member.isdir() or member.isfile(), ('Unsupported archive member', name)
                if member.isdir():
                    path.mkdir(parents=True, exist_ok=True)
                else:
                    path.parent.mkdir(parents=True, exist_ok=True)
                    src = archive.extractfile(member)
                    assert src is not None
                    with path.open('xb') as stream:
                        while True:
                            part = src.read(1 << 20)
                            if not part:
                                break
                            stream.write(part)
                    path.chmod(member.mode & 0o777)
        assert proc.wait(timeout=60) == 0
    finally:
        if proc.poll() is None:
            proc.kill()
            proc.wait()


def state_path(target):
    return target / STATE_DIR


@contextmanager
def lock(path, blocking=False):
    path.parent.mkdir(parents=True, exist_ok=True)
    with path.open('a+b') as stream:
        fcntl.flock(stream.fileno(), fcntl.LOCK_EX | (0 if blocking else fcntl.LOCK_NB))
        try:
            yield
        finally:
            fcntl.flock(stream.fileno(), fcntl.LOCK_UN)


def read_plan(target):
    result = read_json((state_path(target) / 'plan.json').read_bytes())
    validate_manifest(result)
    return result


def read_state(target):
    return read_json((state_path(target) / 'state.json').read_bytes())


def change_state(target, fn):
    with lock(state_path(target) / 'state.lock', blocking=True):
        result = read_state(target)
        fn(result)
        atomic(state_path(target) / 'state.json', encode(result))
    return result


def validate_inputs(target, plan):
    for name, item in plan['files'].items():
        checked(local(target, name).read_bytes(), item['canonical_pin'], name)
    for name, pin in plan['shared_public_inputs'].items():
        checked(local(target, name).read_bytes(), pin, name)
    for name, pin in plan['initializer_state'].items():
        path = local(target, name)
        if pin is None:
            assert not path.exists(), ('New ancestor initializer', name)
        else:
            checked(path.read_bytes(), pin, name)


def prepare(args):
    reader = Reader(args.source_repo, args.source_ref)
    public_repo, target = args.public_repo.resolve(), args.target.resolve()
    assert target != reader.root and not target.is_relative_to(reader.root), 'Use an isolated public target'
    plan = read_json(args.manifest.read_bytes())
    validate_manifest(plan)
    checked(reader.read(OUTER), plan['source_root_receipt'], OUTER)
    for name, pin in plan['source_proof_inputs'].items():
        checked(reader.read(name), pin, name)
    if args.create_target:
        extract_public(public_repo, target)
    assert target.is_dir()
    assert not local(target, CANONICAL.rstrip('/')).exists(), 'Refusing to overwrite canonical package'
    assert not state_path(target).exists(), 'Recovery state already exists'
    # Validate every shared premise and all transformed bytes before writing.
    prepared = {}
    for name, pin in plan['shared_public_inputs'].items():
        checked(local(target, name).read_bytes(), pin, name)
    for dest, item in plan['files'].items():
        raw = checked(reader.read(item['source_path']), item['source_pin'], item['source_path'])
        out, changes = relocate(item['source_path'][len(RESEARCH):], raw)
        checked(out, item['canonical_pin'], dest)
        assert changes == item['changes']
        prepared[dest] = out
    assert not any(path.endswith('verified.json') for path in prepared)
    for dest, raw in prepared.items():
        atomic(local(target, dest), raw)
    for gate in GATES:
        assert not local(target, gate['receipt']).exists()
    atomic(state_path(target) / 'plan.json', encode(plan))
    atomic(state_path(target) / 'state.json', encode({'format': FORMAT, 'passed': {}, 'failed': {}}))
    validate_inputs(target, plan)
    for dest, item in plan['files'].items():
        if not item['unchanged']:
            emit_file(target, dest, 'exact canonical import/path relocation')
    emit('FIVECUBE_CANONICAL_PROGRESS', {'prepared': True, 'files': len(prepared), 'gates': 32,
                                       'historical_receipts_installed': False, 'complete': False})


def semantic_value(value):
    if isinstance(value, str):
        return CANONICAL + value[len(RESEARCH):] if value.startswith(RESEARCH) else value
    if isinstance(value, list):
        return [semantic_value(x) for x in value]
    if isinstance(value, dict):
        return {k: semantic_value(v) for k, v in value.items()}
    return value


def compare_semantics(gate, old, now):
    actual = {k: v for k, v in now.items() if k != 'proof_inputs'}
    assert set(actual) == set(old), ('Changed report fields', gate['id'], set(actual) ^ set(old))
    differences = []
    for key in sorted(old):
        expected = semantic_value(old[key])
        if key in ('loaded_repository_python_inputs', 'loaded_repository_python_modules') and isinstance(expected, list):
            assert all(isinstance(p, str) and p.endswith('.py') for p in expected)
            expected = sorted(expected)
        if actual[key] == expected:
            if actual[key] != old[key]:
                differences.append({'field': key, 'reason': 'Exact task-prefix relocation'})
            continue
        # The public prior implementations have additional already-published
        # package initializers. These two receipts record only a module count,
        # not the module list. Their gates independently bind every loaded file.
        if gate['id'] in ('prior_three', 'second123') and key == 'loaded_repository_python_modules':
            assert type(old[key]) is int and type(actual[key]) is int
            assert now['loaded_repository_python_inputs_bound'] is True
            assert 0 < actual[key] <= sum(p.endswith('.py') for p in now['proof_inputs'])
            differences.append({'field': key, 'before': old[key], 'after': actual[key],
                                'reason': 'Loaded public-prior module count; all files independently pinned by gate'})
            continue
        raise AssertionError(('Unexpected semantic relocation difference', gate['id'], key, old[key], actual[key]))
    return differences


def validate_receipt(target, gate, plan, state):
    path = local(target, gate['receipt'])
    raw = path.read_bytes()
    report = read_json(raw)
    assert report[gate['complete_field']] is True, ('Incomplete gate', gate['id'])
    pins = report['proof_inputs']
    assert isinstance(pins, dict) and pins and gate['receipt'] not in pins
    permitted = {name: item['canonical_pin'] for name, item in plan['files'].items()}
    permitted.update(plan['shared_public_inputs'])
    permitted.update({BY_ID[name]['receipt']: data['receipt']
                      for name, data in state['passed'].items() if name != gate['id']})
    for name, pin in pins.items():
        assert name.startswith(('ordinary-5x5x5/', 'TicTacToe/')), ('Nonpublic proof input', name)
        assert name in permitted, ('Unplanned proof input', gate['id'], name)
        data = checked(local(target, name).read_bytes(), pin, name)
        checked(data, permitted[name], name)
    original = plan['gate_records'][gate['id']]
    expected_task = {CANONICAL + name[len(RESEARCH):]
                     for name in original['research_proof_inputs'] if name.startswith(RESEARCH)}
    actual_task = {name for name in pins if name.startswith(CANONICAL)}
    assert actual_task == expected_task, ('Changed task proof closure', gate['id'], actual_task ^ expected_task)
    changes = compare_semantics(gate, original['semantic_baseline'], report)
    return {**metadata(raw), 'proof_inputs': len(pins), 'semantic_metadata_differences': changes}


def gate_command(target, gate, python):
    assert gate['mode'] == 'file'
    arguments = [str(local(target, gate['receipt'])) if x == '{receipt}' else x for x in gate['args']]
    return [python, '-B', '-u', str(local(target, gate['entry'])), *arguments]


def run_gate(args, ident):
    target, gate = args.target.resolve(), BY_ID[ident]
    base = state_path(target)
    with lock(base / (ident + '.lock')):
        plan, state = read_plan(target), read_state(target)
        validate_inputs(target, plan)
        for dependency in gate['dependencies']:
            assert dependency in state['passed'], ('Missing completed dependency', ident, dependency)
            actual = validate_receipt(target, BY_ID[dependency], plan, state)
            assert actual == state['passed'][dependency]['receipt'], ('Changed dependency', dependency)
        receipt = local(target, gate['receipt'])
        if ident in state['passed']:
            assert args.resume, ('Already replayed; use --resume', ident)
            actual = validate_receipt(target, gate, plan, state)
            assert actual == state['passed'][ident]['receipt']
            emit('FIVECUBE_CANONICAL_PROGRESS', {'gate': ident, 'status': 'already passed', 'receipt': actual})
            return
        assert not receipt.exists(), ('Untracked receipt; refusing adoption', gate['receipt'])
        env = os.environ.copy()
        env.update(PYTHONPATH=str(target / PUBLIC_DIR), PYTHONNOUSERSITE='1',
                   PYTHONDONTWRITEBYTECODE='1', PYTHONHASHSEED='0')
        env.pop('PYTHONOPTIMIZE', None)
        command = gate_command(target, gate, args.python)
        emit('FIVECUBE_CANONICAL_PROGRESS', {'gate': ident, 'status': 'running', 'command': command})
        started = time.monotonic()
        log = base / 'logs' / (ident + f'.{time.time_ns()}.log')
        log.parent.mkdir(parents=True, exist_ok=True)
        try:
            proc = subprocess.Popen(command, cwd=target, env=env, stdout=subprocess.PIPE,
                                    stderr=subprocess.STDOUT, start_new_session=True)
            deadline = started + args.timeout
            with selectors.DefaultSelector() as selector, log.open('xb') as stream:
                selector.register(proc.stdout, selectors.EVENT_READ)
                while selector.get_map():
                    remaining = deadline - time.monotonic()
                    if remaining <= 0:
                        raise TimeoutError('Gate timeout: ' + ident)
                    for key, _ in selector.select(min(remaining, 5)):
                        block = os.read(key.fileobj.fileno(), 65536)
                        if block:
                            stream.write(block)
                            stream.flush()
                            sys.stdout.buffer.write(block)
                            sys.stdout.buffer.flush()
                        else:
                            selector.unregister(key.fileobj)
                assert proc.wait(timeout=max(1, deadline-time.monotonic())) == 0, ('Gate failed', ident)
            validate_inputs(target, plan)
            current = read_state(target)
            result = validate_receipt(target, gate, plan, current)
        except BaseException as error:
            if 'proc' in locals():
                try:
                    os.killpg(proc.pid, signal.SIGKILL)
                except ProcessLookupError:
                    pass
                proc.wait()
            if receipt.exists():
                quarantine = base / 'failed_receipts' / (ident + f'.{time.time_ns()}.json')
                quarantine.parent.mkdir(parents=True, exist_ok=True)
                os.replace(receipt, quarantine)
            def failed(record):
                record['failed'][ident] = {'error': str(error), 'seconds': time.monotonic()-started}
            change_state(target, failed)
            emit('FIVECUBE_CANONICAL_PROGRESS', {'gate': ident, 'status': 'failed', 'error': str(error)})
            raise
        record = {'receipt': result, 'mode': gate['mode'], 'seconds': time.monotonic()-started}
        def success(state):
            state['passed'][ident] = record
            state['failed'].pop(ident, None)
        change_state(target, success)
        emit_file(target, gate['receipt'], 'fresh canonical replay')
        emit('FIVECUBE_CANONICAL_PROGRESS', {'gate': ident, 'status': 'passed', **record})


def emit_manifest(target, contents=False):
    target = target.resolve()
    plan, state = read_plan(target), read_state(target)
    validate_inputs(target, plan)
    entries = [{'path': name, **item['canonical_pin'], 'source_path': item['source_path'],
                'source_git_blob': item['source_pin']['git_blob'], 'unchanged': item['unchanged']}
               for name, item in sorted(plan['files'].items())]
    for gate in GATES:
        if gate['id'] not in state['passed']:
            continue
        pin = validate_receipt(target, gate, plan, state)
        assert pin == state['passed'][gate['id']]['receipt']
        entries.append({'path': gate['receipt'], **{k: pin[k] for k in ('bytes', 'sha256', 'git_blob')},
                        'fresh_gate': gate['id'], 'unchanged': False})
        if contents:
            emit_file(target, gate['receipt'], 'fresh canonical replay')
    if contents:
        for path, item in sorted(plan['files'].items()):
            if not item['unchanged']:
                emit_file(target, path, 'exact canonical import/path relocation')
    result = {'format': FORMAT, 'public_base': PUBLIC_REF, 'source_root_receipt': plan['source_root_receipt'],
              'complete': set(state['passed']) == set(BY_ID) and not state['failed'],
              'gates_passed': sorted(state['passed']),
              'gates_pending': [g['id'] for g in GATES if g['id'] not in state['passed']],
              'files': entries, 'file_count': len(entries),
              'total_bytes': sum(x['bytes'] for x in entries), 'historical_receipts_installed': False}
    atomic(state_path(target) / 'selected_files.json', encode(result))
    emit('FIVECUBE_CANONICAL_MANIFEST', result)
    return result


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    sub = parser.add_subparsers(dest='action', required=True)
    s = sub.add_parser('seal')
    s.add_argument('--source-repo', type=Path, required=True)
    s.add_argument('--source-ref')
    s.add_argument('--public-repo', type=Path, required=True)
    s.add_argument('--output', type=Path, required=True)
    p = sub.add_parser('prepare')
    p.add_argument('--source-repo', type=Path, required=True)
    p.add_argument('--source-ref')
    p.add_argument('--public-repo', type=Path, required=True)
    p.add_argument('--manifest', type=Path, required=True)
    p.add_argument('--target', type=Path, required=True)
    p.add_argument('--create-target', action='store_true')
    r = sub.add_parser('run')
    r.add_argument('--target', type=Path, required=True)
    r.add_argument('--gates', nargs='+', choices=['all', *BY_ID], default=['all'])
    r.add_argument('--python', default=sys.executable)
    r.add_argument('--timeout', type=float, default=7200)
    r.add_argument('--resume', action='store_true')
    e = sub.add_parser('emit')
    e.add_argument('--target', type=Path, required=True)
    e.add_argument('--contents', action='store_true')
    sub.add_parser('plan')
    args = parser.parse_args()
    if args.action == 'seal':
        seal(args)
    elif args.action == 'prepare':
        prepare(args)
    elif args.action == 'run':
        assert args.timeout > 0
        ids = [g['id'] for g in GATES] if args.gates == ['all'] else args.gates
        assert 'all' not in ids and len(ids) == len(set(ids))
        try:
            for ident in ids:
                run_gate(args, ident)
        finally:
            emit_manifest(args.target)
    elif args.action == 'emit':
        emit_manifest(args.target, args.contents)
    else:
        emit('FIVECUBE_CANONICAL_GATE_PLAN', {'format': FORMAT, 'public_base': PUBLIC_REF,
                                            'gates': GATES, 'initializer_policy': 'Preserve namespace ancestors'})


if __name__ == '__main__':
    main()
