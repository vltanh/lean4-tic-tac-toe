"""Cold public replay of the complete119 literal source boundary."""
if not __debug__:raise RuntimeError('Assertions required')
from itertools import product,combinations
from pathlib import Path
import argparse,hashlib,json,resource,time
if __package__:from . import source as s
else:import source as s
d=s.d
def geometry():
    lines=set()
    for a,b,c in product(range(5),repeat=3):
        for u,v,w in product((-1,0,1),repeat=3):
            delta=(u,v,w)
            if delta==(0,0,0) or next(t for t in delta if t)!=1:continue
            if all(0<=z+4*t<5 for z,t in zip((a,b,c),delta)):
                lines.add(frozenset(25*(a+i*u)+5*(b+i*v)+c+i*w for i in range(5)))
    assert len(lines)==109 and lines==set(d.LINES)
    base=frozenset((0,1,43,81,91,120));before=frozenset((24,31,33,62,100,124))
    expected={'both'+str(p):(base|{p},before,'both') for p in range(125) if p not in base|before}
    j=0
    for trip in ({19,67,115},{76,86,96}):
        for pair in combinations(sorted(trip),2):
            expected['mate'+str(j)]=(base|set(pair),before|(trip-set(pair)),'mate');j+=1
    assert expected==d.specs() and len(expected)==119
    for x,o,_ in expected.values():
        assert not any(line<=x for line in lines)
        assert not any(not line&o and len(line&x)>=4 for line in lines)
    return expected,lines
def run(root=None):
    started=time.monotonic();root=s.folder(root);pins=s.input_pins(root)
    specs,lines=geometry();family=s._CandidateFamily(root);assert family.inputs==pins
    before=s.runtime.state();checks=continued=bindings=draws=virtual_wins=0;digest=hashlib.sha256()
    with s.runtime.bounded_runtime():
        for name,(x,o,kind) in sorted(specs.items()):
            q,policy=family.reply(x,kind)
            assert q in d.BOARD-x-o and policy['x']==sorted(x) and policy['o']==sorted(o|{q})
            s.v.check_cert(set(x),set(o|{q}),policy['certificate']);checks+=1;bindings+=1
            digest.update(s.encoded([name,q,policy['certificate']]))
        for name in ('both2','both123','mate0','mate5'):
            x,o,kind=specs[name];_,policy=family.reply(x,kind);steps=0
            while policy['mode']!='DRAW':
                x,o=d.cells(policy['x']),d.cells(policy['o'])
                free=sorted(d.BOARD-x-o);xp=free[-1] if draws%2 else free[0]
                q,child=family.step(policy,xp);steps+=1
                assert child['x']==sorted(x|{xp})
                if q is None:
                    assert child['mode']=='DRAW' and x|o|{xp}==d.BOARD and child['o']==sorted(o)
                else:
                    assert q in d.BOARD-x-o-{xp} and child['o']==sorted(o|{q})
                    assert child['mode']=='pure' and child['remaining']==0
                    s.v.check_cert(set(x|{xp}),set(o|{q}),child['certificate']);continued+=1
                    virtual_wins+=int(any(line<=o|{q} for line in lines))
                policy=child;assert steps<=56
            draws+=1
        s.runtime.collect_and_check()
    assert s.runtime.state()==before
    class Deliberate(Exception):pass
    try:
        with s.runtime.bounded_runtime():
            with s.runtime.bounded_runtime():raise Deliberate()
    except Deliberate:pass
    assert s.runtime.state()==before and checks==bindings==119 and draws==4 and virtual_wins>0
    absent=root/'_absent';assert not absent.exists()
    try:s.Family(absent)
    except s.MissingSourceContract:pass
    else:raise AssertionError('Missing receipt accepted')
    family.pin_check();assert pins==s.input_pins(root)
    report={'format':s.VERIFIED,'complete_source':True,'earlier_controller_claim':False,
            'both_H7_positions':113,'mate_H8_positions':6,'fresh_source_certificates':checks,
            'runtime_initial_bindings':bindings,'independent_geometry':True,'max_reply_remaining':0,
            'pure_continuation_checked':True,'continued_checks':continued,'full_board_DRAW_fixtures':draws,
            'continued_virtual_O_wins':virtual_wins,'no_virtual_OWIN':True,'runtime_restored':True,
            'binding_sha256':digest.hexdigest(),'proof_inputs':pins}
    return report,{'seconds':time.monotonic()-started,'peak_rss_kib':resource.getrusage(resource.RUSAGE_SELF).ru_maxrss}
if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--root',type=Path);a=p.parse_args()
    report,performance=run(a.root);root=s.folder(a.root);s.atomic(root/'verified.json',report)
    assert s.completed_receipt(a.root)==report
    print(json.dumps({'phase':'complete',**performance,**{k:v for k,v in report.items() if k!='proof_inputs'}},sort_keys=True),flush=True)
