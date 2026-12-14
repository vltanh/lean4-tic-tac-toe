"""Expand candidate selectors into explicit actual source entries, without proof."""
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


def run(a):
    frame=s.d.Frame(a.marker);snapshot=a.snapshot.resolve()
    manifest=s.read(snapshot/'manifest.json')
    assert manifest['candidate_only'] is True and manifest['complete_source'] is False
    for name,pin in manifest['files'].items():
        assert Path(name).name==name and s.meta(snapshot/name)==pin
    required=('manifest.json','table.json','table.coverage','classification.bin')
    pins={str((snapshot/n).relative_to(s.ROOT)):s.meta(snapshot/n) for n in required}
    raw=s.read(snapshot/'table.json')
    assert raw['frame']==frame.record() and raw['candidate_only'] is True and raw['complete_source'] is False
    rows=raw['supports'];assert isinstance(rows,list)
    for row in rows:
        assert isinstance(row,list) and len(row)==3 and row[0]==sorted(frame.before)
        s.flat(row[1:])
    tokens=array('I');tokens.frombytes((snapshot/'table.coverage').read_bytes())
    assert tokens.itemsize==4 and len(tokens)==frame.total
    if sys.byteorder!='little':tokens.byteswap()
    flags=frame.flags();assert (snapshot/'classification.bin').read_bytes()==flags
    assert all(0<=token<=len(rows) for token in tokens)
    assert all(not token for token,flag in zip(tokens,flags) if flag)
    late={}
    if a.late:
        record=s.read(a.late);late=record['entries']
        assert isinstance(late,dict)
        pins[str(a.late.resolve().relative_to(s.ROOT))]=s.meta(a.late)
        assert all(str(int(k))==k and 0<=int(k)<frame.total and not flags[int(k)] for k in late)
    entries={}
    for index,token in enumerate(tokens):
        if flags[index]:continue
        if token:entries[str(index)]=rows[token-1][1:]
        else:
            assert str(index) in late,('Incomplete candidate',index)
            payload=late[str(index)];assert isinstance(payload,dict)
            entries[str(index)]=payload
    assert len(entries)==frame.target
    output=s.folder(a.marker,a.output);output.mkdir(parents=True,exist_ok=True)
    assert not (output/'verified.json').exists(),'Do not overwrite a completed source'
    s.atomic(output/'source.json',{'format':s.FORMAT,'frame':frame.record(),'entries':entries})
    data,actual_flags,depths,maximum=s.load(a.marker,output)
    assert actual_flags==flags and all(s.meta(s.ROOT/path)==pin for path,pin in pins.items())
    report={'format':'PIVOT24-OWNED124-NORMALIZED-CANDIDATE-V1','candidate_only':True,'complete_source':False,
            'marker':a.marker,'raw_positions':frame.total,'quiet_positions':frame.target,
            'direct_positions':sum(not isinstance(v,dict) for v in entries.values()),
            'finite_positions':sum(isinstance(v,dict) for v in entries.values()),'max_remaining':maximum,
            'inputs':pins,'proof_inputs':s.input_pins(a.marker,output)}
    s.atomic(output/'candidate_release.json',report)
    print(s.encoded({k:v for k,v in report.items() if k not in ('inputs','proof_inputs')}).decode(),end='')


if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--marker',type=int,choices=(43,81,100),required=True)
    p.add_argument('--snapshot',type=Path,required=True);p.add_argument('--late',type=Path);p.add_argument('--output',type=Path)
    run(p.parse_args())
