"""Cold checks for every quiet actual root and every finite pure terminal."""
if not __debug__:
    raise RuntimeError('Assertions required')
from collections import Counter
from itertools import combinations,product
from math import comb
import argparse
import hashlib
import json
from pathlib import Path
import resource
import time
if __package__:
    from . import source as s
else:
    import source as s
d=s.d


def geometry(marker):
    assert type(marker) is int and marker in (43,81,100)
    lines=set()
    for start in product(range(5),repeat=3):
        for delta in product((-1,0,1),repeat=3):
            if delta==(0,0,0) or next(v for v in delta if v)!=1:continue
            if all(0<=start[k]+4*delta[k]<5 for k in range(3)):
                lines.add(frozenset(25*(start[0]+t*delta[0])+5*(start[1]+t*delta[1])+start[2]+t*delta[2] for t in range(5)))
    assert len(lines)==109 and lines==set(d.LINES)
    base=frozenset((0,1,91,120,marker))
    o=frozenset((24,31,33,62,124))|({43,81,100}-{marker})
    variables=tuple(sorted(set(range(125))-base-o));assert len(variables)==113
    frame=d.Frame(marker);assert frame.base==base and frame.before==o and frame.variables==variables
    flags=bytearray(6328);positions={};forced={}
    for i,j in combinations(range(113),2):
        index=i+comb(j,2);x=base|{variables[i],variables[j]}
        assert index not in positions and frame.decode(index)==x and frame.index_of(x)==index
        positions[index]=x;live=[line for line in lines if not line&o]
        assert not any(line<=x for line in live)
        holes={next(iter(line-x)) for line in live if len(line&x)==4}
        if holes:
            assert len(holes)==1;flags[index]=2;forced[str(index)]=sorted(holes)
        else:
            tails=[line-x for line in live if len(line&x)==3]
            assert not any(a!=b and a&b for n,a in enumerate(tails) for b in tails[:n])
    assert set(positions)==set(range(6328)) and len(forced)==(12 if marker==100 else 9)
    assert bytes(flags)==frame.flags() and flags.count(0)==frame.target
    return frame,positions,bytes(flags),lines,forced


def run(marker,root=None):
    started=time.monotonic();root=s.folder(marker,root);pins=s.input_pins(marker,root)
    frame,positions,flags,lines,forced=geometry(marker)
    family=s._CandidateFamily(marker,root);assert family.inputs==pins and family.flags==flags
    before_runtime=s.runtime.state();counts=Counter();rounds=Counter();digest=hashlib.sha256()
    def record(value):digest.update(s.encoded(value))
    def check_flat(x,o,cert,initial=True):
        assert len(x)==len(o) and not x&o and not any(line<=x for line in lines)
        s.flat(cert);s.v.check_cert(set(x),set(o),cert);counts['fresh_pure_checks']+=1
        if initial:rounds[len(o)]+=1;counts['source_terminal_occurrences']+=1
    def walk(policy,node):
        x,o=frozenset(policy['x']),frozenset(policy['o'])
        assert node['x']==sorted(x) and node['o']==sorted(o) and node['unknown']==[]
        assert policy['mode']=='book' and set(node['book'])=={str(p) for p in d.BOARD-x-o}
        maximum=1;counts['finite_nodes']+=1
        for xp in sorted(d.BOARD-x-o):
            q,child=family.step(policy,xp);qq,payload=node['book'][str(xp)]
            assert q==qq and q in d.BOARD-x-o-{xp}
            xx,oo=x|{xp},o|{q}
            assert child['x']==sorted(xx) and child['o']==sorted(oo) and not any(line<=xx for line in lines)
            holes={next(iter(line-xx)) for line in lines if not line&o and len(line&xx)==4}
            assert len(holes)<=1 and (not holes or holes=={q})
            counts['finite_callbacks']+=1
            record(['finite',policy['source_index'],policy['path'],xp,q,child['remaining']])
            if isinstance(payload,dict):
                assert child['mode']=='book';maximum=max(maximum,1+walk(child,payload))
            else:
                assert child==s.pure_policy(xx,oo,payload);check_flat(xx,oo,payload)
        assert maximum==policy['remaining']
        return maximum
    try:
        with s.runtime.bounded_runtime():
            for index in range(frame.total):
                x=positions[index]
                if flags[index]:
                    try:family.policy(x)
                    except AssertionError:counts['exclusion_rejections']+=1
                    else:raise AssertionError('Unsafe source accepted')
                    continue
                policy=family.policy(x);counts['quiet_policies']+=1
                assert policy['x']==sorted(x) and policy['o']==sorted(frame.before)
                payload=family.entries[str(index)]
                record(['root',index,policy['mode'],policy['remaining']])
                if isinstance(payload,dict):
                    walk(policy,payload);counts['finite_positions']+=1
                else:
                    assert policy==s.pure_policy(x,frame.before,payload)
                    check_flat(x,frame.before,payload);counts['direct_positions']+=1
                if (index+1)%256==0:
                    print(json.dumps({'phase':'source','marker':marker,'through':index+1,**s.runtime.collect_and_check()},sort_keys=True),flush=True)
            safe=[i for i,flag in enumerate(flags) if not flag]
            finite=[i for i in safe if isinstance(family.entries[str(i)],dict)]
            fixtures=sorted({safe[0],safe[-1],*finite[:1]})
            for number,index in enumerate(fixtures):
                policy=family.policy(positions[index]);steps=0
                while policy['mode']!='DRAW':
                    x,o=frozenset(policy['x']),frozenset(policy['o']);free=sorted(d.BOARD-x-o)
                    xp=free[0] if number%2==0 else free[-1]
                    q,child=family.step(policy,xp);steps+=1
                    assert child['x']==sorted(x|{xp})
                    if q is None:
                        assert child=={'mode':'DRAW','remaining':0,'x':sorted(x|{xp}),'o':sorted(o)}
                        assert x|o|{xp}==d.BOARD
                    else:
                        assert q in d.BOARD-x-o-{xp} and child['o']==sorted(o|{q})
                        if child['mode']=='pure':check_flat(x|{xp},o|{q},child['certificate'],False);counts['continued_pure_checks']+=1
                        else:assert child['mode']=='book' and child['remaining']<policy['remaining']
                        counts['continued_virtual_O_wins']+=int(any(line<=o|{q} for line in lines))
                    policy=child;assert steps<=56
                counts['full_board_DRAW_fixtures']+=1
            assert counts['full_board_DRAW_fixtures']>=2 and counts['continued_virtual_O_wins']>0
            s.runtime.collect_and_check()
    finally:assert s.runtime.state()==before_runtime
    class Deliberate(Exception):pass
    try:
        with s.runtime.bounded_runtime():
            with s.runtime.bounded_runtime():raise Deliberate()
    except Deliberate:pass
    assert s.runtime.state()==before_runtime
    absent=root/'_absent_fixture';assert not absent.exists()
    try:s.Family(marker,absent)
    except s.MissingSourceContract:pass
    else:raise AssertionError('Incomplete source accepted')
    family.pin_check();assert pins==s.input_pins(marker,root)
    assert counts['quiet_policies']==frame.target and counts['exclusion_rejections']==frame.total-frame.target
    assert counts['direct_positions']+counts['finite_positions']==frame.target
    report={'format':s.VERIFIED,'complete_source':True,'earlier_controller_claim':False,
            'frame':frame.record(),'quiet_positions':frame.target,
            'excluded_current_four_indices':[i for i,flag in enumerate(flags) if flag],
            'excluded_holes':forced,'direct_positions':counts['direct_positions'],
            'finite_positions':counts['finite_positions'],'max_remaining':family.max_remaining,
            'maximum_source_handoff_round':max(rounds),'terminal_round_counts':{str(k):v for k,v in sorted(rounds.items())},
            'fresh_every_actual_pure_terminal':True,'independent_geometry_matches_source':True,
            'runtime_quiet_policies':counts['quiet_policies'],'runtime_exclusion_rejections':counts['exclusion_rejections'],
            'runtime_restored_after_normal_and_nested_exception':True,'no_virtual_OWIN':True,
            'full_board_DRAW_tested':True,'default_missing_receipt_rejected':True,
            'counts':dict(sorted(counts.items())),'binding_sha256':digest.hexdigest(),'proof_inputs':pins}
    return report,{'seconds':time.monotonic()-started,'peak_rss_kib':resource.getrusage(resource.RUSAGE_SELF).ru_maxrss}


if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--marker',type=int,choices=(43,81,100),required=True)
    p.add_argument('--root',type=Path);p.add_argument('--report',type=Path);a=p.parse_args()
    report,performance=run(a.marker,a.root)
    destination=a.report or s.folder(a.marker,a.root)/'verified.json';s.atomic(destination,report)
    if destination.resolve()==(s.folder(a.marker,a.root)/'verified.json').resolve():assert s.completed_receipt(a.marker,a.root)==report
    print(json.dumps({'phase':'complete','report':str(destination),**performance,
                      **{k:v for k,v in report.items() if k not in ('proof_inputs','frame')}},sort_keys=True),flush=True)
