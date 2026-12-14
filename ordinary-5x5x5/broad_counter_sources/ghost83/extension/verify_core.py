"""Cold local games and every actual crossing matching in the pure subset."""
if not __debug__:raise RuntimeError('Assertions required')
from pathlib import Path
import argparse,json,resource,subprocess,tempfile,time
if __package__:
    from . import core as s
else:
    import core as s

def verify():
    started=time.monotonic();family=s.Family(_gate=True);pins=s.proof_inputs()
    witnesses={}
    for i,t in enumerate(family.tokens):
        if t and t not in witnesses:witnesses[t]=i
    assert set(witnesses)==set(range(1,len(family.rows)+1))
    saved=(s.v.defender,s.v.cache,s.v.verified_nodes,s.v.nodes,s.v.terminals,s.v.max_round,resource.getrlimit(resource.RLIMIT_AS))
    with s.proof.source_runtime():
        for token,row in enumerate(family.rows,1):
            x=s.d.decode(83,witnesses[token]);s.v.check_cert(x,s.BEFORE,row)
            if token%128==0:print('FRESH CORE ORIGINAL',token,len(family.rows),flush=True)
        with tempfile.TemporaryDirectory(prefix='broad83_core_') as raw:
            folder=Path(raw);exe=folder/'check';normalized=folder/'input.txt'
            text=[f'4 7 {len(family.rows)}',' '.join(map(str,sorted(s.BASE))),' '.join(map(str,sorted(s.BEFORE)))]
            text+=[' '.join(map(str,[axis,*masks])) for axis,masks in family.rows]
            normalized.write_text('\n'.join(text)+'\n')
            subprocess.run(['g++','-std=c++20','-O3','-DNDEBUG',str(s.HERE/'core_check.cpp'),'-o',str(exe)],check=True)
            result=subprocess.run([str(exe),str(normalized),str(s.HERE/'core.coverage')],check=True,text=True,capture_output=True)
            native=json.loads(result.stdout);print(json.dumps(native,sort_keys=True),flush=True)
    after=(s.v.defender,s.v.cache,s.v.verified_nodes,s.v.nodes,s.v.terminals,s.v.max_round,resource.getrlimit(resource.RLIMIT_AS))
    assert all(a is b for a,b in zip(saved[:3],after[:3])) and saved[3:]==after[3:]
    assert pins==s.proof_inputs() and native['complete_subset'] is True and native['whole_source_complete'] is False
    direct=sum(bool(t) for t in family.tokens)
    assert native['fresh_actual_matchings']==direct and native['used_originals']==len(family.rows)
    report={'format':s.FORMAT,'complete_subset':True,'whole_source_complete':False,
            'scope':'Only exact positive-token H7 entries. Safe zero tokens remain unproved by this core.',
            'direct_positions':direct,'safe_zero_positions':239750-direct,'fresh_originals':len(family.rows),
            'all_actual_matchings_fresh':True,'locals_cold_started':True,'native':native,
            'verifier_state_and_resource_limit_restored':True,'proof_inputs':pins}
    print(json.dumps({'direct_positions':direct,'fresh_originals':len(family.rows),'seconds':time.monotonic()-started,'peak_rss_kib':resource.getrusage(resource.RUSAGE_SELF).ru_maxrss},sort_keys=True),flush=True)
    return report

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--report',type=Path);a=p.parse_args();r=verify()
    if a.report:a.report.write_text(json.dumps(r,sort_keys=True,indent=2)+'\n')
