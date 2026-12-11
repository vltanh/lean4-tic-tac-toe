"""Exact finite H9 candidate groups; no source completeness premise."""
if not __debug__:raise RuntimeError('Assertions required')
from collections import defaultdict
from pathlib import Path
import argparse,json
import domains as d
s=d.s

PLAN=d.HERE/'projections001/plan.json'

def groups():
    plan=d.read(PLAN);assert plan['candidate_only']is True and plan['complete_source']is False
    seeds=d.seed();out={}
    assert len(plan['targets'])==30
    for key,target in plan['targets'].items():
        name,p8=target['name'],target['p8'];q8=target['reply'];node=target['node']
        base,before,variables=s.d.actual100_frame('early0',name)
        assert p8 in variables and str(p8)not in seeds[name]['book']
        x8,o8=base|{p8},before|{q8};assert q8 in d.BOARD-x8-before
        assert node['x']==sorted(x8)and node['o']==sorted(o8)
        domain=d.BOARD-x8-o8;assert len(domain)==109
        assert set(map(int,node['book']))|set(node['unknown'])==domain
        assert not set(map(int,node['book']))&set(node['unknown'])
        tag=f'{name}_q{q8}'
        entry=out.setdefault(tag,{'before':o8,'roots':set(),'bindings':[],'rows':{}})
        assert entry['before']==o8
        for p9 in sorted(domain):
            x9=x8|{p9};state=d.status(x9,o8)
            assert not state['win']and len(state['holes'])<=1
            entry['roots'].add(tuple(sorted(x9)))
            entry['bindings'].append([key,p9,tuple(sorted(x9))])
            if str(p9)in node['book']:
                q9,cert=node['book'][str(p9)];s.flat(cert)
                assert q9 in d.BOARD-x9-o8
                assert not state['holes']or state['holes']==[q9]
                row=[sorted(o8|{q9}),cert[0],cert[1]]
                entry['rows'].setdefault(s.encoded(row),row)
    for tag,entry in out.items():
        roots=tuple(map(frozenset,sorted(entry['roots'])))
        index={tuple(sorted(x)):i for i,x in enumerate(roots)}
        entry['roots']=roots;entry['base']=frozenset.intersection(*roots)
        entry['bindings']=[[key,p,index[tuple(x)]]for key,p,x in entry['bindings']]
        entry['rows']=list(entry['rows'].values())
        assert 3<=len(entry['base'])<9
    return out

if __name__=='__main__':
    result={key:{'base':sorted(g['base']),'before':sorted(g['before']),
                 'roots':len(g['roots']),'bindings':len(g['bindings']),'original_rows':len(g['rows'])}
            for key,g in sorted(groups().items())}
    print(json.dumps(result,sort_keys=True,indent=2))
