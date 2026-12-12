"""Preserve original journals in a fresh, lower-cadence candidate branch."""
from pathlib import Path
import hashlib
import json
import domains as d
HERE,ROOT=d.HERE,d.ROOT


def pin(p):
    raw=p.read_bytes()
    return {'bytes':len(raw),'sha256':hashlib.sha256(raw).hexdigest()}


def write(p,raw):
    with p.open('xb') as stream:stream.write(raw)


old=HERE/'worker_v2.py'
code=old.read_text()
assert code.count('if queries%32==0:')==1
code=code.replace('if queries%32==0:','if queries%512==0:')
assert code.count("HERE/'worker_v2_delta.json',")==1
code=code.replace("HERE/'worker_v2_delta.json',","HERE/'worker_v2_delta.json',HERE/'worker_v3_delta.json',")
write(HERE/'worker_v3.py',code.encode())
out=HERE/'discovery003'
out.mkdir()
prior=HERE/'discovery001'
sources={}
for name in ('positive.jsonl','attempts.jsonl'):
    source=prior/name
    raw=source.read_bytes()
    assert not raw or raw.endswith(b'\n')
    for line in raw.splitlines():
        item=json.loads(line)
        assert item['frame_sha256']==hashlib.sha256(d.encoded(d.frame())).hexdigest()
        if name=='positive.jsonl':
            assert item['candidate_only'] is True and item['public_checked'] is True
            assert item['witness_x']==sorted(d.decode(item['witness']))
    sources[str(source.relative_to(ROOT))]=pin(source)
    write(out/name,raw)
delta={'candidate_only':True,'complete_source':False,'old_worker':pin(old),
       'new_worker':pin(HERE/'worker_v3.py'),'changes':['Snapshot cadence32 to512 only; final snapshot and per-original fsync/nonce unchanged.'],
       'preserved_original_journals':sources,'saved_coverage_or_selector_used':False,
       'old_journal_admissions_are_only_search_hints':True,
       'separate_fresh_local_and_coverage_gate_still_required':True,
       'runtime_ceiling_unchanged':True,'memory_delta':pin(HERE/'worker_v2_delta.json')}
write(HERE/'worker_v3_delta.json',d.encoded(delta))
print(json.dumps({'output':str(out.relative_to(ROOT)),'delta':pin(HERE/'worker_v3_delta.json')},sort_keys=True))
