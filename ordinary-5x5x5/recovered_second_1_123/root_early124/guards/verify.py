"""Cold exact48-guard replay; no discovery code or prior source receipt is used."""
if not __debug__:raise RuntimeError('Assertions required.')
from argparse import ArgumentParser
from itertools import combinations,product
from pathlib import Path
from time import monotonic
import json,resource,sys
if __package__:from . import source as s
else:import source as s
d=s.d


def independent_geometry():
    board=set(range(125));lines=set()
    for direction in product((-1,0,1),repeat=3):
        if next((p for p in direction if p),0)!=1:continue
        for start in product(range(5),repeat=3):
            if all(0<=a+4*b<5 for a,b in zip(start,direction)):
                lines.add(frozenset(sum((start[j]+t*direction[j])*(25,5,1)[j]
                                       for j in range(3))for t in range(5)))
    assert len(lines)==109 and lines==set(d.LINES)==set(map(frozenset,s.v.LINES))
    assert all(len(a&b)<=1 for a,b in combinations(lines,2))
    base=frozenset((1,33,123,124));before=frozenset((0,4,31,62,91,120));blocked=before|{93}
    live=[line for line in lines if not line&blocked]
    assert all(len(line&base)<=1 for line in live)
    patterns={}
    for line in live:
        if len(line&base)!=1:continue
        for h in line-base:
            extra=tuple(sorted(line-base-{h}));assert len(extra)==3 and extra not in patterns
            patterns[extra]=h
    expected={}
    for extra in combinations(sorted(board-base-blocked),3):
        if extra not in patterns:continue
        h=patterns[extra];x7=base|frozenset(extra);x=x7|{93};o=before|{h}
        assert s.d.holes(x7,before)=={h} and not s.d.won(x)
        expected[d.key(x,o)]={'x':sorted(x),'before':sorted(o),'x7':sorted(x7),'hole':h}
    assert len(expected)==len(patterns)==48
    declared=d.census()
    assert {d.key(row['x'],row['before']):{k:row[k]for k in ('x','before','x7','hole')}for row in declared['entries']}==expected
    return declared


def loaded_bound(pins):
    seen=set()
    for module in tuple(sys.modules.values()):
        filename=getattr(module,'__file__',None)
        if not filename:continue
        path=Path(filename).resolve()
        if path.suffix=='.py' and path.is_relative_to(s.ROOT):
            key=str(path.relative_to(s.ROOT));assert key in pins,('Unpinned imported code',key)
            assert s.d.meta(path)==pins[key];seen.add(key)
    return len(seen)


def run(root=None,report=None):
    started=monotonic();root=s.folder(root);pins=s.input_pins(root)
    expected=independent_geometry();before=s.runtime.state()
    root_checks=continued=callbacks=draws=virtual_owin=0
    with s.runtime.bounded_runtime():
        family=s._CandidateFamily(root)
        for task in expected['entries']:
            x,o=s.cells(task['x']),s.cells(task['before'])
            q,policy=family.reply(x,o)
            assert type(q)is int and q in s.BOARD-x-o
            assert policy['mode']=='pure'and policy['remaining']==0
            assert s.cells(policy['x'])==x and s.cells(policy['o'])==o|{q}
            assert not d.holes(x,o)or d.holes(x,o)=={q}
            s.v.check_cert(set(x),set(o|{q}),policy['certificate']);root_checks+=1
        for number in (0,47):
            task=expected['entries'][number];_,policy=family.reply(task['x'],task['before'])
            while policy['mode']!='DRAW':
                x,o=s.cells(policy['x']),s.cells(policy['o'])
                assert policy['mode']=='pure'and policy['remaining']==0 and not s.v.won(x)
                virtual_owin+=int(s.v.won(o))
                xp=min(s.BOARD-x-o)if number==0 else max(s.BOARD-x-o)
                xx=x|{xp};q,child=family.step(policy,xp);callbacks+=1
                assert s.cells(child['x'])==xx and not s.v.won(xx)
                if q is None:
                    assert child['mode']=='DRAW'and s.cells(child['o'])==o
                    assert xx|o==s.BOARD and len(xx)==63 and len(o)==62
                    draws+=1
                else:
                    assert type(q)is int and q in s.BOARD-xx-o
                    assert child['mode']=='pure'and child['remaining']==0
                    assert s.cells(child['o'])==o|{q}
                    s.v.check_cert(set(xx),set(o|{q}),child['certificate']);continued+=1
                policy=child
        assert root_checks==48 and continued==108 and callbacks==110 and draws==2
        family.pin_check();assert pins==s.input_pins(root)
        loaded=loaded_bound(pins)
    assert s.runtime.state()==before and pins==s.input_pins(root)
    result={'format':s.VERIFIED,'complete_source':True,'positions':48,
            'fresh_actual_root_checks':root_checks,'fresh_continued_checks':continued,
            'fresh_actual_certificate_checks':root_checks+continued,
            'actual_continuation_calls':callbacks,'full_board_DRAWs':draws,
            'continued_virtual_O_wins':virtual_owin,'max_reply_remaining':0,
            'no_virtual_OWIN':True,'independent_geometry_matches':True,
            'all_runtime_entries_bound':True,'runtime_restored':True,
            'loaded_repository_python_inputs_bound':True,
            'loaded_repository_python_modules':loaded,'proof_inputs':pins,
            'earlier_opening_claim':False,'discovery_or_prior_receipt_imported':False}
    s.atomic(Path(report)if report is not None else root/'verified.json',result)
    print(json.dumps({'complete_source':True,'positions':48,'checks':root_checks+continued,
                      'seconds':round(monotonic()-started,6),
                      'peak_kib':resource.getrusage(resource.RUSAGE_SELF).ru_maxrss}),flush=True)
    return result


if __name__=='__main__':
    parser=ArgumentParser(description=__doc__)
    parser.add_argument('--root',type=Path)
    parser.add_argument('--report',type=Path)
    args=parser.parse_args();run(args.root,args.report)
