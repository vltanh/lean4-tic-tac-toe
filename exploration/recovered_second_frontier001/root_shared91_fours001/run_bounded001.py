"""Disjoint finite candidate work on main24's outside single-four tail."""
from pathlib import Path
import hashlib
import json
import subprocess
import sys
import time

HERE=Path(__file__).resolve().parent
ROOT=next(p for p in HERE.parents if (p/'ordinary-5x5x5/FiveCube/Board.lean').is_file())
PEER=ROOT/'exploration/recovered_second_frontier001/adversarial/generic_early91_001'
BASELINE=PEER/'discovery_v3/main24/snapshots/pass013'
assert hashlib.sha256((BASELINE/'manifest.json').read_bytes()).hexdigest()=='e2c56f38757f1e449843076fd488b519497cc860709429a35eda36137add2080'
out=HERE/'discovery001'
started=time.monotonic()
for number in range(1,9):
    command=[sys.executable,'-B','-u',str(PEER/'candidate_v3/worker.py'),
             '--frame','main24','--output',str(out),'--baseline',str(BASELINE),
             '--kind','four','--seconds','170','--queries','512','--per-query','1',
             '--options','256','--growth','16','--local-calls','500000',
             '--seed',str(91393+number),'--axes','1','0','2']
    with (HERE/f'pass{number:03d}.log').open('x') as stream:
        result=subprocess.run(command,cwd=ROOT,stdout=stream,stderr=subprocess.STDOUT,timeout=900)
    print(json.dumps({'pass':number,'returncode':result.returncode,'elapsed':time.monotonic()-started}),flush=True)
    if result.returncode:
        raise SystemExit(result.returncode)
    latest=out/'latest.json'
    if latest.exists():
        ref=json.loads(latest.read_text())
        report=json.loads((ROOT/ref['snapshot']/'report.json').read_text())
        print(json.dumps({k:report[k] for k in ('covered','retained_originals','queries','remaining_by_flag')},sort_keys=True),flush=True)
        if report['remaining_by_flag'].get('2',0)==0:
            break
