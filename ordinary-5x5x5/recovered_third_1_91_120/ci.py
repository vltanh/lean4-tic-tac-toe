"""Run one full verifier and byte-compare its checked-in canonical receipt."""
from pathlib import Path
import argparse
import difflib
import json
import os
import subprocess
import sys
import tempfile

HERE=Path(__file__).resolve().parent
ROOT=HERE.parents[1]

def gates():
    data=json.loads((HERE/'gate_manifest.json').read_text())
    assert data['format']=='THIRD31-CANONICAL-CI-GATES-V1'
    result=data['gates']
    assert len(result)==20
    assert sum(g['mode']=='module' for g in result.values())==15
    assert sum(g['mode']=='file' for g in result.values())==5
    return result

def run(name,gate):
    expected_path=(ROOT/gate['receipt']).resolve()
    assert expected_path.is_relative_to(HERE) and expected_path.is_file()
    expected=expected_path.read_bytes()
    command=[sys.executable,'-B','-u']
    if gate['mode']=='module':command.extend(('-m',gate['entry']))
    else:command.append(gate['entry'])
    command.extend(gate['args'])
    env=dict(os.environ)
    env['PYTHONDONTWRITEBYTECODE']='1'
    if gate['mode']=='module':env['PYTHONPATH']=str(ROOT/'ordinary-5x5x5')
    else:env.pop('PYTHONPATH',None)
    with tempfile.TemporaryDirectory(prefix='third31-ci-',dir=ROOT) as temp:
        actual_path=expected_path
        if gate['extra_report_flag']:
            actual_path=Path(temp)/'verified.json'
            command.extend((gate['extra_report_flag'],str(actual_path)))
        if name=='third':command.extend(('--performance',str(Path(temp)/'performance.json')))
        print(json.dumps({'gate':name,'command':command}),flush=True)
        subprocess.run(command,cwd=ROOT,env=env,check=True)
        actual=actual_path.read_bytes()
        if actual!=expected:
            sys.stderr.writelines(difflib.unified_diff(
                expected.decode().splitlines(keepends=True),actual.decode().splitlines(keepends=True),
                fromfile='checked-in receipt',tofile='fresh full replay'))
            raise SystemExit('Deterministic receipt differs for '+name)
    print(json.dumps({'gate':name,'full_replay_passed':True,'receipt_identical':True}),flush=True)

if __name__=='__main__':
    available=gates()
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('gate',choices=sorted(available))
    args=parser.parse_args()
    run(args.gate,available[args.gate])
