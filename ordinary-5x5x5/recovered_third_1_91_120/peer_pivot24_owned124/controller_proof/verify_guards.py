"""Cold actual-board replay for all both-endpoint and post-four guard leaves."""
if not __debug__:
    raise RuntimeError('Assertions required')
from collections import Counter
from itertools import product
from pathlib import Path
import argparse
import hashlib
import json
import sys
import time
if __package__:
    from . import guards as s
else:
    import guards as s
d=s.d


def independent_lines():
    out=set()
    for coords in product(range(5),repeat=3):
        for direction in product((-1,0,1),repeat=3):
            if not any(direction):continue
            points=[tuple(coords[j]+k*direction[j] for j in range(3)) for k in range(5)]
            if all(0<=c<5 for p in points for c in p):
                out.add(frozenset(25*p[0]+5*p[1]+p[2] for p in points))
    assert len(out)==109 and out==set(d.LINES)
    return out


def run(root,report_path):
    started=time.monotonic();pins=s.input_pins(root);lines=independent_lines()
    family=s._CandidateFamily(root);fresh=0;source_checks=0;finite_calls=0;max_round=0
    rounds=Counter();digest=hashlib.sha256();old=s.runtime.state();rss_peak=0
    def progress(phase):
        nonlocal rss_peak
        info=s.runtime.collect_and_check();rss_peak=max(rss_peak,info['current_rss_kib'])
        print(json.dumps({'phase':phase,'fresh_checks':fresh,'finite_callbacks':finite_calls,**info}),flush=True)
    def check(x,o,cert,source=True):
        nonlocal fresh,source_checks,max_round
        assert len(x)==len(o) and not x&o and not any(e<=x for e in lines)
        s.flat(cert);s.v.check_cert(set(x),set(o),cert)
        fresh+=1;source_checks+=int(source);max_round=max(max_round,len(o))
        if source:rounds[len(o)]+=1
        digest.update(s.encoded([sorted(x),sorted(o),cert,source]))
        if fresh%128==0:progress('terminals')
    def walk(policy,node):
        nonlocal finite_calls
        x,o=d.cells(policy['x']),d.cells(policy['o'])
        assert policy['mode']=='book' and node['x']==sorted(x) and node['o']==sorted(o)
        assert set(node['book'])=={str(p) for p in d.BOARD-x-o}
        for xp in sorted(d.BOARD-x-o):
            xx=x|{xp};assert not any(e<=xx for e in lines)
            q,child=family.step(policy,xp);entry=node['book'][str(xp)]
            assert q==entry[0] and q in d.BOARD-xx-o
            oo=o|{q};assert child['x']==sorted(xx) and child['o']==sorted(oo)
            holes={next(iter(e-xx)) for e in lines if not e&o and len(e&xx)==4}
            assert not holes or holes=={q}
            assert child['remaining']<policy['remaining'];finite_calls+=1
            if isinstance(entry[1],dict):walk(child,entry[1])
            else:
                assert child==s.pure_policy(xx,oo,entry[1]);check(xx,oo,entry[1])
    fixtures=[]
    try:
        with s.runtime.bounded_runtime():
            for marker in (81,100):
                frame=d.BothFrame(marker)
                for xp,x in frame.positions():
                    assert not any(e<=x for e in lines)
                    q,policy=family.reply_both(marker,x)
                    assert q in d.BOARD-x-frame.before
                    assert policy['x']==sorted(x) and policy['o']==sorted(frame.before|{q})
                    payload=family.data['both'][str(marker)]['entries'][str(xp)][1]
                    if isinstance(payload,dict):walk(policy,payload)
                    else:assert policy==s.pure_policy(x,frame.before|{q},payload);check(x,frame.before|{q},payload)
                    if xp==frame.variables[0]:fixtures.append(policy)
            assert source_checks>=226
            for key,row in sorted(family.data['forced'].items()):
                spec=row['spec'];x=d.cells(spec['x7']);before=d.cells(spec['before_o6'])
                assert {next(iter(e-x)) for e in lines if not e&before and len(e&x)==4}=={spec['hole']}
                q,policy=family.forced(x)
                assert q==spec['hole'] and policy['x']==sorted(x) and policy['o']==sorted(before|{q})
                assert len(row['node']['book'])==111
                walk(policy,row['node'])
                if len(fixtures)<3:fixtures.append(policy)
            initial_calls=finite_calls;terminal_calls=source_checks
            draws=continued=0
            for initial in fixtures:
                policy=initial
                while True:
                    x,o=d.cells(policy['x']),d.cells(policy['o']);available=d.BOARD-x-o
                    assert available and not any(e<=x for e in lines)
                    xp=min(available);q,child=family.step(policy,xp);continued+=1
                    assert child['x']==sorted(x|{xp})
                    if q is None:
                        assert child=={'mode':'DRAW','remaining':0,'x':sorted(x|{xp}),'o':sorted(o)}
                        assert x|o|{xp}==d.BOARD;draws+=1;break
                    assert q in available-{xp} and child['o']==sorted(o|{q})
                    if child['mode']=='pure':check(x|{xp},o|{q},child['certificate'],source=False)
                    policy=child
            assert draws==3
            progress('complete')
        assert s.runtime.state()==old
        class Probe(Exception):pass
        try:
            with s.runtime.bounded_runtime():
                middle=s.runtime.state()
                try:
                    with s.runtime.bounded_runtime():raise Probe()
                except Probe:pass
                assert s.runtime.state()==middle
                raise Probe()
        except Probe:pass
        assert s.runtime.state()==old
    finally:
        assert s.runtime.state()==old
    family.pin_check();assert s.input_pins(root)==pins
    loaded=[]
    for module in list(sys.modules.values()):
        file=getattr(module,'__file__',None)
        if not file:continue
        p=Path(file).resolve()
        if p.is_relative_to(d.ROOT) and p.suffix=='.py':
            relative=str(p.relative_to(d.ROOT));assert relative in pins,(relative,'unbound loaded input');loaded.append(relative)
    report={'format':s.VERIFIED,'complete_source':True,'both_H7_positions':226,'forced_H7_roots':12,
            'forced_first_H8_bindings':1332,'fresh_every_actual_pure_terminal':True,
            'source_pure_terminal_occurrences':terminal_calls,'terminal_round_counts':dict(sorted(rounds.items())),
            'max_remaining':family.max_remaining,'maximum_source_handoff_round':max(map(int,rounds)),
            'finite_callback_count':initial_calls,'continued_policy_callbacks':continued,'full_board_DRAW_fixtures':draws,
            'all_runtime_entries_and_finite_callbacks_checked':True,'fresh_checks_including_continuations':fresh,
            'actual_binding_sha256':digest.hexdigest(),'virtual_OWIN_is_not_a_terminal':True,
            'full_board_DRAW_tested':True,'runtime_restored_after_normal_and_nested_exception':True,
            'loaded_repository_python_inputs_bound':True,'loaded_repository_python_modules':sorted(set(loaded)),
            'earlier_opening_claim':False,'concrete_sources_formalized_in_Lean':False,'proof_inputs':pins}
    s.atomic(report_path,report)
    s.completed_receipt(root)
    print(json.dumps({'phase':'verified','report':str(report_path),'receipt':s.meta(report_path),
                      'seconds':time.monotonic()-started,'observed_peak_rss_kib':rss_peak,
                      'source_terminals':terminal_calls,'max_remaining':family.max_remaining}),flush=True)
    return report


if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--root',type=Path,default=s.HERE/'complete')
    p.add_argument('--report',type=Path);a=p.parse_args();a.root=a.root.resolve()
    run(a.root,(a.report or a.root/'guards_verified.json').resolve())
