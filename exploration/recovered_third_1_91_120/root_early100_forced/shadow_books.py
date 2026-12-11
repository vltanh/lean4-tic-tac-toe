"""Candidate forced-hole exchanges from freshly checked ordinary100 shadows."""
if not __debug__:
    raise RuntimeError('Assertions required')
from pathlib import Path
import argparse
import importlib.util
import json
import struct
import sys
import time

HERE=Path(__file__).resolve().parent
ROOT=next(p for p in HERE.parents if (p/'ordinary-5x5x5/FiveCube/Board.lean').is_file())
SOURCE=HERE.parent/'peer_pivot24_early0/early100_ordinary'
sys.path.insert(0,str(HERE.parent/'root_pivot24_forced'))
import engine as e
sys.path.insert(0,str(ROOT/'ordinary-5x5x5'))
from delayed_counter import response
spec=importlib.util.spec_from_file_location('_root_forced100_geometry',SOURCE/'domains.py')
d=importlib.util.module_from_spec(spec);spec.loader.exec_module(d)
TARGETS=(1012,2368,2391,5146,5661,5666)

def run(output):
    frame=d.Frame('early100');snapshot=SOURCE/'neighbors002'
    table=json.loads((snapshot/'table.json').read_text())
    assert table['candidate_only'] is True and table['complete_source'] is False
    assert table['frame']==frame.record()
    rows=table['supports'];raw=(snapshot/'table.coverage').read_bytes()
    assert len(raw)==4*frame.total
    coverage=struct.unpack('<'+str(frame.total)+'I',raw)
    assert sum(bool(t) for t in coverage)==table['covered']==6375
    assert all(0<=t<=len(rows) for t in coverage)
    assert set(d.LINES)==set(map(frozenset,e.v.LINES))
    paths=[Path(__file__),Path(e.__file__),Path(response.__file__),SOURCE/'domains.py',
           snapshot/'table.json',snapshot/'table.coverage',snapshot/'manifest.json']
    pins={str(p.relative_to(ROOT)):e.meta(p) for p in paths}
    started=time.monotonic();entries={};checks=0;alternatives=0;cache={}
    with e.limits(),e.source_runtime():
        def prepared(ticket):
            if ticket not in cache:
                oo,axis,masks=rows[ticket-1];oo=frozenset(oo)
                assert len(oo)==7 and frame.before<oo
                q,=oo-frame.before;cert=[axis,list(masks)]
                support,cross=e.v.local_setup(oo,axis,tuple(masks))
                assert not support&oo
                cache[ticket]=(q,oo,cert,support,cross)
            return cache[ticket]
        for index in TARGETS:
            x7=frame.decode(index);assert not coverage[index]
            h,=d.status(x7,frame.before)['holes'];o7=frame.before|{h}
            book={};unknown=[];selected=0;repaired=0
            for xp in sorted(d.BOARD-x7-o7):
                xx=x7|{xp};assert d.status(xx,o7)['kind']!='X_win'
                shadows=[]
                for erased in sorted(xx-frame.base):
                    shadow=xx-{erased};j=frame.index_of(shadow)
                    if coverage[j]:shadows.append((erased,shadow,j,coverage[j]))
                found=None
                for fallback in (False,True):
                    for erased,shadow,j,preferred in shadows:
                        tickets=range(1,len(rows)+1) if fallback else (preferred,)
                        for ticket in tickets:
                            q,oo,cert,support,cross=prepared(ticket)
                            if q in xx or support&shadow:continue
                            if not e.v.covers_twice(cross,d.BOARD-shadow-oo-support):continue
                            e.check_certificate(shadow,oo,cert);checks+=1
                            r,child=response.defensive_response(xx,oo,erased,cert)
                            assert r is not None and isinstance(child,list)
                            if q==h:actual=r
                            else:
                                assert r==h,('Forced-hole exchange',index,xp,erased,q,r,h)
                                actual=q
                            assert actual in d.BOARD-xx-o7 and oo|{r}==o7|{actual}
                            e.check_certificate(xx,o7|{actual},child);checks+=1
                            found=[actual,child]
                            selected+=not fallback;repaired+=fallback;alternatives+=fallback
                            with (output/'positive.jsonl').open('a') as f:
                                f.write(json.dumps({'candidate_only':True,'parent':index,'xp':xp,
                                    'reply':actual,'certificate':child,'shadow':j,'erased':erased,
                                    'row':ticket,'alternate_original':fallback,'fresh_actual_check':True},sort_keys=True)+'\n')
                                f.flush()
                            break
                        if found:break
                    if found:break
                if found is None:unknown.append(xp)
                else:book[str(xp)]=found
            node={'x':sorted(x7),'o':sorted(o7),'book':book,'unknown':unknown}
            entries[str(index)]=[h,node]
            e.atomic_json(output/f'parent{index}.json',{'candidate_only':True,'complete_source':False,'entry':[h,node]})
            print(json.dumps({'parent':index,'forced_O7':h,'covered':len(book),'required':111,
                              'unknown':unknown,'selected_shadows':selected,'alternate_originals':repaired}),flush=True)
    assert all(e.meta(ROOT/n)==m for n,m in pins.items())
    report={'candidate_only':True,'complete_source':False,'frame':frame.record(),
            'entries':entries,'unknown':{i:r[1]['unknown'] for i,r in entries.items() if r[1]['unknown']},
            'fresh_shadow_and_actual_checks':checks,'alternate_originals':alternatives,
            'native_queries':0,'proof_inputs':pins,'seconds':time.monotonic()-started}
    e.atomic_json(output/'report.json',report)
    print(json.dumps({k:v for k,v in report.items() if k not in ('entries','frame','proof_inputs')}),flush=True)

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--output',type=Path,required=True);a=p.parse_args()
    out=a.output.resolve();assert out.parent==HERE and not out.exists();out.mkdir();run(out)
