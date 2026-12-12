"""Finite inventory/actual-prefix gate; no underlying source archive replay."""
if not __debug__:
    raise RuntimeError('Assertions required')
import argparse
import hashlib
import json
import os
from pathlib import Path
import sys
import time
sys.dont_write_bytecode=True
ROOT=next(p for p in Path(__file__).resolve().parents if (p/'ordinary-5x5x5/FiveCube/Board.lean').is_file())
sys.path.insert(0,str(ROOT))
from exploration.recovered_second_frontier001.winning_attack.inventory_closure001 import source as s
d=s.d

def install(path,value):
    raw=d.encoded(value);path=Path(path)
    if path.exists():assert path.read_bytes()==raw,'Existing frozen result differs'
    else:
        path.parent.mkdir(parents=True,exist_ok=True);tmp=path.with_name(path.name+'.next')
        with tmp.open('wb') as stream:
            assert stream.write(raw)==len(raw);stream.flush();os.fsync(stream.fileno())
        tmp.replace(path)
    return {'path':str(path.relative_to(ROOT)),**d.meta(path)}

def run():
    started=time.monotonic();pins=s.input_pins();routes,geometry=d.census()
    assert d.read(d.HERE/'geometry.json')==geometry
    if not (d.HERE/'verified.json').exists():
        try:s.Family()
        except s.MissingComposition:pass
        else:raise AssertionError('Public constructor accepted absent receipt')
    family=s._PremiseBoundFamily();count=0;fourths=0;binding=hashlib.sha256()
    try:
        for raw in sorted(routes,key=lambda x:tuple(sorted(x))):
            node=family.start(raw);x,o=s.shape(node)
            assert x==raw and len(x)==len(o)==3
            assert node['reply'] in d.BOARD-x-d.ACTUAL_O2
            row=routes[x];motion=family.group[row['motion']]
            assert node['reply']==motion[0]
            binding.update(d.encoded([sorted(x),node]));count+=1
            for xp in sorted(d.BOARD-x-o):
                child=family.advance(node,xp);xx,oo=s.shape(child)
                q=child['reply'];assert type(q) is int and q in d.BOARD-xx-o
                assert xx==x|{xp} and oo==o|{q}
                assert child['kind']=='third_transport' and child['inner']['kind'] in ('normal_fifth','early124_fifth')
                binding.update(d.encoded([sorted(x),xp,child]));fourths+=1
        assert count==109 and fourths==12971
        # The new second itself is already the completed parent theorem. Bind
        # its exact actual prefix, including the three prior-third callbacks.
        initial=family.parent.start()
        assert initial['x']==[1,123] and initial['o']==[31,62] and initial['reply']==31
        second_count=0
        for xp in sorted(d.BOARD-d.SOURCE_X2-d.SOURCE_O2):
            node=family.parent.advance(initial,xp);x,o=s.parent.shape(node)
            assert x==d.SOURCE_X2|{xp} and node['reply'] in d.BOARD-x-d.SOURCE_O2
            assert o==d.SOURCE_O2|{node['reply']}
            second_count+=1
        assert second_count==121
        family.pin_check()
    finally:family.close()
    # The proof boundary depends only on completed contracts and the checked
    # line automorphisms. No handoff bound or concrete Lean theorem is added.
    loaded={}
    for module in tuple(sys.modules.values()):
        path=getattr(module,'__file__',None)
        if not path:continue
        path=Path(path).resolve()
        if path.suffix=='.py' and path.is_relative_to(ROOT):
            name=str(path.relative_to(ROOT));loaded[name]=d.meta(path)
            assert pins.get(name)==loaded[name],('Unpinned repository Python import',name)
    assert pins==s.input_pins()
    report={'format':s.FORMAT,'complete_inventory_union':True,'complete_new_third_transport':True,
            'prior_thirds':545,'new_thirds':109,'thirds':654,'new_pair123_thirds':105,
            'new_other_third_roots':geometry['new_other_third_roots'],
            'new_third_roots':geometry['new_third_roots'],
            'third_sha256':geometry['third_sha256'],'new_third_sha256':geometry['new_third_sha256'],
            'third_entry_bindings':count,'fourth_interface_bindings':fourths,'second_entry_bindings':second_count,
            'prior_known_second_choices':list(d.OLD_SECONDS),'known_second_choices':geometry['second_choices'],
            'new_second_choices':[123],'actual_new_second_O2':31,
            'geometry':geometry,'actual_binding_sha256':binding.hexdigest(),
            'actual_terminal_only':True,'opaque_source_policies_preserved':True,
            'loaded_repository_python_inputs_bound':True,'loaded_repository_python_inputs':sorted(loaded),
            'older_completed_source_theorems_are_explicit_premises':True,
            'underlying_source_archives_replayed_here':False,
            'uniform_handoff_round_claimed':False,'concrete_Lean_source_theorem_claimed':False,
            'complete_first_position_claimed':False,'empty_board_claimed':False,'proof_inputs':pins}
    return report,{'seconds':time.monotonic()-started}

if __name__=='__main__':
    parser=argparse.ArgumentParser();parser.add_argument('--geometry-only',action='store_true');args=parser.parse_args()
    if args.geometry_only:
        value=d.census()[1];result=install(d.HERE/'geometry.json',value)
        print(json.dumps({'geometry_only':True,**result,'thirds_if_complete':654,'new_thirds_if_complete':109},sort_keys=True))
    else:
        value,performance=run();result=install(d.HERE/'verified.json',value)
        assert s.completed_receipt()==value
        public=s.Family();public.pin_check();public.close()
        print(json.dumps({**result,**performance,'complete_inventory_union':True,'thirds':654,
                          'new_thirds':109,'known_second_choices':value['known_second_choices']},sort_keys=True))
