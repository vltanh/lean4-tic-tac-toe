"""Pin the exclusively assigned quiet tail and normalize its task schema."""
from pathlib import Path
import hashlib
import json
HERE=Path(__file__).resolve().parent
ROOT=next(p for p in HERE.parents if (p/'ordinary-5x5x5/FiveCube/Board.lean').is_file())
TASK=ROOT/'exploration/recovered_second_frontier001/b30/adversarial/early0_tail_handoff001/early33_93_tasks.json'
EXPECTED='110d61235cbd1671000e69632f6d82fbb344e25559688a090e7099f883e0941e'
def meta(p):
    raw=Path(p).read_bytes();return {'bytes':len(raw),'sha256':hashlib.sha256(raw).hexdigest()}
assert meta(TASK)['sha256']==EXPECTED
raw=json.loads(TASK.read_text())
assert raw['candidate_only'] is True and raw['source_complete'] is False
assert len(raw['entries'])==20 and raw['ownership']=='root isolated repairs; no writes to discovery'
for name,pin in raw['inputs'].items():assert meta(ROOT/name)==pin
tasks=[{'index':int(key),**row} for key,row in sorted(raw['entries'].items(),key=lambda item:int(item[0]))]
data={'candidate_only':True,'complete_source':False,'unresolved_means':'UNKNOWN',
      'frame':raw['frame'],'tasks':tasks,'snapshot':raw['snapshot'],
      'input_pins':{str(TASK.relative_to(ROOT)):meta(TASK),str(Path(__file__).relative_to(ROOT)):meta(__file__),**raw['inputs']}}
path=HERE/'tasks.json';encoded=(json.dumps(data,sort_keys=True,indent=2)+'\n').encode()
if path.exists():assert path.read_bytes()==encoded
else:path.write_bytes(encoded)
print(json.dumps({'tasks':str(path.relative_to(ROOT)),'snapshot':raw['snapshot'],
                  'group_a':[t['index'] for t in tasks[:10]],'group_b':[t['index'] for t in tasks[10:]],
                  'task_pin':meta(path)},sort_keys=True))
