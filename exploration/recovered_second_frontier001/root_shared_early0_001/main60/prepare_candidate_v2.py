"""Isolate a lower-memory candidate worker and recover original proposals."""
from pathlib import Path
import hashlib
import json
import domains as d

HERE,ROOT=d.HERE,d.ROOT


def pin(path):
    raw=path.read_bytes()
    return {'bytes':len(raw),'sha256':hashlib.sha256(raw).hexdigest()}


def replace_once(text,old,new):
    assert text.count(old)==1,old
    return text.replace(old,new)


def write(path,raw):
    with path.open('xb') as stream:stream.write(raw)


mark=(HERE/'marking.py').read_text()
old='''        raw = (C.c_uint32*d.TOTAL)()
        count = int(self.lib.shared_early0_main60_copy(self.handle, raw))
        values = array("I")
        values.frombytes(bytes(raw))'''
new='''        values = array("I", [0])*d.TOTAL
        raw = (C.c_uint32*d.TOTAL).from_buffer(values)
        count = int(self.lib.shared_early0_main60_copy(self.handle, raw))
        del raw'''
mark=replace_once(mark,old,new)
mark=replace_once(mark,'''    result = array("I", values)
    if sys.byteorder != "little":
        result.byteswap()
    return result.tobytes()''','''    if sys.byteorder == "little":
        return values.tobytes()
    result = array("I", values)
    result.byteswap()
    return result.tobytes()''')
write(HERE/'marking_v2.py',mark.encode())

worker=(HERE/'worker.py').read_text()
worker=replace_once(worker,'from marking import Coverage,little_endian,native_inputs',
                            'from marking_v2 import Coverage,little_endian,native_inputs')
worker=replace_once(worker,"HERE/'marking.py',HERE/'copied_inputs.json',",
                            "HERE/'marking_v2.py',HERE/'copied_inputs.json',HERE/'worker_v2_delta.json',")
worker=replace_once(worker,"    latest=a.output/'latest.json';cursor=0",
                            "    saved.clear();history_count=len(history);history.clear()\n    latest=a.output/'latest.json';cursor=0;table=None")
worker=replace_once(worker,'    engine.build()\n    old_runtime=',
                            '    table=None;gc.collect()\n    engine.build()\n    old_runtime=')
worker=replace_once(worker,'                    seen={r.encoded(row) for row in supports};_,initial=cover.copy();ready=True',
                            '                    oldrows.clear();oldseen.clear()\n                    seen={r.encoded(row) for row in supports}\n                    initial_values,initial=cover.copy();del initial_values;ready=True')
worker=replace_once(worker,'                        agenda=bounded_agenda(values,cover.flags,attempts,a.queries,a.seed,kinds)',
                            '                        agenda=bounded_agenda(values,cover.flags,attempts,a.queries,a.seed,kinds)\n                        del values')
worker=replace_once(worker,'seed=a.seed+len(history)*17','seed=a.seed+history_count*17')
write(HERE/'worker_v2.py',worker.encode())

journal=HERE/'discovery001/positive.jsonl'
raw=journal.read_bytes()
assert not raw or raw.endswith(b'\n')
rows={}
frame_hash=hashlib.sha256(d.encoded(d.frame())).hexdigest()
for line in raw.splitlines():
    obj=json.loads(line)
    assert obj['public_checked'] is True and obj['candidate_only'] is True
    assert obj['frame_sha256']==frame_hash and obj['witness_x']==sorted(d.decode(obj['witness']))
    row=obj['row']
    assert len(row)==3 and set(d.BEFORE)<set(row[0]) and set(row[0]).isdisjoint(d.BASE)
    rows[d.encoded(row)]=row
recovery={'format':'SHARED-EARLY0-MAIN60-ORIGINAL-RECOVERY-V1','candidate_only':True,
    'complete_source':False,'supports':list(rows.values()),'frame':d.frame(),
    'original_proposals_recovered':len(rows),'saved_selector_or_bitmap_used':False,
    'discovery_input':{str(journal.relative_to(ROOT)):pin(journal)}}
write(HERE/'recovered_originals001.json',d.encoded(recovery))
delta={'format':'SHARED-EARLY0-MAIN60-MEMORY-DELTA-V1','candidate_only':True,'complete_source':False,
    'old_inputs':{str((HERE/n).relative_to(ROOT)):pin(HERE/n) for n in ('worker.py','marking.py')},
    'new_outputs':{str((HERE/n).relative_to(ROOT)):pin(HERE/n) for n in ('worker_v2.py','marking_v2.py')},
    'changes':['Fill a single array through its ctypes buffer instead of duplicating the full coverage.',
               'Release original journal and prior snapshot JSON after extracting immutable row proposals.',
               'Release the agenda coverage buffer before allocating the native finder.',
               'Keep exact admission, matching, public local checks, commit journal and finite budgets.'],
    'runtime_ceiling_unchanged':True,'fresh_destination_required':True,
    'recovered_originals':pin(HERE/'recovered_originals001.json')}
write(HERE/'worker_v2_delta.json',d.encoded(delta))
print(json.dumps({'recovered_originals':len(rows),'delta':pin(HERE/'worker_v2_delta.json')},sort_keys=True))
