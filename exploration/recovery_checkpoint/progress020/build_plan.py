"""Exact checkpoint whitelist; no index changes or active-output discovery."""
from pathlib import Path
import hashlib
import json
import subprocess

ROOT=Path(__file__).resolve().parents[3]
HERE=Path(__file__).resolve().parent
BASE='b3235f69dbb52980ada0d676a7147573210c5155'
TREE='6035d711ed07541ab97d16eb466d85c34d6728fe'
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
for name in (
    'normal31_main/recovery004/checkpoint_manifest.json',
    'root_pivot24_forced/actual100_tail_books/checkpoints/complete_candidate001.json',
    'peer_pivot24_owned124/controller_proof/release.json',
    'normal31_main/source_proof/release.json',
    'root_pivot24_forced/source_proof/complete/early0/release.json',
):release(PREFIX+name)
add(PREFIX+'peer_pivot24_owned124/controller_proof/guard_release.json')
reviewed=PREFIX+'peer_pivot24_owned124/controller_proof/reviewed_release.json'
add(reviewed)
review=json.loads((ROOT/reviewed).read_text())
add(review['frozen_proof_release']['path'],review['frozen_proof_release'])
for name,pin in review['read_only_audits'].items():add(name,pin)
add(PREFIX+'peer_pivot24_owned124/controller_proof/reviews/second120_readonly.json')
for name in (
    '__init__.py','domains.py','geometry.json','strategy.py','verify.py','README.md',
    'old_fourths.py','old_fourths_verify.py','old_fourths.md','old_fourths_geometry.json',
    'second.py','second_verify.py','second.md','second_geometry.json',
    'reviews/third_router_readonly.json','reviews/third_router_readonly_v2.json',
    'reviews/old_fourths_default.json',
):add(PREFIX+'opening_lifts/'+name)
for name in ('old_fourths_verified.json','old_fourths_performance.json'):
    p=ROOT/PREFIX/'opening_lifts'/name
    if p.is_file():add(str(p.relative_to(ROOT)))
for name in ('probe.py','probe001.json','lift.py','finite001.json'):
    add(PREFIX+'root_both43_81_literal/'+name)
for name in ('shadow_books.py','fill_tails.py','export.py','complete_candidates001.json',
             'shadows001/report.json','tails001/report.json'):
    add(PREFIX+'root_early100_forced/'+name)
add(PREFIX+'peer_pivot24_early0/early100_ordinary/root_forced_tasks.json')
for number,names in {
    'progress018':('public_ci_final.json','pr_body_final.md'),
    'progress019':('checkpoint_plan.json','checkpoint_uploaded.json','checkpoint_result.json'),
    'progress020':('STATUS.md','build_plan.py'),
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
      'base_sha':BASE,'base_tree_sha':TREE,'empty_board_solved':False,'whole_third_complete':False,
      'selected_file_count':len(selected),'changed_file_count':len(files),
      'total_bytes':sum(m['bytes'] for m in files.values()),'files':files}
(HERE/'checkpoint_plan.json').write_text(json.dumps(plan,indent=2,sort_keys=True)+'\n')
print(json.dumps({k:v for k,v in plan.items() if k!='files'}))
