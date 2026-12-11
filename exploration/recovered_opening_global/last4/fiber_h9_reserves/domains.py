"""Exact twelve forced H8 roots; no discovery result is a geometry premise."""
if not __debug__:
    raise RuntimeError("Assertions required")
from pathlib import Path
from itertools import combinations
from functools import lru_cache
import hashlib,json,os

HERE=Path(__file__).resolve().parent
ROOT=next(p for p in HERE.parents if (p/'ordinary-5x5x5/FiveCube/Board.lean').is_file())
CASE=ROOT/'ordinary-5x5x5'
ENGINE_HOME=ROOT/'exploration/recovered_last4_quiet/hall_engine'
CONTROLLER=HERE.parent/'components_controller'
TASK_FILE=CONTROLLER/'fiber_h9_tasks.json'
BOARD=frozenset(range(125))
FRAMES={
 'both_primary_63':([0,1,4,41,63,83],[3,20,33,62,93,104,123],[648,4222]),
 'early93_43':([0,1,4,43,93,104],[3,20,24,33,62,81,100],[966,2366,2390,2438,2461,5519]),
 'early93_81':([0,1,4,81,93,104],[3,20,24,33,43,62,100],[966,2366,2438,2461]),
}

def encoded(value):
    return (json.dumps(value,sort_keys=True,separators=(',',':'),allow_nan=False)+'\n').encode()
def unique(pairs):
    out={}
    for k,v in pairs:
        if k in out:raise ValueError('Duplicate key')
        out[k]=v
    return out
def bad_constant(value):raise ValueError('Nonfinite JSON')
def read(path):
    path=Path(path);assert path.stat().st_size<=32<<20
    return json.loads(path.read_text(),object_pairs_hook=unique,parse_constant=bad_constant)
def meta(path):
    p=Path(path);h=hashlib.sha256()
    with p.open('rb') as f:
        for b in iter(lambda:f.read(1<<20),b''):h.update(b)
    return {'bytes':p.stat().st_size,'sha256':h.hexdigest()}
def atomic(path,value,immutable=False):
    p=Path(path)
    if immutable:assert not p.exists()
    p.parent.mkdir(parents=True,exist_ok=True);q=p.with_name(p.name+'.next')
    with q.open('wb') as f:
        f.write(encoded(value));f.flush();os.fsync(f.fileno())
    q.replace(p)
def flat(c):
    return (isinstance(c,list) and len(c)==2 and type(c[0])is int and c[0]in range(3)
            and isinstance(c[1],list) and len(c[1])==5
            and all(type(m)is int and 0<=m<1<<25 for m in c[1]))

def lines():
    points=[(p//25,p//5%5,p%5)for p in range(125)];out=set()
    for a,b in combinations(range(125),2):
        delta=[points[b][j]-points[a][j]for j in range(3)]
        if not all(t in (-4,0,4)for t in delta):continue
        out.add(frozenset(sum((points[a][j]+k*delta[j]//4)*(25,5,1)[j]
                             for j in range(3))for k in range(5)))
    assert len(out)==109
    return tuple(sorted(out,key=lambda e:tuple(sorted(e))))
LINES=lines()
def status(x,o):
    x,o=frozenset(x),frozenset(o);live=[e for e in LINES if not e&o]
    holes={next(iter(e-x))for e in live if len(e&x)==4}
    tails=[e-x for e in live if len(e&x)==3]
    return {'win':any(e<=x for e in live),'holes':sorted(holes),
            'fork':any(a!=b and a&b for i,a in enumerate(tails)for b in tails[:i]),
            'maximum':max(map(lambda e:len(e&x),live),default=0)}
def capacity(o,axis):
    o=frozenset(o);coord=lambda p:(p//25,p//5%5,p%5);other=[j for j in range(3)if j!=axis]
    live=[e for e in LINES if not e&o];total=0
    for z in range(5):
        rows,cols=set(),set()
        for e in live:
            ps=[coord(p)for p in e]
            if not all(p[axis]==z for p in ps):continue
            if len({p[other[0]]for p in ps})==1:rows.add(ps[0][other[0]])
            elif len({p[other[1]]for p in ps})==1:cols.add(ps[0][other[1]])
        r,c=len(rows),len(cols);n=max(3*min(r,c),2*max(r,c))
        if {r,c}=={3,4}:n=max(n,10)
        if not any(coord(p)[axis]==z for p in o):n=max(n,16)
        total+=n
    return total+2*sum(len({coord(p)[axis]for p in e})>1 for e in live)

def variables(frame):
    bx,oo,_=FRAMES[frame];v=tuple(sorted(BOARD-set(bx)-set(oo)));assert len(v)==112
    return v
def index_of(frame,x8):
    bx,oo,_=FRAMES[frame];x=frozenset(x8)
    assert len(x)==8 and set(bx)<=x and not x&set(oo)
    v=variables(frame);i,j=sorted(v.index(p)for p in x-set(bx))
    return i+j*(j-1)//2
def root_at(frame,index):
    v=variables(frame);j=1
    while j*(j+1)//2<=index:j+=1
    i=index-j*(j-1)//2
    assert 0<=i<j<112
    return frozenset(FRAMES[frame][0])|{v[i],v[j]}

@lru_cache(maxsize=1)
def tasks():
    raw=read(TASK_FILE)
    assert raw['format']=='LAST4-FIBER-H9-TASKS-V1'
    pin=raw['domain'];p=(ROOT/pin['path']).resolve();p.relative_to(ROOT)
    assert meta(p)=={k:pin[k]for k in ('bytes','sha256')}
    expected={(f,i)for f,(_,_,indices)in FRAMES.items()for i in indices}
    out={}
    for t in raw['tasks']:
        f,i=t['frame'],t['index'];assert (f,i)in expected and (f,i)not in out
        x=root_at(f,i);before=frozenset(FRAMES[f][1]);s=status(x,before)
        assert not s['win'] and s['holes']==[t['reply']]
        o=before|{t['reply']};children=tuple(sorted(BOARD-x-o))
        assert t['x']==sorted(x) and t['before_o7']==sorted(before) and t['o']==sorted(o)
        assert t['children']==list(children) and len(children)==109
        assert status(x,o)['maximum']<=2
        for p in children:
            z=status(x|{p},o);assert not z['win'] and not z['holes'] and not z['fork']
        out[f,i]={'frame':f,'index':i,'x':x,'before':before,'reply':t['reply'],'o':o,'children':children}
    assert set(out)==expected and len(out)==12
    return out

if __name__=='__main__':
    print(json.dumps({'tasks':len(tasks()),'H9_children':sum(len(t['children'])for t in tasks().values()),
                      'all_H9_quiet':True,'source_complete':False},sort_keys=True))
