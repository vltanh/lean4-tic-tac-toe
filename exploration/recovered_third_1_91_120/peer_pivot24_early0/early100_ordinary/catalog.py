"""Original allocation hints only; actual public admission remains mandatory."""
from pathlib import Path
import common as r
import domains as d
HERE=Path(__file__).resolve().parent

def mask_values(obj):
    masks=set()
    def walk(value):
        if r.flat(value):masks.update(value[1]);return
        if isinstance(value,list):
            if len(value)==3 and r.flat(value[1:]):masks.update(value[2]);return
            for v in value:walk(v)
        elif isinstance(value,dict):
            for k,v in value.items():
                if k not in ('inputs','proof_inputs','variables','coverage'):walk(v)
    walk(obj);return masks

def rows(frame):
    path=HERE/'pilot001/table.json';data=r.read(path)
    assert data['candidate_only'] is True and data['base_x']==sorted(frame.base) and data['before_o6']==sorted(frame.before)
    return [r.crop(frame,row) for row in data['supports']],{r.relative(path):r.meta(path)}
