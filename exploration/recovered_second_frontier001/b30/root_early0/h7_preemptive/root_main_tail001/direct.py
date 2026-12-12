"""Bounded H7-only search on the one exclusively assigned main60 tail."""
if not __debug__:raise RuntimeError('Assertions required')
from pathlib import Path
import importlib.util
import json
import sys
HERE=Path(__file__).resolve().parent
ROOT=next(p for p in HERE.parents if (p/'ordinary-5x5x5/FiveCube/Board.lean').is_file())
REPAIR=ROOT/'exploration/recovered_second_frontier001/b30/adversarial/early0_large_forced001/repair.py'
spec=importlib.util.spec_from_file_location('root_main_tail_helper',REPAIR)
r=importlib.util.module_from_spec(spec);sys.modules[spec.name]=r;spec.loader.exec_module(r)
tasks=REPAIR.parent/'main60_quiet_tasks001.json';assignment=r.read(tasks)
assert len(assignment['tasks'])==1 and assignment['tasks'][0]['index']==13160
entry=assignment['tasks'][0];x=frozenset(entry['x']);before=frozenset(entry['before_o'])
assert x=={0,1,30,45,46,49,120} and before=={4,31,33,60,62,91}
assert not r.won(x) and not r.holes(x,before)
snapshot=ROOT/assignment['snapshot'];assert r.meta(snapshot/'manifest.json')==assignment['snapshot_manifest']
manifest=r.read(snapshot/'manifest.json')
for name,pin in manifest['files'].items():assert r.meta(snapshot/name)==pin
table=r.read(snapshot/'table.json');masks=sorted({h for row in table['supports'] for h in row[2]})
paths=(Path(__file__),REPAIR,tasks,snapshot/'table.json',snapshot/'manifest.json',
       REPAIR.parent/'engine/engine.py',REPAIR.parent/'engine/native_finder.cpp')
pins={str(p.relative_to(ROOT)):r.meta(p) for p in paths};attempts=[];direct={};old=r.runtime.state()
output=HERE/'candidate001.json';assert not output.exists()
try:
    with r.runtime.bounded_runtime(),r.deadline(150),r.engine.limits():
        for growth in (0,16):
            with r.engine.Finder(masks,seed=13160+growth,local_calls=500000,options=512) as finder:
                for q in (100,72,112,48,92,90,119,95):
                    assert q in r.BOARD-x-before
                    cert=finder.fixed(x,before|{q},seconds=4,growth=growth,nodes=2000000,check=False)
                    event={'reply':q,'growth':growth,'result':'UNKNOWN','statistics':dict(finder.statistics)}
                    if cert is not None:
                        assert r.flat(cert);r.v.check_cert(set(x),set(before|{q}),cert)
                        direct['13160']=[q,cert];event['result']='POSITIVE'
                    attempts.append(event)
                    print(json.dumps({k:v for k,v in event.items() if k!='statistics'}),flush=True)
                    if direct:break
            if direct:break
except r.BudgetStop:pass
finally:
    assert r.runtime.state()==old
    assert all(r.meta(ROOT/name)==pin for name,pin in pins.items())
    result={'candidate_only':True,'complete_source':False,'direct':direct,'entries':{},'partial_entries':{},
            'assigned_parents':1,'unresolved':[] if direct else [13160],
            'unresolved_means':'UNKNOWN','attempts':attempts,'inputs':pins}
    r.atomic(output,result)
    print(json.dumps({'candidate_only':True,'direct':len(direct),'queries':len(attempts)}),flush=True)
