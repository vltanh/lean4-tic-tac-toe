#!/usr/bin/env python3
"""Freeze the complete ordinary second30 result after default API checks."""
from pathlib import Path
import json
import sys
import time

ROOT = Path(__file__).resolve().parents[3]
sys.path.insert(0, str(ROOT))
from exploration.recovered_second_frontier001.b30.root_opening30 import strategy as s

started = time.monotonic()
report = s.completed_receipt()
family = s.Family()
checks = []
try:
    for prefix, expected_source, expected_transport in (
            ((0,), 'early0', 'identity'), ((93,10), 'normal', 'identity'),
            ((124,10), 'normal', 'M52'), ((93,124), 'collision', 'identity')):
        state = family.start()
        for xp in prefix:
            state = family.advance(state, xp)
        assert state['kind'] == 'delegate'
        assert (state['source'], state['transport']) == (expected_source, expected_transport)
        family.pin_check()
        checks.append({'prefix': list(prefix), 'source': expected_source,
                       'transport': expected_transport, 'reply': state['reply']})
    pins = family.proof_inputs()
finally:
    family.close()
assert report['third_entry_bindings'] == 121 and report['fourth_interface_bindings'] == 14399
plays = {name: sum(play['terminal'] == name for play in report['fullplays']) for name in ('DRAW','OWIN')}
assert plays == {'DRAW':9, 'OWIN':1}
default = {'default_constructor_start_advance_pin_close_passed': True,
           'checks': checks, 'seconds': time.monotonic()-started,
           'receipt': s.d.meta(s.HERE/'verified.json')}
with (s.HERE/'default_check001.json').open('x') as stream:
    stream.write(json.dumps(default,sort_keys=True,indent=2)+'\n')
notes = '''# Complete ordinary second30 defense

After X1=1, O1=62, X2=30, O plays31. The completed ordinary controller
prevents X from winning after every legal continuation. Indices are
`25*x+5*y+z`, with coordinates in0..4.

The full gate checks all121 third entries and14,399 fourth interfaces,
including7,021 normal fourth positions,118 transported positions, the
single collision position, and119 early-X3=0 fourth entries. Every branch
uses a completed child contract with exact input hashes. The ten fresh
full-game subprocesses ended in9 full-board draws and1 actual O win.

Default construction, all three providers, the identity and M52 transports,
actual replies, input pins and resource cleanup passed separately.

This is an external Python/C++ certificate composition. It is not a new
concrete kernel-checked Lean instance, a complete first-move class, or an
empty-board result. There is no uniform early permanent-handoff claim.

Replay from the repository root:

```sh
python3 -B -u exploration/recovered_second_frontier001/b30/root_opening30/verify.py
```
'''
with (s.HERE/'COMPLETE.md').open('x') as stream:
    stream.write(notes)
files = {}
for name in ('__init__.py','domains.py','strategy.py','geometry_check.cpp','verify.py',
             'README.md','conditional_geometry.json','verified.json','default_check001.json','COMPLETE.md'):
    path = s.HERE/name
    files[str(path.relative_to(ROOT))] = s.d.meta(path)
release = {'format':'SECOND30-COMPLETE-ORDINARY-OPENING-RELEASE-V1',
           'complete_second_position':True, 'root_X2':[1,30], 'root_O2':[31,62],
           'third_entry_bindings':121, 'fourth_interface_bindings':14399,
           'fullplay_results':plays, 'default_constructor_start_advance_pin_close_passed':True,
           'complete_first_position_claimed':False, 'empty_board_claimed':False,
           'uniform_early_handoff_round_claimed':False, 'new_concrete_Lean_instance':False,
           'files':files, 'transitive_proof_inputs':pins}
out = s.HERE/'release001.json'
with out.open('x') as stream:
    stream.write(json.dumps(release,sort_keys=True,indent=2)+'\n')
print(json.dumps({'release':str(out.relative_to(ROOT)),**s.d.meta(out),
                  'receipt':s.d.meta(s.HERE/'verified.json'), 'default_seconds':default['seconds']},sort_keys=True))
