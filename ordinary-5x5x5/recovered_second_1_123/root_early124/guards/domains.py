"""Independent exact late93-interception guard domain."""
if not __debug__:raise RuntimeError('Assertions required')
from pathlib import Path
from itertools import combinations,product
import hashlib,json
HERE=Path(__file__).resolve().parent
ROOT=next(p for p in HERE.parents if (p/'ordinary-5x5x5/FiveCube/Board.lean').is_file())
CASE=ROOT/'ordinary-5x5x5';BOARD=frozenset(range(125))
B=frozenset((1,123,124));A=B|{33};N6=frozenset((0,4,31,62,91,120));Q=N6|{93}
def lines():
    found=set()
    for start in product(range(5),repeat=3):
        for step in product((-1,0,1),repeat=3):
            if next((p for p in step if p),0)!=1:continue
            if all(0<=start[j]+4*step[j]<5 for j in range(3)):
                found.add(frozenset(sum((start[j]+t*step[j])*(25,5,1)[j]for j in range(3))for t in range(5)))
    assert len(found)==109;return tuple(sorted(found,key=lambda e:tuple(sorted(e))))
LINES=lines()
def holes(x,o):return {next(iter(line-x))for line in LINES if not line&o and len(line&x)==4}
def won(x):return any(line<=frozenset(x)for line in LINES)
def key(x,o):return ','.join(map(str,sorted(x)))+'|'+','.join(map(str,sorted(o)))
def encoded(v):return(json.dumps(v,sort_keys=True,separators=(',',':'),allow_nan=False)+'\n').encode()
def meta(p):
    p=Path(p);raw=p.read_bytes();return {'bytes':len(raw),'sha256':hashlib.sha256(raw).hexdigest()}
def census():
    rows={}
    for line in LINES:
        if line&Q:continue
        for h in line-A:
            x7=A|(line-{h})
            if len(x7)!=7 or 93 in x7:continue
            assert not won(x7)and holes(x7,N6)=={h}
            x=x7|{93};o=N6|{h};assert len(x)==8 and len(o)==7 and not x&o and not won(x)
            k=key(x,o);assert k not in rows
            rows[k]={'x':sorted(x),'before':sorted(o),'x7':sorted(x7),'hole':h}
    assert len(rows)==48
    entries=[]
    for i,k in enumerate(sorted(rows)):
        row=rows[k];entries.append({'index':i,**row})
    return {'entries':entries,'positions':48}
