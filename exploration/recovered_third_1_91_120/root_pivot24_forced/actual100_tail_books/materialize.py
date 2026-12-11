"""Build checked pure H9 projections and choose each actual O8 before X9."""
if not __debug__:raise RuntimeError('Assertions required')
from collections import Counter,defaultdict
from copy import deepcopy
from pathlib import Path
import argparse,json,os,time
import domains as d
s=d.s

def main():
    p=argparse.ArgumentParser();p.add_argument('--out',type=Path,required=True);a=p.parse_args()
    out=a.out.resolve();assert out.parent==d.HERE and not out.exists();out.mkdir()
    seeds=d.seed();pins={**s.code_inputs(),str(d.SEED.relative_to(d.ROOT)):d.meta(d.SEED),
                        **{str(p.relative_to(d.ROOT)):d.meta(p)for p in(Path(__file__),d.HERE/'domains.py')}}
    started=time.monotonic();before_state=s.runtime.state();checked=set();stats=Counter();targets={};complete={}
    with s.runtime.bounded_runtime():
        for name,node in sorted(seeds.items()):
            base,before,variables=s.d.actual100_frame('early0',name)
            gaps=sorted(set(variables)-set(map(int,node['book'])))
            for p8 in gaps:
                x8=base|{p8};buckets=defaultdict(dict);witness={}
                for key,(q2,cert)in sorted(node['book'].items(),key=lambda kv:int(kv[0])):
                    p9=int(key);shadow=base|{p9};oo=before|{q2}
                    if p9==p8 or q2==p8 or cert=='OWIN':continue
                    xx=x8|{p9};assert len(xx)==9 and not xx&oo
                    stamp=(name,p9,q2,s.encoded(cert))
                    if stamp not in checked:
                        s.v.check_cert(set(shadow),set(oo),cert);checked.add(stamp);stats['fresh_shadow_checks']+=1
                    r9,child=s.response.defensive_response(xx,oo,p8,cert)
                    assert r9 is not None and child!='DRAW'
                    final=oo|{r9};assert len(final)==9 and not xx&final
                    s.v.check_cert(set(xx),set(final),child);stats['fresh_actual_checks']+=1
                    for q8,q9 in ((q2,r9),(r9,q2)):
                        assert q8 in d.BOARD-x8-before and q9 in d.BOARD-xx-(before|{q8})
                        assert before|{q8,q9}==final
                        buckets[q8].setdefault(str(p9),[q9,deepcopy(child)])
                        witness.setdefault((q8,p9),{'shadow_X8':sorted(shadow),'source_q8':q2,'response_q9':r9})
                ranked=sorted(buckets,key=lambda q:(-len(buckets[q]),q));chosen=None;rejected=[]
                for q8 in ranked:
                    o8=before|{q8};bad=[]
                    for p9 in sorted(d.BOARD-x8-o8):
                        state=d.status(x8|{p9},o8)
                        if state['win']or len(state['holes'])>1:bad.append(p9)
                    if bad:rejected.append({'reply':q8,'bad_arrivals':bad});continue
                    chosen=q8;break
                assert chosen is not None,('No tactically safe seeded reply',name,p8,ranked,rejected)
                o8=before|{chosen};book=buckets[chosen]
                assert set(book)<={str(p)for p in d.BOARD-x8-o8}
                missing=sorted((d.BOARD-x8-o8)-set(map(int,book)))
                target={'x':sorted(x8),'o':sorted(o8),'book':book,'unknown':missing}
                key=f'{name}:{p8}';targets[key]={'name':name,'p8':p8,'reply':chosen,'node':target,
                                             'alternatives':[[q,len(buckets[q])]for q in ranked],
                                             'tactically_rejected':rejected}
                for p9,entry in sorted(book.items(),key=lambda kv:int(kv[0])):
                    record={'candidate_only':True,'public_checked':True,'key':key,'xp':int(p9),
                            'reply':entry[0],'certificate':entry[1],'x9':sorted(x8|{int(p9)}),
                            'o9':sorted(o8|{entry[0]}),'origin':witness[(chosen,int(p9))]}
                    with(out/'positive.jsonl').open('ab')as f:f.write(s.encoded(record));f.flush();os.fsync(f.fileno())
                if not missing:complete[key]=[chosen,target]
                s.atomic(out/'plan.json',{'candidate_only':True,'complete_source':False,'targets':targets,'inputs':pins})
                print(json.dumps({'target':key,'reply':chosen,'covered':len(book),'total':109,'unknown':len(missing)},sort_keys=True),flush=True)
                s.runtime.collect_and_check()
    assert s.runtime.state()==before_state and all(d.meta(d.ROOT/name)==pin for name,pin in pins.items())
    assert len(targets)==30
    report={'candidate_only':True,'complete_source':False,'target_count':len(targets),'complete_count':len(complete),
            'complete':complete,'covered_leaves':sum(len(t['node']['book'])for t in targets.values()),
            'remaining_leaves':sum(len(t['node']['unknown'])for t in targets.values()),'stats':dict(stats),
            'seconds':time.monotonic()-started,'inputs':pins}
    s.atomic(out/'report.json',report)
    print(json.dumps({k:v for k,v in report.items()if k not in('complete','inputs')},sort_keys=True),flush=True)
if __name__=='__main__':main()
