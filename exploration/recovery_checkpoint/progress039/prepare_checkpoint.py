#!/usr/bin/env python3
"""Preserve the complete shared left, both-endpoint and interception sources."""
from pathlib import Path
import hashlib
import json
import subprocess

ROOT = Path(__file__).resolve().parents[3]
HERE = Path(__file__).resolve().parent
BASE = '10363b40ec3d39ee322a8be28c11d99adbcc81ec'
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
for name in ('adversarial/generic_left_source001/release001.json',
             'winning_attack/generic_double001/source_proof/release.json',
             'root_generic_intercepts001/source_proof/release001.json'):
    full = P+name
    record = read(full)
    paths.add(full)
    include(record['files'])
    for key in ('proof_inputs', 'transitive_proof_inputs', 'reviews', 'recovery'):
        if key in record:
            include(record[key])
    for file in record['files']:
        if file.endswith('/verified.json') and 'proof_inputs' in read(file):
            include(read(file)['proof_inputs'])
for name in ('winning_attack/generic_double001/delivery_manifest001.json',
             'winning_attack/generic_double001/recovery001.json',
             'components/generic_prefix001/reviews/generic_double_candidate_readonly001.json',
             'components/generic_prefix001/reviews/generic_double_source_readonly001.json',
             'root_generic_intercepts001/direct001.py',
             'root_generic_intercepts001/normalize001.py',
             'root_generic_intercepts001/freeze001.py',
             'root_generic_intercepts001/pass001/candidate.json',
             'root_generic_intercepts001/pass001/positive.jsonl'):
    paths.add(P+name)
for name in ('checkpoint_plan.json', 'checkpoint_uploaded.json', 'checkpoint_result.json', 'pr_interim.md'):
    paths.add('exploration/recovery_checkpoint/progress038/'+name)
paths.add('exploration/recovery_checkpoint/progress039/prepare_checkpoint.py')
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
        'complete_shared_left_H8_positions': 153474966, 'left_original_allocations': 330926,
        'left_exclusions': {'already_winning_X': 1164, 'nonwinning_two_hole_positions': 18},
        'complete_shared_both_endpoint_H7_positions': 246905, 'both_endpoint_originals': 4400,
        'both_endpoint_forced_replies': 56,
        'complete_exact_H8_interceptions': 270, 'ordered_H8_predecessor_bindings': 540,
        'all_three_new_sources_max_reply_remaining': 0,
        'whole_normal_controller_claimed': False, 'whole_first_position_claimed': False,
        'empty_board_solved': False, 'new_kernel_checked_Lean_instance': False,
        'scope': 'Three independent complete external sources for a shared ordinary normal continuation; earlier arrival/controller obligations remain explicit.'}
for name, value in (('checkpoint_plan.json', plan),
                    ('checkpoint_uploaded.json', {name: pin['git_blob'] for name, pin in files.items()
                                                 if pin['git_blob'] in objects})):
    with (HERE/name).open('x') as stream:
        stream.write(json.dumps(value, sort_keys=True, indent=2)+'\n')
print(json.dumps({key: value for key, value in plan.items() if key != 'files'}, sort_keys=True))
