"""Candidate-only normalization. Completeness is established by verify.py."""
if not __debug__:
    raise RuntimeError('Assertions required')
import argparse
from pathlib import Path
if __package__:
    from . import source as s
else:
    import source as s


def run(a):
    paths = [a.virtual,a.early100,a.literal]
    late = []
    for text in a.late:
        marker,cell,path = text.split(':',2)
        marker,cell,path = int(marker),int(cell),Path(path).resolve()
        assert marker in (43,81) and cell in s.d.frame(marker)[2]
        late.append((marker,cell,path));paths.append(path)
    pins = {str(p.relative_to(s.ROOT)):s.meta(p) for p in paths}
    original = s.read(a.virtual)
    assert {'43','81'} <= set(original)
    virtual = {str(marker):original[str(marker)] for marker in (43,81)}
    for marker,cell,path in late:
        payload = s.read(path)
        if 'node' in payload:
            payload = payload['node']
        assert isinstance(payload,dict) and set(payload) == {'x','o','book','unknown'}
        virtual[str(marker)]['entries'][str(cell)] = payload
    ordinary = s.read(a.early100)
    assert set(ordinary) == {'base_x6','before_o6','entries'}
    literals = s.read(a.literal)
    matches = [entry for entry in literals['entries'] if entry['pair'] == [43,81]]
    assert len(matches) == 1
    entry = matches[0]
    literal = {key:entry[key] for key in ('x7','before_o6','reply','certificate')}
    output = s.folder(a.output);output.mkdir(parents=True,exist_ok=True)
    assert not (output/'verified.json').exists(), 'Do not overwrite a proved source'
    s.atomic(output/'source.json',{'format':s.FORMAT,'virtual':virtual,'early100':ordinary,'literal43_81':literal})
    data,depths,maximum = s.load(output)
    assert all(s.meta(s.ROOT/path) == pin for path,pin in pins.items())
    record = {'format':'OWN32-TRIAD-NORMALIZED-CANDIDATE-V1','candidate_only':True,
              'complete_source':False,'virtual_positions':{'43':112,'81':112},
              'early100_positions':113,'literal_positions':1,'max_remaining_by_marker':maximum,
              'inputs':pins,'proof_inputs':s.input_pins(output)}
    s.atomic(output/'candidate_release.json',record)
    print(s.encoded({k:v for k,v in record.items() if k not in ('inputs','proof_inputs')}).decode(),end='')


if __name__ == '__main__':
    p = argparse.ArgumentParser()
    p.add_argument('--virtual',type=Path,required=True)
    p.add_argument('--early100',type=Path,required=True)
    p.add_argument('--literal',type=Path,required=True)
    p.add_argument('--late',action='append',default=[],help='MARKER:CELL:standard-node.json')
    p.add_argument('--output',type=Path);a = p.parse_args()
    a.virtual,a.early100,a.literal = (path.resolve() for path in (a.virtual,a.early100,a.literal))
    run(a)
