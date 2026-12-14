"""Normalize candidate originals and the exact finite complement; no proof claim."""
if not __debug__:
    raise RuntimeError('Assertions required')
from array import array
import argparse
import os
from pathlib import Path
import shutil
import sys
import tempfile
if __package__:
    from . import source as s
else:
    import source as s

def normalize(name,table,coverage,late=None):
    f=s.d.frame(name)
    paths = [Path(table),Path(coverage)]+([Path(late)] if late is not None else [])
    pins = {str(p.resolve().relative_to(s.ROOT)):s.meta(p) for p in paths}
    raw = s.read(table)
    assert raw['frame'] == f.spec()
    assert isinstance(raw['supports'],list)
    rows = [s.normalize_row(row,f) for row in raw['supports']]
    tokens,flags = s.binary(coverage,f),s.d.flags(f)
    assert all(0 <= t <= len(rows) for t in tokens)
    entries = {} if late is None else s.read(late)['entries']
    s.validate_late(entries,tokens,flags,f)
    keys = {int(key) for key in entries}
    for index,token in enumerate(tokens):
        assert bool(token)+int(index in keys) == int(flags[index] != 1), 'Incomplete or overlapping source domain'
    canonical,remap,seen = [],{},{}
    for token in sorted(set(tokens)-{0}):
        row = rows[token-1];key = s.d.encoded(row)
        if key not in seen:
            canonical.append(row);seen[key] = len(canonical)
        remap[token] = seen[key]
    new_tokens = array('I',(remap[token] if token else 0 for token in tokens))
    if sys.byteorder != 'little':
        new_tokens.byteswap()
    data = {'format':s.FORMAT,'frame':f.spec(),'supports':canonical}
    finite = {'format':s.LATE_FORMAT,'entries':dict(sorted(entries.items(),key=lambda item:int(item[0])))}
    provenance = {'candidate_only':True,'complete_source':False,'candidate_input_pins':pins,
                  'direct_positions':sum(bool(t) for t in tokens),'finite_positions':len(keys),
                  'nonwinning_positions':f.total-flags.count(1),'retained_originals':len(canonical)}
    assert all(s.meta(s.ROOT/name)==pin for name,pin in pins.items())
    return data,new_tokens.tobytes(),finite,provenance

def main(args):
    out = s.folder(args.frame,args.root)
    assert out.is_relative_to(s.ROOT) and not out.exists(), 'Source destination already exists'
    data,tokens,finite,provenance = normalize(args.frame,args.table,args.coverage,args.late)
    out.parent.mkdir(parents=True,exist_ok=True)
    pending = Path(tempfile.mkdtemp(prefix='.b30-early0-h7-candidate-',dir=out.parent))
    try:
        files = {'source.json':s.d.encoded(data),'source.coverage':tokens,
                 'late.json':s.d.encoded(finite),'provenance.json':s.d.encoded(provenance)}
        for name,raw in files.items():
            with (pending/name).open('xb') as stream:
                assert stream.write(raw) == len(raw)
                stream.flush();os.fsync(stream.fileno())
        assert not out.exists()
        pending.rename(out)
    finally:
        if pending.exists():
            shutil.rmtree(pending)
    print(s.d.encoded(provenance).decode(),end='',flush=True)

if __name__ == '__main__':
    p = argparse.ArgumentParser()
    p.add_argument('--frame',choices=sorted(s.d.SPECS),required=True)
    p.add_argument('--table',type=Path,required=True)
    p.add_argument('--coverage',type=Path,required=True)
    p.add_argument('--late',type=Path)
    p.add_argument('--root',type=Path)
    main(p.parse_args())
