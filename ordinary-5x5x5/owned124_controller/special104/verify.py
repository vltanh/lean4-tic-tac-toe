"""Cold proof of exactly the 32 declared post-O7 pure finite policies.

No discovery module, native coverage token, saved matching, or prior truth cache
is accepted as a premise. Every actual terminal occurrence is freshly matched.
"""
if not __debug__:
    raise RuntimeError('Assertions are required.')

import argparse
from collections import Counter
from contextlib import contextmanager
import json
from pathlib import Path
import resource
import sys
import time

if __package__:
    from . import domains as d
else:
    import domains as d
sys.path[:0]=[str(d.CASE),str(d.CASE/'strategy_extensions')]
from early81_guard import proof
v=proof.v

@contextmanager
def limits():
    before=resource.getrlimit(resource.RLIMIT_AS)
    cap=512<<20
    if before[1]!=resource.RLIM_INFINITY:cap=min(cap,before[1])
    resource.setrlimit(resource.RLIMIT_AS,(cap,before[1]))
    try:yield
    finally:resource.setrlimit(resource.RLIMIT_AS,before)

def pins(catalog):
    paths={Path(__file__).resolve(),d.HERE/'domains.py',d.TASKS,catalog,
           d.CASE/'early81_guard/proof.py'}
    paths.update(d.CASE/name for name in proof.SHARED)
    for path in tuple(paths):
        if path.suffix != '.py':
            continue
        for parent in path.parents:
            if parent == d.ROOT:
                break
            initializer=parent/'__init__.py'
            if initializer.is_file():
                paths.add(initializer)
    return {str(p.resolve().relative_to(d.ROOT)):d.meta(p)for p in sorted(paths)}

def cells(value):
    assert isinstance(value,list)and value==sorted(set(value))
    assert all(type(p)is int and p in d.BOARD for p in value)
    return frozenset(value)

def run(catalog):
    started=time.monotonic()
    inputs=pins(catalog)
    targets=d.targets(); ls=d.lines()
    assert set(ls)==set(map(frozenset,v.LINES))
    raw=d.read(catalog)
    assert raw['format']=='OWNED124-SPECIAL104-FINITE-SOURCE-V1'
    assert raw['post_round']==7 and raw['required']==32
    entries=raw['entries']
    assert isinstance(entries,dict)and set(entries)==set(map(str,targets))
    counts=Counter(); depths={}; unique_terminals=set()
    def inspect(policy,x,o):
        assert len(x)==len(o)and x.isdisjoint(o)and not d.won(x,ls)
        if isinstance(policy,list):
            v.check_cert(set(x),set(o),policy)
            counts[f'pure_O{len(o)}']+=1
            unique_terminals.add((tuple(sorted(x)),tuple(sorted(o)),
                                  json.dumps(policy,separators=(',',':'))))
            return 0
        assert isinstance(policy,dict)and set(policy)=={'x','o','book','unknown'}
        assert cells(policy['x'])==x and cells(policy['o'])==o
        assert policy['unknown']==[]
        book=policy['book'];free=d.BOARD-x-o
        assert isinstance(book,dict)and set(book)==set(map(str,free))
        assert len(x)<62, 'Full-board endpoint belongs in the pure continuation theorem.'
        counts[f'nodes_after_O{len(o)}']+=1
        depth=0
        for p in sorted(free):
            entry=book[str(p)]
            assert isinstance(entry,list)and len(entry)==2
            q,child=entry;xx=x|{p}
            assert type(q)is int and q in free-{p}
            assert not d.won(xx,ls)
            hs=d.holes(xx,o,ls)
            assert len(hs)<=1 and(not hs or hs=={q})
            counts[f'bindings_to_O{len(o)+1}']+=1
            depth=max(depth,1+inspect(child,xx,o|{q}))
        return depth
    with limits(),proof.source_runtime():
        for index,x in targets.items():
            depths[str(index)]=inspect(entries[str(index)],x,d.O)
            print(json.dumps({'index':index,'depth':depths[str(index)],
                              'terminal_checks':sum(n for k,n in counts.items()if k.startswith('pure_'))}),flush=True)
    assert pins(catalog)==inputs
    report={'format':'OWNED124-SPECIAL104-VERIFIED-V1','complete':True,
            'scope':'Exactly the declared 32 pure post-O7 source boards.',
            'required':32,'post_round':7,'fresh_actual_terminal_checks':True,
            'no_virtual_OWIN':True,'counts':dict(sorted(counts.items())),
            'unique_pure_terminal_board_certificates':len(unique_terminals),
            'depth_by_index':depths,'maximum_remaining':max(depths.values()),
            'maximum_terminal_round':7+max(depths.values()),'proof_inputs':inputs}
    performance={'seconds':time.monotonic()-started,
                 'peak_rss_kib':resource.getrusage(resource.RUSAGE_SELF).ru_maxrss}
    return report,performance

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--catalog',type=Path,required=True)
    p.add_argument('--report',type=Path)
    a=p.parse_args();report,performance=run(a.catalog.resolve())
    if a.report:
        assert not a.report.exists(), 'Use a fresh receipt path.'
        a.report.parent.mkdir(parents=True,exist_ok=True)
        a.report.write_text(json.dumps(report,sort_keys=True,separators=(',',':'))+'\n')
        a.report.with_name('performance.json').write_text(json.dumps(performance,sort_keys=True)+'\n')
    print(json.dumps({'complete':report['complete'],'counts':report['counts'],
                      'maximum_terminal_round':report['maximum_terminal_round'],**performance}),flush=True)
