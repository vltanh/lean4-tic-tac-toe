"""Normalize complete H8 candidates into six finite pure source books."""
if not __debug__:raise RuntimeError('Assertions required')
import argparse
from copy import deepcopy
from pathlib import Path
if __package__:
    from . import source as s
else:
    import source as s
d=s.d

def run(table_path,root=None,flat_path=None,late_path=None):
    root=s.folder(root);assert not root.exists()
    table=s.read(table_path);assert table['candidate_only']is True and table['complete_source']is False
    assert table['base_x']==sorted(d.BASE)and table['before_o']==sorted(d.O)
    roots,bindings=d.child_domain();cov=table['coverage'];assert len(cov)==len(roots)
    supports=table['supports'];assert all(type(t)is int and 0<=t<=len(supports)for t in cov)
    late=s.read(late_path)['entries']if late_path else {};flats=s.read(flat_path)['entries']if flat_path else {}
    assert set(late)<={str(i)for i in range(len(roots))}and set(flats)<={str(i)for i in d.PAIRS}
    index={x:i for i,x in enumerate(roots)};entries={}
    for i,row in d.tasks().items():
        x,o=frozenset(row['x']),frozenset(row['o'])
        if str(i)in flats:
            value=flats[str(i)];assert value['x']==sorted(x)and value['o']==sorted(o)
            payload=deepcopy(value['certificate']);s.flat(payload)
        else:
            book={}
            for xp in sorted(d.BOARD-x-o):
                j=index[x|{xp}];token=cov[j]
                if token:
                    oo,axis,masks=supports[token-1];assert oo==sorted(set(oo))and len(oo)==8 and o<=set(oo)
                    q,=set(oo)-o;assert q in d.BOARD-x-o-{xp};value=[axis,list(masks)];s.flat(value)
                else:
                    q,value=late[str(j)];assert type(q)is int and q in d.BOARD-x-o-{xp}
                    value=deepcopy(value)
                book[str(xp)]=[q,value]
            payload={'x':sorted(x),'o':sorted(o),'book':book,'unknown':[]}
        entries[str(i)]={'x':sorted(x),'o':sorted(o),'payload':payload}
    raw={'format':s.FORMAT,'entries':entries};_,maximum=s.validate(raw)
    paths=[Path(table_path).resolve(),*([Path(flat_path).resolve()]if flat_path else []),*([Path(late_path).resolve()]if late_path else [])]
    pins={str(p.relative_to(s.ROOT)):s.meta(p)for p in paths}
    s.atomic(root/'catalog.json',raw)
    provenance={'candidate_only':True,'complete_source':False,'inputs':pins,'proof_code':s.code_inputs(),
                'max_remaining':maximum,'catalog':s.meta(root/'catalog.json')}
    s.atomic(root/'provenance.json',provenance);return provenance

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--table',type=Path,required=True);p.add_argument('--flat',type=Path)
    p.add_argument('--late',type=Path);p.add_argument('--root',type=Path);a=p.parse_args()
    r=run(a.table,a.root,a.flat,a.late);print(s.encoded({k:v for k,v in r.items()if k not in('inputs','proof_code')}).decode(),end='')
