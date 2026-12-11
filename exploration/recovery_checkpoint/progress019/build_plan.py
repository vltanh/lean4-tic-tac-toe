"""Create an exact immutable research checkpoint whitelist without staging."""
from pathlib import Path
import hashlib
import json
import subprocess

ROOT = Path(__file__).resolve().parents[3]
HERE = Path(__file__).resolve().parent
BASE = '6fcc970d977053c6e37cc9ea4b3bf9dbb2557674'
BASE_TREE = 'a0b384031fef0e10cc67e41918e05722ca6e8f6f'
PUBLIC = 'f7232aa80ceda17f7f09c7cc878d995440cc6618'
PREFIX = 'exploration/recovered_third_1_91_120/'
selected = {}


def meta(path):
    raw = path.read_bytes()
    return {'bytes': len(raw), 'sha256': hashlib.sha256(raw).hexdigest(),
            'git_blob': hashlib.sha1(b'blob '+str(len(raw)).encode()+b'\0'+raw).hexdigest()}


def add(name, expected=None):
    path = (ROOT/name).resolve()
    assert path.is_relative_to(ROOT) and path.is_file(), name
    value = meta(path)
    if expected is not None:
        assert all(value[k] == expected[k] for k in ('bytes', 'sha256')), name
    selected[str(path.relative_to(ROOT))] = value


def release(name):
    add(name)
    raw = json.loads((ROOT/name).read_text())
    for path, expected in raw['files'].items():
        add(path, expected)


assert subprocess.check_output(['git','rev-parse','HEAD'],cwd=ROOT,text=True).strip() == BASE
assert subprocess.check_output(['git','rev-parse',BASE+'^{tree}'],cwd=ROOT,text=True).strip() == BASE_TREE

for name in (
    'normal31_main/recovery003/checkpoint_manifest.json',
    'peer_pivot24_owned124/source_proof/release.json',
    'root_pivot24_forced/source_proof/complete/owned124/release.json',
    'peer_early0_special100/complete001/release.json',
):
    release(PREFIX+name)

for name in (
    'normal31_main/recovery003/count_addendum.json',
    'peer_pivot24_owned124/source_proof/release_ghost81.json',
    'root_pivot24_forced/source_proof/code_release001.json',
    'root_pivot24_forced/source_proof/geometry_owned124.json',
    'root_pivot24_forced/source_proof/geometry_early0.json',
    'root_pivot24_forced/source_proof/smoke_owned124.json',
    'root_pivot24_forced/source_proof/reviews/pivot24_repairs_readonly.json',
):
    add(PREFIX+name)

forced = PREFIX+'root_pivot24_forced/'
for name in (
    'counter_fill_v2.py', 'literal_pairs.py', 'neighbor_api.cpp',
    'seed_from_pivots.py', 'seed_from_pivots_v2.py', 'early100_fill.py',
    'repair_actual_neighbors.py', 'late_counter_probe.py',
    'late_counter_assessment001.json',
    'ready_inputs001/early_virtual.json', 'ready_inputs001/early_literals.json',
):
    add(forced+name)
for folder in (
    'owned124_seed001','owned_literals001','early0_seed001','early0_seed002',
    'early_literals001','virtual_tail_ready001','virtual_tail_neighbors001',
    'early100_ready001','early100_fill001','early100_fill002',
    'early100_neighbors001','early100_neighbors002','early100_neighbors003','late_counter001',
):
    add(forced+folder+'/report.json')

for name in (
    'exploration/recovered_next_global/owned124_work/reviews/public_opening_audit.json',
    'exploration/recovered_next_global/owned124_lifts/reviews/canonical_relocation_final.json',
    'exploration/recovered_next_global/owned124_lifts/reviews/pivot24_owned_endpoints.json',
    'exploration/recovered_next_global/owned124_lifts/reviews/pivot24_owned_endpoints.py',
):
    add(name)
for number, names in {
    'progress013': ('publication_result.json','publication_plan.json','publication_uploaded.json',
                    'provider_ci_failure.log','tree_audit.json','pr_body.md','public_ci.json'),
    'progress017': ('checkpoint_plan.json','checkpoint_result.json','checkpoint_uploaded.json'),
    'progress018': ('publication_result.json','pr_body.md','ci_snapshot001.json'),
    'progress019': ('STATUS.md','build_plan.py'),
}.items():
    for name in names:
        add('exploration/recovery_checkpoint/'+number+'/'+name)

base_entries = {}
for raw in subprocess.check_output(['git','ls-tree','-rz',BASE],cwd=ROOT).split(b'\0'):
    if not raw: continue
    header,name = raw.split(b'\t',1)
    mode,kind,sha = header.decode().split()
    assert kind == 'blob'
    base_entries[name.decode()] = sha
reachable = {line.split()[0] for line in subprocess.check_output(
    ['git','rev-list','--objects',BASE,PUBLIC],cwd=ROOT,text=True).splitlines()}
files = {name:{**m,'reachable_remote_blob':m['git_blob'] in reachable}
         for name,m in sorted(selected.items()) if base_entries.get(name) != m['git_blob']}

# Every new complete receipt must be recoverable from the selected tree or base.
for name in list(selected):
    if not name.endswith('/verified.json'): continue
    raw = json.loads((ROOT/name).read_text())
    for target,pin in raw.get('proof_inputs',{}).items():
        current = meta(ROOT/target)
        assert all(current[k] == pin[k] for k in ('bytes','sha256')), (name,target)
        assert target in selected or base_entries.get(target) == current['git_blob'], (name,target)

plan = {'repository_full_name':'vltanh/lean4-tic-tac-toe',
        'branch_name':'research/five-cube-recovery-checkpoint',
        'base_sha':BASE,'base_tree_sha':BASE_TREE,
        'empty_board_solved':False,'whole_third_complete':False,
        'selected_file_count':len(selected),'changed_file_count':len(files),
        'total_bytes':sum(m['bytes'] for m in files.values()),'files':files}
(HERE/'checkpoint_plan.json').write_text(json.dumps(plan,indent=2,sort_keys=True)+'\n')
print(json.dumps({k:v for k,v in plan.items() if k != 'files'}))
