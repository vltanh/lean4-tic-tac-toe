"""Six finite discovery passes; every miss remains UNKNOWN."""
from pathlib import Path
import json
import subprocess
import sys
import time

HERE=Path(__file__).resolve().parent
ROOT=next(p for p in HERE.parents if (p/'ordinary-5x5x5/FiveCube/Board.lean').is_file())
out=HERE/'discovery001'
start=time.monotonic()
for number in range(2,8):
    log=HERE/f'pass{number:03d}.log'
    with log.open('x') as stream:
        command=[sys.executable,'-B','-u',str(HERE/'worker.py'),'--output',str(out),
                 '--seconds','170','--queries','192','--seed',str(606000+number),
                 '--per-query','1','--growth','8','--options','256','--local-calls','300000']
        result=subprocess.run(command,cwd=ROOT,stdout=stream,stderr=subprocess.STDOUT,timeout=900)
    print(json.dumps({'pass':number,'returncode':result.returncode,'elapsed':time.monotonic()-start}),flush=True)
    if result.returncode:
        raise SystemExit(result.returncode)
    latest=json.loads((out/'latest.json').read_text())
    report=json.loads((ROOT/latest['snapshot']/'report.json').read_text())
    print(json.dumps({k:report[k] for k in ('covered','retained_originals','queries','imports_done','remaining_by_flag')},sort_keys=True),flush=True)
    if report['covered']==7160234:
        break
