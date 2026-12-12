"""Preserve newly completed source families and the next canonical replay plan."""
from pathlib import Path
import hashlib
import json
import subprocess

ROOT=Path(__file__).resolve().parents[3]
HERE=Path(__file__).resolve().parent
BASE='99c73aaf4c3cfc9dada65033abebb178c1456e94'
P='exploration/recovered_second_frontier001/'
paths=set()

def read(name):return json.loads((ROOT/name).read_bytes())
def meta(name):
    raw=(ROOT/name).read_bytes()
    return {'bytes':len(raw),'sha256':hashlib.sha256(raw).hexdigest(),
            'git_blob':hashlib.sha1(b'blob '+str(len(raw)).encode()+b'\0'+raw).hexdigest()}
def include(pins):
    for name,pin in pins.items():
        actual=meta(name)
        assert {'bytes','sha256'}<=pin.keys()
        for key in ('bytes','sha256','git_blob'):
            if key in pin:assert actual[key]==pin[key],('Changed frozen file',name)
        paths.add(name)

assert subprocess.check_output(['git','rev-parse','HEAD'],cwd=ROOT,text=True).strip()==BASE
for tail in (
    'adversarial/generic_early91_001/source_proof/release_five_small001.json',
    'adversarial/generic_early91_001/main_four_materializer001/code_release001.json',
    'components/generic_prefix001/first30_forced_fifths/release001.json',
    'root_earlier_fours001/controller_proof/code_release001.json',
    'winning_attack/shared_early33_001/complete_small_release001.json',
    'winning_attack/shared_early33_001/intercepted4/release.json'):
    name=P+tail;record=read(name);paths.add(name);include(record['files'])
    for key in ('proof_inputs','transitive_proof_inputs'):
        if key in record:include(record[key])
    for name in record['files']:
        if name.endswith('/verified.json'):
            receipt=read(name)
            if 'proof_inputs' in receipt:include(receipt['proof_inputs'])

for tail in (
    'winning_attack/inventory_public001/canonical_recovery001.json',
    'winning_attack/inventory_public001/comparison.json',
    'winning_attack/inventory_public001/canonical_delivery001.json',
    'winning_attack/inventory_public001/canonical_timing001.json',
    'winning_attack/shared_early33_001/complete_small_recovery001.json',
    'winning_attack/shared_early33_001/intercepted4/recovery001.json',
    'adversarial/generic_early91_001/reviews/first30_readonly001.json',
    'adversarial/generic_early91_001/reviews/earlier40_readonly001.json',
    'components/generic_prefix001/reviews/second30_canonical_helper_readonly001.json',
    'winning_attack/shared_early33_001/reviews/earlier40_early33_boundary_readonly001.json',
    'root_shared91_fours001/reviews/shared91_composition_readonly001.json',
    'root_shared91_fours001/capacity_screen001.py',
    'root_shared91_fours001/capacity_screen001.json',
    'root_shared91_fours001/run_bounded001.py',
    'root_shared91_fours001/review_geometry001.py',
    'root_shared91_fours001/discovery001/positive.jsonl',
    'root_shared91_fours001/discovery001/attempts.jsonl',
    'root_shared91_fours001/discovery001/inputs.json',
    'root_shared91_fours001/discovery001/latest.json',
    'root_shared_early0_001/main_geometry.py',
    'root_shared_early0_001/main_geometry001.json',
    'root_shared_early0_001/companions/reviews/geometry_review.py',
    'root_shared_early0_001/companions/reviews/geometry_review001.json'):
    paths.add(P+tail)
for name in ('common.py','domains.py','marking.py','marking_v2.py','coverage.cpp',
             'worker.py','worker_v2.py','worker_v3.py','worker_v2_delta.json','worker_v3_delta.json',
             'prepare_candidate.py','prepare_candidate_v2.py','prepare_candidate_v3.py',
             'run_bounded001.py','run_bounded003.py','geometry001.json','catalog001.json',
             'recovered_originals001.json','engine/engine.py','engine/native_finder.cpp'):
    paths.add(P+'root_shared_early0_001/main60/'+name)
for tail in ('source.py','controller.py','domains.py','verify.py','controller_verify.py',
             'facade_geometry.cpp','facade_geometry001.json','controller_geometry001.json'):
    paths.add(P+'adversarial/generic_early91_001/'+tail)
for folder,names in (
    ('progress034',('publication_plan.json','publication_uploaded.json','publication_result.json','pr_published.md')),
    ('progress040',('checkpoint_plan.json','checkpoint_uploaded.json','checkpoint_result.json','pr_interim.md')),
    ('progress041',('save_inputs.py','prepare_checkpoint.py','four_final_and_shadows001.tar.gz',
                    'four_final_and_shadows001.json','main60_positive_prefix001.jsonl',
                    'main60_attempts_prefix001.jsonl','main60_journal_prefix001.json','ci_status001.json'))):
    paths.update('exploration/recovery_checkpoint/'+folder+'/'+name for name in names)
for name in ('prepare_helper001.py','prepare_helper002.py'):
    paths.add('exploration/recovery_checkpoint/second30_canonical/'+name)
for revision in ('replay001','replay002'):
    for name in ('gates.py','recover_canonical.py','make_public_release.py','ci.py','code_release001.json','seal001.log'):
        paths.add('exploration/recovery_checkpoint/second30_canonical/'+revision+'/'+name)
paths.add('exploration/recovery_checkpoint/second30_canonical/replay002/sealed001.json')
paths.add('exploration/recovery_checkpoint/second30_canonical/replay002/run_queues001.py')
snapshot=read('exploration/recovery_checkpoint/progress041/four_final_and_shadows001.json')
include({snapshot['archive']['path']:snapshot['archive']})

base={}
for row in subprocess.check_output(['git','ls-tree','-r','-z',BASE],cwd=ROOT).split(b'\0'):
    if row:
        header,name=row.split(b'\t',1);base[name.decode()]=header.split()[2].decode()
files={name:meta(name) for name in sorted(paths) if meta(name)['git_blob']!=base.get(name)}
objects={row.split()[0] for row in subprocess.check_output(['git','rev-list','--objects',BASE],cwd=ROOT,text=True).splitlines()}
plan={'repository_full_name':'vltanh/lean4-tic-tac-toe','branch_name':'research/five-cube-recovery-checkpoint',
      'base_sha':BASE,'base_tree_sha':subprocess.check_output(['git','rev-parse',BASE+'^{tree}'],cwd=ROOT,text=True).strip(),
      'files':files,'changed_file_count':len(files),'total_bytes':sum(pin['bytes'] for pin in files.values()),
      'published_head':'c7c2b073bb0961c805b8a913c720519af96573ab','published_second_choices':10,
      'published_fixed_O2_thirds':654,'research_second_choices':12,'research_fixed_O2_thirds':659,
      'next_canonical_gate_count':39,'next_canonical_replay_still_required':True,
      'shared_early91_five_small_sources_complete':True,'shared_early91_main_complete':False,
      'quiet_early33_endpoint_collision_intercepted4_complete':True,'quiet_early33_main_midpoint_complete':False,
      'first30_eight_forced_fifths_complete':True,'first30_whole_prefix_complete':False,
      'earlier40_code_conditional':True,'main60_and_main24_snapshots_are_candidates_only':True,
      'empty_board_solved':False,'new_kernel_checked_Lean_instance':False,
      'scope':'Completed five early91 sources, three early33 sources and first30 forced adapter; published123 and654 recovery; authenticated39-gate second30/94 canonical plan; exact conditional earlier40 and early0 geometry; recoverable candidate originals.'}
for name,value in (('checkpoint_plan.json',plan),('checkpoint_uploaded.json',
                   {n:pin['git_blob'] for n,pin in files.items() if pin['git_blob'] in objects})):
    with (HERE/name).open('x') as stream:stream.write(json.dumps(value,sort_keys=True,indent=2)+'\n')
print(json.dumps({k:v for k,v in plan.items() if k!='files'},sort_keys=True))
