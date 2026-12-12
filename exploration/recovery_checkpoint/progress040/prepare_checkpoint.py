#!/usr/bin/env python3
"""Preserve the32-gate publication replay and complete literal fifth defense."""
from pathlib import Path
import hashlib
import json
import subprocess

ROOT = Path(__file__).resolve().parents[3]
HERE = Path(__file__).resolve().parent
BASE = 'cf3fdc30ffd4e03eaad53df8de090a92cd073634'
P = 'exploration/recovered_second_frontier001/'


def read(name):
    return json.loads((ROOT/name).read_text())


def meta(name):
    raw = (ROOT/name).read_bytes()
    return {'bytes':len(raw),'sha256':hashlib.sha256(raw).hexdigest(),
            'git_blob':hashlib.sha1(b'blob '+str(len(raw)).encode()+b'\0'+raw).hexdigest()}


paths = set()


def include(pins):
    for name,pin in pins.items():
        actual=meta(name)
        assert {'bytes','sha256'} <= pin.keys()
        for key in ('bytes','sha256','git_blob'):
            if key in pin:assert pin[key]==actual[key],('Changed frozen file',name)
        paths.add(name)


assert subprocess.check_output(['git','rev-parse','HEAD'],cwd=ROOT,text=True).strip()==BASE
for name in ('root_earlier_fours001/literal123/release001.json',
             'components/generic_prefix001/controller_proof/code_release001.json',
             'adversarial/generic_early91_001/source_proof/release_all_three001.json'):
    full=P+name;record=read(full);paths.add(full);include(record['files'])
    for key in ('proof_inputs','transitive_proof_inputs'):
        if key in record:include(record[key])
    for name in record['files']:
        if name.endswith('/verified.json') and 'proof_inputs' in read(name):
            include(read(name)['proof_inputs'])
for name in (
    'components/generic_prefix001/earlier_fours.py',
    'components/generic_prefix001/earlier_fours.json',
    'components/generic_prefix001/first30_transports.py',
    'components/generic_prefix001/first30_transports.json',
    'components/generic_prefix001/reviews/earlier_fours_retiming_readonly001.json',
    'components/generic_prefix001/reviews/shared_early91_retiming_readonly001.json',
    'components/generic_prefix001/reviews/shared_early91_candidate_readonly001.json',
    'components/generic_prefix001/reviews/shared_early33_small_readonly001.json',
    'components/generic_prefix001/reviews/shared_early33_main_candidate_readonly001.json',
    'winning_attack/shared_early33_001/reviews/generic_normal_controller_readonly001.json',
    'root_earlier_fours001/retiming_geometry.py',
    'root_earlier_fours001/retiming001.json',
    'root_earlier_fours001/literal123/search001.py',
    'root_earlier_fours001/literal123/search002.py',
    'root_earlier_fours001/literal123/last_direct003.py',
    'root_earlier_fours001/literal123/pass001/candidate.json',
    'root_earlier_fours001/literal123/pass001/positive.jsonl',
    'root_earlier_fours001/literal123/pass002/candidate.json',
    'root_earlier_fours001/literal123/pass002/positive.jsonl',
    'root_earlier_fours001/literal123/pass003/candidate.json',
    'root_earlier_fours001/literal123/pass003/positive.jsonl',
    'b30/adversarial/early0_large_forced001/repair.py',
    'b30/adversarial/early0_large_forced001/engine/engine.py',
    'b30/adversarial/early0_large_forced001/engine/native_finder.cpp'):
    paths.add(P+name)
for name in ('checkpoint_plan.json','checkpoint_uploaded.json','checkpoint_result.json','pr_interim.md'):
    paths.add('exploration/recovery_checkpoint/progress039/'+name)
for name in ('prepare_checkpoint.py','save_canonical032.py','canonical32_snapshot001.tar.gz',
             'canonical32_snapshot001.json'):
    paths.add('exploration/recovery_checkpoint/progress040/'+name)
paths.add('exploration/recovery_checkpoint/progress034/publication_files001.json')
snapshot=read('exploration/recovery_checkpoint/progress040/canonical32_snapshot001.json')
assert snapshot['completed_gate_count']==32 and snapshot['final_second123_gate_complete'] is True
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
      'canonical_second123_gates_complete':32,'canonical_inventory654_still_required':True,
      'complete_literal_X5':[1,3,33,63,93],'literal_forced_O5':123,'literal_pure_H7_positions':6554,
      'literal_sixth_bindings':115,'literal_seventh_bindings':12995,
      'complete_early91_all_three_literal_H7_positions':113,
      'shared_normal_controller_still_requires_early91_and_full_gate':True,
      'earlier40_retimings_are_conditional':True,'empty_board_solved':False,
      'new_kernel_checked_Lean_instance':False,
      'scope':'All32 canonical second123 gates and exact release; complete literal forced123 fifth; earlier40 and first30 exact conditional reductions; frozen shared normal draft and one completed early91 literal.'}
for name,value in (('checkpoint_plan.json',plan),('checkpoint_uploaded.json',
                   {n:pin['git_blob'] for n,pin in files.items() if pin['git_blob'] in objects})):
    with (HERE/name).open('x') as stream:stream.write(json.dumps(value,sort_keys=True,indent=2)+'\n')
print(json.dumps({k:v for k,v in plan.items() if k!='files'},sort_keys=True))
