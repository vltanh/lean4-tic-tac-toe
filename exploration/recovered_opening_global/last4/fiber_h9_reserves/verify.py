"""Cold public replay of all 1,308 actual flat H9 leaves; no discovery imports."""
if not __debug__:
    raise RuntimeError('Assertions required')
import argparse,hashlib,json,resource,sys,time
from contextlib import contextmanager
from pathlib import Path
import domains as d
sys.path[:0]=[str(d.CASE),str(d.CASE/'strategy_extensions')]
from early81_guard import proof

def rss():
    return next(int(s.split()[1])for s in Path('/proc/self/status').read_text().splitlines()
                if s.startswith('VmRSS:'))
@contextmanager
def limits():
    old=resource.getrlimit(resource.RLIMIT_AS);cap=min([512<<20]+[v for v in old if v!=resource.RLIM_INFINITY])
    resource.setrlimit(resource.RLIMIT_AS,(cap,old[1]))
    try:yield
    finally:resource.setrlimit(resource.RLIMIT_AS,old)
def inputs(root):
    files=[d.HERE/'verify.py',d.HERE/'domains.py',d.TASK_FILE,d.CONTROLLER/'fiber_domains.py',
           d.CASE/'early81_guard/proof.py']+[d.CASE/p for p in proof.SHARED]
    files+=[root/(frame+'.json')for frame in d.FRAMES]
    return {str(p.relative_to(d.ROOT)):d.meta(p)for p in sorted(set(files))}

def run(root):
    root=Path(root).resolve();root.relative_to(d.ROOT);pins=inputs(root);started=time.monotonic()
    old=(proof.v.defender,proof.response.defender,proof.lift_response.defender,
         proof.response.setup,proof.lift_response.setup,resource.getrlimit(resource.RLIMIT_AS))
    calls=0;digest=hashlib.sha256();counts={};policies=set()
    with limits(),proof.response_runtime():
        assert set(d.LINES)==set(map(frozenset,proof.v.LINES)) and len(d.LINES)==109
        tasks=d.tasks()
        for frame in d.FRAMES:
            data=d.read(root/(frame+'.json'))
            assert set(data)=={'format','frame','late'}
            assert data['format']=='LAST4-FIBER-H9-LATE-CANDIDATES-V1' and data['frame']==frame
            assert set(data['late'])==set(map(str,d.FRAMES[frame][2]))
            n=0
            for index in d.FRAMES[frame][2]:
                t=tasks[frame,index];entry=data['late'][str(index)]
                assert set(entry)=={'reply','node'} and type(entry['reply'])is int and entry['reply']==t['reply']
                assert d.status(t['x'],t['before'])['holes']==[entry['reply']]
                assert entry['reply']in d.BOARD-t['x']-t['before']
                node=entry['node'];assert set(node)=={'x','o','book','unknown'}
                assert node['x']==sorted(t['x']) and node['o']==sorted(t['o']) and node['unknown']==[]
                assert len(t['x'])==len(t['o'])==8 and not t['x']&t['o']
                assert set(node['book'])==set(map(str,d.BOARD-t['x']-t['o']))
                assert len(node['book'])==len(t['children'])==109
                for xp in t['children']:
                    row=node['book'][str(xp)];assert isinstance(row,list)and len(row)==2
                    q,cert=row;xx=t['x']|{xp}
                    assert not proof.v.won(xx) and type(q)is int and q in d.BOARD-xx-t['o'] and d.flat(cert)
                    oo=t['o']|{q};assert len(xx)==len(oo)==9 and not xx&oo
                    key=d.encoded(cert)
                    if key not in policies:
                        proof.v.local_setup.cache_clear();policies.add(key)
                    proof.v.check_cert(set(xx),set(oo),cert)
                    # Pure semantics deliberately ignore any virtual O line.
                    digest.update(d.encoded([frame,index,xp,q,cert]));calls+=1;n+=1
                    assert rss()<=240*1024
                print(json.dumps({'frame':frame,'index':index,'fresh_H9_leaves':109,'rss_kib':rss()}),flush=True)
            assert n==109*len(d.FRAMES[frame][2]);counts[frame]=n
    assert old==(proof.v.defender,proof.response.defender,proof.lift_response.defender,
                 proof.response.setup,proof.lift_response.setup,resource.getrlimit(resource.RLIMIT_AS))
    assert calls==1308 and pins==inputs(root)
    report={'format':'LAST4-FIBER-H9-RESERVES-VERIFIED-V1','complete_reserve_source':True,
            'complete_four_fiber_source':False,'complete_earlier_opening':False,
            'parents':12,'fresh_actual_flat_H9_leaves':calls,'per_frame':counts,
            'maximum_source_handoff_round':9,'remaining_responses_at_each_book':1,
            'OWIN_or_nested_shortcuts':False,'source_or_bitmap_premises':False,
            'discovery_modules_imported':False,'runtime_restored':True,
            'binding_sha256':digest.hexdigest(),'proof_inputs':pins}
    return report,{'seconds':time.monotonic()-started,'peak_rss_kib':resource.getrusage(resource.RUSAGE_SELF).ru_maxrss}

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--root',type=Path,required=True);p.add_argument('--report',type=Path)
    a=p.parse_args();report,performance=run(a.root);out=(a.report or a.root/'verified.json').resolve()
    assert str(out.relative_to(d.ROOT))not in report['proof_inputs']
    if out.exists():assert out.read_bytes()==d.encoded(report)
    else:d.atomic(out,report,immutable=True)
    print(json.dumps({'verified':str(out),'sha256':d.meta(out)['sha256'],**performance},sort_keys=True),flush=True)
