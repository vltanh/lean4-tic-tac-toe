#!/usr/bin/env python3
"""Preserve completed b30 ingredients, inventory closure and reviewed migration."""
from pathlib import Path
import hashlib
import json
import subprocess

ROOT=Path(__file__).resolve().parents[3]
HERE=Path(__file__).resolve().parent
BASE='b3cc05aa04e384885266dacb7aad77c8d9f17256'
PREFIX='exploration/recovered_second_frontier001/'


def metadata(name):
    path=(ROOT/name).resolve();assert path.is_relative_to(ROOT)
    raw=path.read_bytes()
    return {'bytes':len(raw),'sha256':hashlib.sha256(raw).hexdigest(),
            'git_blob':hashlib.sha1(b'blob '+str(len(raw)).encode()+b'\0'+raw).hexdigest()}


def read(name):return json.loads((ROOT/name).read_text())


def save(name,value):
    (HERE/name).write_text(json.dumps(value,indent=2,sort_keys=True)+'\n')


assert subprocess.check_output(['git','rev-parse','HEAD'],cwd=ROOT,text=True).strip()==BASE
paths=set()
def include_pins(pins):
    assert isinstance(pins,dict)
    for name,pin in pins.items():
        assert isinstance(pin,dict)
        if not {'bytes','sha256'}<=pin.keys():
            assert '/' not in name
            include_pins(pin);continue
        actual=metadata(name)
        assert actual['bytes']==pin['bytes'] and actual['sha256']==pin['sha256'],('Changed input',name)
        if 'git_blob' in pin:assert actual['git_blob']==pin['git_blob']
        paths.add(name)

releases=[PREFIX+name for name in (
    'b30/winning_attack/early33_complete001/manifest.json',
    'b30/adversarial/early91/complete_delivery001.json',
    'b30/adversarial/normal_prefix/release.json',
    'b30/adversarial/prior124/release.json',
    'b30/components/collision/release001.json',
    'b30/root_early0/h7_preemptive/source_proof/code_release001.json',
    'b30/root_early0/h7_preemptive/ordinary_union/release.json',
    'b30/adversarial/early0_large_forced001/early33_93_complete001/release.json',
)]
releases.append('exploration/recovery_checkpoint/second123_canonical/geometry_migration_release001.json')
for name in releases:
    report=read(name);paths.add(name);include_pins(report['files'])
    for key in ('proof_inputs','transitive_proof_inputs','source_contract_inputs'):
        if key in report:include_pins(report[key])
    for file in report['files']:
        if file.endswith('/verified.json'):
            r=read(file)
            if 'proof_inputs' in r:include_pins(r['proof_inputs'])

inventory=PREFIX+'winning_attack/inventory_closure001/verified.json'
r=read(inventory)
assert r['complete_inventory_union'] is True and r['thirds']==654 and r['new_thirds']==109
assert r['known_second_choices']==[0,4,37,57,67,87,120,121,123,124]
include_pins(r['proof_inputs']);paths.add(inventory)

for name in (
 'b30/root_early0/h7_preemptive/domains.py',
 'b30/root_early0/h7_preemptive/reduction.py',
 'b30/root_early0/h7_preemptive/reduction.json',
 'b30/root_early0/h7_preemptive/copied_inputs.json',
 'b30/root_early0/h7_preemptive/candidate/common.py',
 'b30/root_early0/h7_preemptive/candidate/marking.py',
 'b30/root_early0/h7_preemptive/candidate/coverage.cpp',
 'b30/root_early0/h7_preemptive/candidate/worker_v2.py',
 'b30/root_early0/h7_preemptive/candidate/engine/engine.py',
 'b30/root_early0/h7_preemptive/candidate/engine/native_finder.cpp',
 'b30/adversarial/reviews/early0_preemptive_readonly001.json',
 'b30/adversarial/reviews/early0_source_proof_readonly001.json',
 'b30/adversarial/reviews/uniform_router_check001.py',
 'b30/adversarial/reviews/uniform_router_readonly001.json',
 'components/parameterized_second001/reviews/b30_early0_ordinary_union_readonly.json',
):paths.add(PREFIX+name)
paths.add('exploration/recovery_checkpoint/second123_canonical/sealed001.json')
for name in ('checkpoint_plan.json','checkpoint_uploaded.json','checkpoint_result.json'):
    paths.add('exploration/recovery_checkpoint/progress032/'+name)
paths.add('exploration/recovery_checkpoint/progress033/prepare_checkpoint.py')

base={}
for row in subprocess.check_output(['git','ls-tree','-r','-z',BASE],cwd=ROOT).split(b'\0'):
    if row:
        header,path=row.split(b'\t',1);base[path.decode()]=header.split()[2].decode()
files={name:metadata(name) for name in sorted(paths) if metadata(name)['git_blob']!=base.get(name)}
objects={line.split()[0] for line in subprocess.check_output(['git','rev-list','--objects',BASE],cwd=ROOT,text=True).splitlines()}
plan={'repository_full_name':'vltanh/lean4-tic-tac-toe',
      'branch_name':'research/five-cube-recovery-checkpoint','base_sha':BASE,
      'base_tree_sha':subprocess.check_output(['git','rev-parse',BASE+'^{tree}'],cwd=ROOT,text=True).strip(),
      'files':files,'changed_file_count':len(files),'total_bytes':sum(v['bytes'] for v in files.values()),
      'inventory_654_complete':True,'canonical_second123_replay_complete':False,
      'whole_b30_complete':False,'early0_complete':False,'empty_board_solved':False,
      'scope':'Completed654-third inventory; complete b30 normal prefix, early33, early91, collision and alternate prior124; complete early0 inner union; reviewed canonical path migration; conditional early0 source framework and geometry.'}
save('checkpoint_plan.json',plan)
save('checkpoint_uploaded.json',{name:pin['git_blob'] for name,pin in files.items() if pin['git_blob'] in objects})
print(json.dumps({k:v for k,v in plan.items() if k!='files'},sort_keys=True))
