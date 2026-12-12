#!/usr/bin/env python3
"""Freeze the fully replayed owned93 source after checking the default API."""
from pathlib import Path
import json
import sys

ROOT = Path(__file__).resolve().parents[3]
sys.path.insert(0, str(ROOT))
from exploration.recovered_second_frontier001.b30.root_early0.h7_preemptive.source_proof import source as s

NAME = 'early91_owned93'
report = s.completed_receipt(NAME)
assert report['direct_positions'] == 6434 and report['finite_positions'] == 7
assert report['runtime_safe_replies'] == 6441 and report['local_originals'] == 603
saved = s.runtime.state()
with s.runtime.bounded_runtime():
    family = s.Family(NAME)
    for index in (0, 1013, 2848):
        x = family.frame.decode(index)
        q, policy = family.reply(x)
        assert q in s.BOARD - x - family.frame.before
        if policy['mode'] == 'pure':
            s.v.check_cert(set(policy['x']), set(policy['o']), policy['certificate'])
        xp = min(s.BOARD - set(policy['x']) - set(policy['o']))
        qq, child = family.step(policy, xp)
        assert qq in s.BOARD - set(policy['x']) - set(policy['o']) - {xp}
        if child['mode'] == 'pure':
            s.v.check_cert(set(child['x']), set(child['o']), child['certificate'])
    family.pin_check()
    pins = family.proof_inputs()
    del family
assert s.runtime.state() == saved
folder = s.folder(NAME)
files = {}
for name in ('__init__.py', 'domains.py', 'finalize.py', 'source.py', 'source_check.cpp', 'verify.py'):
    path = folder.parent.parent / name
    files[str(path.relative_to(ROOT))] = s.meta(path)
for name in ('source.json', 'source.coverage', 'late.json', 'provenance.json', 'verified.json'):
    path = folder / name
    files[str(path.relative_to(ROOT))] = s.meta(path)
result = {'format': 'B30-EARLY0-COMPLETE-H7-SOURCE-RELEASE-V1',
          'frame': NAME, 'complete_source': True, 'whole_third_claim': False,
          'direct_positions': 6434, 'finite_positions': 7, 'pure_H8_leaves': 777,
          'nonwinning_positions': 6441, 'local_originals': 603,
          'max_reply_remaining': report['max_reply_remaining'],
          'default_constructor_reply_and_pins_passed': True, 'runtime_restored': True,
          'files': files, 'proof_inputs': pins, 'file_count': len(files),
          'bytes': sum(pin['bytes'] for pin in files.values())}
out = folder / 'release.json'
with out.open('xb') as stream:
    stream.write(s.d.encoded(result))
print(json.dumps({'release': str(out.relative_to(ROOT)), **s.meta(out),
                  'receipt': s.meta(folder / 'verified.json')}, sort_keys=True))
