"""Exact finite guards for the prospective second123 normal route."""
if not __debug__:
    raise RuntimeError('Assertions required')
from itertools import combinations,product
from pathlib import Path
import hashlib,json

HERE=Path(__file__).resolve().parent
ROOT=next(p for p in HERE.parents if (p/'ordinary-5x5x5/FiveCube/Board.lean').is_file())
CASE=ROOT/'ordinary-5x5x5'
BOARD=frozenset(range(125));A=frozenset((1,93,123))
O5=frozenset((0,31,33,62,124));O6=O5|{91};DOUBLE=A|{4,120}

def encoded(value):
    return (json.dumps(value,sort_keys=True,separators=(',',':'))+'\n').encode()

def meta(path):
    p=Path(path);return {'bytes':p.stat().st_size,'sha256':hashlib.sha256(p.read_bytes()).hexdigest()}

def lines():
    out=set()
    for a in range(125):
        start=(a//25,a//5%5,a%5)
        for delta in product((-1,0,1),repeat=3):
            if delta==(0,0,0):continue
            pts=[tuple(start[j]+t*delta[j]for j in range(3))for t in range(5)]
            if all(0<=v<5 for p in pts for v in p):out.add(frozenset(25*x+5*y+z for x,y,z in pts))
    assert len(out)==109
    return tuple(sorted(out,key=lambda e:tuple(sorted(e))))

LINES=lines()

def won(x):return any(e<=x for e in LINES)
def holes(x,o):return {next(iter(e-x)) for e in LINES if not e&o and len(e&x)==4}
def key(x,o):return ','.join(map(str,sorted(x)))+'|'+','.join(map(str,sorted(o)))

def four_roots(base,o,size,avoid):
    free=BOARD-base-o-frozenset(avoid);out={}
    for e in LINES:
        if e&o:continue
        for h in e-base:
            need=(e-{h})-base
            if not need<=free or len(base|need)>size:continue
            for extra in combinations(sorted(free-need-{h}),size-len(base|need)):
                x=base|need|frozenset(extra)
                if not won(x):out.setdefault(x,set()).add(h)
    assert all(holes(x,o)==h and len(h)==1 for x,h in out.items())
    return out

def census():
    first=[]
    for x6,hs in four_roots(A,O5,6,(91,)).items():
        h=next(iter(hs))
        if h==91:continue
        x7=x6|{91};o6=O5|{h}
        assert not won(x7) and not holes(x7,o6)
        first.append({'kind':'first91','x':sorted(x7),'before':sorted(o6),
                      'x6':sorted(x6),'hole':h})
    first.sort(key=lambda r:(r['x'],r['before']))
    assert len(first)==32
    ordered=[];unique={}
    for r,mate in ((4,120),(120,4)):
        for x7,hs in four_roots(A|{r},O6,7,(mate,)).items():
            h=next(iter(hs));assert h not in (r,mate)
            x8=x7|{mate};o7=O6|{h}
            assert not won(x8) and not holes(x8,o7)
            assert max(len(e&x8)for e in LINES if not e&o7)<=2
            k=key(x8,o7)
            unique.setdefault(k,{'kind':'occupied_mate','x':sorted(x8),'before':sorted(o7),'hole':h})
            ordered.append({'source_x7':sorted(x7),'owned_endpoint':r,'arrival':mate,'hole':h,'target_key':k})
    occupied=sorted(unique.values(),key=lambda r:(r['x'],r['before']))
    assert len(ordered)==96 and len(occupied)==64
    rows=first+occupied
    for i,row in enumerate(rows):row['index']=i
    lookup={key(frozenset(row['x']),frozenset(row['before'])):row['index']for row in rows}
    assert len(lookup)==96
    for row in ordered:row['target_index']=lookup[row['target_key']]
    return {'format':'SECOND123-NORMAL-GUARD-DOMAIN-V1','conditional_geometry_only':True,
            'first91_roots':32,'occupied_mate_roots':64,'occupied_mate_orderings':96,
            'entries':rows,'occupied_bindings':sorted(ordered,key=lambda r:(r['source_x7'],r['arrival']))}

if __name__=='__main__':
    raw=census();(HERE/'tasks.json').write_bytes(encoded(raw))
    print(json.dumps({'first91':32,'occupied_mate':64,'ordered':96,**meta(HERE/'tasks.json')}))
