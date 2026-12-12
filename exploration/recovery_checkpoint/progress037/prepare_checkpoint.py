#!/usr/bin/env python3
"""Preserve all completed early0 sources and the first generic-left experiment."""
from pathlib import Path
import hashlib
import json
import subprocess

ROOT = Path(__file__).resolve().parents[3]
HERE = Path(__file__).resolve().parent
BASE = '9674b8935ef3a6e12714734d94905979381b793d'
P = 'exploration/recovered_second_frontier001/'


def read(name):
    return json.loads((ROOT / name).read_text())


def meta(name):
    raw = (ROOT / name).read_bytes()
    return {'bytes': len(raw), 'sha256': hashlib.sha256(raw).hexdigest(),
            'git_blob': hashlib.sha1(b'blob ' + str(len(raw)).encode() + b'\0' + raw).hexdigest()}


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
releases = [P + name for name in (
    'b30/root_early0/h7_preemptive/source_proof/complete/early91_owned93/release.json',
    'b30/root_early0/h7_preemptive/source_proof/complete/early33_owned93/release.json',
    'b30/winning_attack/early0_small001/complete_first9_release.json',
    'b30/adversarial/universal_left_assessment001/release002.json')]
for name in releases:
    record = read(name)
    paths.add(name)
    include(record['files'])
    for key in ('proof_inputs', 'transitive_proof_inputs', 'source_contract_inputs'):
        if key in record:
            include(record[key])
    for name in record['files']:
        if name.endswith('/verified.json') and 'proof_inputs' in read(name):
            include(read(name)['proof_inputs'])
aggregate = 'exploration/recovery_checkpoint/progress037/complete13_sources.json'
paths.add(aggregate)
record = read(aggregate)
assert record['all_13_sources_complete'] is True
include(record['proof_inputs'])
for name in (
    'b30/root_early0/h7_preemptive/root_early33_573001/round001/candidate.json',
    'b30/winning_attack/early0_small001/both91_complete_release001/bundle.json',
    'components/parameterized_second001/reviews/b30_early91_owned93_binding_readonly.json',
    'components/parameterized_second001/reviews/owned93_binding_scan001.py',
    'components/parameterized_second001/reviews/b30_early0_medium_repairs_readonly.json',
    'components/parameterized_second001/reviews/b30_early0_ranked_repairs_readonly.json'):
    paths.add(P + name)
for name in ('prepare_pool.py', 'pool001.json', 'build_probe001.py', 'candidate_rows.hpp',
             'candidate_union.cpp', 'probe_build001.json', 'union_probe001.json',
             'build_tail_census001.py', 'candidate_tail_union.cpp', 'tail_census_build001.json'):
    paths.add(P + 'root_global_left001/' + name)
for name in ('checkpoint_plan.json', 'checkpoint_uploaded.json', 'checkpoint_result.json', 'freeze_owned93.py'):
    paths.add('exploration/recovery_checkpoint/progress036/' + name)
for name in ('prepare_checkpoint.py', 'collect_sources.py'):
    paths.add('exploration/recovery_checkpoint/progress037/' + name)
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
        'base_tree_sha': subprocess.check_output(['git', 'rev-parse', BASE + '^{tree}'], cwd=ROOT, text=True).strip(),
        'files': files, 'changed_file_count': len(files),
        'total_bytes': sum(pin['bytes'] for pin in files.values()),
        'completed_early0_pure_families': 13, 'pure_source_roots': 526693,
        'ordinary_early0_controller_still_requires_complete_gate': True,
        'whole_second30_claimed': False, 'empty_board_solved': False,
        'generic_left_experiment': {'candidate_only': True, 'complete_source': False,
                                    'matched': 153443608, 'unresolved': 31358},
        'scope': 'All13 early0 pure sources cold-complete,128 finite parents/14208 leaves; exact binding reviews; independent generic-left geometry and candidate mask-union census.'}
for name, value in (('checkpoint_plan.json', plan),
                    ('checkpoint_uploaded.json', {name: pin['git_blob'] for name, pin in files.items()
                                                 if pin['git_blob'] in objects})):
    with (HERE / name).open('x') as stream:
        stream.write(json.dumps(value, sort_keys=True, indent=2) + '\n')
print(json.dumps({key: value for key, value in plan.items() if key != 'files'}, sort_keys=True))
