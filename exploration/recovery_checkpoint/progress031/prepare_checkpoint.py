#!/usr/bin/env python3
"""Preserve reviewed publication tooling and explicitly conditional next work."""
from pathlib import Path
import hashlib
import json
import subprocess

ROOT=Path(__file__).resolve().parents[3]
HERE=Path(__file__).resolve().parent
BASE='04b07952dc8ef51ef01e58d2835fb361854975b4'
PREFIX='exploration/recovered_second_frontier001/'


def metadata(name):
    b=(ROOT/name).read_bytes()
    return {'bytes':len(b),'sha256':hashlib.sha256(b).hexdigest(),
            'git_blob':hashlib.sha1(b'blob '+str(len(b)).encode()+b'\0'+b).hexdigest()}


def save(name,value):
    (HERE/name).write_text(json.dumps(value,indent=2,sort_keys=True)+'\n')


assert subprocess.check_output(['git','rev-parse','HEAD'],cwd=ROOT,text=True).strip()==BASE
paths=[]
for name in ('gates.py','recover_canonical.py','make_public_release.py','ci.py',
             'gate_manifest.json','gate_plan.json','preflight001.json','README.md','helper_release001.json'):
    paths.append('exploration/recovery_checkpoint/second123_canonical/'+name)
for name in ('__init__.py','domains.py','source.py','verify.py','geometry.json','README.md'):
    paths.append(PREFIX+'winning_attack/inventory_closure001/'+name)
for name in ('geometry.py','geometry.json','parameterized.py','parameterized.json','recovery_helper_readonly.json'):
    paths.append(PREFIX+'adversarial/next_inventory001/'+name)
for name in ('early124_runtime_readonly.json','early124_runtime_geometry.py',
             'early124_runtime_geometry.json','second123_canonical_ci_readonly.json'):
    paths.append(PREFIX+'winning_attack/reviews/'+name)
for name in ('checkpoint_plan.json','checkpoint_uploaded.json','checkpoint_result.json'):
    paths.append('exploration/recovery_checkpoint/progress030/'+name)
paths += ['exploration/recovery_checkpoint/progress031/render_docs.py',
          'exploration/recovery_checkpoint/progress031/prepare_checkpoint.py']
base={}
for row in subprocess.check_output(['git','ls-tree','-r','-z',BASE],cwd=ROOT).split(b'\0'):
    if row:
        header,path=row.split(b'\t',1)
        base[path.decode()]=header.split()[2].decode()
files={name:metadata(name) for name in sorted(set(paths)) if metadata(name)['git_blob']!=base.get(name)}
objects={line.split()[0] for line in subprocess.check_output(['git','rev-list','--objects',BASE],cwd=ROOT,text=True).splitlines()}
plan={'repository_full_name':'vltanh/lean4-tic-tac-toe',
      'branch_name':'research/five-cube-recovery-checkpoint',
      'base_sha':BASE,'base_tree_sha':subprocess.check_output(['git','rev-parse',BASE+'^{tree}'],cwd=ROOT,text=True).strip(),
      'files':files,'changed_file_count':len(files),'total_bytes':sum(v['bytes'] for v in files.values()),
      'whole_second123_complete':False,'inventory_closure_complete':False,'empty_board_solved':False,
      'scope':'Reviewed canonical tooling, conditional inventory/frontier geometry and unexecuted publication documentation renderer.'}
save('checkpoint_plan.json',plan)
save('checkpoint_uploaded.json',{name:pin['git_blob'] for name,pin in files.items() if pin['git_blob'] in objects})
print(json.dumps({k:v for k,v in plan.items() if k!='files'},sort_keys=True))
