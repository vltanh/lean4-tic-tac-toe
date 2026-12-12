"""Actual659 inventory gate; completed source archives are explicit premises."""
if not __debug__:
    raise RuntimeError('Assertions required')
import argparse
from collections import Counter
from contextlib import contextmanager
import gc
import hashlib
import json
import os
from pathlib import Path
import resource
import sys
import time
sys.dont_write_bytecode=True
ROOT=next(p for p in Path(__file__).resolve().parents if (p/'ordinary-5x5x5/FiveCube/Board.lean').is_file())
sys.path.insert(0,str(ROOT))
from exploration.recovered_second_frontier001.b30.inventory_closure001 import source as s
d=s.d


def install(path,value):
    raw=d.encoded(value);path=Path(path)
    if path.exists():assert path.read_bytes()==raw,'Existing frozen result differs'
    else:
        path.parent.mkdir(parents=True,exist_ok=True);tmp=path.with_name(path.name+'.next')
        with tmp.open('wb') as stream:
            assert stream.write(raw)==len(raw);stream.flush();os.fsync(stream.fileno())
        tmp.replace(path)
    return {'path':str(path),**d.meta(path)}


@contextmanager
def bounded_runtime():
    before=resource.getrlimit(resource.RLIMIT_AS)
    finite=[v for v in before if v!=resource.RLIM_INFINITY]
    cap=min([768<<20,*finite])
    resource.setrlimit(resource.RLIMIT_AS,(cap,before[1]))
    try:yield
    finally:resource.setrlimit(resource.RLIMIT_AS,before)


def check_actual(raw,x,o,q):
    xx,oo=d.cells(raw['x']),d.cells(raw['o'])
    assert xx==x and not xx&oo and not d.won(xx)
    if q is None:
        assert raw['kind']=='DRAW' and oo==o and xx|oo==d.BOARD
        assert len(xx)==63 and len(oo)==62 and not d.won(oo)
    else:
        assert type(q)is int and q in d.BOARD-x-o and oo==o|{q}
        assert (raw['kind']=='OWIN')==d.won(oo)


def run():
    started=time.monotonic();limits=resource.getrlimit(resource.RLIMIT_AS)
    pins=s.input_pins();routes,geometry=d.census()
    assert d.read(d.HERE/'geometry.json')==geometry
    if not (d.HERE/'verified.json').exists():
        try:s.Family()
        except s.MissingComposition:pass
        else:raise AssertionError('Default constructor accepted missing own receipt')
    bindings=hashlib.sha256();thirds=fourths=0;second_counts={};kinds=Counter()
    with bounded_runtime():
        family=s._PremiseBoundFamily()
        try:
            for raw in sorted(routes,key=lambda x:tuple(sorted(x))):
                node=family.start(raw);x,o=s.shape(node);q=node['reply']
                check_actual(node,raw,d.ACTUAL_O2,q)
                row=routes[x];m=family.group[row['motion']]
                assert q==m[0] and node['inner']['kind']=='fourth'
                assert d.image(d.cells(node['inner']['x']),m)==x
                assert d.image(d.cells(node['inner']['o']),m)==o
                bindings.update(d.encoded([sorted(x),node]));thirds+=1
                for xp in sorted(d.BOARD-x-o):
                    child=family.advance(node,xp);xx,oo=s.shape(child)
                    check_actual(child,x|{xp},o,child['reply'])
                    assert child['kind']=='third_transport' and child['inner']['kind']=='delegate'
                    assert d.image(d.cells(child['inner']['x']),m)==xx
                    assert d.image(d.cells(child['inner']['o']),m)==oo
                    assert child['reply']==m[child['inner']['reply']]
                    kinds[child['inner']['source']]+=1
                    bindings.update(d.encoded([sorted(x),xp,child]));fourths+=1
            assert (thirds,fourths)==(5,595)
            seed=family.parent.start()
            assert seed['x']==[1,30] and seed['o']==[31,62] and seed['reply']==31
            count=0
            for xp in sorted(d.BOARD-d.SOURCE_X2-d.SOURCE_O2):
                child=family.parent.advance(seed,xp)
                check_actual(child,d.SOURCE_X2|{xp},d.SOURCE_O2,child['reply'])
                bindings.update(d.encoded(['second30',xp,child]));count+=1
            assert count==121;second_counts['30']=count
            family.pin_check()
        finally:family.close()
        parent=s.parent94.Family()
        try:
            seed=parent.start();x2=d.cells(seed['x'],2);o2=d.cells(seed['o'],2)
            assert x2=={1,94} and o2=={62,91} and seed['reply']==91
            count=0
            for xp in sorted(d.BOARD-x2-o2):
                child=parent.advance(seed,xp)
                check_actual(child,x2|{xp},o2,child['reply'])
                bindings.update(d.encoded(['second94',xp,child]));count+=1
            assert count==121;second_counts['94']=count
            parent.pin_check()
        finally:parent.close()
        gc.collect()
        assert resource.getrusage(resource.RUSAGE_SELF).ru_maxrss<=384*1024
    assert resource.getrlimit(resource.RLIMIT_AS)==limits
    loaded={}
    for module in tuple(sys.modules.values()):
        raw=getattr(module,'__file__',None)
        if not raw:continue
        path=Path(raw).resolve()
        if path.suffix=='.py' and path.is_relative_to(ROOT):
            name=str(path.relative_to(ROOT));loaded[name]=d.meta(path)
            assert pins.get(name)==loaded[name],('Unpinned repository Python import',name)
    assert pins==s.input_pins()
    report={'format':s.FORMAT,'complete_inventory_union':True,'complete_new_third_transport':True,
        'both_new_second_contracts_complete':True,'prior_thirds':654,'new_thirds':5,'thirds':659,
        'new_third_roots':geometry['new_third_roots'],'third_sha256':geometry['third_sha256'],
        'new_third_sha256':geometry['new_third_sha256'],'prior_third_sha256':geometry['prior_third_sha256'],
        'third_entry_bindings':thirds,'fourth_interface_bindings':fourths,
        'new_fourth_provider_counts':dict(kinds),'second_entry_bindings':second_counts,
        'prior_known_second_choices':list(d.OLD_SECONDS),'known_second_choices':geometry['second_choices'],
        'new_second_choices':[30,94],'actual_new_second_replies':{'30':31,'94':91},
        'fixed_O2_third_inventory_and_separate_second_contracts_distinguished':True,
        'geometry':geometry,'actual_binding_sha256':bindings.hexdigest(),
        'actual_terminal_only':True,'opaque_source_policies_preserved':True,'full_board_DRAW_only':True,
        'loaded_repository_python_inputs_bound':True,'loaded_repository_python_inputs':sorted(loaded),
        'prior654_and_whole_second_contracts_are_explicit_completed_premises':True,
        'source_archives_replayed':False,'runtime_restored':True,'unresolved':[],
        'uniform_handoff_round_claimed':False,'concrete_Lean_source_theorem_claimed':False,
        'complete_first_position_claimed':False,'empty_board_claimed':False,'proof_inputs':pins}
    return report,{'seconds':time.monotonic()-started,
                  'peak_rss_kib':resource.getrusage(resource.RUSAGE_SELF).ru_maxrss}


if __name__=='__main__':
    parser=argparse.ArgumentParser();parser.add_argument('--geometry-only',action='store_true')
    parser.add_argument('--report',type=Path);args=parser.parse_args()
    if args.geometry_only:
        assert args.report is None
        value=d.census()[1];result=install(d.HERE/'geometry.json',value)
        print(json.dumps({'geometry_only':True,**result,'thirds_if_complete':659,'new_thirds_if_complete':5},sort_keys=True))
    else:
        value,performance=run();out=args.report or d.HERE/'verified.json';result=install(out,value)
        if out.resolve()==(d.HERE/'verified.json').resolve():
            assert s.completed_receipt()==value
            public=s.Family();public.pin_check();public.close()
        print(json.dumps({**result,**performance,'complete_inventory_union':True,'thirds':659,
                          'new_thirds':5,'known_second_choices':value['known_second_choices']},sort_keys=True))
