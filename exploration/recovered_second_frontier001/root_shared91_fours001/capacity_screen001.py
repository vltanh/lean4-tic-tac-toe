"""Screen an immutable candidate tail for pure-format capacity obstructions.

The tail bitmap is only a discovery selector. These bounds concern the
five-slice pure certificate format, never an ordinary-game loss.
"""
from pathlib import Path
from array import array
from collections import Counter
import hashlib
import json
import sys
import time

HERE=Path(__file__).resolve().parent
ROOT=next(p for p in HERE.parents if (p/'ordinary-5x5x5/FiveCube/Board.lean').is_file())
sys.path.insert(0,str(ROOT))
from exploration.recovered_second_frontier001.adversarial.generic_early91_001.source_proof import domains as d
from exploration.recovered_last4_early104.diagnosis import bounds


def pin(path):
    raw=path.read_bytes()
    return {'bytes':len(raw),'sha256':hashlib.sha256(raw).hexdigest()}


frame=d.Frame('main24')
base=ROOT/'exploration/recovered_second_frontier001/adversarial/generic_early91_001/discovery_v3/main24/snapshots/pass013'
manifest=json.loads((base/'manifest.json').read_text())
assert pin(base/'manifest.json')['sha256']=='e2c56f38757f1e449843076fd488b519497cc860709429a35eda36137add2080'
for name,v in manifest['files'].items():assert pin(base/name)==v
flags=frame.flags()
coverage=array('I')
coverage.frombytes((base/'table.coverage').read_bytes())
if sys.byteorder!='little':coverage.byteswap()
assert len(coverage)==frame.total
tail=[i for i,(token,flag) in enumerate(zip(coverage,flags)) if not token and flag==2]
assert len(tail)==3944
del coverage,flags
inputs={**bounds.inputs(),str((bounds.HERE/'verified_bounds.json').relative_to(ROOT)):pin(bounds.HERE/'verified_bounds.json'),
        str(Path(d.__file__).relative_to(ROOT)):pin(Path(d.__file__)),
        str(Path(__file__).relative_to(ROOT)):pin(Path(__file__)),
        str((base/'manifest.json').relative_to(ROOT)):pin(base/'manifest.json')}
rows=[]
counts=Counter()
started=time.monotonic()
for pos,i in enumerate(tail):
    x=frame.decode(i)
    h,=d.holes(x,frame.before)
    assert len(x&d.H)!=2
    values=[bounds.capacity(frame.before|{h},axis,x) for axis in range(3)]
    allowed=[axis for axis,v in enumerate(values) if v<=111]
    counts['compatible' if allowed else 'pure_format_obstructed']+=1
    counts['hole_'+str(h)]+=1
    rows.append({'index':i,'x7':sorted(x),'forced_O7':h,'capacity_lower_bounds':values,
                 'possible_axes':allowed})
    if pos%250==0:print(json.dumps({'checked':pos,'counts':dict(counts),'seconds':time.monotonic()-started}),flush=True)
assert all(pin(ROOT/n)==v for n,v in inputs.items())
report={'candidate_analysis_only':True,'complete_source':False,'ordinary_loss_claimed':False,
        'frame':frame.record(),'baseline_tail':3944,'counts':dict(counts),'rows':rows,
        'bound_meaning':'More than111 support cells rules out only this pure seven-round five-slice format.',
        'discovery_bitmap_is_not_a_proof_premise':True,'proof_inputs':inputs}
path=HERE/'capacity_screen001.json'
with path.open('xb') as stream:stream.write(d.encoded(report))
print(json.dumps({'path':str(path.relative_to(ROOT)),**pin(path),'counts':dict(counts),'seconds':time.monotonic()-started},sort_keys=True))
