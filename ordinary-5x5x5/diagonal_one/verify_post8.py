"""Independent replay of complete ordinary post-X8 covers."""
from itertools import combinations
from math import comb
from pathlib import Path
from time import monotonic
import array,json,sys
ROOT=Path(__file__).resolve().parent
sys.path.insert(0,str(ROOT.parent))
from three_round import verify as v
from diagonal_one.storage import read_json,read_coverage
LINESETS=tuple(frozenset(line) for line in v.LINES)

def verify(path):
    start=monotonic();path=Path(path);d=read_json(path)
    assert d['format'] in {'five-cube-post8-v1','five-cube-post8-v2'}
    x,o=v.cells(d['base_x']),v.cells(d['base_o']);assert not x&o and len(o)==7 and not v.won(o)
    degree=d['degree'];assert len(x)+degree==8
    vv=sorted(v.BOARD-x-o);assert vv==d['variables'];rank={p:i for i,p in enumerate(vv)}
    assert d['total']==comb(len(vv),degree)
    cv=read_coverage(path);assert len(cv)==d['total']
    excluded=set();checked=0;late=set();repairs=d.get('late_repairs',{})
    assert isinstance(repairs,dict)
    for vs in combinations(vv,degree):
        i=sum(comb(rank[p],j) for j,p in enumerate(vs,1));xx=x|set(vs)
        if v.won(xx):excluded.add(i);assert cv[i]==0xffffffff;continue
        token=cv[i]
        if token==0xfffffffe:
            assert d['format']=='five-cube-post8-v2';row=repairs[str(i)];late.add(str(i))
            q=row['reply'];assert type(q)is int and q in v.BOARD-xx-o
            assert v.cells(row['x'])==xx and v.cells(row['o'])==o and row.get('unknown',[])==[]
            v.verify_node(row['certificate'],(xx,o|{q}))
        else:
            assert 0<token<=len(d['supports']),(d['name'],vs,'uncovered')
            final,a,ms=d['supports'][token-1];final=v.cells(final);assert o<final and len(final)==8 and not final&xx
            v.check_cert(xx,final,[a,ms])
        checked+=1
    assert excluded==set(d['excluded_win_indices'])
    assert set(repairs)==late
    assert checked==d['target']==d['covered']
    print(path.name,'VERIFIED',checked,'nonwinning tuples',len(excluded),'genuine X-win exclusions',
          len(d['supports']),'handoffs',len(late),'late books','seconds',round(monotonic()-start,3),flush=True)

if __name__=='__main__':
    for path in sys.argv[1:]:verify(path)
