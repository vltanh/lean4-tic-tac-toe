"""Freeze the twelve complete candidate books; a separate fresh gate proves them."""
if not __debug__:
    raise RuntimeError('Assertions required')
import argparse
from pathlib import Path
import domains as d

def export(work,output):
    work,output=Path(work).resolve(),Path(output).resolve()
    work.relative_to(d.ROOT);output.relative_to(d.ROOT)
    assert not output.exists();inputs={};values={}
    for frame in d.FRAMES:
        p=work/frame/'registry.json';inputs[str(p.relative_to(d.ROOT))]=d.meta(p)
        value=d.read(p)
        assert set(value)=={'format','frame','late'}
        assert value['format']=='LAST4-FIBER-H9-LATE-CANDIDATES-V1' and value['frame']==frame
        assert set(value['late'])==set(map(str,d.FRAMES[frame][2]))
        for key,record in value['late'].items():
            t=d.tasks()[frame,int(key)];assert set(record)=={'reply','node'} and record['reply']==t['reply']
            node=record['node'];assert set(node)=={'x','o','book','unknown'}
            assert node['x']==sorted(t['x']) and node['o']==sorted(t['o']) and node['unknown']==[]
            assert set(node['book'])==set(map(str,t['children']))
            for xp,entry in node['book'].items():
                assert isinstance(entry,list)and len(entry)==2
                q,c=entry;assert type(q)is int and q in d.BOARD-t['x']-t['o']-{int(xp)} and d.flat(c)
        values[frame]=value
    assert all(d.meta(d.ROOT/k)==v for k,v in inputs.items())
    output.mkdir(parents=True)
    for frame,value in values.items():d.atomic(output/(frame+'.json'),value,immutable=True)
    report={'format':'LAST4-FIBER-H9-ASSEMBLY-V1','candidate_only':True,'complete_source':False,
            'parents':12,'flat_H9_candidates':1308,'inputs':inputs,
            'files':{f+'.json':d.meta(output/(f+'.json'))for f in d.FRAMES}}
    d.atomic(output/'assembly.json',report,immutable=True)
    return report

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--work',type=Path,default=d.HERE/'work')
    p.add_argument('--output',type=Path,required=True);a=p.parse_args()
    import json
    print(json.dumps(export(a.work,a.output),sort_keys=True))
