"""Freshly checked finite O7=67 book from complete quiet H7 shadows."""
if not __debug__:
    raise RuntimeError('Assertions required')
from pathlib import Path
import json
import sys
import time
from probe import HERE,ROOT,X,BEFORE,e

sys.path.insert(0,str(ROOT/'ordinary-5x5x5'))
from delayed_counter import response

def main():
    output=HERE/'finite001.json'; assert not output.exists()
    path=HERE.parent/'peer_pivot24_owned124/controller_proof/discovery/both81/snapshots/pass006/catalog.json'
    raw=json.loads(path.read_text());assert raw['candidate_only'] is True and raw['complete_source'] is False
    sources=raw['entries'];base=X-{51};q7=67;o7=BEFORE|{q7};book={};missing=[];checks=0
    paths=[Path(__file__),HERE/'probe.py',path,Path(e.__file__),Path(response.__file__)]
    pins={str(p.relative_to(ROOT)):e.meta(p) for p in paths};started=time.monotonic()
    with e.limits(),e.source_runtime():
        for xp in sorted(set(range(125))-X-o7):
            shadow=base|{xp}; q,cert=sources[str(xp)]
            xx=X|{xp}
            if q in xx:
                missing.append(xp);continue
            oo=BEFORE|{q};e.check_certificate(shadow,oo,cert);checks+=1
            r,child=response.defensive_response(xx,oo,51,cert)
            assert r is not None and isinstance(child,list)
            if q==q7:actual=r
            elif r==q7:actual=q
            else:
                missing.append(xp);continue
            assert actual not in xx|o7 and o7|{actual}==oo|{r}
            e.check_certificate(xx,o7|{actual},child);checks+=1
            book[str(xp)]=[actual,child]
    assert all(e.meta(ROOT/n)==m for n,m in pins.items())
    node={'x':sorted(X),'o':sorted(o7),'book':book,'unknown':missing}
    report={'candidate_only':True,'complete_source':False,'x':sorted(X),'before_o6':sorted(BEFORE),
            'entry':[q7,node],'covered':len(book),'required':111,'unknown':missing,
            'fresh_shadow_and_actual_checks':checks,'proof_inputs':pins,'seconds':time.monotonic()-started}
    e.atomic_json(output,report)
    print(json.dumps({k:v for k,v in report.items() if k not in ('entry','proof_inputs')}),flush=True)

if __name__=='__main__':main()
