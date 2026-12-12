"""Finish only four assigned H8 leaves; index2848 belongs to the peer."""
if not __debug__:raise RuntimeError('Assertions required')
from copy import deepcopy
from pathlib import Path
import importlib.util
import json
import sys
HERE=Path(__file__).resolve().parent
ROOT=next(p for p in HERE.parents if (p/'ordinary-5x5x5/FiveCube/Board.lean').is_file())
HELPER=ROOT/'exploration/recovered_second_frontier001/b30/winning_attack/early0_small001/repair/repair.py'
spec=importlib.util.spec_from_file_location('root_owned93_small_helper',HELPER)
r=importlib.util.module_from_spec(spec);sys.modules[spec.name]=r;spec.loader.exec_module(r)
candidate=HERE/'round001/candidate.json';prior=r.read(candidate)
task=HELPER.parent.parent/'early91_root_tail8_tasks001.json';assignment=r.read(task)
snapshot=ROOT/assignment['snapshot'];table=r.read(snapshot/'table.json')
assert prior['candidate_only'] is True and prior['complete_source'] is False
for name,pin in prior['inputs'].items():assert r.meta(ROOT/name)==pin
masks={h for row in table['supports'] for h in row[2]}
for entry in list(prior['entries'].values())+list(prior['partial_entries'].values()):
    for q,cert in entry['node']['book'].values():
        assert r.flat(cert);masks.update(cert[1])
working={key:deepcopy(prior['partial_entries'][key]) for key in ('5476','5519','5945')}
targets=[(key,xp) for key,entry in working.items() for xp in entry['node']['unknown']]
assert len(targets)==4
pins=dict(prior['inputs'])
for path in (Path(__file__),candidate,task,HELPER):pins[str(path.relative_to(ROOT))]=r.meta(path)
old=r.runtime.state();attempts=[];output=HERE/'small_candidate001.json';assert not output.exists()
try:
    with r.runtime.bounded_runtime(),r.deadline(160),r.engine.limits():
        for axis in (1,2,0):
            with r.engine.Finder(sorted(masks),seed=93091+axis,local_calls=500000,options=512) as finder:
                for key,xp in targets:
                    node=working[key]['node']
                    if xp not in node['unknown']:continue
                    x=frozenset(node['x'])|{xp};o=frozenset(node['o']);holes=r.holes(x,o)
                    assert not r.won(x) and len(holes)<=1
                    replies=sorted(holes) if holes else [q for q in (90,92,94,87,100,112,72,82,104,124,20,48) if q in r.BOARD-x-o]
                    for growth in (0,8):
                        for q in replies:
                            cert=finder.fixed(x,o|{q},seconds=1,growth=growth,nodes=1000000,axes=(axis,),check=False)
                            event={'index':key,'xp':xp,'reply':q,'axis':axis,'growth':growth,'result':'UNKNOWN'}
                            if cert is not None:
                                assert r.flat(cert);r.v.check_cert(set(x),set(o|{q}),cert)
                                node['book'][str(xp)]=[q,cert];node['unknown'].remove(xp)
                                masks.update(cert[1]);event['result']='POSITIVE'
                            attempts.append(event);print(json.dumps(event),flush=True)
                            if cert is not None:break
                        if xp not in node['unknown']:break
            if all(not entry['node']['unknown'] for entry in working.values()):break
except r.BudgetStop:pass
finally:
    assert r.runtime.state()==old and all(r.meta(ROOT/name)==pin for name,pin in pins.items())
    entries=dict(prior['entries']);partial={}
    for key,entry in working.items():
        node=entry['node']
        if not node['unknown']:
            assert set(node['book'])=={str(p) for p in r.BOARD-set(node['x'])-set(node['o'])}
            assert len(node['book'])==111;entries[key]=entry
        else:partial[key]=entry
    assert '2848' not in entries and '2848' not in partial
    report={'candidate_only':True,'complete_source':False,'direct':{},'entries':entries,
            'partial_entries':partial,'inputs':pins,'attempts':attempts,
            'excluded_peer_root':2848,'remaining_leaf_count':sum(len(e['node']['unknown']) for e in partial.values())}
    r.atomic(output,report)
    print(json.dumps({'complete_candidates':len(entries),'remaining_leaves':report['remaining_leaf_count'],'queries':len(attempts)}),flush=True)
