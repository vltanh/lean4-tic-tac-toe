#!/usr/bin/env python3
"""Authenticate all thirteen completed pure sources, without an opening claim."""
from pathlib import Path
import json
import sys

ROOT = Path(__file__).resolve().parents[3]
HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(ROOT))
from exploration.recovered_second_frontier001.b30.root_early0.h7_preemptive.source_proof import source as s

assert len(s.d.SPECS) == 13
records, pins = [], {}
for name in s.d.SPECS:
    report = s.completed_receipt(name)
    assert report['max_reply_remaining'] <= 1
    record = {'frame': name, 'roots': report['nonwinning_positions'],
              'direct': report['direct_positions'], 'finite': report['finite_positions'],
              'local_originals': report['local_originals'],
              'forced_initial_replies': report['forced_initial_replies_checked'],
              'receipt': {'path': str((s.folder(name) / 'verified.json').relative_to(ROOT)),
                          **s.meta(s.folder(name) / 'verified.json')}}
    records.append(record)
    for path, pin in s.proof_inputs(name).items():
        assert path not in pins or pins[path] == pin
        pins[path] = pin
totals = {key: sum(row[key] for row in records) for key in
          ('roots', 'direct', 'finite', 'local_originals', 'forced_initial_replies')}
assert totals == {'roots': 526693, 'direct': 526565, 'finite': 128,
                  'local_originals': 16575, 'forced_initial_replies': 106}
result = {'format': 'B30-EARLY0-THIRTEEN-PURE-SOURCES-COMPLETE-V1',
          'all_13_sources_complete': True, 'all_completed_receipts_and_inputs_revalidated': True,
          'source_count': 13, 'sources': records, 'totals': totals,
          'flat_H8_terminal_certificates': 14208, 'proof_inputs': pins,
          'ordinary_union_is_a_separate_completed_source': True,
          'whole_early0_third_claimed': False, 'whole_second30_claimed': False,
          'whole_second94_claimed': False, 'empty_board_claimed': False,
          'new_concrete_Lean_instance': False}
out = HERE / 'complete13_sources.json'
with out.open('x') as stream:
    stream.write(json.dumps(result, sort_keys=True, indent=2) + '\n')
print(json.dumps({'sources': 13, 'totals': totals, 'report': s.meta(out)}, sort_keys=True))
