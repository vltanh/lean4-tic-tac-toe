"""Freshly verified five-slice capacity bounds; no ordinary-strategy obstruction."""
from functools import lru_cache
from itertools import product
from pathlib import Path
import hashlib,json

HERE=Path(__file__).resolve().parent
ROOT=next(p for p in HERE.parents if (p/'ordinary-5x5x5/FiveCube/Board.lean').is_file())
BOARD=frozenset(range(125))
def meta(p):
    raw=Path(p).read_bytes();return {'bytes':len(raw),'sha256':hashlib.sha256(raw).hexdigest()}
def inputs():
    paths=[HERE/n for n in ('bounds.py','verify_bounds.py','strong_capacity.cpp','actual_plane_bound.cpp','planar_bounds.json')]
    paths += [ROOT/'ordinary-5x5x5/slices'/n for n in ('noncentral_bound.cpp','square_game.hpp')]
    return {str(p.relative_to(ROOT)):meta(p)for p in paths}
@lru_cache(maxsize=1)
def values():
    report=json.loads((HERE/'verified_bounds.json').read_text())
    assert report['complete_capacity_check']is True and report['template_count']==24
    assert report['disjoint_actual_targets_bound']is True
    assert report['actual_plane_at_least10']is True and report['inputs']==inputs()
    data=json.loads((HERE/'planar_bounds.json').read_text())
    assert len(data)==4096 and all(type(v)is int and 0<=v<=25 for v in data)
    return data
def coord(p):return p//25,p//5%5,p%5
@lru_cache(maxsize=1)
def lines():
    out=set()
    for start in product(range(5),repeat=3):
        for step in product((-1,0,1),repeat=3):
            if not any(step)or next(v for v in step if v)!=1:continue
            if all(0<=start[j]+4*step[j]<5 for j in range(3)):
                out.add(frozenset(25*(start[0]+k*step[0])+5*(start[1]+k*step[1])+start[2]+k*step[2]for k in range(5)))
    assert len(out)==109;return tuple(out)
def _capacity(table,o,axis,x=()):
    o,x=frozenset(o),frozenset(x);assert not o&x and axis in (0,1,2)
    other=[i for i in range(3)if i!=axis];blocked=[0]*5;om=[0]*5;xm=[0]*5
    for p in o:
        c=coord(p);r,s=c[other[0]],c[other[1]];z=c[axis]
        blocked[z]|=(1<<r)|(1<<(5+s))
        if r==s:blocked[z]|=1<<10
        if r+s==4:blocked[z]|=1<<11
        om[z]|=1<<(5*r+s)
    for p in x:
        c=coord(p);xm[c[axis]]|=1<<(5*c[other[0]]+c[other[1]])
    local=[]
    for z,b in enumerate(blocked):
        r=5-(b&31).bit_count();c=5-((b>>5)&31).bit_count()
        lower=max(table[b],3*min(r,c),2*max(r,c))
        if min(r,c)==5:lower=max(lower,16)
        if min(r,c)>=3 and max(r,c)>=4:lower=max(lower,10)
        # D4 images of the freshly checked X0/O{4,20} local game.
        if (om[z]==((1<<4)|(1<<20))and xm[z]&((1<<0)|(1<<24)))or(om[z]==((1<<0)|(1<<24))and xm[z]&((1<<4)|(1<<20))):
            lower=max(lower,10)
        targets=[]
        for r in range(5):targets.append(sum(1<<(5*r+c)for c in range(5)))
        for c in range(5):targets.append(sum(1<<(5*r+c)for r in range(5)))
        targets += [sum(1<<(6*i)for i in range(5)),sum(1<<(4+4*i)for i in range(5))]
        targets=[e&~xm[z]for e in targets if not e&om[z]]
        if any(e.bit_count()<2 for e in targets):return 126
        def disjoint(i,used):
            if i==len(targets):return 0
            best=disjoint(i+1,used)
            if not used&targets[i]:best=max(best,1+disjoint(i+1,used|targets[i]))
            return best
        # Every disjoint live target needs its own two free support cells.
        lower=max(lower,2*disjoint(0,0))
        local.append(lower)
    crossing=sum(not(line&o)and len({coord(p)[axis]for p in line})>1 for line in lines())
    return sum(local)+2*crossing
def capacity(o,axis,x=()):return _capacity(values(),o,axis,x)
def rank(base,before):
    base,before=frozenset(base),frozenset(before);free=125-2*(len(before)+1)
    rows=[]
    for q in sorted(BOARD-base-before):
        counts=[capacity(before|{q},a,base)for a in range(3)]
        rows.append({'reply':q,'lower':counts,'axes':[a for a in range(3)if counts[a]<=free]})
    return sorted(rows,key=lambda r:(min(r['lower']),r['reply']))
