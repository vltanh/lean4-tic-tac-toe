#!/usr/bin/env python3
"""Preserve complete second30/94 openings and the common-left research frontier."""
from pathlib import Path
import hashlib
import json
import subprocess

ROOT = Path(__file__).resolve().parents[3]
HERE = Path(__file__).resolve().parent
BASE = '1fc01d4e77a3849049dfbb92f6f239132696ef90'
P = 'exploration/recovered_second_frontier001/'


def read(name):
    return json.loads((ROOT/name).read_text())


def meta(name):
    raw = (ROOT/name).read_bytes()
    return {'bytes': len(raw), 'sha256': hashlib.sha256(raw).hexdigest(),
            'git_blob': hashlib.sha1(b'blob '+str(len(raw)).encode()+b'\0'+raw).hexdigest()}


paths = set()


def include(pins):
    for name, pin in pins.items():
        actual = meta(name)
        assert {'bytes', 'sha256'} <= pin.keys()
        for key in ('bytes', 'sha256', 'git_blob'):
            if key in pin:
                assert pin[key] == actual[key], ('Changed frozen file', name)
        paths.add(name)


assert subprocess.check_output(['git', 'rev-parse', 'HEAD'], cwd=ROOT, text=True).strip() == BASE
for name in (
    'b30/root_opening30/release001.json',
    'b30/root_second94/complete_release001.json',
    'b30/root_early0/controller_proof/complete_release001.json',
    'b30/inventory_closure001/release.json',
    'b30/adversarial/universal_left_assessment001/release003.json',
    'adversarial/generic_left_source001/draft_release001.json',
    'winning_attack/global_left001/complete_candidates001/manifest.json',
    'root_global_guards001/source_proof/release001.json'):
    full = P+name
    record = read(full)
    paths.add(full)
    include(record['files'])
    for key in ('proof_inputs', 'transitive_proof_inputs', 'source_contract_inputs'):
        if key in record:
            include(record[key])
    for file in record['files']:
        if file.endswith('/verified.json') and 'proof_inputs' in read(file):
            include(read(file)['proof_inputs'])
for name in (
    'b30/adversarial/reviews/root_global_left_candidate_readonly001.json',
    'b30/adversarial/reviews/global_left_repair_readonly001.json',
    'b30/adversarial/reviews/generic_left_guard72_readonly001.json',
    'components/generic_prefix001/guards.py',
    'components/generic_prefix001/guards.json',
    'components/generic_prefix001/reviews/generic_left_source_readonly002.json',
    'winning_attack/global_left001/complete_candidates001/bundle.json',
    'root_global_guards001/direct001.py',
    'root_global_guards001/normalize001.py',
    'root_global_guards001/pass001/candidate.json',
    'root_global_guards001/pass001/positive.jsonl',
    'root_global_guards001/freeze001.py'):
    paths.add(P+name)
for name in ('tail_census001.json', 'tail_indices001.bin', 'mark_tail.cpp',
             'mark_pass001.py', 'tail_after_pass001.json', 'tail_after_pass001_inputs.json',
             'compact_originals001.py', 'compact_originals.cpp', 'compact_originals001.json',
             'compact_originals001_inputs.json', 'compact_originals001.bin.gz',
             'compact_originals001_compression.json'):
    paths.add(P+'root_global_left001/'+name)
for name in ('checkpoint_plan.json', 'checkpoint_uploaded.json', 'checkpoint_result.json'):
    paths.add('exploration/recovery_checkpoint/progress037/'+name)
for name in ('freeze_second30.py', 'prepare_checkpoint.py'):
    paths.add('exploration/recovery_checkpoint/progress038/'+name)
for name in ('analyze.py', 'gates.py', 'plan_draft001.json', 'README.md',
             'analyze_v2.py', 'gates_v2.py', 'plan_draft002.json'):
    paths.add('exploration/recovery_checkpoint/second30_canonical/'+name)
generic = P+'adversarial/generic_left_source001/'
paths.add(generic+'candidate_input_release001.json')
record = read(generic+'candidate_input_release001.json')
for name, pin in record['files'].items():
    assert all(meta(name)[key] == value for key, value in pin.items())
    if name != generic+'complete/originals.bin':
        paths.add(name)
for name in ('recovery/originals001.bin.gz', 'recovery/originals001.json'):
    paths.add(generic+name)
base = {}
for row in subprocess.check_output(['git', 'ls-tree', '-r', '-z', BASE], cwd=ROOT).split(b'\0'):
    if row:
        header, name = row.split(b'\t', 1)
        base[name.decode()] = header.split()[2].decode()
files = {name: meta(name) for name in sorted(paths) if meta(name)['git_blob'] != base.get(name)}
objects = {row.split()[0] for row in subprocess.check_output(
    ['git', 'rev-list', '--objects', BASE], cwd=ROOT, text=True).splitlines()}
plan = {'repository_full_name': 'vltanh/lean4-tic-tac-toe',
        'branch_name': 'research/five-cube-recovery-checkpoint', 'base_sha': BASE,
        'base_tree_sha': subprocess.check_output(['git', 'rev-parse', BASE+'^{tree}'], cwd=ROOT, text=True).strip(),
        'files': files, 'changed_file_count': len(files),
        'total_bytes': sum(pin['bytes'] for pin in files.values()),
        'complete_second_positions': [30, 94], 'known_second_choices': [0,4,30,37,57,67,87,94,120,121,123,124],
        'complete_fixed_O2_third_inventory': 659, 'complete_exact_H7_guards': 72,
        'common_left_candidate_tail': {'initial': 31358, 'remaining': 0, 'new_originals': 10446,
                                       'independent_complete_source_gate_still_required': True},
        'whole_first_position_claimed': False, 'empty_board_solved': False,
        'new_kernel_checked_Lean_instance': False,
        'scope': 'Complete ordinary second30 and symmetric94, complete early0 controller,659-third inventory;72 exact H7 guard certificates and full candidate closure for a common-left H8 source.'}
for name, value in (('checkpoint_plan.json', plan),
                    ('checkpoint_uploaded.json', {name: pin['git_blob'] for name, pin in files.items()
                                                 if pin['git_blob'] in objects})):
    with (HERE/name).open('x') as stream:
        stream.write(json.dumps(value, sort_keys=True, indent=2)+'\n')
print(json.dumps({key: value for key, value in plan.items() if key != 'files'}, sort_keys=True))
