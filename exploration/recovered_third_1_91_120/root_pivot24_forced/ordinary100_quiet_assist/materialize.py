"""Checked deletion shadows choose O7 before the 111 actual X8 arrivals."""
if not __debug__:raise RuntimeError('Assertions required')
from collections import Counter,defaultdict
from copy import deepcopy
from pathlib import Path
import argparse,json,time
import domains as d
s=d.s

def main():
    p=argparse.ArgumentParser();p.add_argument('--out',type=Path,required=True);a=p.parse_args()
    out=a.out.resolve();assert out.parent==d.HERE and not out.exists();out.mkdir()
    rows,tokens=d.seed();before_state=s.runtime.state();buckets=defaultdict(dict);checks=Counter();witness={};seen=set()
    paths=[Path(__file__),d.HERE/'domains.py',*[d.SNAPSHOT/name for name in('manifest.json','table.json','table.coverage','classification.bin')]]
    inputs={**s.code_inputs(),**{str(path.relative_to(d.ROOT)):d.meta(path)for path in paths}}
    started=time.monotonic()
    with s.runtime.bounded_runtime():
        for p8 in sorted(d.BOARD-d.X-d.BEFORE):
            xx=d.X|{p8}
            for erased in sorted(d.X-d.FRAME.base):
                shadow=xx-{erased};index=d.FRAME.index_of(shadow);token=tokens[index]
                if not token:continue
                raw,axis,masks=rows[token-1];oo=frozenset(raw);cert=[axis,masks]
                if erased in oo:continue
                assert not xx&oo
                q7,=oo-d.BEFORE
                stamp=(index,token)
                if stamp not in seen:s.v.check_cert(set(shadow),set(oo),cert);seen.add(stamp);checks['fresh_shadow_checks']+=1
                q8,child=s.response.defensive_response(xx,oo,erased,cert)
                assert q8 is not None and child!='DRAW'
                final=oo|{q8};s.v.check_cert(set(xx),set(final),child);checks['fresh_actual_checks']+=1
                for first,second in ((q7,q8),(q8,q7)):
                    assert first in d.BOARD-d.X-d.BEFORE and second in d.BOARD-xx-d.BEFORE-{first}
                    assert final==d.BEFORE|{first,second}
                    buckets[first].setdefault(str(p8),[second,deepcopy(child)])
                    witness.setdefault((first,p8),{'shadow_index':index,'erased':erased,'source_reply':q7,'source_response':q8})
        ranked=sorted(buckets,key=lambda q:(-len(buckets[q]),q));choice=None;rejected=[]
        for q in ranked:
            o=d.BEFORE|{q};bad=[]
            for p8 in sorted(d.BOARD-d.X-o):
                state=d.status(d.X|{p8},o)
                if state['win']or len(state['holes'])>1:bad.append(p8)
            if bad:rejected.append({'reply':q,'bad_arrivals':bad});continue
            choice=q;break
        assert choice is not None
        o=d.BEFORE|{choice};book=buckets[choice];missing=sorted(d.BOARD-d.X-o-set(map(int,book)))
        assert len(book)+len(missing)==111
        node={'x':sorted(d.X),'o':sorted(o),'book':book,'unknown':missing}
        record={'candidate_only':True,'complete_source':False,'index':d.INDEX,'before_o6':sorted(d.BEFORE),
                'reply':choice,'node':node,'alternatives':[[q,len(buckets[q])]for q in ranked],
                'tactically_rejected':rejected,'witnesses':{p:witness[(choice,int(p))]for p in book},
                'checks':dict(checks),'inputs':inputs,'seconds':time.monotonic()-started}
        s.atomic(out/'plan.json',record)
        s.runtime.collect_and_check()
    assert s.runtime.state()==before_state and all(d.meta(d.ROOT/k)==v for k,v in inputs.items())
    print(json.dumps({'index':d.INDEX,'reply':choice,'covered':len(book),'remaining':missing,'checks':dict(checks),'seconds':time.monotonic()-started}),flush=True)
if __name__=='__main__':main()
