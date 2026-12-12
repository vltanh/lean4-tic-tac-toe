"""Run disjoint bounded repair batches; output remains candidate-only."""
from pathlib import Path
import argparse
import hashlib
import json
import subprocess
import sys
HERE=Path(__file__).resolve().parent
ROOT=next(p for p in HERE.parents if (p/'ordinary-5x5x5/FiveCube/Board.lean').is_file())
REPAIR=ROOT/'exploration/recovered_second_frontier001/b30/adversarial/early0_large_forced001/repair.py'
def meta(p):
    raw=Path(p).read_bytes();return {'bytes':len(raw),'sha256':hashlib.sha256(raw).hexdigest()}
p=argparse.ArgumentParser();p.add_argument('--group',choices=('a','b'),required=True)
p.add_argument('--round',type=int,required=True);a=p.parse_args();assert a.round>=1
tasks=HERE/'tasks.json';raw=json.loads(tasks.read_text())
indices=[row['index'] for row in raw['tasks']][0:10] if a.group=='a' else [row['index'] for row in raw['tasks']][10:]
out=HERE/(a.group+str(a.round).zfill(3));assert not out.exists()
prior=[HERE/(a.group+str(k).zfill(3))/'positive.jsonl' for k in range(1,a.round)]
assert all(path.is_file() for path in prior)
command=[sys.executable,'-B','-u',str(REPAIR),'--tasks',str(tasks),
         '--snapshot',str(ROOT/raw['snapshot']),'--output',str(out),'--seconds','160',
         '--queries','256','--per-query','2','--growth','8','--replies','8',
         '--direct-replies','8' if a.round==1 else '0','--direct-seconds','0.75',
         '--seed',str(4701+31*a.round+(7 if a.group=='b' else 0)),
         '--indices',*map(str,indices)]
if prior:command+=['--prior',*map(str,prior)]
parameters=out.with_suffix('.parameters.json');log=out.with_suffix('.log')
assert not parameters.exists() and not log.exists()
pins={str(path.relative_to(ROOT)):meta(path) for path in (Path(__file__),REPAIR,tasks,*prior)}
parameters.write_text(json.dumps({'candidate_only':True,'complete_source':False,
                                 'command':command,'inputs':pins},sort_keys=True,indent=2)+'\n')
with log.open('x') as stream:
    subprocess.run(command,cwd=ROOT,stdout=stream,stderr=subprocess.STDOUT,check=True,timeout=220)
assert all(meta(ROOT/name)==pin for name,pin in pins.items())
print(json.dumps({'candidate_only':True,'group':a.group,'round':a.round,
                  'report':json.loads((out/'candidate.json').read_text())['report']},sort_keys=True))
