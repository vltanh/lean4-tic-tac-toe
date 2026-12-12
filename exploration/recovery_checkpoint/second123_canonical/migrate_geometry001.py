#!/usr/bin/env python3
"""Authenticate the one geometry JSON path migration; preserve all proof code.

Fresh reconstruction: run the frozen helper's seal/prepare with sealed001,
then this explicit migration, then its unchanged run/emit commands. Existing
replays are retained only after every receipt and transitive pin revalidates.
"""
if not __debug__:
    raise RuntimeError('Assertions required')
import argparse
from contextlib import ExitStack
from copy import deepcopy
import os
from pathlib import Path
import signal
import subprocess
import sys
import recover_canonical as r

OLD_SEALED_SHA='1969006b0e7e8419773df1794c9bac2148e2ce74faa72d24a9e1502b620a9d60'
SOURCE_COMMIT='b3cc05aa04e384885266dacb7aad77c8d9f17256'
OUTER_SHA='409c4f02227b2c22383fcb72ab5865f0351bc0faef790d1c78fd23a14ba60eb0'
RELATIVE='root_opening123/geometry.json'
SOURCE=r.RESEARCH+RELATIVE
DEST=r.CANONICAL+RELATIVE
CODE=('domains.py','geometry.py','geometry_check.cpp')
FORMAT='SECOND123-GEOMETRY-KEY-MIGRATION-V1'


def main(args):
    target,source_repo=args.target.resolve(),args.source_repo.resolve()
    output,report=args.output.resolve(),args.report.resolve()
    assert not output.exists() and not report.exists(), 'Use new immutable output paths'
    assert output!=report and output!=args.sealed.resolve()
    old_raw=args.sealed.read_bytes()
    assert r.metadata(old_raw)['sha256']==OLD_SEALED_SHA
    old=r.read_json(old_raw);r.validate_manifest(old)
    assert old['source_commit']==SOURCE_COMMIT and old['source_mode']=='git_commit'
    assert old['source_root_receipt']['sha256']==OUTER_SHA
    reader=r.Reader(source_repo,SOURCE_COMMIT)
    outer_raw=r.checked(reader.read(r.OUTER),old['source_root_receipt'],r.OUTER)
    outer=r.read_json(outer_raw)
    assert outer['complete_second_position'] is True and outer['unresolved']==[]
    original=r.checked(reader.read(SOURCE),old['source_proof_inputs'][SOURCE],SOURCE)
    item=old['files'][DEST]
    assert item['source_path']==SOURCE and item['unchanged'] is True and item['changes']==[]
    r.checked(original,item['source_pin'],SOURCE)
    r.checked(original,item['canonical_pin'],DEST)
    geometry=r.read_json(original)
    assert geometry['format']=='SECOND123-NEW-THIRDS-PREFIX-GEOMETRY-V1'
    assert geometry['independent_Python_and_native_equal'] is True
    assert geometry['no_source_or_opening_completion_claim'] is True
    expected_old={r.RESEARCH+'root_opening123/'+name for name in CODE}
    assert set(geometry['proof_inputs'])==expected_old
    mapping={key:r.CANONICAL+key[len(r.RESEARCH):] for key in sorted(expected_old)}
    proposed=deepcopy(geometry)
    proposed['proof_inputs']={mapping[key]:pin for key,pin in geometry['proof_inputs'].items()}
    for old_key,new_key in mapping.items():
        code=old['files'][new_key]
        assert code['source_path']==old_key and code['unchanged'] is True and code['changes']==[]
        raw=r.checked(reader.read(old_key),geometry['proof_inputs'][old_key],old_key)
        r.checked(raw,code['source_pin'],old_key)
        r.checked(r.local(target,new_key).read_bytes(),code['canonical_pin'],new_key)
        assert r.local(target,new_key).read_bytes()==raw
    canonical=r.encode(proposed)
    assert {k:v for k,v in proposed.items() if k!='proof_inputs'}=={k:v for k,v in geometry.items() if k!='proof_inputs'}
    changes=[{'kind':'exact_geometry_proof_input_key_relocation','old':a,'new':b} for a,b in mapping.items()]
    new=deepcopy(old)
    new['files'][DEST]['canonical_pin']=r.metadata(canonical)
    new['files'][DEST]['changes']=changes
    new['files'][DEST]['unchanged']=False
    new['explicit_geometry_migration']={
        'format':FORMAT,'original_sealed_manifest':r.metadata(old_raw),
        'migration_script':r.metadata(Path(__file__).read_bytes()),
        'artifact':DEST,'source_artifact_pin':r.metadata(original),
        'canonical_artifact_pin':r.metadata(canonical),'key_mapping':mapping,
        'all_non_pin_geometry_fields_unchanged':True,
        'three_underlying_code_files_byte_identical':True}
    r.validate_manifest(new)
    base=r.state_path(target)
    with ExitStack() as stack:
        for gate in sorted(r.BY_ID):stack.enter_context(r.lock(base/(gate+'.lock')))
        stack.enter_context(r.lock(base/'state.lock'))
        assert (base/'plan.json').read_bytes()==old_raw, 'Active plan is not the exact sealed001'
        state_raw=(base/'state.json').read_bytes();state=r.read_json(state_raw)
        assert state['format']==r.FORMAT and set(state['passed'])<=set(r.BY_ID)-{'second123'}
        assert set(state['failed'])<={'second123'}
        assert not r.local(target,r.BY_ID['second123']['receipt']).exists()
        for ident in state['passed']:
            passed=r.read_json(r.local(target,r.BY_ID[ident]['receipt']).read_bytes())
            assert DEST not in passed['proof_inputs'], ('Completed receipt depends on changed geometry',ident)
        before=r.local(target,DEST).read_bytes()
        assert before in (original,canonical), 'Unexpected canonical geometry bytes'
        interim=deepcopy(new);interim['files'][DEST]['canonical_pin']=r.metadata(before)
        r.validate_inputs(target,interim)
        migration_dir=base/'geometry_key_migration001'
        assert not migration_dir.exists(), 'Migration was already attempted; preserve and review it'
        migration_dir.mkdir()
        r.atomic(migration_dir/'plan_before.json',old_raw)
        r.atomic(migration_dir/'state_before.json',state_raw)
        r.atomic(migration_dir/'geometry_before.json',before)
        r.atomic(migration_dir/'geometry_research.json',original)
        environment=os.environ.copy()
        environment.update(PYTHONPATH=str(target/'ordinary-5x5x5'),PYTHONNOUSERSITE='1',
                           PYTHONDONTWRITEBYTECODE='1',PYTHONHASHSEED='0')
        environment.pop('PYTHONOPTIMIZE',None)
        command=[sys.executable,'-B','-u',str(r.local(target,r.CANONICAL+'root_opening123/geometry.py'))]
        with (migration_dir/'geometry_replay.log').open('xb') as log:
            process=subprocess.Popen(command,cwd=target,env=environment,stdout=log,
                                     stderr=subprocess.STDOUT,start_new_session=True)
            try:
                assert process.wait(timeout=180)==0, 'Independent geometry regeneration failed'
            except BaseException:
                try:os.killpg(process.pid,signal.SIGKILL)
                except ProcessLookupError:pass
                process.wait()
                raise
        assert r.local(target,DEST).read_bytes()==canonical, 'Geometry differs beyond the exact three path keys'
        r.validate_inputs(target,new)
        retained={}
        for gate in r.GATES:
            ident=gate['id']
            if ident not in state['passed']:continue
            result=r.validate_receipt(target,gate,new,state)
            assert result==state['passed'][ident]['receipt'], ('Changed completed receipt',ident)
            retained[ident]=result
        assert (base/'state.json').read_bytes()==state_raw
        assert (base/'plan.json').read_bytes()==old_raw
        assert r.metadata(Path(__file__).read_bytes())==new['explicit_geometry_migration']['migration_script']
        new_raw=r.encode(new)
        result={
            **new['explicit_geometry_migration'],
            'authenticated_research_commit':SOURCE_COMMIT,
            'authenticated_complete_outer_receipt':r.metadata(outer_raw),
            'independent_geometry_regenerated':True,
            'no_executable_proof_file_changed':True,
            'existing_completed_receipts_untouched_and_revalidated':True,
            'retained_completed_gate_count':len(retained),'retained_receipts':retained,
            'runner_state_bytes_unchanged':True,'state_pin':r.metadata(state_raw),
            'new_sealed_plan':r.metadata(new_raw),
            'source_receipts_replayed_here':False,
            'complete_canonical_replay':False,'final_second123_still_requires_fresh_full_gate':True}
        r.atomic(output,new_raw)
        r.atomic(report,r.encode(result))
        r.atomic(migration_dir/'sealed_after.json',new_raw)
        r.atomic(migration_dir/'migration_report.json',r.encode(result))
        r.atomic(base/'plan.json',new_raw)
        assert (base/'state.json').read_bytes()==state_raw
        r.validate_inputs(target,new)
    r.emit('FIVECUBE_CANONICAL_GEOMETRY_MIGRATED',{
        'new_manifest':str(output),**r.metadata(new_raw),'report':str(report),
        'retained_completed_gates':len(retained),'changed_proof_artifacts':[DEST],
        'final_gate_still_pending':True})


if __name__=='__main__':
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--source-repo',type=Path,required=True)
    parser.add_argument('--target',type=Path,required=True)
    parser.add_argument('--sealed',type=Path,required=True)
    parser.add_argument('--output',type=Path,required=True)
    parser.add_argument('--report',type=Path,required=True)
    main(parser.parse_args())
