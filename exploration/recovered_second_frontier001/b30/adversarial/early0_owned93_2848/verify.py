"""Cold exact replay for an explicit H7 repair catalog; no discovery imports."""
if not __debug__:
    raise RuntimeError('Assertions are required')
from itertools import product
from math import comb
from pathlib import Path
import argparse
import hashlib
import json
import resource
import sys
import time

HERE=Path(__file__).resolve().parent
ROOT=next(p for p in HERE.parents if (p/'ordinary-5x5x5/FiveCube/Board.lean').is_file())
CASE=ROOT/'ordinary-5x5x5'
sys.path[:0]=[str(CASE),str(CASE/'strategy_extensions')]
from last4_early104_guards import runtime
v,proof,response=runtime.proof.v,runtime.proof,runtime.proof.response
BOARD=frozenset(range(125))


def lines():
    result=set()
    for delta in product((-1,0,1),repeat=3):
        if not any(delta): continue
        for start in product(range(5),repeat=3):
            cells=[tuple(start[j]+i*delta[j] for j in range(3))for i in range(5)]
            if all(all(0<=q<5 for q in cell)for cell in cells):
                result.add(frozenset(25*x+5*y+z for x,y,z in cells))
    assert len(result)==109 and result==set(map(frozenset,v.LINES))
    return result


LINES=lines()
def won(x): return any(line<=x for line in LINES)
def holes(x,o): return {next(iter(line-x))for line in LINES if not line&o and len(line&x)==4}
def encoded(x): return (json.dumps(x,sort_keys=True,separators=(',',':'),allow_nan=False)+'\n').encode()
def meta(p):
    raw=Path(p).read_bytes();return {'bytes':len(raw),'sha256':hashlib.sha256(raw).hexdigest()}
def read(p):
    def bad(x): raise ValueError(x)
    return json.loads(Path(p).read_text(),object_pairs_hook=v.unique_object,parse_constant=bad)
def flat(c):
    assert isinstance(c,list) and len(c)==2 and type(c[0])is int and c[0]in range(3)
    assert isinstance(c[1],list) and len(c[1])==5
    assert all(type(h)is int and 0<=h<1<<25 for h in c[1])
def loaded():
    out=set()
    for module in tuple(sys.modules.values()):
        name=getattr(module,'__file__',None)
        if name:
            p=Path(name).resolve()
            if p.suffix=='.py' and p.is_relative_to(ROOT): out.add(p)
    return out


def main(a):
    started=time.monotonic();task=read(a.tasks);candidate=read(a.candidate)
    frame=task['frame'];base,before=frozenset(frame['base_x']),frozenset(frame['before_o'])
    degree=frame['degree']
    assert degree in (1,2) and len(base)==7-degree and len(before)==6 and not base&before
    variables=sorted(BOARD-base-before);lookup={q:i for i,q in enumerate(variables)}
    assert comb(len(variables),degree)==(6441 if degree==2 else 113)
    tasks={}
    for row in task['tasks']:
        i=row['index'];x=frozenset(row['x']);h=row.get('forced_reply')
        assert type(i)is int and len(x)==7 and base<=x and not x&before
        z=sorted(lookup[q]for q in x-base)
        assert len(z)==degree and i==sum(comb(q,j+1)for j,q in enumerate(z))
        assert not won(x) and holes(x,before)==({h}if h is not None else set())
        assert row['before_o']==sorted(before)
        if a.indices and i not in a.indices: continue
        assert str(i)not in tasks;tasks[str(i)]=(x,h)
    assert tasks and (not a.indices or set(map(int,tasks))==set(a.indices))
    assert candidate['candidate_only']is True and candidate['complete_source']is False
    direct={k:candidate['direct'][k]for k in tasks if k in candidate['direct']}
    finite={k:candidate['entries'][k]for k in tasks if k in candidate['entries']}
    assert not set(direct)&set(finite) and set(direct)|set(finite)==set(tasks)
    assert not any(k in candidate.get('partial_entries',{})for k in tasks)
    normalized={'format':'ASSIGNED-H7-PURE-FINITE-SOURCE-V1','base_x':sorted(base),
                'before_o6':sorted(before),'indices':sorted(map(int,tasks)),
                'direct':direct,'entries':finite}
    assert not a.output.exists();a.output.mkdir(parents=True)
    data=a.output/'source.json';data.write_bytes(encoded(normalized))
    paths=loaded()|{Path(__file__).resolve(),a.tasks.resolve(),data.resolve(),
                   CASE/'last4_early104_guards/domains.py',Path(runtime.__file__),Path(proof.__file__)}
    paths|={CASE/n for n in proof.SHARED}
    for p in tuple(paths):
        for parent in p.parents:
            if parent==ROOT: break
            q=parent/'__init__.py'
            if q.is_file(): paths.add(q)
    pins={str(p.relative_to(ROOT)):meta(p)for p in sorted(paths)}
    counts={'direct_H7':0,'finite_parents':0,'finite_nodes':0,'pure_terminals':0,
            'finite_callbacks':0,'forced_replies':0,'continued_pure_certificates':0}
    terminals=[]
    def check(x,o,c):
        assert len(x)==len(o) and not x&o and not won(x)
        flat(c);v.check_cert(set(x),set(o),c);counts['pure_terminals']+=1
        if len(terminals)<2: terminals.append((x,o,c))
    def node_check(node,x,o):
        assert isinstance(node,dict) and set(node)=={'x','o','book','unknown'}
        assert node['x']==sorted(x) and node['o']==sorted(o) and node['unknown']==[]
        assert len(x)==len(o)<62 and not x&o and not won(x)
        expected={str(p)for p in BOARD-x-o};assert set(node['book'])==expected
        counts['finite_nodes']+=1;depth=1
        for key,entry in sorted(node['book'].items(),key=lambda z:int(z[0])):
            p=int(key);assert str(p)==key and isinstance(entry,list)and len(entry)==2
            q,child=entry;xx=x|{p}
            assert type(q)is int and q in BOARD-xx-o and not won(xx)
            hs=holes(xx,o);assert len(hs)<=1 and(not hs or hs=={q})
            counts['forced_replies']+=bool(hs);counts['finite_callbacks']+=1
            if isinstance(child,dict): depth=max(depth,1+node_check(child,xx,o|{q}))
            else: check(xx,o|{q},child)
        assert depth<=62-len(o)
        return depth
    old=runtime.state();maximum=0
    with runtime.bounded_runtime():
        for key,(x,h)in sorted(tasks.items(),key=lambda z:int(z[0])):
            entry=direct[key]if key in direct else finite[key]
            q=entry[0]if key in direct else entry['reply']
            assert type(q)is int and q in BOARD-x-before and(h is None or q==h)
            counts['forced_replies']+=h is not None
            if key in direct:
                assert isinstance(entry,list)and len(entry)==2
                check(x,before|{q},entry[1]);counts['direct_H7']+=1
            else:
                assert set(entry)=={'reply','node'}
                maximum=max(maximum,node_check(entry['node'],x,before|{q}))
                counts['finite_parents']+=1
            runtime.collect_and_check()
        for x,o,cert in terminals:
            while x|o!=BOARD:
                xp=min(BOARD-x-o);xx=x|{xp};assert not won(xx)
                q,c=response.defensive_response(xx,o,xp,cert)
                if q is None:
                    assert c=='DRAW'and xx|o==BOARD and len(xx)==63 and len(o)==62
                    x=xx;break
                assert type(q)is int and q in BOARD-xx-o
                x,o,cert=xx,o|{q},c;flat(cert);v.check_cert(set(x),set(o),cert)
                counts['continued_pure_certificates']+=1
            assert x|o==BOARD and not won(x)
    assert runtime.state()==old
    assert loaded()<=paths,sorted(str(p)for p in loaded()-paths)
    assert all(meta(ROOT/n)==pin for n,pin in pins.items())
    receipt={'format':'ASSIGNED-H7-PURE-FINITE-VERIFIED-V1','complete_assigned_subset':True,
             'indices':sorted(map(int,tasks)),'base_x':sorted(base),'before_o6':sorted(before),
             'parents':len(tasks),'counts':counts,'max_reply_remaining':maximum,
             'all_legal_finite_children_checked':True,'fresh_every_actual_terminal':True,
             'snapshot_selectors_are_not_proof_inputs':True,'no_discovery_imports':True,
             'no_virtual_OWIN':True,'pure_full_board_fixtures':len(terminals),
             'runtime_restored':True,'loaded_repository_python_inputs_bound':True,
             'proof_inputs':pins,'whole_parent_source_claimed':False,'whole_second_claimed':False}
    target=a.output/'verified.json';target.write_bytes(encoded(receipt))
    files={str(p.relative_to(ROOT)):meta(p)for p in [data,target,Path(__file__).resolve(),a.tasks.resolve()]}
    release={'format':'ASSIGNED-H7-PURE-FINITE-RELEASE-V1','complete_assigned_subset':True,
             'files':files,'transitive_proof_inputs':pins,'parents':len(tasks),
             'indices':sorted(map(int,tasks)),'max_reply_remaining':maximum,
             'whole_parent_source_claimed':False,'whole_second_claimed':False}
    (a.output/'release.json').write_bytes(encoded(release))
    metrics={'seconds':time.monotonic()-started,'peak_rss_kib':resource.getrusage(resource.RUSAGE_SELF).ru_maxrss}
    (a.output/'metrics.json').write_bytes(encoded(metrics))
    print(json.dumps({'passed':True,'counts':counts,'receipt':meta(target),'metrics':metrics},sort_keys=True),flush=True)


if __name__=='__main__':
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument('--tasks',type=Path,required=True)
    p.add_argument('--candidate',type=Path,required=True)
    p.add_argument('--output',type=Path,required=True)
    p.add_argument('--indices',type=int,nargs='*')
    a=p.parse_args()
    for k in ('tasks','candidate','output'):setattr(a,k,getattr(a,k).resolve())
    assert a.output.is_relative_to(ROOT)
    main(a)
