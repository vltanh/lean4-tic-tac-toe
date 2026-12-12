"""Normalize candidates; this program never creates a completed receipt."""
if not __debug__:
    raise RuntimeError('Assertions required')
from array import array
import argparse
from pathlib import Path
import sys
if __package__:
    from . import source as s
else:
    import source as s
d = s.d


def run(name,snapshot,late_path,output):
    frame = d.Frame(name);snapshot = Path(snapshot).resolve();output = s.folder(name,output)
    assert snapshot.is_relative_to(d.ROOT) and output.is_relative_to(d.ROOT)
    manifest = s.read(snapshot/'manifest.json')
    assert manifest['candidate_only'] is True and manifest['complete_source'] is False
    for leaf,pin in manifest['files'].items():
        assert Path(leaf).name == leaf and s.meta(snapshot/leaf) == pin
    assert {'table.json','table.coverage','classification.bin'} <= set(manifest['files'])
    inputs = {str((snapshot/n).relative_to(d.ROOT)):s.meta(snapshot/n)
              for n in ('manifest.json','table.json','table.coverage','classification.bin')}
    raw = s.read(snapshot/'table.json')
    assert raw['candidate_only'] is True and raw['complete_source'] is False
    assert raw['frame'] == frame.record()
    rows = [s.normalize_row(frame,row) for row in raw['supports']]
    assert len({s.encoded(row) for row in rows}) == len(rows)
    tokens = s.binary(snapshot/'table.coverage',frame.total)
    flags=frame.flags()
    assert (snapshot/'classification.bin').read_bytes() == flags
    assert all(0 <= token <= len(rows) for token in tokens)
    entries = {}
    if late_path is not None:
        late_path = Path(late_path).resolve();record = s.read(late_path)
        inputs[str(late_path.relative_to(d.ROOT))] = s.meta(late_path)
        assert isinstance(record['entries'],dict)
        entries = {k:v for k,v in record['entries'].items() if tokens[int(k)] == 0}
    assert all(not token for i,token in enumerate(tokens) if flags[i] in (1,4))
    zeros = {i for i,token in enumerate(tokens) if not token and flags[i] not in (1,4)}
    assert set(entries) == {str(i) for i in zeros}, ('Incomplete candidate',len(zeros),len(entries))
    used = sorted(set(tokens)-{0});remap = {token:i+1 for i,token in enumerate(used)}
    normalized = [rows[token-1] for token in used]
    values = array('I',(remap.get(token,0) for token in tokens))
    if sys.byteorder != 'little':
        values.byteswap()
    output.mkdir(parents=True,exist_ok=True)
    assert not (output/'verified.json').exists(), 'Do not overwrite a completed source'
    s.atomic(output/'source.json',{'format':s.FORMAT,'frame':frame.record(),'supports':normalized})
    temp = output/'source.coverage.next';temp.write_bytes(values.tobytes());temp.replace(output/'source.coverage')
    s.atomic(output/'late.json',{'format':s.LATE_FORMAT,'entries':entries})
    loaded = s.load(name,output)
    assert len(loaded[0]['supports']) == len(used)
    assert all(s.meta(d.ROOT/path) == pin for path,pin in inputs.items())
    report = {'format':'SECOND123-EARLY91-NORMALIZED-CANDIDATE-V1','candidate_only':True,
              'complete_source':False,'frame':frame.record(),'direct_positions':frame.required-len(zeros),
              'finite_positions':len(zeros),'retained_originals':len(used),
              'max_reply_remaining':loaded[-1],'inputs':inputs,
              'proof_inputs':s.input_pins(name,output)}
    s.atomic(output/'candidate_release.json',report)
    print(s.encoded({k:v for k,v in report.items() if k not in ('inputs','proof_inputs','frame')}).decode(),end='')


if __name__ == '__main__':
    p = argparse.ArgumentParser();p.add_argument('--frame',default='main24',choices=d.NAMES)
    p.add_argument('--snapshot',required=True,type=Path);p.add_argument('--late',type=Path)
    p.add_argument('--output',type=Path);a = p.parse_args()
    run(a.frame,a.snapshot,a.late,a.output)
