#!/usr/bin/env python3
"""Preserve the recovered complete sources, candidates and canonical replay state."""
from pathlib import Path
import hashlib
import json
import subprocess

ROOT = Path(__file__).resolve().parents[3]
HERE = Path(__file__).resolve().parent
BASE = 'ebfd27e65ae6e3842dd86b9d6a917791dd17d4b6'
P = 'exploration/recovered_second_frontier001/'


def meta(name):
    path = (ROOT / name).resolve()
    assert path.is_relative_to(ROOT)
    raw = path.read_bytes()
    return {'bytes': len(raw), 'sha256': hashlib.sha256(raw).hexdigest(),
            'git_blob': hashlib.sha1(b'blob ' + str(len(raw)).encode() + b'\0' + raw).hexdigest()}


def read(name):
    return json.loads((ROOT / name).read_text())


paths = set()


def include(pins):
    assert isinstance(pins, dict)
    for name, pin in pins.items():
        actual = meta(name)
        assert {'bytes', 'sha256'} <= pin.keys()
        for key in ('bytes', 'sha256', 'git_blob'):
            if key in pin:
                assert actual[key] == pin[key], ('Changed frozen input', name, key)
        paths.add(name)


assert subprocess.check_output(['git', 'rev-parse', 'HEAD'], cwd=ROOT, text=True).strip() == BASE
releases = [P + name for name in (
    'b30/root_early0/h7_preemptive/source_proof/complete/main60/release.json',
    'b30/root_early0/h7_preemptive/root_main_tail001/complete001/release.json',
    'b30/adversarial/early0_owned93_2848/complete001/release.json',
    'b30/winning_attack/early0_small001/complete_first8_release.json',
    'b30/root_second94/code_release001.json',
    'winning_attack/inventory_closure001/release.json')]
for name in releases:
    record = read(name)
    paths.add(name)
    include(record['files'])
    for key in ('proof_inputs', 'transitive_proof_inputs', 'source_contract_inputs'):
        if key in record:
            include(record[key])
    for name in record['files']:
        if name.endswith('/verified.json'):
            receipt = read(name)
            if 'proof_inputs' in receipt:
                include(receipt['proof_inputs'])

extra = (
    'b30/adversarial/early0_recovery/complete_resume001/recovery.json',
    'b30/adversarial/early0_recovery/complete_resume001/manifest.json',
    'b30/winning_attack/early0_small001/recovery_after_reconnect001/bundle.json',
    'b30/winning_attack/early0_small001/recovery_after_reconnect001/manifest.json',
    'b30/winning_attack/early0_small001/complete_first7_release.json',
    'b30/root_early0/h7_preemptive/root_main_tail001/direct.py',
    'b30/root_early0/h7_preemptive/root_main_tail001/candidate001.json',
    'winning_attack/inventory_public001/supplement.py',
    'winning_attack/inventory_public001/research_timing001.json',
    'winning_attack/inventory_public001/research_completed_recovery001.json',
    'components/parameterized_second001/reviews/inventory_public_supplement_readonly.json',
    'root_global_residual001/isomorphism.py',
    'root_global_residual001/result001.json')
paths.update(P + name for name in extra)

# These originals and finite children are an exact complete candidate domain.
# The interrupted full gate is restarted separately; no completed receipt is
# manufactured or inferred from the candidate coverage.
candidate = P + 'b30/root_early0/h7_preemptive/source_proof/complete/early91_owned93/'
for name in ('source.json', 'source.coverage', 'late.json', 'provenance.json'):
    paths.add(candidate + name)
repair = P + 'b30/root_early0/h7_preemptive/root_owned93_repairs001/'
for name in ('finish_small001.py', 'admit_peer001.py', 'small_candidate001.json',
             'peer_candidate001.json', 'merged001/report.json', 'merged001/manifest.json'):
    paths.add(repair + name)

for name in ('checkpoint_plan.json', 'checkpoint_uploaded.json', 'checkpoint_result.json'):
    paths.add('exploration/recovery_checkpoint/progress035/' + name)
paths.add('exploration/recovery_checkpoint/progress034/pr_interim.md')
for name in ('prepare_checkpoint.py', 'save_canonical001.py', 'wait_second30.py',
             'canonical31_snapshot001.json', 'canonical31_snapshot001.tar.gz'):
    paths.add(str((HERE / name).relative_to(ROOT)))

snapshot = read(str((HERE / 'canonical31_snapshot001.json').relative_to(ROOT)))
assert snapshot['completed_gate_count'] == 31 and not snapshot['final_second123_gate_complete']
include({snapshot['archive']['path']: snapshot['archive']})
base = {}
for row in subprocess.check_output(['git', 'ls-tree', '-r', '-z', BASE], cwd=ROOT).split(b'\0'):
    if row:
        header, name = row.split(b'\t', 1)
        base[name.decode()] = header.split()[2].decode()
files = {name: meta(name) for name in sorted(paths) if meta(name)['git_blob'] != base.get(name)}
objects = {line.split()[0] for line in subprocess.check_output(
    ['git', 'rev-list', '--objects', BASE], cwd=ROOT, text=True).splitlines()}
plan = {'repository_full_name': 'vltanh/lean4-tic-tac-toe',
        'branch_name': 'research/five-cube-recovery-checkpoint',
        'base_sha': BASE,
        'base_tree_sha': subprocess.check_output(['git', 'rev-parse', BASE + '^{tree}'], cwd=ROOT, text=True).strip(),
        'files': files, 'changed_file_count': len(files),
        'total_bytes': sum(pin['bytes'] for pin in files.values()),
        'canonical_second123_completed_gates': 31,
        'canonical_second123_final_gate_complete': False,
        'completed_early0_pure_families': 10,
        'early91_owned93_complete_candidate_only': True,
        'whole_early0_complete': False, 'whole_second30_complete': False,
        'empty_board_solved': False,
        'scope': 'Complete main60 and two medium sources; exact recovery archives; reviewed second94 adapter; completed research inventory; resumable31-gate canonical snapshot; full-domain owned93 candidates.'}
for name, value in (('checkpoint_plan.json', plan),
                    ('checkpoint_uploaded.json', {name: pin['git_blob'] for name, pin in files.items()
                                                 if pin['git_blob'] in objects})):
    with (HERE / name).open('x') as stream:
        stream.write(json.dumps(value, sort_keys=True, indent=2) + '\n')
print(json.dumps({k: v for k, v in plan.items() if k != 'files'}, sort_keys=True))
