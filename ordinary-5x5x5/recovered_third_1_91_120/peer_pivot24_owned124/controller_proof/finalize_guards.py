"""Normalize complete candidates; only verify_guards.py issues a source receipt."""
if not __debug__:
    raise RuntimeError('Assertions required')
from pathlib import Path
import argparse
if __package__:
    from . import guards as s
else:
    import guards as s


def run(a):
    paths=[a.both81,a.both100,a.forced]
    pins={str(p.relative_to(s.ROOT)):s.meta(p) for p in paths}
    raw={'format':s.FORMAT,'both':{},'forced':s.read(a.forced)['entries']}
    for marker,path in ((81,a.both81),(100,a.both100)):
        candidate=s.read(path);frame=s.d.BothFrame(marker)
        assert candidate['frame']==frame.record() and candidate['missing']==[]
        raw['both'][str(marker)]={'frame':frame.record(),'entries':candidate['entries']}
    depths,maximum=s.validate(raw)
    assert all(s.meta(s.ROOT/p)==pin for p,pin in pins.items())
    root=s.folder(a.output);assert not (root/'guards_verified.json').exists()
    s.atomic(root/'guards.json',raw)
    s.atomic(root/'guards_candidate_release.json',{'format':'PIVOT24-ACTUAL-GUARDS-CANDIDATE-RELEASE-V1',
             'candidate_only':True,'complete_source':False,'max_remaining':maximum,
             'input_candidates':pins,'proof_inputs':s.input_pins(root)})


if __name__=='__main__':
    p=argparse.ArgumentParser()
    for name in ('both81','both100','forced'):p.add_argument('--'+name,type=Path,required=True)
    p.add_argument('--output',type=Path,default=s.HERE/'complete');a=p.parse_args()
    for name in ('both81','both100','forced','output'):setattr(a,name,getattr(a,name).resolve())
    run(a)
