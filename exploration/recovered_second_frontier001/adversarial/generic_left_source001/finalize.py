"""Normalize candidate originals; this command never creates a proof receipt."""
if not __debug__:raise RuntimeError('Assertions required')
from pathlib import Path
import argparse, os, shutil, struct, tempfile
if __package__:
    from . import source as s
else:
    import source as s

def run(pools,root):
    root=s.folder(root);assert not root.exists()
    pools=[p.resolve()for p in pools]
    assert pools and all(p.is_relative_to(s.ROOT)for p in pools)
    before={str(p.relative_to(s.ROOT)):s.meta(p)for p in pools}
    root.parent.mkdir(parents=True,exist_ok=True)
    stage=Path(tempfile.mkdtemp(prefix=root.name+'.staging.',dir=root.parent))
    try:
        seen=set();rows=0
        with (stage/'originals.bin').open('xb')as stream:
            stream.write(s.MAGIC+struct.pack('<Q',0))
            for path in pools:
                raw,count=s.read_pool(path)
                for record in s.RECORD.iter_unpack(raw[16:]):
                    q,axis,masks=s.normalize_record(record)
                    blob=s.RECORD.pack(q,axis,*masks)
                    if blob in seen:continue
                    seen.add(blob);stream.write(blob);rows+=1
            assert 0<rows<=5000000
            stream.seek(8);stream.write(struct.pack('<Q',rows));stream.flush();os.fsync(stream.fileno())
        assert all(s.meta(s.ROOT/n)==pin for n,pin in before.items())
        data={'format':s.FORMAT,'base_x':sorted(s.BASE),'before_o7':sorted(s.BEFORE),
              'total':s.d.TOTAL,'target':s.d.TARGET,'rows':rows,
              'pool':{'file':'originals.bin',**s.meta(stage/'originals.bin')}}
        (stage/'source.json').write_bytes(s.encoded(data))
        (stage/'provenance.json').write_bytes(s.encoded({'candidate_normalization_only':True,
            'complete_source':False,'historical_source_receipts_used':False,'selectors_used':False,
            'inputs':before,'normalized_rows':rows,'normalizer':{str(Path(__file__).relative_to(s.ROOT)):s.meta(Path(__file__))}}))
        assert s.source_metadata(stage)==data
        stage.replace(root)
        print(s.encoded({'normalized_candidate_rows':rows,'complete_source':False,'root':str(root.relative_to(s.ROOT))}).decode(),end='')
    finally:
        if stage.exists():shutil.rmtree(stage)

if __name__=='__main__':
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument('--pool',type=Path,nargs='+',required=True);p.add_argument('--root',type=Path,default=s.HERE/'complete')
    a=p.parse_args();run(a.pool,a.root)
