"""Fresh finite adapter gate; the two published source theorems remain premises."""
if not __debug__:
    raise RuntimeError('Assertions required.')
from argparse import ArgumentParser
from pathlib import Path
from time import monotonic
import gc
import json
import resource
import sys
import subprocess
if __package__: from . import source as s
else: import source as s
d=s.d


def check_transition(x,o,p,q,child):
    xx=x|{p}
    assert p in d.BOARD-x-o and not d.won(xx)
    assert d.cells(child['x'])==xx
    if q is None:
        assert child['mode']=='DRAW' and d.cells(child['o'])==o
        assert xx|o==d.BOARD and len(xx)==63 and len(o)==62
    else:
        assert type(q) is int and q in d.BOARD-xx-o
        assert d.cells(child['o'])==o|{q}
        if child['mode']=='OWIN': assert d.won(o|{q})
        else:
            assert child['mode']=='pure' and child['remaining']==0
            s.v.check_cert(set(xx),set(o|{q}),child['certificate'])


def loaded_bound(pins):
    names=set()
    for module in tuple(sys.modules.values()):
        raw=getattr(module,'__file__',None)
        if not raw: continue
        path=Path(raw).resolve()
        if path.suffix=='.py' and path.is_relative_to(d.ROOT):
            name=str(path.relative_to(d.ROOT))
            assert name in pins,('Unpinned loaded repository code',name)
            assert pins[name]==d.meta(path)
            names.add(name)
    return len(names)


def run(report=None,geometry_only=False):
    started=monotonic(); pins=s.input_pins(); geometry=d.geometry()
    assert geometry['source_domains']=={'inner_seventh':240464,'both_inner':6441}
    native=json.loads(subprocess.check_output(['node',str(d.HERE/'census.cjs')],text=True))
    assert native['base_x']==sorted(d.BASE) and native['before_o']==sorted(d.BEFORE)
    assert native['motion']==list(d.MOTION) and native['counts']=={'raw':246905,'quiet':246857,'four':48,'win':0,'double_four':0,'inner':240464,'both':6441,'inner_four':48,'both_four':0}
    assert {tuple(row['x7']):row['hole'] for row in native['forced']}==d.forced_roots()
    assert native['forced_child_bindings']==geometry['forced_child_bindings']==5328

    if geometry_only:
        result={'format':s.FORMAT,'conditional_geometry_only':True,
                'complete_ordinary_adapter':False,'geometry':geometry,
                'source_contracts':s.contracts(),'proof_inputs':pins,
                'earlier_opening_claim':False}
    else:
        before=s.runtime.state(); terminals={'DRAW':0,'OWIN':0}
        checks=forced_checks=callbacks=0
        with s.runtime.bounded_runtime():
            family=s._PremiseBoundFamily()
            for points,h in d.forced_roots().items():
                q,node=family.reply(points,required=h)
                assert q==h and node['mode']=='dispatch' and node['remaining']==1
                assert node['payload']['mode']=='commuted'
                assert node['payload']['hole']==d.MOTION[h]
                old_x=d.image(points); key=(tuple(sorted(old_x|{93})),
                                            tuple(sorted(d.OLD_BEFORE|{d.MOTION[h]})))
                assert key in family._family('inner_seventh').guards['collisions']
                forced_checks+=1
            assert forced_checks==48
            first_forced,h=next(iter(d.forced_roots().items()))
            quiet=frozenset((0,1,2,3,5,30,91))
            both=frozenset((0,1,2,3,30,91,124))
            assert not d.holes(quiet,d.BEFORE) and not d.holes(both,d.BEFORE)
            forced=frozenset(first_forced)
            other=min(d.BOARD-forced-d.BEFORE-{h,124})
            cases=(('quiet_inner',quiet,None),('both_inner',both,None),
                   ('forced_collision',forced,124),('forced_commutation',forced,other))
            routes=[]
            for name,x,preset in cases:
                q,node=family.reply(x)
                assert q in d.BOARD-x-d.BEFORE
                assert d.cells(node['x'])==x and d.cells(node['o'])==d.BEFORE|{q}
                assert node['mode']==('pure' if name=='both_inner' else 'dispatch')
                if node['mode']=='pure':
                    s.v.check_cert(set(x),set(d.BEFORE|{q}),node['certificate']); checks+=1
                first=True; steps=0
                while node['mode'] not in ('DRAW','OWIN'):
                    xx,oo=d.cells(node['x']),d.cells(node['o'])
                    available=d.BOARD-xx-oo
                    assert available
                    if first and preset is not None: p=preset
                    else:
                        o_threats=d.holes(oo,xx)
                        p=min(o_threats) if len(o_threats)==1 else min(available)
                    q,child=family.step(node,p)
                    check_transition(xx,oo,p,q,child)
                    if child['mode']=='pure': checks+=1
                    callbacks+=1; steps+=1; first=False
                    assert steps<=56
                    node=child
                terminals[node['mode']]+=1
                routes.append({'route':name,'calls':steps,'terminal':node['mode'],
                               'final_x':len(node['x']),'final_o':len(node['o'])})
                s.runtime.collect_and_check()
            family.pin_check(); assert pins==s.input_pins()
            loaded=loaded_bound(pins)
            family.close(); del family; gc.collect()
        assert s.runtime.state()==before and pins==s.input_pins()
        result={'format':s.FORMAT,'complete_ordinary_adapter':True,
                'geometry':geometry,'actual_forced_O7_checks':forced_checks,
                'actual_fixture_routes':len(routes),'routes':routes,
                'full_ordinary_plays':sum(terminals.values()),'terminals':terminals,
                'actual_continuation_calls':callbacks,'fresh_actual_certificate_checks':checks,
                'runtime_restored':True,'independent_geometry_matches':True,'loaded_repository_python_inputs_bound':True,
                'loaded_repository_python_modules':loaded,'source_contracts':s.contracts(),
                'proof_inputs':pins,'earlier_opening_claim':False}
    if report is not None:
        path=Path(report); path.parent.mkdir(parents=True,exist_ok=True)
        path.write_bytes(d.encoded(result))
    print(json.dumps({'complete_ordinary_adapter':result['complete_ordinary_adapter'],
                      'geometry':geometry,'seconds':round(monotonic()-started,3),
                      'peak_kib':resource.getrusage(resource.RUSAGE_SELF).ru_maxrss},sort_keys=True),flush=True)
    return result


if __name__=='__main__':
    parser=ArgumentParser(description=__doc__)
    parser.add_argument('--report',type=Path)
    parser.add_argument('--geometry-only',action='store_true')
    args=parser.parse_args(); run(args.report,args.geometry_only)
