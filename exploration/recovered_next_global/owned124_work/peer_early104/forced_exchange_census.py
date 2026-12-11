"""Candidate-only exact-O exchanges for unresolved forced H7 parents."""
if not __debug__:
    raise RuntimeError('Assertions required')
from array import array
from collections import Counter
from pathlib import Path
import argparse
import sys
import common_v2 as r
d=r.d


def load(folder):
    table=r.read(folder/'table.json');manifest=r.read(folder/'manifest.json')
    assert table['candidate_only'] is True and table['frame']==d.frame()
    for name,pin in manifest['files'].items():assert r.meta(folder/name)==pin
    tokens=array('I');tokens.frombytes((folder/'table.coverage').read_bytes())
    if sys.byteorder!='little':tokens.byteswap()
    assert len(tokens)==d.TOTAL and max(tokens)<=len(table['supports'])
    return table,tokens


def run(a):
    ft,fv=load(a.forced);qt,qv=load(a.other)
    flags=(a.forced/'classification.bin').read_bytes()
    assert flags==(a.other/'classification.bin').read_bytes()
    pins=r.inputs()
    for path in (Path(__file__),a.forced/'manifest.json',a.other/'manifest.json'):
        pins[r.relative(path)]=r.meta(path)
    rows=[];total=Counter();hard=set()
    for index in range(d.TOTAL):
        if fv[index] or qv[index] or flags[index]!=2:continue
        x=d.decode(index);h,=d.status(x)['holes'];counts=Counter();missing=[]
        for xp in sorted(d.BOARD-x-d.BEFORE-{h}):
            xx=x|{xp};found=None
            for erased in sorted(xx-d.BASE):
                shadow=xx-{erased};j=d.index_of(shadow)
                for table,tokens in ((qt,qv),(ft,fv)):
                    token=tokens[j]
                    if not token:continue
                    o=frozenset(table['supports'][token-1][0]);q,=o-d.BEFORE
                    if q in xx:continue
                    if q==h:found='same_O7';break
                    if d.status(xx,o)['holes']==[h]:
                        found='forced_O7_O8_exchange';break
                if found:break
            if found:counts[found]+=1;total[found]+=1
            else:
                missing.append(xp);hard.add((h,tuple(sorted(xx))));total['missing']+=1
        assert sum(counts.values())+len(missing)==111
        rows.append({'index':index,'x7':sorted(x),'forced_O7':h,
                     'candidate_shadow_counts':dict(counts),'missing_X8':missing})
    result={'candidate_only':True,'complete_source':False,
        'parents':len(rows),'complete_shadow_domains':sum(not row['missing_X8'] for row in rows),
        'ordered_child_counts':dict(total),'distinct_uncovered_H8':len(hard),
        'uncovered_actual_H8':[{'forced_O7':h,'x8':list(x)} for h,x in sorted(hard)],
        'rows':rows,'inputs':pins,
        'acceptance_required':'Fresh-check the selected pure H7 certificate on its exact shadow. Consume exactly the erased X. In the exchange case require returned O=h and adopt its pure child at identical actual X8 and O6+h+q. Fresh-check each actual terminal. Membership alone is no source proof.'}
    assert all(r.meta(d.ROOT/name)==pin for name,pin in pins.items())
    r.atomic(a.output,result,immutable=True)
    print({key:value for key,value in result.items()
           if key not in ('rows','inputs','acceptance_required','uncovered_actual_H8')})
    print(r.meta(a.output))


if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--forced',type=Path,required=True)
    p.add_argument('--other',type=Path,required=True);p.add_argument('--output',type=Path,required=True)
    a=p.parse_args();a.forced=a.forced.resolve();a.other=a.other.resolve();a.output=a.output.resolve()
    a.output.relative_to(d.ROOT);run(a)
