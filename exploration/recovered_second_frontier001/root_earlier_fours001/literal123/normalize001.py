"""Normalize the completed candidate into exact original rows and selectors."""
from pathlib import Path
import hashlib
import json
import geometry as d

candidate = json.loads((d.HERE/'pass003/candidate.json').read_text())
assert candidate['candidate_only'] is True and candidate['unknown']=={'main':[],'intercept4':[]}
frames = {}
for name,(base,before,degree,total) in d.FRAMES.items():
    direct = candidate['direct'][name]
    assert set(direct)==set(map(str,range(total)))
    lookup,rows,indices = {},[],[]
    for index in range(total):
        q,cert = direct[str(index)]
        key = (q,cert[0],*cert[1])
        if key not in lookup:
            lookup[key] = len(rows)
            rows.append([q,cert])
        indices.append(lookup[key])
    frames[name] = {'base_x':sorted(base),'before_o6':sorted(before),'degree':degree,
                    'positions':total,'rows':rows,'index_to_row':indices}
data = {'format':'LITERAL-FORCED123-H7-ORIGINALS-V1','frames':frames}
raw = (json.dumps(data,sort_keys=True,separators=(',',':'),allow_nan=False)+'\n').encode()
path = d.HERE/'source_proof/originals.json'
with path.open('xb') as stream:
    stream.write(raw)
print(json.dumps({'path':str(path.relative_to(d.ROOT)),'bytes':len(raw),'sha256':hashlib.sha256(raw).hexdigest(),
                  'original_rows':{n:len(f['rows']) for n,f in frames.items()}}))
