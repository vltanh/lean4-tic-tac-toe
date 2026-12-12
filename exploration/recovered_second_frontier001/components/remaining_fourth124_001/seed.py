"""Fresh candidate hints and independent frame preflight; no source claim."""
if not __debug__:
    raise RuntimeError('Assertions required')
import argparse
import gc
import hashlib
from pathlib import Path
import sys
import time
HERE=Path(__file__).resolve().parent
sys.path[:0]=[str(HERE/'candidate'),str(HERE/'source_proof')]
import common as r
from marking import Coverage,native_inputs
import verify as cold
d=r.d
from alternate_corner_prefix import sources as old
from alternate_corner_prefix import domains as old_domains
R=(0,3,2,1,4)
M=tuple(25*R[p//25]+5*(4-R[p%5])+R[p//5%5] for p in range(125))
INV=tuple(M.index(p) for p in range(125))
AUTH={'bytes':3381,'sha256':'5cec914da97502a5cabe161b1289610f67c1e4e5c9f730680ab090e7d8d361bd'}

def image(points,m=M):return frozenset(m[p] for p in points)

def transform(cert):
    axis,masks=cert
    plane={p for p in d.BOARD if r.v.ORIENTED[axis][p]%5==0}
    targets=[a for a in range(3) if len({r.v.ORIENTED[a][M[p]]%5 for p in plane})==1]
    assert len(targets)==1
    target=targets[0];out=[0]*5
    for p in d.BOARD:
        oldp=r.v.ORIENTED[axis][p]
        if masks[oldp%5]>>(oldp//5)&1:
            q=r.v.ORIENTED[target][M[p]];out[q%5]|=1<<(q//5)
    return [target,out]

def loaded_pins():
    result={}
    for module in tuple(sys.modules.values()):
        value=getattr(module,'__file__',None)
        if value:
            p=Path(value).resolve()
            if p.is_relative_to(d.ROOT) and p.suffix=='.py':
                result[r.relative(p)]=r.meta(p)
    return result

def run(output):
    began=time.monotonic();output=Path(output).resolve()
    assert output.is_relative_to(d.ROOT) and not output.exists()
    frame=d.Frame('early120');positions,lines,counts=cold.independent_geometry('early120')
    assert len(positions)==6441 and counts=={'quiet':6438,'four':3}
    assert set(M)==set(d.BOARD) and {image(e) for e in lines}==set(lines)
    assert image(old.FRAMES['outer124'][1])==frame.before
    assert image(old.FRAMES['outer124'][0])=={1,104,120,124}
    assert r.meta(old.HERE/'manifest.json')==AUTH
    manifest,_=old.checked_files()
    pins={**r.inputs(),**native_inputs(),**loaded_pins()}
    for path in (Path(__file__),HERE/'source_proof/domains.py',HERE/'source_proof/source.py',
                 HERE/'source_proof/finalize.py',HERE/'source_proof/verify.py',
                 HERE/'candidate/marking.py',old.HERE/'manifest.json',
                 *(old.HERE/name for name in manifest['files'])):
        pins[r.relative(path)]=r.meta(path)
    before=r.runtime.state();exact=[];proposals={};mask_pool=set();source_checks=0
    try:
        with r.runtime.bounded_runtime():
            with Coverage(frame) as cover:
                assert cover.flags==frame.flags() and all(cover.get(i)==0 for i in range(frame.total))
            archive=old.Archive(manifest);table=old.Table('outer124',archive)
            for index,x in sorted(positions.items()):
                if 104 not in x:continue
                sx=image(x,INV);assert table.base<=sx and not sx&table.before
                q,cert=table.find(sx);actual_q=M[q];actual_cert=transform(cert)
                assert actual_q in d.BOARD-x-frame.before
                r.check_certificate(x,frame.before|{actual_q},actual_cert)
                row=[sorted(frame.before|{actual_q}),*actual_cert]
                proposals[r.encoded(row)]=row
                exact.append({'index':index,'x':sorted(x),'reply':actual_q,
                              'certificate':actual_cert,'source_x':sorted(sx)})
                source_checks+=1
            assert source_checks==113
            for row in table.data['supports']:
                oo,axis,masks=row;final=image(oo)
                assert len(final)==7 and frame.before<final
                q,=final-frame.before
                if q in frame.base:continue
                aa,mm=transform([axis,masks])
                mask_pool.update(mm)
                for p in frame.base|final:
                    j=r.v.ORIENTED[aa][p];mm[j%5]&=~(1<<(j//5))
                candidate=r.normalize([sorted(final),aa,mm],frame)
                proposals[r.encoded(candidate)]=candidate;mask_pool.update(mm)
            r.runtime.collect_and_check()
    finally:
        assert r.runtime.state()==before
    missing=output/'missing'
    try:
        cold.s.Family('early120',missing)
        raise AssertionError('Missing default receipt accepted')
    except cold.s.MissingSourceContract:pass
    pins.update(loaded_pins())
    assert all(r.meta(d.ROOT/p)==v for p,v in pins.items())
    output.mkdir(parents=True)
    rows=sorted(proposals.values(),key=r.encoded)
    r.atomic(output/'hints.json',{'candidate_only':True,'complete_source':False,'supports':rows})
    r.atomic(output/'masks.json',sorted(mask_pool))
    r.atomic(output/'exact113.json',{'candidate_only':True,'complete_source':False,'entries':exact})
    report={'format':'REMAINING-FOURTH124-CANDIDATE-PREFLIGHT-V1','candidate_only':True,
            'complete_source':False,'frame':frame.record(),'counts':counts,
            'native_python_classification_equal':True,'exact_old_shadow_matches':source_checks,
            'fresh_original_and_actual_certificate_checks':2*source_checks,
            'cropped_proposals_are_hints_only':True,'proposal_rows':len(rows),
            'missing_default_rejected':True,'runtime_restored':True,'inputs':dict(sorted(pins.items())),
            'outputs':{n:r.meta(output/n) for n in ('hints.json','masks.json','exact113.json')}}
    r.atomic(output/'preflight.json',report)
    print(r.encoded({'phase':'preflight','proposal_rows':len(rows),'exact_matches':113,
                    'seconds':time.monotonic()-began,'complete_source':False}).decode(),end='')
    return report

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--output',type=Path,required=True)
    a=p.parse_args();run(a.output)
