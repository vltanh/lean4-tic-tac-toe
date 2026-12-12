#!/usr/bin/env python3
"""Preserve completed early0 sources and reviewed conditional compositions."""
from pathlib import Path
import hashlib
import json
import subprocess
ROOT=Path(__file__).resolve().parents[3]
HERE=Path(__file__).resolve().parent
BASE='1aa503c1cda90ee8a3bc55c2dafe44e87a72d172'
P='exploration/recovered_second_frontier001/'
def meta(name):
    path=(ROOT/name).resolve();assert path.is_relative_to(ROOT)
    raw=path.read_bytes()
    return {'bytes':len(raw),'sha256':hashlib.sha256(raw).hexdigest(),
            'git_blob':hashlib.sha1(b'blob '+str(len(raw)).encode()+b'\0'+raw).hexdigest()}
def read(name):return json.loads((ROOT/name).read_text())
def save(name,value):(HERE/name).write_text(json.dumps(value,sort_keys=True,indent=2)+'\n')
assert subprocess.check_output(['git','rev-parse','HEAD'],cwd=ROOT,text=True).strip()==BASE
paths=set()
def include(pins):
    assert isinstance(pins,dict)
    for name,pin in pins.items():
        actual=meta(name)
        for key in ('bytes','sha256','git_blob'):
            if key in pin:assert actual[key]==pin[key],('Changed frozen input',name,key)
        assert {'bytes','sha256'}<=pin.keys();paths.add(name)
releases=[P+name for name in (
 'b30/winning_attack/early0_small001/complete_first6_release.json',
 'b30/adversarial/early0_large_forced001/main60_complete001/release.json',
 'b30/root_early0/h7_preemptive/root_quiet_repairs001/complete001/release.json',
 'b30/root_early0/h7_preemptive/source_proof/complete/early33_93/release.json',
 'b30/root_early0/controller_proof/code_release001.json')]
for name in releases:
    r=read(name);paths.add(name);include(r['files'])
    for key in ('proof_inputs','transitive_proof_inputs','source_contract_inputs'):
        if key in r:include(r[key])
    for file in r['files']:
        if file.endswith('/verified.json'):
            receipt=read(file)
            if 'proof_inputs' in receipt:include(receipt['proof_inputs'])
outer=P+'b30/root_opening30/'
for name in ('__init__.py','domains.py','strategy.py','geometry_check.cpp','verify.py','README.md',
             'conditional_geometry.json','inventory_conditional.py','inventory_conditional.json',
             'inventory_projection002.py','inventory_projection002.json'):
    paths.add(outer+name)
for report in ('conditional_geometry.json','inventory_conditional.json','inventory_projection002.json'):
    include(read(outer+report)['proof_inputs'])
review=P+'b30/adversarial/reviews/b30_outer_readonly001.json';paths.add(review)
r=read(review)
for key in ('proof_inputs','inputs'):
    if key in r:include(r[key])
for name in ('prepare.py','run.py','merge001.py'):
    paths.add(P+'b30/root_early0/h7_preemptive/root_quiet_repairs001/'+name)
for name in ('checkpoint_plan.json','checkpoint_uploaded.json','checkpoint_result.json'):
    paths.add('exploration/recovery_checkpoint/progress033/'+name)
paths.add('exploration/recovery_checkpoint/progress034/prepare_publication.py')
paths.add('exploration/recovery_checkpoint/progress035/prepare_checkpoint.py')
base={}
for row in subprocess.check_output(['git','ls-tree','-r','-z',BASE],cwd=ROOT).split(b'\0'):
    if row:
        header,path=row.split(b'\t',1);base[path.decode()]=header.split()[2].decode()
files={name:meta(name) for name in sorted(paths) if meta(name)['git_blob']!=base.get(name)}
objects={line.split()[0] for line in subprocess.check_output(['git','rev-list','--objects',BASE],cwd=ROOT,text=True).splitlines()}
plan={'repository_full_name':'vltanh/lean4-tic-tac-toe','branch_name':'research/five-cube-recovery-checkpoint',
      'base_sha':BASE,'base_tree_sha':subprocess.check_output(['git','rev-parse',BASE+'^{tree}'],cwd=ROOT,text=True).strip(),
      'files':files,'changed_file_count':len(files),'total_bytes':sum(pin['bytes'] for pin in files.values()),
      'completed_early0_pure_families_in_this_snapshot':7,'whole_early0_complete':False,
      'whole_second30_complete':False,'empty_board_solved':False,
      'scope':'Six compact early0 sources and complete early33_93; cold direct quiet repairs and forced main60 books; reviewed conditional early0/second30 controllers and future inventory projection.'}
assert not (HERE/'checkpoint_plan.json').exists()
save('checkpoint_plan.json',plan)
save('checkpoint_uploaded.json',{name:pin['git_blob'] for name,pin in files.items() if pin['git_blob'] in objects})
print(json.dumps({k:v for k,v in plan.items() if k!='files'},sort_keys=True))
