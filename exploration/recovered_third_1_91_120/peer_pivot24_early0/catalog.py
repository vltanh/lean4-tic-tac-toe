"""Candidate color reassignment at0/124; every actual witness is freshly checked."""
from pathlib import Path
import argparse
if __package__:
    from . import domains as d, common as r
else:
    import domains as d
    import common as r

SOURCE=d.ROOT/'exploration/recovered_third_1_91_120/root_owned32_literal/expanded002/catalog.json'

def rows(frame):
    data=r.read(SOURCE)[str(frame.marker)]
    assert data['base_x6']==sorted((frame.base-{0})|{124,32})
    assert data['o7']==sorted((frame.before-{124})|{0})
    result=[]
    for key,cert in data['entries'].items():
        assert str(int(key))==key and int(key) in d.BOARD-frame.base-frame.before-{32}
        if r.flat(cert):result.append(r.crop(frame,[sorted(frame.before),*cert]))
    unique={r.encoded(row):row for row in result}
    return list(unique.values()),{r.relative(SOURCE):r.meta(SOURCE)}

def mask_values(value):
    out=set()
    def walk(v):
        if isinstance(v,dict):
            if 'masks' in v and isinstance(v['masks'],list) and all(type(h)is int and 0<=h<1<<25 for h in v['masks']):
                out.update(v['masks'])
            for w in v.values():walk(w)
        elif isinstance(v,list):
            if r.flat(v):out.update(v[1]);return
            if len(v)==3 and r.flat(v[1:]):out.update(v[2]);return
            for w in v:walk(w)
    walk(value)
    return out


if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--marker',type=int,choices=(43,81,100),required=True)
    p.add_argument('--output',type=Path,required=True);a=p.parse_args()
    frame=d.Frame(a.marker);proposals,pins=rows(frame)
    r.atomic(a.output,{'candidate_only':True,'complete_source':False,
             'frame':frame.record(),'supports':proposals,'inputs':pins},immutable=True)
    print({'proposals':len(proposals),'output':str(a.output)})
