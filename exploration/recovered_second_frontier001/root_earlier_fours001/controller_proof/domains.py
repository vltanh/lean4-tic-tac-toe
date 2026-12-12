"""Independent finite domain for the earlier forty ordinary forced guards."""
if not __debug__:
    raise RuntimeError('Assertions required')
from itertools import combinations,product
from pathlib import Path
import hashlib,json

HERE=Path(__file__).resolve().parent
ROOT=next(p for p in HERE.parents if(p/'ordinary-5x5x5/FiveCube/Board.lean').is_file())
CASE=ROOT/'ordinary-5x5x5';BOARD=frozenset(range(125))
O3=frozenset((0,31,62));O4=O3|{124};O5=O4|{33}
BASE4=frozenset((1,));BASE5=frozenset((1,93))
IDENTITY=tuple(range(125))
XY=tuple(25*(p//5%5)+5*(p//25)+p%5 for p in range(125))
R=(1,0,2,4,3)
M52=tuple(25*R[p//5%5]+5*R[p//25]+R[p%5] for p in range(125))
MOTIONS={'identity':IDENTITY,'xy':XY,'m52':M52}
FRAMES={
    'main':(frozenset((1,33,93)),frozenset((0,4,31,62,63,124))),
    'intercept4':(frozenset((1,4,33,93)),frozenset((0,31,62,63,120,124))),
    'midpoint':(frozenset((1,33,63,93)),frozenset((0,3,24,31,62,124))),
}
RETIMING=HERE.parent/'retiming001.json'
RETIMING_AUTH={'bytes':7308,'sha256':'6720499d952781b2e016cd50706d553583f9f76658b690b9da0f10d68a8e2d21'}

def encoded(obj):return(json.dumps(obj,sort_keys=True,separators=(',',':'),allow_nan=False)+'\n').encode()
def meta(path):
    h=hashlib.sha256();size=0
    with Path(path).open('rb')as stream:
        for part in iter(lambda:stream.read(1<<20),b''):h.update(part);size+=len(part)
    return{'bytes':size,'sha256':h.hexdigest()}
def read(path):
    def unique(pairs):
        out=dict(pairs);assert len(out)==len(pairs);return out
    def bad(v):raise ValueError(v)
    raw=Path(path).read_bytes();assert len(raw)<=16<<20
    return json.loads(raw,object_pairs_hook=unique,parse_constant=bad)
def cells(raw):
    assert isinstance(raw,(list,tuple,set,frozenset))and all(type(p)is int and p in BOARD for p in raw)
    out=frozenset(raw);assert len(out)==len(raw);return out
def image(raw,motion='identity'):
    m=MOTIONS[motion];return frozenset(m[p]for p in cells(raw))
def lines():
    result=set()
    for delta in product((-1,0,1),repeat=3):
        if not any(delta)or next(p for p in delta if p)<0:continue
        for start in product(range(5),repeat=3):
            if all(0<=start[j]+4*delta[j]<5 for j in range(3)):
                result.add(frozenset(sum((start[j]+k*delta[j])*(25,5,1)[j]for j in range(3))for k in range(5)))
    assert len(result)==109;return tuple(sorted(result,key=lambda e:tuple(sorted(e))))
LINES=lines()
def won(x):return any(e<=x for e in LINES)
def holes(x,o):return frozenset(next(iter(e-x))for e in LINES if not e&o and len(e&x)==4)

def forced_roots(base,before,n):
    out={}
    for edge in LINES:
        if edge&before:continue
        for h in edge-base:
            seed=base|(edge-{h});missing=n-len(seed)
            if missing<0:continue
            for extra in combinations(sorted(BOARD-seed-before-{h}),missing):
                x=seed|frozenset(extra)
                if won(x):continue
                hs=holes(x,before);assert hs=={h}
                assert x not in out or out[x]==h;out[x]=h
    return dict(sorted(out.items(),key=lambda row:tuple(sorted(row[0]))))
FOURTH=forced_roots(BASE4,O3,4);FIFTH=forced_roots(BASE5,O4,5)
assert len(FOURTH)==8 and len(FIFTH)==32
for name,m in MOTIONS.items():
    assert set(m)==BOARD and all(m[m[p]]==p for p in BOARD)
    assert{image(e,name)for e in LINES}==set(LINES)
assert image(O3,'m52')==O3 and M52[1]==30 and M52[124]==93 and M52[93]==124

def entry(raw,before):
    x,o=cells(raw),cells(before)
    assert not x&o and len(x)==len(o)+1 and not won(x)
    if o==O3:assert x in FOURTH;return x,o,FOURTH[x],'fourth'
    assert o==O4 and x in FIFTH;return x,o,FIFTH[x],'fifth'

def retiming():
    assert meta(RETIMING)==RETIMING_AUTH
    r=read(RETIMING)
    assert r['geometry_only']is True and r['complete_earlier_guard_source']is False
    assert r['fourth_roots']==8 and r['fifth_roots']==32
    for name,pin in r['proof_inputs'].items():assert meta(ROOT/name)==pin
    return r

def owned33_route(x5,xp):
    h=FIFTH[x5];assert 33 in x5 and h in(3,63)
    if h==63:return(120,'intercept4','identity')if xp==4 else(4,'main','identity')
    return(104,'midpoint','xy')if xp==24 else(24,'midpoint','identity')
