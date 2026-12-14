"""Normalize complete candidate inputs; no receipt or theorem is created here."""
if not __debug__:
    raise RuntimeError('Assertions required')
import argparse
from copy import deepcopy
from pathlib import Path
if __package__:
    from . import source as s
else:
    import source as s
d = s.d


def normalize(branch,virtual_paths,literal_paths,actual100_paths,root=None):
    root = s.folder(branch,root)
    assert not root.exists(), 'Use a new destination; completed inputs remain immutable.'
    result = {'format':s.FORMAT,'branch':branch,'roots':{}}
    for name,(x,before,h) in d.roots(branch).items():
        virtual = {}
        for marker in d.virtual_markers(branch):
            base,o,_ = d.frame(branch,name,marker)
            virtual[str(marker)] = {'base_x7':sorted(base),'o8':sorted(o),'entries':{}}
        actual = None
        if branch == 'early0':
            base,o,_ = d.actual100_frame(branch,name)
            actual = {'base_x7':sorted(base),'before_o7':sorted(o),'entries':{}}
        result['roots'][name] = {'x6':sorted(x),'before_o5':sorted(before),'forced_o6':h,
                                'virtual':virtual,'literals':{},'actual100':actual}
    pins = {}
    def read(path):
        path = Path(path).resolve();assert path.is_relative_to(s.ROOT)
        pins[str(path.relative_to(s.ROOT))] = s.meta(path)
        return s.read(path)
    all_names = set(d.roots('owned124'))|set(d.roots('early0'))
    for path in virtual_paths:
        raw = read(path)
        assert raw['candidate_only'] is True and raw['complete_source'] is False
        for key,frame in raw['entries'].items():
            name,marker = key.rsplit(':',1);marker = int(marker)
            assert name in all_names and marker in d.R
            if name not in result['roots'] or marker not in d.virtual_markers(branch):continue
            base,o,variables = d.frame(branch,name,marker)
            assert frame['base_x7'] == sorted(base) and frame['o8'] == sorted(o)
            target = result['roots'][name]['virtual'][str(marker)]['entries']
            for p,cert in frame['entries'].items():
                assert str(int(p)) == p and int(p) in variables
                s.flat(cert);target.setdefault(p,deepcopy(cert))
    for path in literal_paths:
        raw = read(path)
        assert raw['candidate_only'] is True and raw['complete_source'] is False
        for key,row in raw['entries'].items():
            name,pair = key.rsplit(':',1);pair = tuple(map(int,pair.split(',')))
            assert name in all_names and pair in ((43,81),(43,100),(81,100))
            if name not in result['roots'] or pair not in d.literal_pairs(branch):continue
            x,before = d.literal(branch,name,pair)
            assert row['x8'] == sorted(x) and row['before_o7'] == sorted(before)
            payload = row['payload'] if 'payload' in row else row['certificate']
            result['roots'][name]['literals'].setdefault(d.pair_key(pair),
                {'x8':sorted(x),'before_o7':sorted(before),'reply':row['reply'],'payload':deepcopy(payload)})
    for path in actual100_paths:
        assert branch == 'early0'
        raw = read(path)
        assert raw['candidate_only'] is True and raw['complete_source'] is False
        for name,frame in raw['entries'].items():
            assert name in d.roots(branch)
            base,before,variables = d.actual100_frame(branch,name)
            assert frame['base_x7'] == sorted(base) and frame['before_o7'] == sorted(before)
            target = result['roots'][name]['actual100']['entries']
            for p,entry in frame['entries'].items():
                assert str(int(p)) == p and int(p) in variables
                target.setdefault(p,deepcopy(entry))
    depths,maximum = s.validate(branch,result)
    assert all(s.meta(s.ROOT/name) == pin for name,pin in pins.items())
    # The whole exact domain is validated before any source output is written.
    s.atomic(root/'source.json',result)
    provenance = {'format':'PIVOT24-FORCED-GUARD-NORMALIZED-CANDIDATE-V1',
                  'candidate_only':True,'complete_guard':False,'complete_source':False,
                  'branch':branch,'max_actual_policy_remaining':maximum,
                  'input_candidates':dict(sorted(pins.items())),
                  'proof_code':s.code_inputs(),'source':s.meta(root/'source.json')}
    s.atomic(root/'provenance.json',provenance)
    assert s.load(branch,root)[2] == maximum
    return provenance


if __name__ == '__main__':
    p = argparse.ArgumentParser();p.add_argument('--branch',choices=d.BRANCHES,required=True)
    p.add_argument('--virtual',type=Path,action='append',required=True)
    p.add_argument('--literals',type=Path,action='append',required=True)
    p.add_argument('--actual100',type=Path,action='append',default=[]);p.add_argument('--root',type=Path)
    a = p.parse_args();r = normalize(a.branch,a.virtual,a.literals,a.actual100,a.root)
    print(s.encoded({k:v for k,v in r.items() if k not in ('input_candidates','proof_code')}).decode(),end='')
