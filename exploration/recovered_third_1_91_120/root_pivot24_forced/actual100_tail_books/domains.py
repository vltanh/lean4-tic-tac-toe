"""Candidate geometry for actual early100 tails; no theorem or native truth."""
if not __debug__:raise RuntimeError('Assertions required')
from pathlib import Path
import sys,json,hashlib
from itertools import combinations
HERE=Path(__file__).resolve().parent
sys.path.insert(0,str(HERE.parent))
from source_proof import source as s
ROOT,CASE,BOARD,LINES=s.ROOT,s.CASE,s.BOARD,s.d.LINES
SEED=HERE.parent/'early100_neighbors003/report.json'

def meta(path):return s.meta(path)
def read(path):return s.read(path)

def status(x,o):
    x,o=frozenset(x),frozenset(o);live=[line for line in LINES if not line&o]
    holes={next(iter(line-x))for line in live if len(line&x)==4}
    tails=[line-x for line in live if len(line&x)==3]
    return {'win':any(line<=x for line in live),'holes':sorted(holes),
            'fork':any(a!=b and a&b for a,b in combinations(tails,2))}

def seed():
    raw=read(SEED);assert raw['candidate_only']is True and raw['complete_source']is False
    assert set(raw['entries'])==set(s.d.roots('early0'))
    for name,node in raw['entries'].items():
        base,before,variables=s.d.actual100_frame('early0',name)
        assert node['x']==sorted(base)and node['o']==sorted(before)
        assert set(node['book'])<={str(p)for p in variables}
        for key,(q,cert)in node['book'].items():
            assert str(int(key))==key and type(q)is int and q in BOARD-base-before-{int(key)}
            if cert=='OWIN':assert s.d.won(before|{q})
            else:s.flat(cert)
    assert sum(len(node['book'])for node in raw['entries'].values())==636
    return raw['entries']
