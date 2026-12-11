"""Assemble exact flat H8 books. Output is candidate-only until cold replay."""
if not __debug__:
    raise RuntimeError('Assertions required')
from copy import deepcopy
from pathlib import Path
import argparse
import json
import sys
HERE=Path(__file__).resolve().parent
sys.path.insert(0,str(HERE.parent))
from source_proof import source as s

def run(a):
    assert not a.output.exists()
    inputs={str(p.relative_to(s.ROOT)):s.meta(p)for p in (Path(__file__),a.census,a.shadows,a.repairs)}
    census=s.read(a.census);shadows=s.read(a.shadows);repairs=s.read(a.repairs)
    assert census['parents']==55 and shadows['report']['assigned_parents']==55
    assert repairs['remaining_actual_H8']==0 and repairs['positive_actual_H8']==47
    expected={(frozenset(r['x8']),s.BEFORE|{r['forced_O7']})for r in census['uncovered_actual_H8']}
    actual={}
    for row in repairs['entries']:
        x,o=s.d.cells(row['x8']),s.d.cells(row['before_o7'])
        assert (x,o) in expected and (x,o) not in actual
        q=row['reply'];s.flat(row['certificate'])
        assert q in s.BOARD-x-o
        actual[x,o]=[q,row['certificate']]
    assert set(actual)==expected and len(actual)==47
    entries=deepcopy(shadows['entries']);entries.update(deepcopy(shadows['partial_entries']))
    assert set(entries)=={str(row['index'])for row in census['rows']}
    for row in census['rows']:
        index=row['index'];x=s.d.decode(index);h=row['forced_O7'];o=s.BEFORE|{h}
        entry=entries[str(index)];node=entry['node']
        assert entry['reply']==h and node['x']==sorted(x) and node['o']==sorted(o)
        assert s.d.holes(x,s.BEFORE)=={h}
        assert set(map(int,node['book']))|set(node['unknown'])==s.BOARD-x-o
        assert not set(map(int,node['book']))&set(node['unknown'])
        for xp in node['unknown']:
            node['book'][str(xp)]=deepcopy(actual[x|{xp},o])
        node['unknown']=[]
        assert set(node['book'])=={str(p)for p in s.BOARD-x-o} and len(node['book'])==111
        for xp,(q,cert) in node['book'].items():
            xx=x|{int(xp)};assert q in s.BOARD-xx-o and not s.d.won(xx)
            forced=s.d.holes(xx,o);assert len(forced)<=1 and (not forced or forced=={q})
            s.flat(cert)
    assert all(s.meta(s.ROOT/name)==pin for name,pin in inputs.items())
    report={'format':'OWNED124-EARLY104-FORCED-BOOK-CANDIDATES-V1','candidate_only':True,
            'complete_source':False,'complete_assigned_catalog':True,'parents':55,
            'ordered_H8_bindings':55*111,'entries':entries,'input_pins':inputs}
    a.output.parent.mkdir(parents=True,exist_ok=True);a.output.write_bytes(s.d.encoded(report))
    print(json.dumps({'output':str(a.output),'parents':55,'ordered_H8_bindings':55*111,**s.meta(a.output)},sort_keys=True))

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--census',type=Path,required=True)
    p.add_argument('--shadows',type=Path,required=True);p.add_argument('--repairs',type=Path,required=True)
    p.add_argument('--output',type=Path,required=True);a=p.parse_args()
    for name in ('census','shadows','repairs','output'):setattr(a,name,getattr(a,name).resolve())
    assert a.output.is_relative_to(HERE);run(a)
