"""Fresh all-entry composition check for the forced123 ordinary fifth."""
if not __debug__:
    raise RuntimeError('Assertions required')
from pathlib import Path
import argparse
import hashlib
import json
import random
import resource
import sys
import time
if __package__:
    from . import source as s
else:
    import source as s


def loaded_bound(pins):
    loaded=set()
    for module in tuple(sys.modules.values()):
        name=getattr(module,'__file__',None)
        if name:
            p=Path(name).resolve()
            if p.suffix=='.py' and p.is_relative_to(s.ROOT):loaded.add(str(p.relative_to(s.ROOT)))
    assert loaded<=set(pins),sorted(loaded-set(pins))
    assert all(s.meta(s.ROOT/n)==pin for n,pin in pins.items())
    return len(loaded)


def main(report):
    began=time.monotonic();assert not report.exists()
    geometry=s.d.build();assert geometry==s.read(s.d.HERE/'geometry001.json')
    family=s._SourceBoundFamily();pins=family.proof_inputs();old=s.runtime.state()
    digest=hashlib.sha256();sixths=sevenths=0;distinct={name:set() for name in s.d.FRAMES};plays=[]
    with s.runtime.bounded_runtime():
        q,root=family.start(s.BASE,s.BEFORE);assert q==123 and root['o']==sorted(s.d.O5)
        for p in sorted(s.BOARD-s.BASE-s.d.O5):
            q,node=family.step(root,p);sixths+=1
            assert node['kind']=='await_seventh' and node['x']==sorted(s.BASE | {p})
            assert q==(120 if p==4 else 4)
            for xp in sorted(s.BOARD-set(node['x'])-set(node['o'])):
                reply,child=family.step(node,xp);sevenths+=1
                x7=frozenset(child['x']);name=node['frame']
                assert x7==s.BASE | {p,xp} and child['o']==sorted(set(node['o']) | {reply})
                assert child['kind']=='source' and child['policy']['x']==child['x'] and child['policy']['o']==child['o']
                distinct[name].add(x7)
                digest.update(s.encoded([p,xp,reply,name,child['policy']['certificate']]))
            if sixths%20==0:s.runtime.collect_and_check()
        assert sixths==115 and sevenths==12995
        assert {n:len(v) for n,v in distinct.items()}=={'main':6441,'intercept4':113}
        for n,values in distinct.items():assert values=={x for i,x in s.d.positions(n)}
        for game,prefix in enumerate(([],[4],[4,89],[122])):
            _,node=family.start(s.BASE,s.BEFORE);trace=[];rng=random.Random(123500+game);turn=0
            while node['kind'] not in ('OWIN','DRAW'):
                x,o=frozenset(node['x']),frozenset(node['o']);legal=sorted(s.BOARD-x-o)
                if turn<len(prefix):xp=prefix[turn]
                elif s.d.g.holes(o,x):xp=min(s.d.g.holes(o,x))
                elif game==0:xp=legal[0]
                elif game==1:xp=legal[-1]
                else:xp=legal[rng.randrange(len(legal))]
                assert xp in legal
                q,child=family.step(node,xp);turn+=1
                assert child['x']==sorted(x | {xp}) and not s.d.g.won(x | {xp})
                if q is None:
                    assert child['kind']=='DRAW' and x | {xp} | o==s.BOARD
                else:
                    assert q in s.BOARD-x-o-{xp} and child['o']==sorted(o | {q})
                    assert (child['kind']=='OWIN')==s.d.g.won(o | {q})
                if child['kind']=='source':
                    policy=child['policy'];s.v.check_cert(set(policy['x']),set(policy['o']),policy['certificate'])
                trace.append([xp,q]);node=child
            if node['kind']=='DRAW':assert turn==58 and len(node['x'])==63 and len(node['o'])==62
            else:assert s.d.g.won(frozenset(node['o']))
            plays.append({'fixture':game,'prefix':prefix,'terminal':node['kind'],'turns':turn,
                          'trace_sha256':hashlib.sha256(s.encoded(trace)).hexdigest()})
            s.runtime.collect_and_check()
        family.pin_check();family.close()
    assert s.runtime.state()==old
    loaded=loaded_bound(pins)
    result={'format':s.FORMAT,'complete_ordinary_fifth':True,'root_X5':sorted(s.BASE),
            'before_O4':sorted(s.BEFORE),'actual_O5':123,'sixth_entry_bindings':sixths,
            'ordered_seventh_bindings':sevenths,'distinct_H7_source_bindings':{n:len(v) for n,v in distinct.items()},
            'actual_binding_sha256':digest.hexdigest(),'all_source_contracts_complete':True,
            'opaque_policies_preserved':True,'actual_only_OWIN':True,'full_board_DRAW_only':True,
            'ordinary_fullplays':plays,'runtime_restored':True,'all_loaded_repository_python_inputs_bound':True,
            'loaded_repository_python_modules':loaded,'proof_inputs':pins,
            'whole_early_guard_family_claimed':False,'empty_board_claimed':False,'new_Lean_instance':False}
    with report.open('xb') as stream:stream.write(s.encoded(result))
    print(json.dumps({'passed':True,'sixths':sixths,'sevenths':sevenths,'fullplays':plays,
                      'seconds':time.monotonic()-began,'peak_rss_kib':resource.getrusage(resource.RUSAGE_SELF).ru_maxrss,
                      'receipt':s.meta(report)},sort_keys=True),flush=True)


if __name__=='__main__':
    p=argparse.ArgumentParser(description=__doc__);p.add_argument('--report',type=Path,default=s.HERE/'verified.json')
    main(p.parse_args().report)
