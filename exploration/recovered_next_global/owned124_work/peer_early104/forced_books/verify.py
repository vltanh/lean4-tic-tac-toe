"""Cold actual H8 certificate replay for exactly the 55 declared forced books."""
if not __debug__:
    raise RuntimeError('Assertions required')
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

def run(catalog,census_path):
    started=time.monotonic();before=s.runtime.state()
    pins=s.code_inputs()
    for p in (Path(__file__),catalog,census_path):pins[str(p.relative_to(s.ROOT))]=s.meta(p)
    census=s.read(census_path);raw=s.read(catalog)
    assert raw['candidate_only'] is True and raw['complete_source'] is False
    assert raw['complete_assigned_catalog'] is True
    rows={int(row['index']):row for row in census['rows']}
    assert len(rows)==census['parents']==55 and len(raw['entries'])==55
    assert set(raw['entries'])=={str(index)for index in rows}
    count=0;unique=set();bindings=hashlib.sha256();forced_children=0
    with s.runtime.bounded_runtime():
        for index,row in sorted(rows.items()):
            x=s.d.decode(index);h=row['forced_O7'];o=s.BEFORE|{h}
            assert s.d.index_of(x)==index and row['x7']==sorted(x)
            assert not s.d.won(x) and s.d.holes(x,s.BEFORE)=={h}
            entry=raw['entries'][str(index)];assert set(entry)=={'reply','node'} and entry['reply']==h
            node=entry['node'];assert set(node)=={'x','o','book','unknown'}
            assert node['x']==sorted(x) and node['o']==sorted(o) and node['unknown']==[]
            assert isinstance(node['book'],dict) and set(node['book'])=={str(p)for p in s.BOARD-x-o}
            assert len(node['book'])==111
            for key in sorted(node['book'],key=int):
                xp=int(key);assert str(xp)==key
                pair=node['book'][key];assert isinstance(pair,list) and len(pair)==2
                q,cert=pair;xx=x|{xp}
                assert type(q)is int and q in s.BOARD-xx-o and not s.d.won(xx)
                forced=s.d.holes(xx,o);assert len(forced)<=1 and (not forced or forced=={q})
                forced_children+=bool(forced);s.flat(cert)
                s.v.check_cert(set(xx),set(o|{q}),cert)
                unique.add((s.d.bits(xx),s.d.bits(o|{q}),cert[0],*cert[1]))
                bindings.update(s.d.encoded([index,xp,q,cert]));count+=1
            if count%1110==0:
                print(json.dumps({'fresh_actual_H8_checks':count,**s.runtime.collect_and_check()},sort_keys=True),flush=True)
    assert s.runtime.state()==before and count==6105
    assert all(s.meta(s.ROOT/name)==pin for name,pin in pins.items())
    report={'format':'OWNED124-EARLY104-FORCED-BOOKS-VERIFIED-V1','complete_assigned_catalog':True,
            'complete_whole_source':False,'parents':55,'parent_indices':sorted(rows),
            'actual_forced_O7_replies':55,'fresh_actual_H8_terminal_checks':count,
            'unique_actual_H8_board_certificates':len(unique),'actual_forced_O8_replies':forced_children,
            'all_legal_children_exhausted':True,'maximum_remaining_after_O7':1,
            'no_virtual_OWIN':True,'runtime_restored':True,
            'bindings_sha256':bindings.hexdigest(),'proof_inputs':pins}
    performance={'seconds':time.monotonic()-started,'peak_rss_kib':resource.getrusage(resource.RUSAGE_SELF).ru_maxrss}
    return report,performance

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--catalog',type=Path,required=True)
    p.add_argument('--census',type=Path,required=True);p.add_argument('--report',type=Path,required=True)
    a=p.parse_args();report,performance=run(a.catalog.resolve(),a.census.resolve());raw=s.d.encoded(report)
    assert a.report.resolve()not in{(s.ROOT/name).resolve()for name in report['proof_inputs']}
    if a.report.exists():assert a.report.read_bytes()==raw
    else:
        a.report.parent.mkdir(parents=True,exist_ok=True);tmp=a.report.with_name(a.report.name+'.next')
        with tmp.open('wb') as stream:assert stream.write(raw)==len(raw);stream.flush();os.fsync(stream.fileno())
        tmp.replace(a.report)
    print(json.dumps({'report':str(a.report),'sha256':hashlib.sha256(raw).hexdigest(),**performance},sort_keys=True),flush=True)
