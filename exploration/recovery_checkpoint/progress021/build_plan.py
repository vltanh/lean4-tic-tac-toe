"""Exact frozen research delta; no index mutation or active-output discovery."""
from pathlib import Path
import hashlib
import json
import subprocess

ROOT=Path(__file__).resolve().parents[3]
HERE=Path(__file__).resolve().parent
BASE='a59c5559eed84e81971705e581189335210c362e'
TREE='941f672a344ab40e80f512815f7ac1f72f71810b'
PUBLIC='f7232aa80ceda17f7f09c7cc878d995440cc6618'
PREFIX='exploration/recovered_third_1_91_120/'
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

def release(name):
    add(name)
    raw=json.loads((ROOT/name).read_text())
    for n,pin in raw['files'].items():add(n,pin)

assert subprocess.check_output(['git','rev-parse','HEAD'],cwd=ROOT,text=True).strip()==BASE
release(PREFIX+'normal31_main/recovery005/checkpoint_manifest.json')
for name in ('verified.json','performance.json'):
    add(PREFIX+'opening_lifts/'+name)
for name in ('census.py','census.json'):
    add('exploration/recovered_second_frontier001/'+name)
for number,names in {
    'progress020':('checkpoint_plan.json','checkpoint_uploaded.json','checkpoint_result.json'),
    'progress021':('STATUS.md','build_plan.py','canonical_opening_relocation.json','canonical_early0_relocation.json'),
}.items():
    for name in names:add('exploration/recovery_checkpoint/'+number+'/'+name)

base={}
for raw in subprocess.check_output(['git','ls-tree','-rz',BASE],cwd=ROOT).split(b'\0'):
    if raw:
        head,name=raw.split(b'\t',1);mode,kind,sha=head.decode().split();assert kind=='blob';base[name.decode()]=sha
reachable={line.split()[0] for line in subprocess.check_output(
    ['git','rev-list','--objects',BASE,PUBLIC],cwd=ROOT,text=True).splitlines()}
files={name:{**m,'reachable_remote_blob':m['git_blob']in reachable}
       for name,m in sorted(selected.items()) if base.get(name)!=m['git_blob']}
for name in selected:
    if not (name.endswith('/verified.json') or name.endswith('_verified.json')):continue
    raw=json.loads((ROOT/name).read_text())
    for n,pin in raw.get('proof_inputs',{}).items():
        current=meta(ROOT/n);assert all(current[k]==pin[k] for k in ('bytes','sha256')),(name,n)
        assert n in selected or base.get(n)==current['git_blob'],(name,n)
plan={'repository_full_name':'vltanh/lean4-tic-tac-toe','branch_name':'research/five-cube-recovery-checkpoint',
      'base_sha':BASE,'base_tree_sha':TREE,'empty_board_solved':False,'whole_third_complete':True,
      'whole_second_complete':False,'selected_file_count':len(selected),'changed_file_count':len(files),
      'total_bytes':sum(m['bytes'] for m in files.values()),'files':files}
(HERE/'checkpoint_plan.json').write_text(json.dumps(plan,indent=2,sort_keys=True)+'\n')
print(json.dumps({k:v for k,v in plan.items() if k!='files'}))
