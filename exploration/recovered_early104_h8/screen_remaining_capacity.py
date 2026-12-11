"""Necessary five-slice bounds on specified unresolved actual H8 positions.

A surviving axis is not a certificate. An excluded flat format is not a loss.
"""
if not __debug__:
    raise RuntimeError('Assertions required')
from array import array
import argparse
from collections import Counter
import json
from pathlib import Path
import sys
import time
import domains as d
import marking as c
sys.path.insert(0,str(d.ROOT/'exploration/recovered_last4_early104/diagnosis'))
import bounds


def main(a):
    base,before,_=d.frame(a.ghost);raw=a.coverage.read_bytes();tokens=array('I');tokens.frombytes(raw)
    if sys.byteorder!='little':tokens.byteswap()
    assert len(tokens)==d.TOTAL
    flags=d.classify(a.ghost);indices=[i for i,v in enumerate(tokens)if not v and flags[i]!=1]
    paths=[Path(__file__),d.HERE/'domains.py',a.coverage]
    pins=bounds.inputs();pins.update({str(p.resolve().relative_to(d.ROOT)):c.meta(p)for p in paths})
    pins[str(bounds.HERE.relative_to(d.ROOT))+'/verified_bounds.json']=c.meta(bounds.HERE/'verified_bounds.json')
    # Static ordering is only a speed hint; all legal replies/axes are checked
    # before declaring this certificate format excluded for an actual board.
    ordered=sorted((bounds.capacity(before|{q},axis),q,axis)
                   for q in d.BOARD-base-before for axis in range(3))
    started=time.monotonic();results=[];excluded=[];histogram=Counter()
    for at,index in enumerate(indices):
        x=d.decode(a.ghost,index)
        holes={next(iter(e-x))for e in d.LINES if not e&before and len(e&x)==4}
        assert len(holes)<=1
        minimum=126;witness=None;checked=0
        for _,q,axis in ordered:
            if q in x or holes and q not in holes:continue
            lower=bounds.capacity(before|{q},axis,x);checked+=1;minimum=min(minimum,lower)
            if lower<=109:witness={'reply':q,'axis':axis,'lower':lower};break
        row={'index':index,'x8':sorted(x),'forced_holes':sorted(holes),'bounds_checked':checked,'surviving_axis':witness}
        if witness is None:
            assert checked==(3 if holes else 3*len(d.BOARD-x-before))
            row['minimum_over_all_legal_replies']=minimum;excluded.append(row)
        results.append(row);histogram['forced'if holes else'quiet']+=1
        if (at+1)%250==0:print({'ghost':a.ghost,'checked':at+1,'of':len(indices),'excluded':len(excluded),'seconds':time.monotonic()-started},flush=True)
    assert all(c.meta(d.ROOT/p)==pin for p,pin in pins.items())
    report={'ghost':a.ghost,'format':'EARLY104-UNRESOLVED-FLAT-CAPACITY-V1','complete_source':False,
            'ordinary_loss_claimed':False,'surviving_axis_is_not_a_certificate':True,
            'domain':dict(histogram),'checked_positions':len(results),'flat_format_excluded':excluded,
            'results':results,'inputs':pins,'seconds':time.monotonic()-started}
    assert not a.output.exists();a.output.write_text(json.dumps(report,sort_keys=True,separators=(',',':'))+'\n')
    print({k:report[k]for k in('ghost','domain','checked_positions','flat_format_excluded','seconds')},flush=True)


if __name__=='__main__':
    parser=argparse.ArgumentParser();parser.add_argument('--ghost',type=int,choices=(63,123),required=True)
    parser.add_argument('--coverage',type=Path,required=True);parser.add_argument('--output',type=Path,required=True)
    main(parser.parse_args())
