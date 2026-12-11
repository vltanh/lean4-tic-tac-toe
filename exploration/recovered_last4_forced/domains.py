"""Exact 112 forced primary parents and their finite pure H8 obligations."""
if not __debug__:
    raise RuntimeError("Assertions required")
from itertools import product, combinations
from math import comb
from functools import lru_cache
from pathlib import Path
import hashlib, json, os
HERE=Path(__file__).resolve().parent
ROOT=next(p for p in HERE.parents if (p/"ordinary-5x5x5/FiveCube/Board.lean").is_file())
CASE=ROOT/"ordinary-5x5x5"
BOARD=frozenset(range(125))
GHOSTS=(41,83)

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

def read(path,max_bytes=32*1024*1024):
    path=Path(path);assert path.stat().st_size<=max_bytes
    return json.loads(path.read_text(),object_pairs_hook=unique,parse_constant=bad_constant)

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

def flat(cert):
    return (isinstance(cert,list) and len(cert)==2 and type(cert[0]) is int
            and cert[0] in range(3) and isinstance(cert[1],list) and len(cert[1])==5
            and all(type(m) is int and 0<=m<1<<25 for m in cert[1]))

@lru_cache(maxsize=2)
def frame(ghost):
    assert type(ghost) is int and ghost in GHOSTS
    mate=83 if ghost==41 else 41
    base=frozenset({0,1,4,ghost})
    before=frozenset({3,20,33,62,104,mate})
    variables=tuple(sorted(BOARD-base-before))
    assert len(variables)==115
    ranks={p:i for i,p in enumerate(variables)}
    parents={};forced={}
    # Every live line has at most one fixed X. With only three variable X
    # marks, every current four is therefore exactly one of these omissions.
    for line in LINES:
        if line&before:continue
        assert len(line&base)<=1
        if len(line&base)!=1:continue
        free=line-base
        assert len(free)==4
        for h in sorted(free):
            extra=free-{h};x=base|extra
            i,j,k=sorted(ranks[p] for p in extra)
            index=i+comb(j,2)+comb(k,3)
            s=status(x,before)
            assert len(x)==7 and not s["win"] and s["holes"]==[h]
            if index in forced:assert forced[index]==h and parents[index]==x
            forced[index]=h;parents[index]=x
    assert len(parents)==len(forced)==56
    return {"ghost":ghost,"base":base,"before":before,"variables":variables,
            "parents":dict(sorted(parents.items())),"forced":dict(sorted(forced.items()))}

def index_of(ghost,x7):
    f=frame(ghost);x=frozenset(x7)
    assert len(x)==7 and f["base"]<=x and not x&f["before"]
    ranks={p:i for i,p in enumerate(f["variables"])}
    i,j,k=sorted(ranks[p] for p in x-f["base"])
    return i+comb(j,2)+comb(k,3)

def reserve(ghost,index):
    f=frame(ghost)
    assert type(index) is int and index in f["forced"]
    x=f["parents"][index];q=f["forced"][index];o=f["before"]|{q}
    children=tuple(sorted(BOARD-x-o))
    assert len(x)==len(o)==7 and len(children)==111 and not x&o
    for p in children:
        s=status(x|{p},o)
        assert not s["win"] and not s["holes"] and not s["fork"]
    return x,o,children

def geometry():
    frames=[]
    for ghost in GHOSTS:
        f=frame(ghost);rows=[];fours=forks=0
        for index,x7 in f["parents"].items():
            x,o,children=reserve(ghost,index);cf=[];ck=[]
            for p in children:
                s=status(x|{p},o)
                if s["holes"]:cf.append([p,s["holes"][0]])
                if s["fork"]:ck.append(p)
            fours+=len(cf);forks+=len(ck)
            rows.append({"index":index,"hole":f["forced"][index],"x7":sorted(x7),
                         "o7":sorted(o),"child_fours":cf,"child_forks":ck,"children":111})
        frames.append({"ghost":ghost,"base":sorted(f["base"]),
                       "before_o6":sorted(f["before"]),"variables":115,"raw_h7":246905,
                       "forced_h7":56,"required_h8":6216,"h8_single_fours":fours,
                       "h8_forks":forks,"groups":len(set(f["forced"].values())),"parents":rows})
    return {"format":"LAST4-FORCED-RECOVERY-GEOMETRY-V1","line_count":109,"frames":frames,
            "total_parents":112,"total_h8":12432,
            "total_groups":sum(f["groups"] for f in frames)}

if __name__=="__main__":
    expected=read(HERE/"geometry.json")
    actual=geometry()
    assert actual==expected
    print(json.dumps({"geometry_matches_independent_js":True,
                      "parents":112,"H8":12432,"groups":actual["total_groups"]}))
