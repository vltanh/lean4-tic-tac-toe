"""Losslessly preserve immutable four-branch inputs and candidate journal prefixes."""
from pathlib import Path
import gzip
import hashlib
import io
import json
import tarfile

HERE=Path(__file__).resolve().parent
ROOT=HERE.parents[2]
P=ROOT/'exploration/recovered_second_frontier001'

def meta(raw):
    return {'bytes':len(raw),'sha256':hashlib.sha256(raw).hexdigest()}

def write(path,raw):
    with path.open('xb') as stream:stream.write(raw)

folders=[P/'root_shared91_fours001/discovery001/snapshots/pass048',
         P/'root_shared91_fours001/shadow001']
files=sorted(p for folder in folders for p in folder.rglob('*') if p.is_file())
assert len(json.loads((folders[1]/'report.json').read_bytes())['complete_indices'])==11
pins={}
archive=HERE/'four_final_and_shadows001.tar.gz'
with archive.open('xb') as outer:
    with gzip.GzipFile(filename='',mode='wb',fileobj=outer,mtime=0,compresslevel=6) as zipped:
        with tarfile.open(fileobj=zipped,mode='w|') as tar:
            for path in files:
                assert not path.is_symlink()
                name=str(path.relative_to(ROOT));raw=path.read_bytes();pins[name]=meta(raw)
                info=tarfile.TarInfo(name);info.size=len(raw);info.mode=0o644
                tar.addfile(info,io.BytesIO(raw))
with tarfile.open(archive,'r:gz') as tar:
    assert tar.getnames()==list(pins)
    for item in tar:
        assert meta(tar.extractfile(item).read())==pins[item.name]
record={'format':'ROOT-FOUR-SNAPSHOT-RECOVERY-V1','candidate_only':True,'complete_source':False,
        'files':pins,'file_count':len(pins),'archive':{'path':str(archive.relative_to(ROOT)),**meta(archive.read_bytes())},
        'decompressed_hashes_checked':True,'snapshot_coverage_is_not_proof':True}
write(HERE/'four_final_and_shadows001.json',(json.dumps(record,sort_keys=True,indent=2)+'\n').encode())

journals={}
for stem in ('positive','attempts'):
    source=P/f'root_shared_early0_001/main60/discovery003/{stem}.jsonl'
    raw=source.read_bytes();end=raw.rfind(b'\n')+1;prefix=raw[:end]
    for line in prefix.splitlines():json.loads(line)
    dest=HERE/f'main60_{stem}_prefix001.jsonl';write(dest,prefix)
    journals[stem]={'source_path':str(source.relative_to(ROOT)),'observed_source_bytes':len(raw),
                    'complete_records':len(prefix.splitlines()),'partial_tail_omitted':len(raw)-end,
                    'saved_prefix':{'path':str(dest.relative_to(ROOT)),**meta(prefix)}}
record={'format':'MAIN60-CANDIDATE-JOURNAL-PREFIX-RECOVERY-V1','candidate_only':True,
        'complete_source':False,'fresh_actual_certificate_replay_still_required':True,'journals':journals}
write(HERE/'main60_journal_prefix001.json',(json.dumps(record,sort_keys=True,indent=2)+'\n').encode())
print(json.dumps({'four_archive':meta(archive.read_bytes()),'four_files':len(pins),
                  'main60_journals':journals},sort_keys=True))
