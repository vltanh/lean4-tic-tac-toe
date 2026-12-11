"""Cold proof of the listed forced H7 books, independent of discovery."""
if not __debug__:
    raise RuntimeError('Assertions required')
from collections import Counter
from pathlib import Path
import argparse
import hashlib
import json
import os
import resource
import sys
import time

HERE=Path(__file__).resolve().parent
sys.path.insert(0,str(HERE.parent))
from source_proof import source as s


def run(late,assignment):
    started=time.monotonic()
    pins=s.code_inputs()
    for path in (Path(__file__),late,assignment):
        pins[str(path.relative_to(s.ROOT))]=s.meta(path)
    data=s.read(late);scope=s.read(assignment)
    assert data['format']=='NORMAL31-FORCED-LATE-CANDIDATES-V1'
    assert data['candidate_only'] is True and data['complete_source'] is False
    assert scope['format']=='NORMAL31-FORCED-BOOK-INPUTS-V1'
    assert scope['candidate_only'] is True and scope['frame']==s.d.frame()
    indices=scope['assigned_indices']
    assert indices==sorted(set(indices)) and all(type(i)is int and 0<=i<s.d.TOTAL for i in indices)
    assert set(data['entries'])=={str(i)for i in indices}
    forced={i for i,x in s.d.positions() if s.d.classify(x)[0]==2}
    assert len(forced)==56 and scope['all_forced_indices']==sorted(forced) and set(indices)<=forced
    old=s.runtime.state();counts=Counter();digest=hashlib.sha256();depths={}
    with s.runtime.bounded_runtime():
        for index in indices:
            entry=data['entries'][str(index)]
            assert isinstance(entry,dict) and set(entry)=={'reply','node'}
            x=s.d.decode(index);h=entry['reply'];before=s.BEFORE|{h}
            assert s.d.holes(x,s.BEFORE)=={h} and h in s.BOARD-x-s.BEFORE
            node=entry['node'];assert s.check_node(node,x,before,depths)==1
            assert set(node['book'])=={str(p)for p in s.BOARD-x-before}
            assert len(node['book'])==111
            for key in sorted(node['book'],key=int):
                xp=int(key);q,cert=node['book'][key]
                assert type(q)is int and q in s.BOARD-x-before-{xp};s.flat(cert)
                xx,oo=x|{xp},before|{q}
                assert s.d.classify(xx,before)[0]==0 and not s.d.won(xx)
                s.v.check_cert(set(xx),set(oo),cert)
                counts['pure_H8_leaves']+=1
                digest.update(s.d.encoded([index,xp,q,cert]))
            counts['forced_H7_books']+=1
            if counts['forced_H7_books']%8==0:
                print(json.dumps({'phase':'cold_actual_leaves','books':counts['forced_H7_books'],
                    'leaves':counts['pure_H8_leaves'],**s.runtime.collect_and_check()},sort_keys=True),flush=True)
    assert s.runtime.state()==old
    assert counts['forced_H7_books']==len(indices) and counts['pure_H8_leaves']==111*len(indices)
    assert all(s.meta(s.ROOT/name)==pin for name,pin in pins.items())
    return {'format':'NORMAL31-FORCED-LISTED-BOOKS-VERIFIED-V1','complete_listed_books':True,
        'complete_main_source':False,'whole_third_claimed':False,'listed_indices':indices,
        'raw_forced_H7_positions':56,'forced_H7_books':len(indices),
        'pure_H8_leaves':counts['pure_H8_leaves'],'all_111_actual_replies_checked':True,
        'maximum_returned_remaining':1,'virtual_O_wins_ignored':True,
        'all_terminals_flat':True,'source_replay_uses_no_discovery_import':True,
        'runtime_restored':True,'binding_sha256':digest.hexdigest(),'proof_inputs':pins}, {
            'seconds':time.monotonic()-started,'peak_rss_kib':resource.getrusage(resource.RUSAGE_SELF).ru_maxrss}


if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--late',type=Path,required=True)
    p.add_argument('--assignment',type=Path,required=True);p.add_argument('--report',type=Path,required=True)
    a=p.parse_args();a.late=a.late.resolve();a.assignment=a.assignment.resolve();a.report=a.report.resolve()
    report,performance=run(a.late,a.assignment)
    assert a.report not in {(s.ROOT/name).resolve()for name in report['proof_inputs']}
    raw=s.d.encoded(report)
    if a.report.exists():assert a.report.read_bytes()==raw
    else:
        a.report.parent.mkdir(parents=True,exist_ok=True)
        temp=a.report.with_name(a.report.name+'.next')
        with temp.open('wb')as stream:assert stream.write(raw)==len(raw);stream.flush();os.fsync(stream.fileno())
        temp.replace(a.report)
    print(json.dumps({'complete_listed_books':True,'report':str(a.report),
        'sha256':hashlib.sha256(raw).hexdigest(),'books':report['forced_H7_books'],
        'leaves':report['pure_H8_leaves'],**performance},sort_keys=True),flush=True)
