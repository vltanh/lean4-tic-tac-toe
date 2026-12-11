"""Fresh source proofs and exact actual routing for the complete117-root guard."""
if not __debug__:
    raise RuntimeError('Assertions required.')
from collections import Counter
from pathlib import Path
from time import monotonic
import argparse,hashlib,json,resource,subprocess,sys

sys.path.insert(0,str(Path(__file__).resolve().parent.parent))
from general43_guard import strategy as s
from endpoint0_120.proof import bounded_runtime,v,four,replay
from three_round import lift_response as lift
from delayed_counter import response

def main(args):
    begun=monotonic()
    if args.reuse_completed:
        family=s.Family();family.pin_check()
        print('Validated complete117-root guard and all exact proof-input bytes.',flush=True)
        return
    if not args.reuse_completed_sources:
        for name in ('normal_verify.py','special104_main/verify104.py'):
            subprocess.run([sys.executable,'-B',str(s.HERE/name)],check=True)
    family=s.Family(require_complete=False);pins=s.proof_inputs()
    old=(v.defender,four.defender,replay.defender,lift.defender,response.defender,
         v.cache,v.verified_nodes,v.nodes,v.terminals,v.max_round,resource.getrlimit(resource.RLIMIT_AS))
    calls=0;counts=Counter();samples={};digest=hashlib.sha256();traces=[]
    def record(parent,p,child):
        nonlocal calls
        x,o=s.normal.cells(parent['x']),s.normal.cells(parent['o'])
        xx,oo=s.normal.cells(child['x']),s.normal.cells(child['o']);q=child['reply']
        assert type(p)is int and p in s.BOARD-x-o and xx==x|{p}
        assert not s.normal.d.geometry.won(xx)
        if q is None:
            assert child['kind']=='DRAW' and xx|o==s.BOARD and oo==o
        else:
            assert type(q)is int and q in s.BOARD-xx-o and oo==o|{q}
        if child['kind']=='OWIN':assert s.normal.d.geometry.won(oo)
        else:assert not s.normal.d.geometry.won(oo)
        assert child['family']==parent['family']
        digest.update(json.dumps([parent['x'],parent['o'],p,child['reply'],child['kind'],child['family']],separators=(',',':')).encode()+b'\n')
        calls+=1
    with bounded_runtime()as exact:
        lift.defender=response.defender=exact;lift.setup.cache_clear()
        try:
            for a in sorted(s.DOMAIN):
                x=s.BASE|{a};parent=family.start(sorted(x));calls+=1
                source=family.special if a==104 else family.normal
                tag='special104' if a==104 else 'normal'
                raw=source.start(sorted(x));assert parent=={'family':tag,**raw}
                assert parent['reply']==(41 if a==104 else 104)
                assert parent['o']==sorted(s.O4|{parent['reply']})
                counts[tag+'_fifths']+=1
                for p in sorted(s.BOARD-x-s.normal.cells(parent['o'])):
                    child=family.advance(parent,p);record(parent,p,child)
                    expected=source.advance(raw,p);assert child=={'family':tag,**expected}
                    assert len(child['x'])==len(child['o'])==6
                    counts[tag+'_sixth_replies']+=1
                    key=(tag,child['kind'],str(child.get('source','')),str(child.get('name','')),
                         a==104 and p==31)
                    samples.setdefault(key,child)
            assert counts['normal_fifths']==116 and counts['special104_fifths']==1
            assert counts['normal_sixth_replies']==13340 and counts['special104_sixth_replies']==115
            for key,parent in samples.items():
                state=parent;history=[]
                while state['kind']not in ('handoff','permanent','OWIN','DRAW'):
                    x,o=s.normal.cells(state['x']),s.normal.cells(state['o'])
                    legal=s.BOARD-x-o
                    if state['family']=='normal' and state['kind']=='counter':p=41
                    elif state['family']=='special104' and 31 in x and 121 in legal:p=121
                    else:p=min(legal)
                    child=family.advance(state,p);record(state,p,child);state=child;history.append(p)
                    assert len(state['o'])<=8
                traces.append({'route':list(key),'x6':parent['x'],'o6':parent['o'],'later_X':history,
                               'kind':state['kind'],'round':len(state['o'])})
                counts['completed_routing_traces']+=1
                if state['kind']in ('handoff','permanent'):
                    x,o=s.normal.cells(state['x']),s.normal.cells(state['o']);p=min(s.BOARD-x-o)
                    child=family.advance(state,p);record(state,p,child)
                    assert child['kind']in ('handoff','permanent','OWIN');counts['continued_handoffs']+=1
        finally:lift.setup.cache_clear();lift.defender,response.defender=old[3:5]
    now=(v.defender,four.defender,replay.defender,lift.defender,response.defender,
         v.cache,v.verified_nodes,v.nodes,v.terminals,v.max_round,resource.getrlimit(resource.RLIMIT_AS))
    assert all(a is b for a,b in zip(old[:7],now[:7]))and old[7:]==now[7:]
    family.pin_check();assert s.proof_inputs()==pins
    assert resource.getrusage(resource.RUSAGE_SELF).ru_maxrss<=240*1024
    report={'format':'GENERAL43-GUARD-VERIFIED-V1','complete':True,'fifth_roots':117,
        'base_x4':sorted(s.BASE),'before_o4':sorted(s.O4),'complete_fourth_continuation':True,
        'maximum_round':8,'complete_third_claimed':False,'empty_board_claimed':False,
        'all_source_receipts_complete_and_exact':True,'actual_wrapper_calls':calls,
        'counts':dict(sorted(counts.items())),'traces':traces,'binding_sha256':digest.hexdigest(),
        'runtime_restored':True,'proof_inputs':pins}
    path=s.HERE/'verified.json';tmp=path.with_suffix('.json.tmp')
    tmp.write_text(json.dumps(report,indent=2,sort_keys=True)+'\n');tmp.replace(path)
    assert s.Family().inputs==pins
    metrics={'seconds':round(monotonic()-begun,3),
             'peak_rss_kib':resource.getrusage(resource.RUSAGE_SELF).ru_maxrss,
             'reused_completed_sources':args.reuse_completed_sources}
    if args.metrics:Path(args.metrics).write_text(json.dumps(metrics,indent=2,sort_keys=True)+'\n')
    print(json.dumps({**{k:z for k,z in report.items()if k not in ('proof_inputs','traces')},**metrics},sort_keys=True),flush=True)

if __name__=='__main__':
    p=argparse.ArgumentParser();g=p.add_mutually_exclusive_group()
    g.add_argument('--reuse-completed',action='store_true');g.add_argument('--reuse-completed-sources',action='store_true')
    p.add_argument('--metrics');main(p.parse_args())
