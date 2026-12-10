"""Independent replay of the 6x6x6 Maker--Breaker certificate.
Compile local_exact.cpp beside this file. Run with the strategy JSON pathname.
"""
from concurrent.futures import ThreadPoolExecutor, as_completed
from collections import Counter
from hashlib import sha256
from pathlib import Path
import argparse
import itertools
import json
import subprocess

def encode(c):
    return c[0] + 6*c[1] + 36*c[2]

def geometric_board():
    coords=list(itertools.product(range(6),repeat=3))
    lines=set()
    for a,b in itertools.combinations(coords,2):
        if not all(abs(x-y) in (0,5) for x,y in zip(a,b)):continue
        edge=tuple(sorted(encode(tuple((x*(5-t)+y*t)//5 for x,y in zip(a,b))) for t in range(6)))
        lines.add(edge)
    assert len(lines)==148
    return sorted(lines)

def opening_coverage(roots,lines):
    # Generate explicit permutations. Check each as a hypergraph
    # automorphism, then exhaust its action on the three starting points.
    points=[(i%6,i//6%6,i//36) for i in range(216)]
    def exchange(x,a,b):
        if x==a:return b
        if x==b:return a
        if x==5-a:return 5-b
        if x==5-b:return 5-a
        return x
    gs=[]
    for g in (lambda p:(p[1],p[0],p[2]), lambda p:(p[0],p[2],p[1]),
              lambda p:(5-p[0],p[1],p[2]),
              lambda p:tuple(exchange(x,0,1) for x in p),
              lambda p:tuple(exchange(x,1,2) for x in p)):
        perm=[encode(g(p)) for p in points]
        assert set(perm)==set(range(216))
        assert {tuple(sorted(perm[p] for p in e)) for e in lines}==set(lines)
        gs.append(perm)
    closure=set(roots);todo=list(roots)
    while todo:
        p=todo.pop()
        for g in gs:
            if g[p] not in closure:closure.add(g[p]);todo.append(g[p])
    assert len(closure)==216

def chunk_run(args):
    batch,exe=args
    data=''.join(str(len(g))+' '+' '.join(format(e,'x') for e in g)+'\n' for g in batch)
    proc=subprocess.run([exe],input=data,text=True,capture_output=True,check=True)
    values=list(map(int,proc.stdout.split()))
    assert len(values)==len(batch)
    if any(values):raise ValueError(f'Maker-winning local subgame: {batch[values.index(1)]}')
    return len(batch)

def verify(path,exe,workers):
    if not __debug__:raise RuntimeError('Run without Python optimization.')
    source=path.read_bytes();strategy=json.loads(source)
    print('SHA256',sha256(source).hexdigest(),flush=True)
    lines=geometric_board();board=set(range(216))
    assert strategy['board_size']==6
    opening_coverage([int(x) for x in strategy['roots']],lines)
    comps=strategy['components'];checked=[]
    for ids,pts in comps:
        assert len(pts)==len(set(pts)) and set(pts)<=board
        assert ids and len(set(ids))==len(ids) and all(0<=i<148 for i in ids)
        masks=tuple(sorted(sum(1<<j for j,p in enumerate(pts) if p in lines[i]) for i in ids))
        assert all(m.bit_count()>=2 for m in masks)
        checked.append((set(ids),set(pts),masks))
    games=set();counts=Counter()
    def walk(M,B,node):
        assert M.isdisjoint(B)
        if isinstance(node,list):
            taken=M|B;accounted={i for i,l in enumerate(lines) if not B.isdisjoint(l)}
            for ci in node:
                assert 0<=ci<len(comps)
                ids,pts,g=checked[ci]
                assert taken.isdisjoint(pts) and accounted.isdisjoint(ids)
                taken=taken|pts;accounted=accounted|ids;games.add(g)
            assert len(accounted)==148
            counts[len(M)]+=1
        else:
            assert set(map(int,node))==board-M-B
            for x,(o,child) in node.items():
                m=int(x)
                assert o in board-B-M-{m}
                mm=M|{m}
                assert not any(set(l)<=mm for l in lines)
                walk(mm,B|{o},child)
    for x,t in strategy['roots'].items():
        m=int(x);o=strategy['first_defender_move']
        assert o in board-{m}
        walk({m},{o},t)
    print('Leaves',dict(sorted(counts.items())),'families',len(games),flush=True)
    # Small batches keep the longer local searches distributed.
    order=sorted(games,key=lambda g:(-sum(e.bit_count() for e in g),g))
    waves=[order[i:i+16] for i in range(0,len(order),16)]
    completed=0
    with ThreadPoolExecutor(max_workers=workers) as pool:
        for done in as_completed([pool.submit(chunk_run,(batch,exe)) for batch in waves]):
            completed+=done.result()
            if completed%512<16:print('replayed',completed,flush=True)
    print('PASS',completed,'local games,',sum(counts.values()),'opening leaves.',flush=True)
if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('strategy',type=Path);p.add_argument('--workers',type=int,default=4);p.add_argument('--engine',type=Path,default=Path(__file__).with_name('local_exact'))
    a=p.parse_args();verify(a.strategy,a.engine.resolve(),a.workers)
