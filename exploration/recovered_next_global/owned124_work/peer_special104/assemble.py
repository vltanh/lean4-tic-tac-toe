"""Normalize candidate H8 coverage; only the independent verifier proves it."""
if not __debug__:
    raise RuntimeError('Assertions are required.')
import argparse
import json
from pathlib import Path
import domains as d

def main():
    p=argparse.ArgumentParser();p.add_argument('--table',type=Path,required=True)
    p.add_argument('--output',type=Path,required=True)
    p.add_argument('--late',type=Path)
    a=p.parse_args()
    assert not a.output.exists()
    table=d.read(a.table)
    assert table['format']=='OWNED124-SPECIAL104-H8-CANDIDATES-V1'
    assert table['base_x']==sorted(d.BASE)and table['before_o']==sorted(d.O)
    roots,bindings=d.child_domain()
    coverage=table['coverage'];supports=table['supports']
    assert len(coverage)==len(roots)==3528
    assert all(type(t)is int and 0<=t<=len(supports)for t in coverage)
    late=d.read(a.late)if a.late else{}
    assert set(late)=={str(i)for i,t in enumerate(coverage)if not t}
    def at(i):
        if not coverage[i]:
            q,node=late[str(i)]
            assert type(q)is int and q in d.BOARD-roots[i]-d.O
            assert isinstance(node,dict)and set(node)=={'x','o','book','unknown'}
            assert node['x']==sorted(roots[i])and node['o']==sorted(d.O|{q})
            return[q,node]
        raw,axis,masks=supports[coverage[i]-1]
        oo=frozenset(raw);assert len(oo)==8 and d.O<oo and not oo&roots[i]
        q,=oo-d.O
        hs=d.holes(roots[i],d.O,d.LINES)
        assert not hs or hs=={q}
        return[q,[axis,masks]]
    entries={}
    for index,x in d.targets().items():
        entries[str(index)]={'x':sorted(x),'o':sorted(d.O),'unknown':[],
                            'book':{str(p):at(i)for p,i in bindings[index].items()}}
    result={'format':'OWNED124-SPECIAL104-FINITE-SOURCE-V1','candidate_only':True,
            'complete_source':False,'post_round':7,'required':32,'entries':entries}
    a.output.parent.mkdir(parents=True,exist_ok=True)
    a.output.write_text(json.dumps(result,sort_keys=True,separators=(',',':'))+'\n')
    print(json.dumps({'candidate_only':True,'roots':32,'bindings':3552,
                      'distinct_children':3528,'late_children':len(late),'bytes':a.output.stat().st_size}))

if __name__=='__main__':main()
