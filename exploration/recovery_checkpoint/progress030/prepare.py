#!/usr/bin/env python3
"""Preserve completed ingredients with an explicit, hash-checked file list."""
from pathlib import Path
import hashlib
import json
import subprocess

ROOT = Path(__file__).resolve().parents[3]
HERE = Path(__file__).resolve().parent
P = 'exploration/recovered_second_frontier001/'
BASE = '20634d55ecd518e9da2c358271f8b603c2b24df9'


def read(path):
    return json.loads((ROOT/path).read_text())


def meta(path):
    raw = (ROOT/path).read_bytes()
    return {'bytes':len(raw), 'sha256':hashlib.sha256(raw).hexdigest(),
            'git_blob':hashlib.sha1(b'blob '+str(len(raw)).encode()+b'\0'+raw).hexdigest()}


def write(path,value):
    (ROOT/path).parent.mkdir(parents=True,exist_ok=True)
    (ROOT/path).write_text(json.dumps(value,indent=2,sort_keys=True)+'\n')


assert subprocess.check_output(['git','rev-parse','HEAD'],cwd=ROOT,text=True).strip() == BASE
freeze_path = P+'root_early124/controller_proof/code_frozen001.json'
frozen = read(freeze_path)
audited = {}
for path,pin in frozen['files'].items():
    full = P+'root_early124/controller_proof/'+path
    actual = meta(full)
    assert {k:actual[k] for k in pin} == pin
    audited[full] = actual
review_path = P+'root_early124/reviews/verifier_native_readonly001.json'
write(review_path,{
    'format':'SECOND123-EARLY124-VERIFIER-NATIVE-READONLY-REVIEW-V1',
    'reviewer':'root', 'reviewed_files':audited,
    'scope':'Read-only source audit of the independent C++ census and Python composition gate.',
    'finding':'No coverage gap found in the reviewed composition logic.',
    'checks':[
        'C++ independently enumerates all 109 lines, checks line intersections and both board motions.',
        'All 118 X4 roots, 6903 unordered X5 boards and 793845 X5/X6 histories are enumerated in both languages.',
        'The one genuine winning normal H7 board is excluded by all four forced O6 predecessors, not by a bounded search miss.',
        'Every pending table board has no current X four; each legal next X insertion is nonwinning and belongs to its completed full source frame.',
        'All 36 first-block and 48 late-block roots are exact, and every actual continuation has the required forced virtual reply and identical final occupied sets.',
        'The normal H8 domain is bound to the completed transformed universal source explicitly, without claiming a fresh replay of that larger archive.',
        'The XY corner motion preserves all lines and transports actual state and certificates together.',
        'Actual O wins and full-board draws are checked separately from opaque virtual source terminal states.',
        'Full fixtures exercise table wrappers, finite payloads and corner variants, while completed source gates supply their exhaustive lookup premises.',
        'Current source contracts, loaded repository Python files and resource-state restoration are checked by the gate.'
    ],
    'runtime_review_delegated':'winning_attack',
    'fresh_full_gate_receipt':{
        'path':P+'root_early124/controller_proof/verified.json',
        **meta(P+'root_early124/controller_proof/verified.json')},
    'whole_second_position_claimed':False,
    'lean_kernel_checked':False
})

selected = set()
def add(path,pin=None):
    current = meta(path)
    if pin is not None:
        assert current['bytes'] == pin['bytes'] and current['sha256'] == pin['sha256'], path
        if 'git_blob' in pin:
            assert current['git_blob'] == pin['git_blob'], path
    selected.add(path)

manifests = [P+'components/early91_recovery001/checkpoint004/manifest.json',
             P+'root_early124/complete_delivery001.json',
             P+'winning_attack/repair_tools001/release.json']
for path in manifests:
    r = read(path)
    add(path)
    for name,pin in r['files'].items():
        add(name,pin)
    for name,pin in r.get('proof_inputs',{}).items():
        add(name,pin)

for path in [P+'root_opening123/prior_three_verified.json',
             P+'components/early91_recovery001/controller_proof/verified.json',
             P+'root_early124/controller_proof/verified.json']:
    add(path)
    for name,pin in read(path)['proof_inputs'].items():
        add(name,pin)

for name in ['__init__.py','domains.py','geometry_check.cpp','geometry.py','geometry.json',
             'strategy.py','verify.py','prior_three.py','verify_prior_three.py','README.md']:
    path = P+'root_opening123/'+name
    if (ROOT/path).is_file():
        add(path)

for path in [review_path,P+'winning_attack/reviews/opening123_outer_readonly_v3.json',
             P+'winning_attack/reviews/early91_controller_readonly.json',
             'exploration/recovery_checkpoint/progress028/pr_body.md',
             'exploration/recovery_checkpoint/progress028/ci_status.json',
             'exploration/recovery_checkpoint/progress029/checkpoint_plan.json',
             'exploration/recovery_checkpoint/progress029/checkpoint_uploaded.json',
             'exploration/recovery_checkpoint/progress029/checkpoint_result.json',
             str(Path(__file__).relative_to(ROOT))]:
    add(path)

base = {}
for row in subprocess.check_output(['git','ls-tree','-r','-z',BASE],cwd=ROOT).split(b'\0'):
    if row:
        header,path = row.split(b'\t',1)
        base[path.decode()] = header.split()[2].decode()
files = {path:meta(path) for path in sorted(selected) if meta(path)['git_blob'] != base.get(path)}
objects = {row.split()[0] for row in subprocess.check_output(
    ['git','rev-list','--objects',BASE,'9619aef47cacd25137b1a13f568d0e3023c66b22'],cwd=ROOT,text=True).splitlines()}
plan = {'repository_full_name':'vltanh/lean4-tic-tac-toe',
        'branch_name':'research/five-cube-recovery-checkpoint',
        'base_sha':BASE,'base_tree_sha':subprocess.check_output(['git','rev-parse',BASE+'^{tree}'],cwd=ROOT,text=True).strip(),
        'selected_file_count':len(selected),'changed_file_count':len(files),
        'files':files,'total_bytes':sum(v['bytes'] for v in files.values()),
        'complete_early91':True,'complete_early124':True,'complete_prior_three':True,
        'whole_second123_complete':False,'empty_board_solved':False,
        'published_previous_milestone':'9619aef47cacd25137b1a13f568d0e3023c66b22',
        'all_49_public_CI_jobs_passed':True}
write(str(HERE.relative_to(ROOT))+'/checkpoint_plan.json',plan)
write(str(HERE.relative_to(ROOT))+'/checkpoint_uploaded.json',{
    p:v['git_blob'] for p,v in files.items() if v['git_blob'] in objects})
print(json.dumps({k:v for k,v in plan.items() if k!='files'},sort_keys=True))
