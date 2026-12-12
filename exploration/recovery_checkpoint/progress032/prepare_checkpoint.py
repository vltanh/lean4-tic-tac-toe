#!/usr/bin/env python3
"""Freeze the completed second123 result and exact new partial ingredients."""
from pathlib import Path
import hashlib
import json
import subprocess

ROOT=Path(__file__).resolve().parents[3]
HERE=Path(__file__).resolve().parent
BASE='d3abb4e1eadc866c181de9524d9e1a3115f7d8d2'
PREFIX='exploration/recovered_second_frontier001/'


def metadata(name):
    raw=(ROOT/name).read_bytes()
    return {'bytes':len(raw),'sha256':hashlib.sha256(raw).hexdigest(),
            'git_blob':hashlib.sha1(b'blob '+str(len(raw)).encode()+b'\0'+raw).hexdigest()}


def read(name):return json.loads((ROOT/name).read_text())


def save(name,value):
    (HERE/name).write_text(json.dumps(value,indent=2,sort_keys=True)+'\n')


assert subprocess.check_output(['git','rev-parse','HEAD'],cwd=ROOT,text=True).strip()==BASE
paths=set()
def include_pins(pins):
    for name,pin in pins.items():
        if set(pin)!={'bytes','sha256'}:
            assert '/' not in name and isinstance(pin,dict)
            include_pins(pin)
            continue
        actual=metadata(name)
        assert {'bytes':actual['bytes'],'sha256':actual['sha256']}==pin,('Changed pinned file',name)
        paths.add(name)

outer=PREFIX+'root_opening123/verified.json'
receipt=read(outer)
assert receipt['complete_second_position'] is True and receipt['unresolved']==[]
assert receipt['root_X2']==[1,123] and receipt['root_O2']==[31,62]
assert receipt['fresh_fixture_subprocesses']==10 and len(receipt['fullplays'])==10
assert receipt['complete_first_position_claimed'] is False and receipt['empty_board_claimed'] is False
include_pins(receipt['proof_inputs']);paths.add(outer)
default=read('exploration/recovery_checkpoint/progress032/default_constructor.json')
assert default['default_Family_and_pin_check_passed'] is True
assert default['receipt']=={k:v for k,v in metadata(outer).items() if k!='git_blob'}
paths.add('exploration/recovery_checkpoint/progress032/default_constructor.json')

releases=[
    'b30/adversarial/normal/complete_delivery001.json',
    'b30/winning_attack/early33_endpoint/release.json',
    'b30/winning_attack/early33_intercepted4/release.json',
    'b30/winning_attack/early33_midpoint/release.json',
    'b30/adversarial/early91/source_proof/compact_release001.json',
    'b30/components/collision/source_proof/release_both43_81.json',
]
for suffix in releases:
    name=PREFIX+suffix;report=read(name);paths.add(name)
    include_pins(report['files'])
    for key in ('proof_inputs','transitive_proof_inputs','source_contract_inputs'):
        if key in report:include_pins(report[key])
    for file in report['files']:
        if file.endswith('/verified.json'):
            r=read(file)
            if 'proof_inputs' in r:include_pins(r['proof_inputs'])

for suffix in (
    'adversarial/next_inventory001/post_o3_retiming001.py',
    'adversarial/next_inventory001/post_o3_retiming001.json',
    'adversarial/next_inventory001/post_o4_retiming001.py',
    'adversarial/next_inventory001/post_o4_retiming001.json',
    'winning_attack/reviews/b30_double_readonly.json',
    'winning_attack/reviews/b30_normal_runtime_readonly.json',
    'winning_attack/reviews/next_b30_b34_prior_thirds.json',
    'b30/root_early0/census.py','b30/root_early0/census.json',
    'b30/root_early0/reduction.py','b30/root_early0/reduction.json',
    'b30/root_early0/reuse.py','b30/root_early0/reuse.json',
    'b30/adversarial/reviews/early0_reduction_readonly001.json',
):paths.add(PREFIX+suffix)
for name in ('checkpoint_plan.json','checkpoint_uploaded.json','checkpoint_result.json'):
    paths.add('exploration/recovery_checkpoint/progress031/'+name)
paths.add('exploration/recovery_checkpoint/progress032/prepare_checkpoint.py')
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
      'whole_second123_complete':True,'b30_complete':False,'empty_board_solved':False,
      'scope':'Complete ordinary X2={1,123}, O2={31,62} composition; complete b30 normal and eight small sources; conditional early0 and retiming geometry.'}
save('checkpoint_plan.json',plan)
save('checkpoint_uploaded.json',{name:pin['git_blob'] for name,pin in files.items() if pin['git_blob'] in objects})
print(json.dumps({k:v for k,v in plan.items() if k!='files'},sort_keys=True))
