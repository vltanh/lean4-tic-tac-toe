"""Independent cold replay of six finite pure sources; no discovery imports."""
if not __debug__:raise RuntimeError('Assertions required')
from collections import Counter
from itertools import combinations,product
import argparse,hashlib,json,resource,sys,time
from pathlib import Path
if __package__:
    from . import source as s
else:
    import source as s
d=s.d

def geometry():
    lines=set()
    for a,b in combinations(product(range(5),repeat=3),2):
        delta=tuple(b[j]-a[j]for j in range(3))
        if any(v not in(-4,0,4)for v in delta):continue
        lines.add(frozenset(sum((a[j]+t*(delta[j]//4))*(25,5,1)[j]for j in range(3))for t in range(5)))
    assert len(lines)==109 and lines==set(d.LINES)
    base=frozenset((0,1,91,100,120));o=frozenset((24,31,33,43,62,81,124))
    pairs={1787:{19,67},5477:{19,115},5520:{67,115},3072:{76,86},3810:{76,96},3819:{86,96}}
    assert set(pairs)==set(d.tasks());counts=Counter();unique=set()
    for i,pair in pairs.items():
        x=base|pair;row=d.tasks()[i];assert row['x']==sorted(x)and row['o']==sorted(o)
        legal=set(range(125))-x-o;assert row['next_X']==sorted(legal)and len(legal)==111
        for xp in legal:
            xx=x|{xp};unique.add(xx);assert not any(line<=xx for line in lines)
            holes={next(iter(line-xx))for line in lines if not line&o and len(line&xx)==4}
            assert len(holes)<=1;counts['four'if holes else'quiet']+=1
    assert counts=={'quiet':662,'four':4}and len(unique)==662
    roots,_=d.child_domain();assert set(roots)==unique
    return lines,{'parent_roots':6,'ordered_H8_bindings':666,'unique_actual_H8':662,
                  'ordered_quiet':662,'ordered_single_four':4,'X_wins':0,'multiple_four_holes':0}

def loaded(pins):
    result=set()
    for m in tuple(sys.modules.values()):
        file=getattr(m,'__file__',None)
        if not file:continue
        p=Path(file).resolve()
        if p.suffix!='.py'or not p.is_relative_to(s.ROOT):continue
        key=str(p.relative_to(s.ROOT));assert key in pins and s.meta(p)==pins[key],key;result.add(key)
    return sorted(result)

def run(root=None):
    started=time.monotonic();root=s.folder(root);pins=s.input_pins(root);lines,geo=geometry()
    family=s._CandidateFamily(root);assert family.inputs==pins;loaded(pins)
    before=s.runtime.state();counts,rounds=Counter(),Counter();digest=hashlib.sha256()
    def flat(x,o,cert,terminal=True):
        assert len(x)==len(o)and not x&o and not any(line<=x for line in lines)
        s.flat(cert);s.v.check_cert(set(x),set(o),cert);counts['fresh_pure_checks']+=1
        if terminal:rounds[len(o)]+=1;counts['source_terminal_occurrences']+=1
    def walk(policy,node):
        x,o=frozenset(policy['x']),frozenset(policy['o'])
        assert policy['mode']=='book'and node['x']==sorted(x)and node['o']==sorted(o)and node['unknown']==[]
        assert set(node['book'])=={str(p)for p in d.BOARD-x-o};maximum=1;counts['finite_nodes']+=1
        for xp in sorted(d.BOARD-x-o):
            q,child=family.step(policy,xp);qq,payload=node['book'][str(xp)]
            assert q==qq and q in d.BOARD-x-o-{xp};xx,oo=x|{xp},o|{q}
            assert child['x']==sorted(xx)and child['o']==sorted(oo)and child['remaining']<policy['remaining']
            assert not any(line<=xx for line in lines)
            holes={next(iter(line-xx))for line in lines if not line&o and len(line&xx)==4}
            assert len(holes)<=1 and(not holes or holes=={q})
            digest.update(s.encoded([policy['source_index'],policy['path'],xp,q,child['remaining']]));counts['finite_callbacks']+=1
            if isinstance(payload,dict):maximum=max(maximum,1+walk(child,payload))
            else:
                assert child==s.pure(xx,oo,payload);flat(xx,oo,payload)
        assert maximum==policy['remaining'];return maximum
    try:
        with s.runtime.bounded_runtime():
            for i,row in sorted(d.tasks().items()):
                x,o=frozenset(row['x']),frozenset(row['o']);policy=family.policy(x)
                assert policy['x']==sorted(x)and policy['o']==sorted(o)
                payload=family.data['entries'][str(i)]['payload']
                if isinstance(payload,dict):walk(policy,payload);counts['finite_roots']+=1
                else:flat(x,o,payload);counts['pure_roots']+=1
                print(json.dumps({'phase':'source','index':i,'terminal_checks':counts['source_terminal_occurrences'],**s.runtime.collect_and_check()},sort_keys=True),flush=True)
            # Continue pure games even when virtual O has a line.
            for i,row in sorted(d.tasks().items()):
                policy=family.policy(row['x']);steps=0
                while policy['mode']!='DRAW':
                    x,o=frozenset(policy['x']),frozenset(policy['o']);free=d.BOARD-x-o
                    xp=min(free)if i%2 else max(free);q,child=family.step(policy,xp)
                    assert child['x']==sorted(x|{xp});steps+=1
                    if q is None:
                        assert child['mode']=='DRAW'and child['o']==sorted(o)and x|o|{xp}==d.BOARD
                        assert len(child['x'])==63 and len(o)==62
                    else:
                        assert q in d.BOARD-x-o-{xp}and child['o']==sorted(o|{q})
                        if child['mode']=='pure':flat(x|{xp},o|{q},child['certificate'],False)
                        else:assert child['mode']=='book'and child['remaining']<policy['remaining']
                        counts['continued_virtual_O_lines']+=int(any(line<=o|{q}for line in lines))
                    policy=child;assert steps<=56
                counts['full_board_DRAW_fixtures']+=1
            assert counts['full_board_DRAW_fixtures']==6 and counts['continued_virtual_O_lines']>0
            s.runtime.collect_and_check()
    finally:assert s.runtime.state()==before
    class Deliberate(Exception):pass
    try:
        with s.runtime.bounded_runtime():
            with s.runtime.bounded_runtime():raise Deliberate()
    except Deliberate:pass
    assert s.runtime.state()==before
    absent=root/'_absent_fixture';assert not absent.exists()
    try:s.Family(absent)
    except s.MissingSourceContract:pass
    else:raise AssertionError('Missing receipt accepted')
    family.pin_check();assert pins==s.input_pins(root);inputs=loaded(pins)
    report={'format':s.VERIFIED,'complete_source':True,'roots':6,'indices':sorted(d.PAIRS),'unresolved':[],
            'pure_MB':True,'virtual_OWIN_accepted':False,'earlier_opening_claim':False,'geometry':geo,
            'max_remaining':family.max_remaining,'every_actual_terminal_freshly_checked':True,
            'exact_legal_child_exhaustion':True,'runtime_restored':True,'full_board_DRAW_tested':True,
            'default_missing_receipt_rejected':True,'loaded_repository_python_inputs_bound':True,
            'loaded_repository_python_inputs':inputs,'terminal_round_counts':{str(k):v for k,v in sorted(rounds.items())},
            'counts':dict(sorted(counts.items())),'binding_sha256':digest.hexdigest(),'proof_inputs':pins}
    return report,{'seconds':time.monotonic()-started,'peak_rss_kib':resource.getrusage(resource.RUSAGE_SELF).ru_maxrss}

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--root',type=Path);p.add_argument('--report',type=Path)
    p.add_argument('--geometry-only',action='store_true');a=p.parse_args()
    if a.geometry_only:
        _,r=geometry();print(json.dumps({'complete_source':False,'geometry':r},sort_keys=True))
    else:
        report,performance=run(a.root);dest=a.report or s.folder(a.root)/'verified.json';s.atomic(dest,report)
        if dest.resolve()==(s.folder(a.root)/'verified.json').resolve():assert s.completed_receipt(a.root)==report
        s.atomic(s.folder(a.root)/'performance.json',performance)
        print(json.dumps({'passed':True,**performance,'max_remaining':report['max_remaining'],'counts':report['counts']},sort_keys=True),flush=True)
