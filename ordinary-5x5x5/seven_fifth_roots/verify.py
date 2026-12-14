"""Pure replay of all new books and exact reductions to published theorems."""
if not __debug__:raise RuntimeError('Run with assertions enabled.')
from pathlib import Path
import argparse,gc,hashlib,json,sys,time
HERE=Path(__file__).resolve().parent;CASE=HERE.parent
sys.path.insert(0,str(CASE))
from seven_fifth_roots import data,row_verify,outer_verify,strategy as s
from corner_normal.tables import bounded_runtime
from three_round import verify as v

def run():
    started=time.monotonic();manifest=data.checked_files();original=v.defender
    assert {frozenset(x) for x in manifest['roots']}==s.ROOTS
    rows=row_verify.run(list(s.row.ROOTS));assert v.defender is original
    gc.collect()
    outers=outer_verify.run();assert v.defender is original
    gc.collect()
    assert rows['prefix_histories']+outers['prefix_histories']==90965
    assert rows['new_book_reply_count']+outers['complete_new_h7_replies']==898
    calls=0
    with bounded_runtime():
        family=s.Family()
        for root in sorted(s.ROOTS,key=lambda x:tuple(sorted(x))):
            q5,node=s.start(root)
            # Exercise the new source rather than another old normal example.
            a=100 if root in s.row.ROOTS.values() else 124
            q6,node=s.advance(node,a,family);calls+=1
            x,o=set(node['x']),set(node['o']);b=min(s.BOARD-x-o)
            q7,node=s.advance(node,b,family);calls+=1
            assert node['mode'] in ('handoff','OWIN') and len(node['o'])==7
            assert node['x']==sorted(root|{a,b}) and node['o']==sorted(s.O4|{q5,q6,q7})
        for root in s.row.ROOTS.values():
            q5,node=s.start(root);q6,node=s.advance(node,124,family);calls+=1
            q7,node=s.advance(node,100,family);calls+=1
            x,o=set(node['x']),set(node['o']);p=min(s.BOARD-x-o)
            q8,node=s.advance(node,p,family);calls+=1
            assert node['mode'] in ('handoff','OWIN') and len(node['o'])==8
        if family.rows and family.rows.normal:family.rows.normal.source.cache_clear()
    assert v.defender is original
    assert data.checked_files()==manifest
    return {'complete':True,'roots':manifest['roots'],'o4':manifest['o4'],'maximum_round':10,
            'actual_prefix_histories':90965,'new_complete_book_responses':898,
            'unified_interface_calls':calls,'row_gate':rows,'outer_gate':outers,
            'published_source_theorems':['initial0_normal','normal_six'],
            'published_source_coverage_repeated':False,
            'manifest_sha256':data.digest(HERE/'manifest.json'),
            'seconds':round(time.monotonic()-started,3)}

if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('--report',type=Path);args=ap.parse_args()
    result=run()
    if args.report:
        temporary=args.report.with_suffix(args.report.suffix+'.tmp');temporary.write_text(json.dumps(result,indent=2)+'\n');temporary.replace(args.report)
    print(json.dumps(result,separators=(',',':')),flush=True)
