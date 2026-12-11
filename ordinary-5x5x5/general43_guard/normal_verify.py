"""Full actual move bindings for the 116-root controller, using exact source premises."""
if not __debug__:
    raise RuntimeError('Assertions required.')
from collections import Counter
from time import monotonic
import argparse,hashlib,json,resource,subprocess,sys
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parent.parent))
from general43_guard import normal_strategy as s
from endpoint0_120.proof import bounded_runtime,v,four,replay
from three_round import lift_response as lift
from delayed_counter import response

def main(args):
    begun=monotonic()
    if not args.reuse_completed_sources:
        for file in ('h7_ghost41/verify41.py','h7_ghost83/verify83.py','literal_verify.py'):
            subprocess.run([sys.executable,'-B',str(s.HERE/file)],check=True)
    family=s.Family(require_complete=False);pins=s.proof_inputs()
    assert set(s.d.LINES)==set(map(frozenset,v.LINES))
    assert frozenset({20,41,62,83,104})in s.d.LINES
    assert max(len(e&s.BASE) for e in s.d.LINES if not e&s.O5)==2
    old=(v.defender,four.defender,replay.defender,lift.defender,response.defender,
         v.cache,v.verified_nodes,v.nodes,v.terminals,v.max_round,resource.getrlimit(resource.RLIMIT_AS))
    census=Counter();sixths={};late={};sample={};source_domains={41:set(),83:set()};digest=hashlib.sha256()
    maximum=0;calls=0
    def bind(parent,p,child,count_handoff=True):
        nonlocal calls,maximum
        x,o=s.cells(parent['x']),s.cells(parent['o']);xx,oo=s.cells(child['x']),s.cells(child['o'])
        q=child['reply'];assert type(q)is int and q in s.BOARD-x-o-{p}
        assert xx==x|{p} and oo==o|{q} and not s.d.geometry.won(xx)
        if child['kind']=='OWIN':assert s.d.geometry.won(oo)
        else:assert not s.d.geometry.won(oo)
        if count_handoff and child['kind']=='handoff':maximum=max(maximum,len(oo))
        digest.update(json.dumps([parent['kind'],sorted(x),sorted(o),p,q,child['kind']],separators=(',',':')).encode()+b'\n')
        calls+=1
    with bounded_runtime() as exact:
        lift.defender=response.defender=exact;lift.setup.cache_clear()
        try:
            for a in sorted(s.DOMAIN):
                x=s.BASE|{a};parent=family.start(sorted(x));calls+=1
                assert parent['reply']==104 and parent['x']==sorted(x) and parent['o']==sorted(s.O5)
                for xp in sorted(s.BOARD-x-s.O5):
                    child=family.advance(parent,xp);bind(parent,xp,child);census['ordered_X6']+=1
                    assert len(child['x'])==6
                    key=(tuple(child['x']),tuple(child['o']))
                    if key in sixths:assert sixths[key]==child
                    else:sixths[key]=child
            assert census['ordered_X6']==13340 and len(sixths)==6670
            kind_counts=Counter(z['kind'] for z in sixths.values())
            assert kind_counts=={'counter':6435,'source7':228,'literal':7}
            for number,parent in enumerate(sixths.values(),1):
                x,o=s.cells(parent['x']),s.cells(parent['o'])
                assert not s.d.geometry.holes(x,o)
                legal=s.BOARD-x-o;assert len(legal)==113
                for xp in sorted(legal):
                    child=family.advance(parent,xp);bind(parent,xp,child)
                    census['unique_X6_X7']+=1;census['seventh_'+child['kind']]+=1
                    if parent['kind']=='source7':ghost=parent['source']
                    elif parent['kind']=='counter' and xp==41:ghost=41
                    else:ghost=None
                    if ghost is not None:
                        mod=s.source41 if ghost==41 else s.source83
                        source_domains[ghost].add(mod.d.index(child['x']))
                    if child['kind']=='source_reserve':
                        key=(child['source'],tuple(child['x']),tuple(child['o']))
                        if key in late:assert late[key]==child
                        else:late[key]=child
                    else:assert child['kind']in ('handoff','OWIN')
                    if child['kind']=='handoff':
                        origin=('source'+str(ghost))if ghost is not None else parent['name']
                        sample.setdefault(origin,child)
                if number%1000==0:print('ACTUAL_X6',number,'/6670',flush=True)
            assert census['unique_X6_X7']==753710 and census['seventh_OWIN']==720720
            assert all(indices==set(range(6441)) for indices in source_domains.values())
            expected=sum(len(f.late) for f in family.sources.values());assert len(late)==expected
            for parent in late.values():
                x,o=s.cells(parent['x']),s.cells(parent['o']);legal=s.BOARD-x-o
                assert len(legal)==111
                for xp in sorted(legal):
                    child=family.advance(parent,xp);bind(parent,xp,child)
                    assert child['kind']=='handoff' and len(child['o'])==8
                    census['reserve_X8']+=1
                    sample.setdefault('source'+str(parent['source'])+'_reserve',child)
            assert census['reserve_X8']==111*expected and maximum==8
            for label,parent in sample.items():
                x,o=s.cells(parent['x']),s.cells(parent['o']);xp=min(s.BOARD-x-o)
                child=family.advance(parent,xp);bind(parent,xp,child,count_handoff=False)
                assert child['kind']in ('handoff','OWIN');census['continued_handoffs']+=1
        finally:lift.setup.cache_clear();lift.defender,response.defender=old[3:5]
    now=(v.defender,four.defender,replay.defender,lift.defender,response.defender,
         v.cache,v.verified_nodes,v.nodes,v.terminals,v.max_round,resource.getrlimit(resource.RLIMIT_AS))
    assert all(a is b for a,b in zip(old[:7],now[:7])) and old[7:]==now[7:]
    family.pin_check();assert s.proof_inputs()==pins
    assert resource.getrusage(resource.RUSAGE_SELF).ru_maxrss<=240*1024
    report={'format':'GENERAL-SWAPPED43-NORMAL-VERIFIED-V1','complete_116_fifth_roots':True,
        'complete_fourth_controller':False,'complete_third_controller':False,
        'base_x4':sorted(s.BASE),'before_o4':sorted(s.O4),'reply5':104,
        'fifth_variables':sorted(s.DOMAIN),'fifth_roots':116,'maximum_handoff_round':maximum,
        'all_actual_setup_and_seventh_calls':True,'actual_calls':calls,
        'source_domain_positions':{str(g):len(ids)for g,ids in source_domains.items()},
        'unique_sixth_states':len(sixths),'unique_source_reserves':len(late),
        'census':dict(census),'binding_sha256':digest.hexdigest(),
        'completed_exact_source_receipts_required':True,'runtime_restored':True,'files':pins}
    out=s.HERE/'normal_verified.json';tmp=out.with_suffix('.json.tmp')
    tmp.write_text(json.dumps(report,indent=2,sort_keys=True)+'\n');tmp.replace(out)
    assert s.Family().pins==pins
    metrics={'seconds':round(monotonic()-begun,3),
             'peak_rss_kib':resource.getrusage(resource.RUSAGE_SELF).ru_maxrss,
             'reused_completed_sources':args.reuse_completed_sources}
    if args.metrics:
        from pathlib import Path
        Path(args.metrics).write_text(json.dumps(metrics,indent=2,sort_keys=True)+'\n')
    print(json.dumps({**{k:z for k,z in report.items() if k not in ('files','fifth_variables')},**metrics},sort_keys=True),flush=True)

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--reuse-completed-sources',action='store_true')
    p.add_argument('--metrics');main(p.parse_args())
