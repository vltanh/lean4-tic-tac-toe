"""Twenty finite low-storage candidate passes, without a source claim."""
from pathlib import Path
import json
import subprocess
import sys
import time
HERE=Path(__file__).resolve().parent
ROOT=next(p for p in HERE.parents if (p/'ordinary-5x5x5/FiveCube/Board.lean').is_file())
out=HERE/'discovery003'
started=time.monotonic()
for number in range(1,21):
    command=[sys.executable,'-B','-u',str(HERE/'worker_v3.py'),'--output',str(out),
             '--imports',str(HERE/'recovered_originals001.json'),
             '--seconds','170','--queries','512','--seed',str(606200+number),
             '--per-query','1','--growth','8','--options','256','--local-calls','300000']
    with (HERE/f'v3_pass{number:03d}.log').open('x') as stream:
        result=subprocess.run(command,cwd=ROOT,stdout=stream,stderr=subprocess.STDOUT,timeout=900)
    print(json.dumps({'pass':number,'returncode':result.returncode,'elapsed':time.monotonic()-started}),flush=True)
    if result.returncode:raise SystemExit(result.returncode)
    ref=json.loads((out/'latest.json').read_text())
    report=json.loads((ROOT/ref['snapshot']/'report.json').read_text())
    print(json.dumps({k:report[k] for k in ('covered','retained_originals','queries','remaining_by_flag','current_rss_kib')},sort_keys=True),flush=True)
    if report['covered']==7160234:break
