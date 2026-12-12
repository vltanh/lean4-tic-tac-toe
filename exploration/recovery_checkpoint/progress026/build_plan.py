"""Exact frozen checkpoint; active candidate outputs are never discovered."""
from pathlib import Path
import hashlib
import json
import subprocess

ROOT=Path(__file__).resolve().parents[3]
HERE=Path(__file__).resolve().parent
BASE='b0c69ec64d0b2f520dd5dc46602696de5f301496'
TREE='8223b76a10ad783becf46c8df9c6b14ebc8b3ba3'
PUBLIC='f7232aa80ceda17f7f09c7cc878d995440cc6618'
selected={}

def meta(path):
    raw=path.read_bytes()
    return {'bytes':len(raw),'sha256':hashlib.sha256(raw).hexdigest(),
            'git_blob':hashlib.sha1(b'blob '+str(len(raw)).encode()+b'\0'+raw).hexdigest()}

def add(name,pin=None):
    path=(ROOT/name).resolve();assert path.is_relative_to(ROOT) and path.is_file(),name
    value=meta(path)
    if pin is not None:assert all(value[k]==pin[k] for k in ('bytes','sha256')),name
    selected[str(path.relative_to(ROOT))]=value

assert subprocess.check_output(['git','rev-parse','HEAD'],cwd=ROOT,text=True).strip()==BASE
prefix='exploration/recovered_second_frontier001/adversarial/early124_inner_reuse/'
release=json.loads((ROOT/prefix/'release.json').read_text());add(prefix+'release.json')
for name,pin in release['files'].items():add(prefix+name,pin)
small='exploration/recovered_second_frontier001/winning_attack/offline_recovery001/proof_small/complete/double123/'
double=json.loads((ROOT/small/'release.json').read_text());add(small+'release.json')
for name,pin in double['files'].items():add(name,pin)
for path in (
 'exploration/recovery_checkpoint/progress024/recover_canonical.py',
 'exploration/recovery_checkpoint/progress024/gate_plan.json',
 'exploration/recovery_checkpoint/progress024/README.md',
 'exploration/recovery_checkpoint/progress024/reviews/small_recovery_readonly.json',
 'exploration/recovery_checkpoint/progress024/reviews/canonical_ci_readonly.json',
 'exploration/recovered_second_frontier001/adversarial/reviews/recover_canonical_readonly.json',
 'exploration/recovery_checkpoint/progress025/update_public_docs.py',
):add(path)
for name in ('STATUS.md','build_plan.py','canonical_ci_files.json','canonical_receipts_partial.json'):
    add('exploration/recovery_checkpoint/progress026/'+name)

base={}
for raw in subprocess.check_output(['git','ls-tree','-rz',BASE],cwd=ROOT).split(b'\0'):
    if raw:
        head,name=raw.split(b'\t',1);mode,kind,sha=head.decode().split();assert kind=='blob';base[name.decode()]=sha
reachable={line.split()[0] for line in subprocess.check_output(
    ['git','rev-list','--objects',BASE,PUBLIC],cwd=ROOT,text=True).splitlines()}
files={name:{**pin,'reachable_remote_blob':pin['git_blob'] in reachable}
       for name,pin in sorted(selected.items()) if base.get(name)!=pin['git_blob']}
for receipt_path in (prefix+'verified.json',small+'verified.json'):
    receipt=json.loads((ROOT/receipt_path).read_text())
    for name,pin in receipt['proof_inputs'].items():
        current=meta(ROOT/name);assert all(current[k]==pin[k] for k in ('bytes','sha256')),name
        assert name in selected or base.get(name)==current['git_blob'],name
plan={'repository_full_name':'vltanh/lean4-tic-tac-toe','branch_name':'research/five-cube-recovery-checkpoint',
      'base_sha':BASE,'base_tree_sha':TREE,'empty_board_solved':False,'whole_second120_124_complete':True,
      'whole_second123_complete':False,'selected_file_count':len(selected),'changed_file_count':len(files),
      'total_bytes':sum(pin['bytes'] for pin in files.values()),'files':files}
(HERE/'checkpoint_plan.json').write_text(json.dumps(plan,indent=2,sort_keys=True)+'\n')
print(json.dumps({k:v for k,v in plan.items() if k!='files'}))
