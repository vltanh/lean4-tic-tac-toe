"""The six exact virtual ghost100 tasks and their complete next-X domains."""
if not __debug__:
    raise RuntimeError('Assertions required')
from itertools import combinations,product
from pathlib import Path
from functools import lru_cache
import hashlib,json
HERE = Path(__file__).resolve().parent
ROOT = next(p for p in HERE.parents if (p/'ordinary-5x5x5/FiveCube/Board.lean').is_file())
CASE = ROOT/'ordinary-5x5x5';BOARD = frozenset(range(125))
BASE = frozenset((0,1,91,100,120));O = frozenset((24,31,33,43,62,81,124))
TASKS = HERE.parent/'special100_tasks.json'
TASK_SHA = 'e95f1d093295bac19dea5c07234854b47d7d062ee3f03961f4ac6fc242437616'
PAIRS = {1787:(19,67),5477:(19,115),5520:(67,115),3072:(76,86),3810:(76,96),3819:(86,96)}

def meta(p):
    raw=Path(p).read_bytes();return {'bytes':len(raw),'sha256':hashlib.sha256(raw).hexdigest()}

def read(p):return json.loads(Path(p).read_text())

def lines():
    out=set()
    for v in product((-1,0,1),repeat=3):
        if next((n for n in v if n),0)!=1:continue
        for a in product(range(5),repeat=3):
            if all(0<=a[j]+4*v[j]<5 for j in range(3)):
                out.add(frozenset(sum((a[j]+t*v[j])*(25,5,1)[j]for j in range(3))for t in range(5)))
    assert len(out)==109;return tuple(out)
LINES=lines()

def status(x,o):
    x,o=frozenset(x),frozenset(o);live=[line for line in LINES if not line&o]
    holes={next(iter(line-x))for line in live if len(line&x)==4}
    tails=[line-x for line in live if len(line&x)==3]
    return {'win':any(line<=x for line in live),'holes':sorted(holes),
            'fork':any(a!=b and a&b for a,b in combinations(tails,2))}

@lru_cache(maxsize=1)
def tasks():
    assert meta(TASKS)['sha256']==TASK_SHA
    raw=read(TASKS);assert raw['complete_source']is False
    rows={row['index']:row for row in raw['entries']};assert set(rows)==set(PAIRS)
    for i,pair in PAIRS.items():
        row=rows[i];x=BASE|set(pair)
        assert row['x']==sorted(x)and row['o']==sorted(O)and row['requires_pure_MB']is True
        assert row['next_X']==sorted(BOARD-x-O)and len(row['next_X'])==111
        state=status(x,O);assert not state['win']and not state['holes']and not state['fork']
    return rows

@lru_cache(maxsize=1)
def child_domain():
    unique={frozenset(row['x'])|{p}for row in tasks().values()for p in row['next_X']}
    roots=tuple(sorted(unique,key=lambda x:tuple(sorted(x))));index={x:i for i,x in enumerate(roots)}
    bindings=[(key,p,index[frozenset(row['x'])|{p}])for key,row in sorted(tasks().items())for p in row['next_X']]
    assert len(bindings)==666 and len(roots)==662
    for x in roots:
        state=status(x,O);assert len(x)==8 and not state['win']and len(state['holes'])<=1
    return roots,tuple(bindings)
