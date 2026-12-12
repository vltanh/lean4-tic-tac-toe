"""Normalize a complete one-root candidate; no full-family receipt."""
if not __debug__:raise RuntimeError('Assertions required')
from pathlib import Path
from copy import deepcopy
import argparse,json
import domains as d
s=d.s

def main():
    p=argparse.ArgumentParser();p.add_argument('--table',type=Path,required=True);p.add_argument('--out',type=Path,required=True);a=p.parse_args()
    out=a.out.resolve();assert out.parent==d.HERE and not out.exists();out.mkdir()
    table=d.read(a.table);assert table['candidate_only']is True and table['complete_source']is False
    q7=table['reply'];o=d.BEFORE|{q7};assert q7 in d.BOARD-d.X-d.BEFORE
    variables=sorted(d.BOARD-d.X-o)
    assert table['x7']==sorted(d.X)and table['o7']==sorted(o)and table['variables']==variables
    assert len(variables)==111 and len(table['coverage'])==111
    rows=table['supports'];assert all(type(t)is int and 1<=t<=len(rows)for t in table['coverage'])
    book={}
    for xp,token in zip(variables,table['coverage']):
        raw,axis,masks=rows[token-1];oo=frozenset(raw);x=d.X|{xp}
        assert raw==sorted(oo)and len(oo)==8 and o<oo and not x&oo
        q,=oo-o;cert=[axis,deepcopy(masks)];s.flat(cert)
        h=d.status(x,o)['holes'];assert not h or h==[q]
        book[str(xp)]=[q,cert]
    node={'x':sorted(d.X),'o':sorted(o),'book':book,'unknown':[]};assert s.check_node(node,d.X,o,{})==1
    catalog={'candidate_only':True,'complete_source':False,'entries':{str(d.INDEX):{'reply':q7,'node':node}}}
    s.atomic(out/'catalog.json',catalog)
    provenance={'candidate_only':True,'complete_source':False,'parent_index':d.INDEX,
                'inputs':{str(Path(a.table).resolve().relative_to(d.ROOT)):d.meta(a.table),
                          str(Path(__file__).relative_to(d.ROOT)):d.meta(__file__)},
                'catalog':d.meta(out/'catalog.json')}
    s.atomic(out/'provenance.json',provenance)
    print(json.dumps({'index':d.INDEX,'reply':q7,'children':111,'catalog':d.meta(out/'catalog.json')}),flush=True)
if __name__=='__main__':main()
