"""Freeze a separate bounded discovery worker and original-mask hints.

Copied algorithms retain independent public acceptance. No donor coverage,
receipt, or selector establishes any expanded-domain position.
"""
from pathlib import Path
import hashlib
import json
import struct
import domains as d

HERE,ROOT=d.HERE,d.ROOT
OLD=ROOT/'exploration/recovered_second_frontier001/winning_attack/shared_early33_001/main'


def meta(path):
    raw=path.read_bytes()
    return {'bytes':len(raw),'sha256':hashlib.sha256(raw).hexdigest()}


def write(path,raw):
    path.parent.mkdir(parents=True,exist_ok=True)
    with path.open('xb') as stream:
        stream.write(raw)


def obj(path,value):
    write(path,d.encoded(value))


def replace_once(text,old,new):
    assert text.count(old)==1,old
    return text.replace(old,new)


pins={}
outputs={}
for old_name,new_name in (
    ('common.py','common.py'),('marking.py','marking.py'),
    ('coverage.cpp','coverage.cpp'),('worker_v3.py','worker.py'),
    ('engine/engine.py','engine/engine.py'),
    ('engine/native_finder.cpp','engine/native_finder.cpp')):
    src=OLD/old_name
    raw=src.read_bytes()
    pins[str(src.relative_to(ROOT))]=meta(src)
    text=raw.decode()
    text=text.replace('shared_early33_main','shared_early0_main60')
    text=text.replace('SHARED-EARLY33-MAIN','SHARED-EARLY0-MAIN60')
    if old_name=='coverage.cpp':
        text=replace_once(text,'for(int p:{1,33,93})base|=bit(p);','for(int p:{0,1,120})base|=bit(p);')
        text=replace_once(text,'for(int p:{0,4,31,62,63,124})before|=bit(p);',
                          'for(int p:{4,31,33,60,62,91})before|=bit(p);')
        assert d.counts()==(7154957,11,5223,54)
        text=replace_once(text,'{7154975,11,5223,36}','{7154957,11,5223,54}')
    if old_name=='worker_v3.py':
        text=replace_once(text,"HERE/'worker_v3_delta.json',source",'source')
    target=HERE/new_name
    write(target,text.encode())
    outputs[str(target.relative_to(ROOT))]=meta(target)

source=ROOT/'exploration/recovered_second_frontier001/b30/root_early0/h7_preemptive/source_proof/complete/main60/source.json'
pins[str(source.relative_to(ROOT))]=meta(source)
value=json.loads(source.read_text())
assert value['format']=='B30-EARLY0-H7-FRAME-SOURCE-V1'
supports=value['supports']
assert len(supports)==5452
for row in supports:
    assert len(row)==3 and set(d.BEFORE)<set(row[0]) and len(row[0])==7
    assert set(row[0]).isdisjoint(d.BASE)
masks={h for row in supports for h in row[2]}
pool=ROOT/'exploration/recovered_second_frontier001/adversarial/generic_left_source001/complete/originals.bin'
pins[str(pool.relative_to(ROOT))]=meta(pool)
raw=pool.read_bytes()
assert raw[:8]==b'D5POOL1\0' and len(raw)==16+22*struct.unpack_from('<Q',raw,8)[0]
for q,axis,*row in struct.Struct('<BB5I').iter_unpack(raw[16:]):
    masks.update(row)
obj(HERE/'catalog001.json',{'format':'SHARED-EARLY0-MAIN60-CANDIDATE-HINTS-V1',
    'candidate_only':True,'source_claim':False,'frame':d.frame(),
    'supports':supports,'masks':sorted(masks),
    'originals_are_hints_only':True,'saved_coverage_used':False,
    'source_inputs':{str(source.relative_to(ROOT)):meta(source),str(pool.relative_to(ROOT)):meta(pool)}})
obj(HERE/'copied_inputs.json',{'candidate_only':True,'complete_source':False,
    'source_inputs':pins,'copied_outputs':outputs,
    'changes':['Dedicated early0 main60 base/O6 and exact independent counts.',
               'Dedicated ABI and output-format labels.',
               'Original masks only; all positive admissions require fresh actual witnesses.',
               'Retain bounded coprime agenda, separate finite reconstruction, and durable original journal.']})
obj(HERE/'geometry001.json',d.geometry())
assert all(meta(ROOT/n)==pin for n,pin in pins.items())
print(json.dumps({'candidate_only':True,'frame':d.frame(),'old_original_hints':len(supports),'mask_count':len(masks)},sort_keys=True))
