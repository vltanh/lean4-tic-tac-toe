"""Aggregate immutable fresh repair originals; candidate coverage is not proof."""
if not __debug__:
    raise RuntimeError('Assertions required')
from contextlib import ExitStack
from pathlib import Path
import argparse, base64, fcntl, gzip, hashlib, json, struct, subprocess
import domains as d

HERE=Path(__file__).resolve().parent
ROOT=next(p for p in HERE.parents if (p/'ordinary-5x5x5/FiveCube/Board.lean').is_file())
SHARED=ROOT/'exploration/recovered_second_frontier001/root_global_left001'
RECORD=struct.Struct('<BB5I')

def read(p):return json.loads(p.read_bytes())
def enc(obj):return (json.dumps(obj,sort_keys=True,separators=(',',':'),allow_nan=False)+'\n').encode()
def meta(p):
    raw=p.read_bytes();return {'bytes':len(raw),'sha256':hashlib.sha256(raw).hexdigest()}
def rel(p):return str(p.resolve().relative_to(ROOT))

def run(a):
    inputs={};files=set();journals=[HERE/'pass001/positive.jsonl'];rounds=[]
    def bind(name,pin):
        assert name not in inputs or inputs[name]==pin,name
        assert meta(ROOT/name)==pin,name
        inputs[name]=pin
    for loop in a.loops:
        progress=read(loop/'progress.json')
        assert progress['candidate_only'] is True and progress['complete_source'] is False
        assert len(progress['rounds'])==len(list(loop.glob('round*')))
        for p in (loop/'inputs.json',loop/'progress.json'):
            bind(rel(p),meta(p));files.add(p)
        for name,pin in read(loop/'inputs.json')['inputs'].items():bind(name,pin)
        for rd in sorted(loop.glob('round*')):
            receipt=read(rd/'release.json')
            for name,pin in receipt['files'].items():bind(name,pin)
            for name,pin in read(rd/'repair/inputs.json')['inputs'].items():bind(name,pin)
            bind(rel(rd/'release.json'),meta(rd/'release.json'))
            journals.append(rd/'repair/positive.jsonl')
            rounds.append({'loop':loop.name,**receipt['counts']})
    initial=SHARED/'tail_indices001.bin';raw=initial.read_bytes()
    assert raw[:8]==b'D5TAIL1\0'
    count=struct.unpack('<Q',raw[8:16])[0]
    assert len(raw)==16+8*count
    initial_indices=set(struct.unpack('<'+'Q'*count,raw[16:]))
    assert count==31358 and len(initial_indices)==count
    rows={};actual_indices=set()
    for journal in journals:
        bind(rel(journal),meta(journal))
        raw=journal.read_bytes();assert not raw or raw.endswith(b'\n')
        for line in raw.splitlines():
            record=json.loads(line)
            assert record['candidate_only'] is True and record['public_checked'] is True
            x=frozenset(record['x']);q=record['reply'];axis,hs=record['certificate']
            assert d.index(x)==record['index'] and record['index'] in initial_indices
            assert not d.won(x) and type(q)is int and q in d.BOARD-x-d.BEFORE
            assert not d.holes(x) or d.holes(x)=={q}
            assert record['o']==sorted(d.BEFORE|{q})
            assert type(axis)is int and axis in range(3) and len(hs)==5
            assert all(type(h)is int and 0<=h<1<<25 for h in hs)
            key=(q,axis,*hs)
            rows.setdefault(key,{'row':[q,axis,hs],'index':record['index'],
                'x':sorted(x),'o':record['o'],'admission_journal':rel(journal)})
            actual_indices.add(record['index'])
    ordered=sorted(rows)
    binary=b'D5POOL1\0'+struct.pack('<Q',len(ordered))+b''.join(RECORD.pack(*row)for row in ordered)
    (a.output/'originals.bin').write_bytes(binary)
    (a.output/'witnesses.json').write_bytes(enc([rows[row]for row in ordered]))
    marker=a.loops[-1]/'mark_tail'
    assert meta(marker)==read(a.loops[-1]/'compiler.json')['binary']
    subprocess.run([str(marker),str(initial),str(a.output/'originals.bin'),str(a.output/'remaining.json')],check=True,timeout=120)
    marked=read(a.output/'remaining.json')
    assert marked['remaining_indices']==read(a.loops[-1]/'progress.json')['remaining_indices']
    assert not actual_indices&set(marked['remaining_indices'])
    files.update(a.output/n for n in ('originals.bin','witnesses.json','remaining.json'))
    for p in HERE.glob('*.py'):files.add(p)
    for p in HERE.glob('batch_tool*.json'):files.add(p)
    files.add(HERE/'marker_inputs001.json')
    files.update(HERE.glob('reviews/*.json'))
    for name in inputs:
        p=ROOT/name
        if p.suffix in ('.py','.cpp','.hpp','.cjs'):files.add(p)
    scope={'format':'GLOBAL-LEFT-FRESH-ORIGINAL-CANDIDATE-RELEASE-V1',
        'candidate_only':True,'complete_source':False,
        'base_x':sorted(d.BASE),'before_o7':sorted(d.BEFORE),
        'raw_domain':d.TOTAL,'winning_exclusions':1164,'double_four_exclusions':18,
        'target_domain':153474966,'initial_candidate_tail':count,
        'remaining_candidate_tail':marked['remaining'],'candidate_tail_complete':not marked['remaining'],
        'original_rows':len(rows),'distinct_actual_public_acceptances':len(actual_indices),
        'new_originals_reported_by_batches':sum(x.get('new_originals',0)for x in rounds),
        'all_emitted_rows_have_exact_actual_witnesses':True,
        'fresh_local_replay_of_initial_candidate_pool':False,
        'independent_complete_source_gate_required':True,
        'rounds':rounds,'inputs':inputs,'files':{rel(p):meta(p)for p in sorted(files)}}
    (a.output/'manifest.json').write_bytes(enc(scope));files.add(a.output/'manifest.json')
    payload={}
    for p in sorted(files):
        raw=p.read_bytes()
        try:content=raw.decode();encoding='utf-8'
        except UnicodeDecodeError:content=base64.b64encode(raw).decode();encoding='base64'
        payload[rel(p)]={**meta(p),'encoding':encoding,'content':content}
    raw=enc({'format':'EXACT-REPOSITORY-FILE-BUNDLE-V1','scope':scope,'files':payload})
    compressed=gzip.compress(raw,mtime=0)
    outer={'format':'EXACT-GZIP-BASE64-REPOSITORY-BUNDLE-V1','raw_bytes':len(raw),
        'raw_sha256':hashlib.sha256(raw).hexdigest(),'gzip_bytes':len(compressed),
        'gzip_sha256':hashlib.sha256(compressed).hexdigest(),'payload':base64.b64encode(compressed).decode()}
    (a.output/'bundle.json').write_bytes(enc(outer))
    print(json.dumps({'files':len(files),'rows':len(rows),'remaining':marked['remaining'],
        'manifest':meta(a.output/'manifest.json'),'bundle':meta(a.output/'bundle.json'),
        'raw_bytes':len(raw),'raw_sha256':outer['raw_sha256']},sort_keys=True),flush=True)

if __name__=='__main__':
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument('--loops',type=Path,nargs='+',required=True);p.add_argument('--output',type=Path,required=True)
    a=p.parse_args();a.loops=[p.resolve()for p in a.loops];a.output=a.output.resolve()
    assert a.output.is_relative_to(HERE) and not a.output.exists()
    assert len(a.loops)==len(set(a.loops)) and all(p.is_relative_to(HERE)for p in a.loops)
    with ExitStack()as stack:
        for loop in a.loops:
            lease=stack.enter_context((loop/'writer.lock').open('a'))
            fcntl.flock(lease,fcntl.LOCK_EX|fcntl.LOCK_NB)
        a.output.mkdir(parents=True);run(a)
