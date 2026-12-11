"""Cold proof of the exact finite owned12452 source; no discovery imports."""
if not __debug__:raise RuntimeError('Assertions required')
from collections import Counter
from pathlib import Path
import hashlib,json,resource,sys,time
HERE=Path(__file__).resolve().parent
ROOT=next(p for p in HERE.parents if (p/'ordinary-5x5x5/FiveCube/Board.lean').is_file())
CASE=ROOT/'ordinary-5x5x5';sys.path[:0]=[str(CASE),str(CASE/'strategy_extensions')]
from early81_guard import proof
v=proof.v;BOARD=frozenset(range(125))

def meta(p):
    b=p.read_bytes();return {'bytes':len(b),'sha256':hashlib.sha256(b).hexdigest()}

def cells(raw):
    assert isinstance(raw,list) and raw==sorted(set(raw))
    assert all(type(p)is int and p in BOARD for p in raw)
    return frozenset(raw)

def flat(cert):
    assert isinstance(cert,list) and len(cert)==2
    assert type(cert[0])is int and cert[0] in range(3)
    assert isinstance(cert[1],list) and len(cert[1])==5
    assert all(type(m)is int and 0<=m<1<<25 for m in cert[1])

def check(node,x,o,counts,digest):
    assert isinstance(node,dict) and set(node)=={'x','o','book'}
    assert cells(node['x'])==x and cells(node['o'])==o and len(x)==len(o)
    assert not x&o and not v.won(set(x))
    book=v.indexed_book(node['book']);assert set(book)==BOARD-x-o
    counts['nodes']+=1;counts[f'nodes_O{len(o)}']+=1;depth=0
    for xp,entry in sorted(book.items()):
        assert isinstance(entry,list) and len(entry)==2
        q,child=entry;xx=x|{xp};assert not v.won(set(xx))
        assert type(q)is int and q in BOARD-xx-o
        oo=o|{q}
        if isinstance(child,dict):child_depth=check(child,xx,oo,counts,digest)
        else:
            flat(child);v.check_cert(set(xx),set(oo),child);child_depth=0
            counts['pure_terminal_occurrences']+=1;counts[f'pure_O{len(oo)}']+=1
        depth=max(depth,1+child_depth);counts['responses']+=1
        digest.update(json.dumps([sorted(x),xp,q,child_depth],separators=(',',':')).encode())
    return depth

def main():
    paths={Path(__file__),HERE/'book.json',CASE/'early81_guard/proof.py'}
    paths.update(CASE/n for n in proof.SHARED)
    for p in tuple(paths):
        for parent in p.parents:
            if parent==ROOT:break
            initializer=parent/'__init__.py'
            if initializer.is_file():paths.add(initializer)
    pins={str(p.relative_to(ROOT)):meta(p) for p in sorted(paths)}
    node=json.loads((HERE/'book.json').read_text(),object_pairs_hook=v.unique_object)
    x=frozenset((0,1,4,52,100,104,123,124));o=frozenset((3,20,24,33,62,63,91,93))
    counts=Counter();digest=hashlib.sha256();started=time.monotonic()
    with proof.response_runtime():depth=check(node,x,o,counts,digest)
    assert depth==3 and counts['nodes']==5 and counts['responses']==533
    assert counts['pure_terminal_occurrences']==529
    assert counts['pure_O9']==107 and counts['pure_O10']==212 and counts['pure_O11']==210
    assert all(meta(ROOT/n)==pin for n,pin in pins.items())
    report={'format':'EARLY104-OWNED12452-SHARED-SOURCE-VERIFIED-V1',
        'complete_listed_source':True,'complete_guard_source':False,'x':sorted(x),'o':sorted(o),
        'remaining':depth,'maximum_round':11,'counts':dict(counts),
        'all_legal_domains_exact':True,'all_actual_terminals_freshly_checked':True,
        'virtual_OWIN_shortcuts':False,'discovery_imports':False,'unknown':[],
        'response_binding_sha256':digest.hexdigest(),'proof_inputs':pins}
    raw=(json.dumps(report,indent=2,sort_keys=True)+'\n').encode();target=HERE/'verified.json'
    if target.exists():assert target.read_bytes()==raw
    else:target.write_bytes(raw)
    performance={'seconds':time.monotonic()-started,'peak_rss_kib':resource.getrusage(resource.RUSAGE_SELF).ru_maxrss}
    (HERE/'performance.json').write_text(json.dumps(performance,sort_keys=True)+'\n')
    print(json.dumps({'complete_listed_source':True,'receipt':meta(target),**performance}),flush=True)

if __name__=='__main__':main()
