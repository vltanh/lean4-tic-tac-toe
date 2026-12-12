"""Independent cold proof of exactly index170, never the whole ordinary family."""
if not __debug__:raise RuntimeError('Assertions required')
from pathlib import Path
from itertools import combinations,product
import argparse,hashlib,json,resource,sys,time
import domains as d
s=d.s

def run(folder):
    started=time.monotonic();folder=Path(folder).resolve();assert folder.is_relative_to(d.HERE)
    paths=[Path(__file__),d.HERE/'domains.py',d.HERE/'assemble.py',folder/'catalog.json']
    pins={**s.code_inputs(),**{str(path.relative_to(d.ROOT)):d.meta(path)for path in paths}}
    lines=set()
    for a,b in combinations(product(range(5),repeat=3),2):
        delta=tuple(b[i]-a[i]for i in range(3))
        if any(v not in(-4,0,4)for v in delta)or not any(delta):continue
        lines.add(frozenset(sum((25,5,1)[j]*(a[j]+k*delta[j]//4)for j in range(3))for k in range(5)))
    assert len(lines)==109 and lines==set(d.LINES)
    x=frozenset((0,1,19,20,91,100,120));before=frozenset((24,31,33,62,81,124))
    base=frozenset((0,1,91,100,120));variables=sorted(d.BOARD-base-before)
    i,j=sorted(variables.index(p)for p in x-base);assert i+j*(j-1)//2==170==d.INDEX
    assert x==d.X and before==d.BEFORE and not any(e<=x for e in lines)
    raw=d.read(folder/'catalog.json');assert raw['candidate_only']is True and raw['complete_source']is False
    assert set(raw['entries'])=={'170'};entry=raw['entries']['170'];assert set(entry)=={'reply','node'}
    q7,node=entry['reply'],entry['node'];assert type(q7)is int and q7 in d.BOARD-x-before
    o=before|{q7};assert node['x']==sorted(x)and node['o']==sorted(o)and node['unknown']==[]
    assert set(node)=={'x','o','book','unknown'}and set(node['book'])=={str(p)for p in d.BOARD-x-o}
    assert len(node['book'])==111;old=s.runtime.state();checks=0;digest=hashlib.sha256();continued=virtual=0
    def check(xx,oo,cert):
        nonlocal checks
        assert len(xx)==len(oo)and not xx&oo and not any(e<=xx for e in lines)
        s.flat(cert);s.v.check_cert(set(xx),set(oo),cert);checks+=1
    with s.runtime.bounded_runtime():
        for xp in sorted(d.BOARD-x-o):
            q,cert=node['book'][str(xp)];xx=x|{xp}
            assert type(q)is int and q in d.BOARD-xx-o
            holes={next(iter(e-xx))for e in lines if not e&o and len(e&xx)==4}
            assert len(holes)<=1 and(not holes or holes=={q})
            check(xx,o|{q},cert);digest.update(s.encoded([xp,q,cert]))
        source_checks=checks
        xp=min(d.BOARD-x-o);q,cert=node['book'][str(xp)]
        policy=s.pure_policy(x|{xp},o|{q},cert)
        while policy['mode']!='DRAW':
            xx,oo=frozenset(policy['x']),frozenset(policy['o']);xp=min(d.BOARD-xx-oo)
            q,child=s.pure_step(policy,xp);continued+=1
            assert child['x']==sorted(xx|{xp})
            if q is None:
                assert child=={'mode':'DRAW','remaining':0,'x':sorted(xx|{xp}),'o':sorted(oo)}
                assert xx|oo|{xp}==d.BOARD
            else:
                assert q in d.BOARD-xx-oo and child['o']==sorted(oo|{q})
                check(xx|{xp},oo|{q},child['certificate']);virtual+=int(any(e<=oo|{q}for e in lines))
            policy=child;assert continued<=55
        s.runtime.collect_and_check()
    assert s.runtime.state()==old
    class Probe(Exception):pass
    try:
        with s.runtime.bounded_runtime():
            with s.runtime.bounded_runtime():raise Probe()
    except Probe:pass
    assert s.runtime.state()==old
    loaded=[]
    for module in tuple(sys.modules.values()):
        file=getattr(module,'__file__',None)
        if file:
            path=Path(file).resolve()
            if path.is_relative_to(d.ROOT)and path.suffix=='.py':
                key=str(path.relative_to(d.ROOT));assert key in pins,(key,'unbound code');loaded.append(key)
    assert all(d.meta(d.ROOT/key)==pin for key,pin in pins.items())
    assert source_checks==111 and virtual>0
    report={'format':'ORDINARY100-QUIET170-COLD-VERIFIED-V1','complete_listed_policy':True,'whole_ordinary_family_claim':False,
            'parent_index':170,'x7':sorted(x),'before_o6':sorted(before),'actual_O7':q7,'remaining':1,
            'actual_H8_children':111,'fresh_source_terminal_checks':source_checks,'all_actual_forced_replies_checked':True,
            'fresh_checks_with_continuation':checks,'pure_continuation_callbacks':continued,'full_board_DRAW_fixtures':1,
            'continued_virtual_O_lines':virtual,'virtual_OWIN_is_not_terminal':True,'runtime_restored':True,
            'loaded_repository_code_bound':True,'loaded_repository_modules':sorted(loaded),
            'actual_binding_sha256':digest.hexdigest(),'proof_inputs':pins}
    performance={'seconds':time.monotonic()-started,'peak_rss_kib':resource.getrusage(resource.RUSAGE_SELF).ru_maxrss}
    s.atomic(folder/'verified.json',report);s.atomic(folder/'performance.json',performance)
    print(json.dumps({'passed':True,'receipt':d.meta(folder/'verified.json'),**performance,'checks':checks}),flush=True)
    return report
if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--root',type=Path,required=True);a=p.parse_args();run(a.root)
