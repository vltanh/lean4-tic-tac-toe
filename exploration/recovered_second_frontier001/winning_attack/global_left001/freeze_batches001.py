"""Freeze stopped candidate batches and exact original rows for remote recovery."""
if not __debug__:
    raise RuntimeError('Assertions required')
from pathlib import Path
import argparse, base64, fcntl, gzip, hashlib, json, struct, subprocess

HERE=Path(__file__).resolve().parent
ROOT=next(p for p in HERE.parents if (p/'ordinary-5x5x5/FiveCube/Board.lean').is_file())
RECORD=struct.Struct('<BB5I')

def read(p):return json.loads(p.read_bytes())
def encoded(obj):return (json.dumps(obj,sort_keys=True,separators=(',',':'),allow_nan=False)+'\n').encode()
def meta(p):
    raw=p.read_bytes();return {'bytes':len(raw),'sha256':hashlib.sha256(raw).hexdigest()}
def rel(p):return str(p.resolve().relative_to(ROOT))

def run(a):
    progress=read(a.loop/'progress.json')
    assert progress['candidate_only'] is True and progress['complete_source'] is False
    assert len(progress['rounds'])==a.rounds
    inputs=dict(read(a.loop/'inputs.json')['inputs'])
    files={p for p in a.loop.rglob('*') if p.is_file() and p.name not in ('writer.lock','mark_tail')}
    for rd in sorted(a.loop.glob('round*')):
        receipt=read(rd/'release.json')
        for name,pin in receipt['files'].items():assert meta(ROOT/name)==pin,name
        for name,pin in read(rd/'repair/inputs.json')['inputs'].items():
            assert name not in inputs or inputs[name]==pin
            inputs[name]=pin
    for name,pin in inputs.items():assert meta(ROOT/name)==pin,name
    paths=[HERE/n for n in ('domains.py','repair.py','repair_batch001.py','repair_batch002.py',
        'run_batches001.py','run_batches002.py','freeze_batches001.py','batch_tool001.json',
        'batch_tool002.json','marker_inputs001.json','engine/engine.py','engine/native_finder.cpp')]
    files.update(paths)
    files.update(HERE.glob('reviews/*.json'))
    for name in inputs:
        p=ROOT/name
        if p.suffix in ('.py','.cpp','.hpp','.cjs'):files.add(p)
    rows=set();witnesses={}
    journals=[HERE/'pass001/positive.jsonl']+sorted(a.loop.glob('round*/repair/positive.jsonl'))
    for p in journals:
        files.add(p)
        raw=p.read_bytes();assert not raw or raw.endswith(b'\n')
        for line in raw.splitlines():
            row=json.loads(line);q=row['reply'];axis,hs=row['certificate'];key=(q,axis,*hs)
            assert row['public_checked'] is True and row['candidate_only'] is True
            rows.add(key);witnesses.setdefault(key,{'index':row['index'],'x':row['x'],'o':row['o']})
    ordered=sorted(rows)
    raw=b'D5POOL1\0'+struct.pack('<Q',len(ordered))+b''.join(RECORD.pack(*row)for row in ordered)
    (a.output/'originals.bin').write_bytes(raw)
    (a.output/'witnesses.json').write_bytes(encoded([{'row':[q,axis,list(hs)],**witnesses[q,axis,*hs]}for q,axis,*hs in ordered]))
    initial=ROOT/'exploration/recovered_second_frontier001/root_global_left001/tail_indices001.bin'
    subprocess.run([str(a.loop/'mark_tail'),str(initial),str(a.output/'originals.bin'),str(a.output/'combined_marking.json')],check=True,timeout=120)
    marked=read(a.output/'combined_marking.json')
    assert marked['remaining_indices']==progress['remaining_indices']
    files.update(a.output/p for p in ('originals.bin','witnesses.json','combined_marking.json'))
    manifest={'format':'GLOBAL-LEFT-BOUNDED-BATCH-RELEASE-V1','candidate_only':True,'complete_source':False,
        'actual_frame':{'base_x':[1,4,93],'before_o7':[0,31,33,62,91,120,124]},
        'initial_candidate_tail':marked['input_tail'],'remaining_candidate_tail':marked['remaining'],
        'fresh_original_rows':len(ordered),'rounds':progress['rounds'],
        'full_source_local_replay_pending':True,'inputs':inputs,
        'files':{rel(p):meta(p)for p in sorted(files)}}
    (a.output/'manifest.json').write_bytes(encoded(manifest));files.add(a.output/'manifest.json')
    payload={}
    for p in sorted(files):
        raw=p.read_bytes()
        try:content=raw.decode('utf-8');encoding='utf-8'
        except UnicodeDecodeError:content=base64.b64encode(raw).decode();encoding='base64'
        payload[rel(p)]={**meta(p),'encoding':encoding,'content':content}
    raw=encoded({'format':'EXACT-REPOSITORY-FILE-BUNDLE-V1','scope':manifest,'files':payload})
    compressed=gzip.compress(raw,mtime=0)
    outer={'format':'EXACT-GZIP-BASE64-REPOSITORY-BUNDLE-V1','raw_bytes':len(raw),
           'raw_sha256':hashlib.sha256(raw).hexdigest(),'gzip_bytes':len(compressed),
           'gzip_sha256':hashlib.sha256(compressed).hexdigest(),'payload':base64.b64encode(compressed).decode()}
    (a.output/'bundle.json').write_bytes(encoded(outer))
    print(json.dumps({'files':len(files),'rows':len(ordered),'remaining':marked['remaining'],
        'manifest':meta(a.output/'manifest.json'),'bundle':meta(a.output/'bundle.json'),
        'raw_bytes':len(raw),'raw_sha256':outer['raw_sha256']},sort_keys=True),flush=True)

if __name__=='__main__':
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument('--loop',type=Path,required=True);p.add_argument('--output',type=Path,required=True)
    p.add_argument('--rounds',type=int,required=True);a=p.parse_args()
    a.loop=a.loop.resolve();a.output=a.output.resolve()
    assert a.loop.is_relative_to(HERE) and a.output.is_relative_to(HERE) and not a.output.exists()
    with (a.loop/'writer.lock').open('a')as lease:
        fcntl.flock(lease,fcntl.LOCK_EX|fcntl.LOCK_NB)
        a.output.mkdir(parents=True);run(a)
