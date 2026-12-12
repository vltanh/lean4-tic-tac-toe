"""Bounded private candidate repair/marking loop; never a complete-source gate."""
if not __debug__:
    raise RuntimeError('Assertions required')
from pathlib import Path
import argparse, fcntl, hashlib, json, os, random, resource, struct, subprocess, sys, time

HERE = Path(__file__).resolve().parent
ROOT = next(p for p in HERE.parents if (p/'ordinary-5x5x5/FiveCube/Board.lean').is_file())
SHARED = ROOT/'exploration/recovered_second_frontier001/root_global_left001'

def read(p):
    return json.loads(Path(p).read_bytes())

def meta(p):
    p = Path(p)
    h = hashlib.sha256(); n = 0
    with p.open('rb') as f:
        for b in iter(lambda: f.read(1 << 20), b''):
            n += len(b); h.update(b)
    return {'bytes': n, 'sha256': h.hexdigest()}

def relative(p):
    return str(Path(p).resolve().relative_to(ROOT))

def atomic(p, obj):
    raw = (json.dumps(obj, sort_keys=True, separators=(',', ':'), allow_nan=False)+'\n').encode()
    tmp = p.with_name(p.name+'.next')
    with tmp.open('wb') as f:
        f.write(raw); f.flush(); os.fsync(f.fileno())
    tmp.replace(p)

def binary_tail(p, indices):
    assert indices == sorted(set(indices))
    with p.open('xb') as f:
        f.write(b'D5TAIL1\0'+struct.pack('<Q', len(indices)))
        for i in indices:
            f.write(struct.pack('<Q', i))
        f.flush(); os.fsync(f.fileno())

def capped_marker():
    soft, hard = resource.getrlimit(resource.RLIMIT_AS)
    values = [512 << 20]
    if soft != resource.RLIM_INFINITY: values.append(soft)
    if hard != resource.RLIM_INFINITY: values.append(hard)
    resource.setrlimit(resource.RLIMIT_AS, (min(values), hard))

def run(a):
    started = time.monotonic()
    authority = read(a.authority)
    for name, expected in authority['inputs'].items():
        assert meta(ROOT/name) == expected, name
    assert authority['output']['path'] == relative(a.tail)
    assert meta(a.tail) == {k: authority['output'][k] for k in ('bytes', 'sha256')}
    original = read(SHARED/'union_probe001.json')
    tail = read(a.tail)
    remaining = tail['remaining_indices']
    assert tail['candidate_only'] is True and tail['complete_source'] is False
    assert remaining == sorted(set(remaining)) and len(remaining) == tail['remaining']
    paths = [Path(__file__), HERE/'repair_batch001.py', HERE/'domains.py', HERE/'batch_tool001.json',
             HERE/'engine/engine.py', HERE/'engine/native_finder.cpp', a.authority, a.tail,
             SHARED/'union_probe001.json', SHARED/'pool001.bin', SHARED/'pool001.json',
             SHARED/'mark_tail.cpp', SHARED/'candidate_union.cpp', SHARED/'candidate_rows.hpp',
             ROOT/'ordinary-5x5x5/normal_universal/hall.hpp',
             ROOT/'ordinary-5x5x5/bulk_verify/check.cpp',
             ROOT/'ordinary-5x5x5/matching_reduction/hall_components.hpp']
    pins = {relative(p): meta(p) for p in paths}
    check_pins = lambda: all(meta(ROOT/n) == value for n, value in pins.items())
    identity = {'candidate_only': True, 'complete_source': False, 'inputs': pins,
                'initial_remaining': len(remaining),
                'parameters': {k: getattr(a, k) for k in ('rounds','count','seconds','queries','growth','options','replies','per_query','seed')}}
    atomic(a.output/'inputs.json', identity)
    binary = a.output/'mark_tail'
    command = ['g++', '-O3', '-std=c++20', str(SHARED/'mark_tail.cpp'), '-o', str(binary)]
    subprocess.run(command, check=True, timeout=90)
    atomic(a.output/'compiler.json', {'command': command, 'binary': meta(binary),
        'compiler': subprocess.check_output(['g++', '--version'], text=True).splitlines()[0]})
    tested = set(); rounds = []
    for round_number in range(a.rounds):
        if not remaining or (a.output/'STOP').exists(): break
        assert check_pins()
        rd = a.output/f'round{round_number:03d}'
        rd.mkdir()
        available = [i for i in remaining if i not in tested]
        if not available:
            available = list(remaining); tested.clear()
        rng = random.Random(a.seed + round_number)
        selected = sorted(rng.sample(available, min(a.count, len(available))))
        tested.update(selected)
        report = dict(original)
        report['sample_uncovered'] = selected
        report['selection'] = {'kind': 'seeded current-candidate-complement sample',
                               'seed': a.seed+round_number, 'tail_count': len(remaining),
                               'tail_sha256': hashlib.sha256(json.dumps(remaining,separators=(',',':')).encode()).hexdigest()}
        atomic(rd/'tasks.json', report)
        binary_tail(rd/'tail.bin', remaining)
        worker = ['python3', '-B', '-u', str(HERE/'repair_batch001.py'),
            '--report', str(rd/'tasks.json'), '--pool', str(SHARED/'pool001.bin'),
            '--output', str(rd/'repair'), '--count', str(len(selected)),
            '--seconds', str(a.seconds), '--queries', str(a.queries),
            '--per-query', str(a.per_query), '--growth', str(a.growth),
            '--options', str(a.options), '--replies', str(a.replies), '--seed', str(a.seed+round_number)]
        print(json.dumps({'round':round_number,'selected':len(selected),'remaining_before':len(remaining)}), flush=True)
        with (rd/'worker.log').open('xb') as log:
            subprocess.run(worker, stdout=log, stderr=subprocess.STDOUT, check=True, timeout=a.seconds+180)
        candidate = read(rd/'repair/candidate.json')
        assert candidate['candidate_only'] is True and candidate['complete_source'] is False
        assert candidate['sample_indices'] == selected
        assert set(map(int,candidate['entries'])) | set(candidate['unknown_indices']) == set(selected)
        assert not (set(map(int,candidate['entries'])) & set(candidate['unknown_indices']))
        if candidate['originals']:
            subprocess.run([str(binary),str(rd/'tail.bin'),str(rd/'repair/originals.bin'),str(rd/'remaining.json')],
                check=True, timeout=120, preexec_fn=capped_marker)
            marked = read(rd/'remaining.json')
            assert marked['candidate_only'] is True and marked['complete_source'] is False
            assert marked['input_tail'] == len(remaining)
            assert marked['remaining_indices'] == sorted(set(marked['remaining_indices']))
            assert set(marked['remaining_indices']) <= set(remaining)
            assert marked['remaining'] + marked['newly_matched'] == len(remaining)
            assert marked['remaining'] == len(marked['remaining_indices'])
            # A fresh accepted witness must also be accepted by the candidate marker.
            assert not (set(marked['remaining_indices']) & set(map(int,candidate['entries'])))
        else:
            marked = {'candidate_only':True,'complete_source':False,'input_tail':len(remaining),
                      'remaining':len(remaining),'newly_matched':0,'remaining_indices':remaining}
            atomic(rd/'remaining.json', marked)
        assert check_pins()
        record = {'round':round_number,'input_tail':len(remaining),'selected':len(selected),
                  'fresh_actual_positions':candidate['accepted_positions'],'new_originals':len(candidate['originals']),
                  'sample_UNKNOWN':len(candidate['unknown_indices']),'newly_matched':marked['newly_matched'],
                  'remaining':marked['remaining'],'seconds':candidate['seconds']}
        remaining = marked['remaining_indices']; rounds.append(record)
        files = {relative(p):meta(p) for p in sorted(rd.rglob('*')) if p.is_file() and p.name!='writer.lock'}
        atomic(rd/'release.json', {'candidate_only':True,'complete_source':False,'inputs':pins,'files':files,'counts':record})
        atomic(a.output/'progress.json', {'candidate_only':True,'complete_source':False,'rounds':rounds,
            'remaining':len(remaining),'remaining_indices':remaining,'seconds':time.monotonic()-started})
        print(json.dumps(record,sort_keys=True),flush=True)
    assert check_pins()
    print(json.dumps({'candidate_only':True,'complete_source':False,'remaining':len(remaining),
                     'rounds':len(rounds),'seconds':time.monotonic()-started}),flush=True)

if __name__ == '__main__':
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument('--tail',type=Path,required=True);p.add_argument('--authority',type=Path,required=True)
    p.add_argument('--output',type=Path,required=True)
    p.add_argument('--rounds',type=int,default=6);p.add_argument('--count',type=int,default=750)
    p.add_argument('--seconds',type=float,default=170);p.add_argument('--queries',type=int,default=500)
    p.add_argument('--growth',type=int,default=0);p.add_argument('--options',type=int,default=128)
    p.add_argument('--replies',type=int,default=3);p.add_argument('--per-query',type=float,default=1.5)
    p.add_argument('--seed',type=int,default=3200)
    a=p.parse_args()
    assert 1<=a.rounds<=100 and 1<=a.count<=1000 and 0<a.seconds<=170 and 1<=a.queries<=2000
    for key in ('tail','authority','output'):setattr(a,key,getattr(a,key).resolve())
    assert a.output.is_relative_to(HERE) and not a.output.exists()
    a.output.mkdir(parents=True)
    with (a.output/'writer.lock').open('a') as lease:
        fcntl.flock(lease,fcntl.LOCK_EX|fcntl.LOCK_NB)
        run(a)
