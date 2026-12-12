"""Merge the disjoint complete candidate batches for an independent cold gate."""
from pathlib import Path
import hashlib
import json
HERE=Path(__file__).resolve().parent
ROOT=next(p for p in HERE.parents if (p/'ordinary-5x5x5/FiveCube/Board.lean').is_file())
def meta(path):
    raw=Path(path).read_bytes();return {'bytes':len(raw),'sha256':hashlib.sha256(raw).hexdigest()}
tasks=json.loads((HERE/'tasks.json').read_text());expected={str(row['index']) for row in tasks['tasks']}
direct={};entries={};pins={}
for folder in ('a001','b001'):
    path=HERE/folder/'candidate.json';r=json.loads(path.read_text());pins[str(path.relative_to(ROOT))]=meta(path)
    assert r['candidate_only'] is True and r['complete_source'] is False and not r['partial_entries']
    assert r['tasks_pin']==meta(HERE/'tasks.json')
    assert not set(r['direct'])&set(r['entries'])
    keys=set(r['direct'])|set(r['entries'])
    assert len(keys)==10 and not keys&(set(direct)|set(entries))
    direct.update(r['direct']);entries.update(r['entries'])
assert set(direct)|set(entries)==expected and not set(direct)&set(entries)
for p in (Path(__file__),HERE/'tasks.json'):pins[str(p.relative_to(ROOT))]=meta(p)
result={'candidate_only':True,'complete_source':False,'all_assigned_candidates_present':True,
        'assigned_parents':20,'direct':direct,'entries':entries,'partial_entries':{},'inputs':pins}
path=HERE/'candidate_complete001.json';raw=(json.dumps(result,sort_keys=True,separators=(',',':'))+'\n').encode()
if path.exists():assert path.read_bytes()==raw
else:path.write_bytes(raw)
print(json.dumps({'candidate_only':True,'parents':20,'direct':len(direct),'finite':len(entries),
                  'replies':{key:value[0] for key,value in sorted(direct.items(),key=lambda row:int(row[0]))}},sort_keys=True))
