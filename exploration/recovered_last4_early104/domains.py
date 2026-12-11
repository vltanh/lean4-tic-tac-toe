"""Exact early104 H7 frames; discovery geometry only."""
if not __debug__:
    raise RuntimeError("Assertions required")
from itertools import product
from pathlib import Path
import hashlib, json, os
HERE=Path(__file__).resolve().parent
ROOT=next(p for p in HERE.parents if (p/"ordinary-5x5x5/FiveCube/Board.lean").is_file())
CASE=ROOT/"ordinary-5x5x5"
BOARD=frozenset(range(125))
GHOSTS=(63,123)

def encoded(x):
    return (json.dumps(x,sort_keys=True,separators=(",",":"),allow_nan=False)+"\n").encode()

def meta(path):
    path=Path(path);h=hashlib.sha256()
    with path.open("rb") as stream:
        for block in iter(lambda:stream.read(1<<20),b""):h.update(block)
    return {"bytes":path.stat().st_size,"sha256":h.hexdigest()}

def unique(pairs):
    out={}
    for key,value in pairs:
        if key in out:raise ValueError("Duplicate JSON key")
        out[key]=value
    return out

def bad_constant(value):
    raise ValueError("Nonfinite JSON constant")

def read(path):
    return json.loads(Path(path).read_text(),object_pairs_hook=unique,parse_constant=bad_constant)

def atomic(path,value,immutable=False):
    path=Path(path)
    if immutable:assert not path.exists()
    path.parent.mkdir(parents=True,exist_ok=True)
    tmp=path.with_name(path.name+".next")
    with tmp.open("wb") as f:
        f.write(encoded(value));f.flush();os.fsync(f.fileno())
    tmp.replace(path)

def lines():
    answer=set()
    for direction in product((-1,0,1),repeat=3):
        if not any(direction) or next(x for x in direction if x)!=1:continue
        for start in product(range(5),repeat=3):
            if not all(0<=start[j]+4*direction[j]<5 for j in range(3)):continue
            answer.add(frozenset(25*(start[0]+k*direction[0])+5*(start[1]+k*direction[1])
                                +start[2]+k*direction[2] for k in range(5)))
    assert len(answer)==109
    return tuple(sorted(answer,key=lambda e:tuple(sorted(e))))
LINES=lines()

def status(x,o):
    x,o=frozenset(x),frozenset(o)
    live=[line for line in LINES if not line&o]
    holes={next(iter(e-x))for e in live if len(e&x)==4}
    tails=[e-x for e in live if len(e&x)==3]
    return {"win":any(e<=x for e in live),"holes":sorted(holes),
            "fork":any(a!=b and a&b for i,a in enumerate(tails)for b in tails[:i]),
            "maximum":max((len(e&x)for e in live),default=0)}

def capacity(o,axis):
    o=frozenset(o);coord=lambda p:(p//25,p//5%5,p%5)
    other=[a for a in range(3)if a!=axis]
    live=[e for e in LINES if not e&o];total=0
    for z in range(5):
        rows,cols=set(),set()
        for e in live:
            points=[coord(p)for p in e]
            if not all(c[axis]==z for c in points):continue
            if len({c[other[0]]for c in points})==1:rows.add(points[0][other[0]])
            elif len({c[other[1]]for c in points})==1:cols.add(points[0][other[1]])
        r,c=len(rows),len(cols);bound=max(3*min(r,c),2*max(r,c))
        if {r,c}=={3,4}:bound=max(bound,10)
        if not any(coord(p)[axis]==z for p in o):bound=max(bound,16)
        total+=bound
    return total+2*sum(len({coord(p)[axis]for p in e})>1 for e in live)

def frame(ghost):
    assert type(ghost)is int and ghost in GHOSTS
    mate=123 if ghost==63 else 63
    base=frozenset({0,1,4,104,ghost})
    before=frozenset({3,20,33,62,93,mate})
    variables=tuple(sorted(BOARD-base-before))
    assert len(variables)==114
    roots=tuple(base|{variables[i],variables[j]}for j in range(1,114)for i in range(j))
    assert len(roots)==6441
    forced={}
    for index,x in enumerate(roots):
        s=status(x,before)
        assert not s["win"] and not s["fork"] and len(s["holes"])<=1
        if s["holes"]:forced[index]=s["holes"][0]
    assert forced=={1056:78,1152:79,2436:52,2461:26,2509:54,2533:29}
    for p in variables:
        s=status(base|{p},before)
        assert not s["win"] and not s["holes"] and not s["fork"]
    return {"ghost":ghost,"base":base,"before":before,"variables":variables,
            "roots":roots,"forced":forced,"mandatory_book":[1056]}

def reserve(ghost,index):
    f=frame(ghost);assert index in f["forced"]
    x=f["roots"][index];q=f["forced"][index];o=f["before"]|{q}
    children=tuple(sorted(BOARD-x-o));assert len(children)==111
    for p in children:
        s=status(x|{p},o)
        assert not s["win"] and not s["holes"] and not s["fork"]
    return x,o,children

if __name__=="__main__":
    print(json.dumps({str(g):{"roots":len(frame(g)["roots"]),"forced":frame(g)["forced"],
                             "mandatory_book":frame(g)["mandatory_book"]}for g in GHOSTS}))
