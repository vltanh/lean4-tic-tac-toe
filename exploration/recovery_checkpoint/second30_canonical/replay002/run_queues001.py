"""Run two disjoint source queues, then dependent whole-composition gates."""
from pathlib import Path
import json
import subprocess
import sys
import time
from gates import GATES

HERE=Path(__file__).resolve().parent
TARGET=Path('/workspace/scratch/039dbd639a90/lean4-publication')
HELPER=HERE/'recover_canonical.py'
state=TARGET/'.second30_recovery/state.json'
assert json.loads(state.read_bytes())['passed']=={}
initial=[g['id'] for g in GATES if not g['dependencies']]
remaining=[g['id'] for g in GATES if g['dependencies']]
assert (len(initial),len(remaining))==(30,9)
started=time.monotonic()
jobs=[]
for label,ids in [('a',initial[::2]),('b',initial[1::2])]:
    stream=(HERE/f'queue_{label}001.log').open('xb')
    command=[sys.executable,'-B','-u',str(HELPER),'run','--target',str(TARGET),'--gates',*ids]
    child=subprocess.Popen(command,cwd=TARGET,stdout=stream,stderr=subprocess.STDOUT)
    jobs.append((label,child,stream))
last=None
while any(child.poll() is None for _,child,_ in jobs):
    current=json.loads(state.read_bytes())
    status=(tuple(sorted(current['passed'])),tuple(sorted(current['failed'])))
    if status!=last:
        print(json.dumps({'passed':len(status[0]),'passed_gates':status[0],'failed':status[1],
                          'seconds':time.monotonic()-started}),flush=True)
        last=status
    time.sleep(5)
for label,child,stream in jobs:
    result=child.wait();stream.close()
    assert result==0,('Source queue failed',label,result)
assert len(json.loads(state.read_bytes())['passed'])==30
with (HERE/'queue_c001.log').open('xb') as stream:
    result=subprocess.run([sys.executable,'-B','-u',str(HELPER),'run','--target',str(TARGET),
                           '--gates',*remaining],cwd=TARGET,stdout=stream,stderr=subprocess.STDOUT)
assert result.returncode==0,'Composition queue failed'
current=json.loads(state.read_bytes())
assert len(current['passed'])==39 and not current['failed']
print(json.dumps({'complete_canonical_replay':True,'fresh_gates':39,'seconds':time.monotonic()-started}),flush=True)
