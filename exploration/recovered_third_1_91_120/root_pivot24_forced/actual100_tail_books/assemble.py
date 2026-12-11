"""Normalize the exact 666 actual entries; data stays candidate-only."""
if not __debug__:raise RuntimeError('Assertions required')
from copy import deepcopy
from pathlib import Path
import argparse,json
import grouped as g
import domains as d
s=d.s

def main():
    p=argparse.ArgumentParser();p.add_argument('--tables',type=Path,action='append',default=[])
    p.add_argument('--late',type=Path,action='append',default=[])
    p.add_argument('--out',type=Path,required=True);a=p.parse_args()
    out=a.out.resolve();assert out.parent==d.HERE and not out.exists();out.mkdir()
    groups=g.groups();plan=d.read(g.PLAN);seeds=d.seed();assigned={tag:{}for tag in groups}
    paths=[Path(__file__),d.HERE/'domains.py',d.HERE/'grouped.py',g.PLAN,d.SEED]
    for folder in a.tables:
        for path in sorted(folder.glob('*/table.json')):
            raw=d.read(path);tag=raw['group'];frame=groups[tag]
            assert raw['candidate_only']is True and raw['complete_source']is False
            assert raw['base']==sorted(frame['base'])and raw['before']==sorted(frame['before'])
            assert raw['roots']==[sorted(x)for x in frame['roots']]
            assert len(raw['coverage'])==len(frame['roots']);rows=raw['supports'];paths.append(path)
            for i,token in enumerate(raw['coverage']):
                assert type(token)is int and 0<=token<=len(rows)
                if not token:continue
                final,axis,masks=rows[token-1];o=d.s.d.cells(final);x=frame['roots'][i]
                assert len(o)==9 and frame['before']<o and not x&o
                q,=o-frame['before'];cert=[axis,masks];s.flat(cert)
                h=d.status(x,frame['before'])['holes'];assert not h or h==[q]
                assigned[tag].setdefault(i,[q,deepcopy(cert)])
    for path in a.late:
        raw=d.read(path);paths.append(path)
        assert raw['candidate_only']is True and raw['complete_source']is False
        for key,entry in raw['entries'].items():
            tag,index=key.rsplit(':',1);index=int(index);frame=groups[tag]
            assert 0<=index<len(frame['roots'])
            q,node=entry;x=frame['roots'][index];o=frame['before']|{q}
            assert q in d.BOARD-x-frame['before']
            h=d.status(x,frame['before'])['holes'];assert not h or h==[q]
            if isinstance(node,dict):s.check_node(node,x,o,{})
            else:s.flat(node)
            assigned[tag].setdefault(index,deepcopy(entry))
    target_books={key:deepcopy(t['node'])for key,t in plan['targets'].items()}
    for tag,frame in groups.items():
        for key,p9,index in frame['bindings']:
            if index in assigned[tag]:target_books[key]['book'].setdefault(str(p9),assigned[tag][index])
    result={'candidate_only':True,'complete_source':False,'entries':{}};missing={};complete_targets=[]
    for name,seed in sorted(seeds.items()):
        base,before,variables=s.d.actual100_frame('early0',name)
        entries=deepcopy(seed['book'])
        for p8 in sorted(set(variables)-set(map(int,entries))):
            key=f'{name}:{p8}';target=plan['targets'][key];node=target_books[key]
            x,o=frozenset(node['x']),frozenset(node['o'])
            assert x==base|{p8}and o==before|{target['reply']}
            node['unknown']=sorted(d.BOARD-x-o-set(map(int,node['book'])))
            if node['unknown']:
                missing[key]={'reply':target['reply'],'x8':sorted(x),'o8':sorted(o),'missing_X9':node['unknown']}
            else:
                s.check_node(node,x,o,{})
                entries[str(p8)]=[target['reply'],node];complete_targets.append(key)
        result['entries'][name]={'base_x7':sorted(base),'before_o7':sorted(before),'entries':entries}
    pins={**s.code_inputs(),**{str(path.resolve().relative_to(d.ROOT)):d.meta(path)for path in paths}}
    report={'candidate_only':True,'complete_source':False,'actual_entries':sum(len(r['entries'])for r in result['entries'].values()),
            'complete_finite_targets':complete_targets,'missing':missing,
            'remaining_H9_bindings':sum(len(t['missing_X9'])for t in missing.values()),'inputs':pins}
    s.atomic(out/'progress.json',report);s.atomic(out/'partial_books.json',target_books)
    if not missing:
        assert report['actual_entries']==666 and len(complete_targets)==30
        s.atomic(out/'actual100.json',result)
    assert all(d.meta(d.ROOT/key)==pin for key,pin in pins.items())
    print(json.dumps({k:v for k,v in report.items()if k not in('inputs','missing')}|{'incomplete_targets':len(missing)},sort_keys=True),flush=True)
if __name__=='__main__':main()
