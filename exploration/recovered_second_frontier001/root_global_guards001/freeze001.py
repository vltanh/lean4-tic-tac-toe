"""Freeze the exact completed 72-guard source and an independent review."""
from pathlib import Path
import argparse
import json
import sys

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
sys.path.insert(0, str(ROOT))
from exploration.recovered_second_frontier001.root_global_guards001.source_proof import source as s

parser = argparse.ArgumentParser(description=__doc__)
parser.add_argument('--review', type=Path, required=True)
a = parser.parse_args()
review = a.review.resolve()
assert review.is_relative_to(ROOT)
report = s.completed_receipt()
assert s.read(s.HERE/'default_check001.json')['default_completed_contract_passed'] is True
review_data = s.read(review)
assert review_data['passed'] is True and review_data['findings'] == []
paths = {s.HERE/n for n in ('__init__.py', 'source.py', 'verify.py', 'originals.json',
                          'verified.json', 'README.md', 'default_check001.json')}
paths |= {Path(__file__).resolve(), review}
release = {'format': 'COMMON-LEFT-72-H7-PURE-RELEASE-V1',
           'complete_exact_guard_source': True, 'base_x': sorted(s.BASE),
           'actual_before_o6': sorted(s.BEFORE), 'guard_count': 72,
           'forced_first_replies': 54, 'quiet_fork_replies': 18,
           'max_reply_remaining': 0, 'default_contract_passed': True,
           'files': {str(p.relative_to(ROOT)): s.meta(p) for p in sorted(paths)},
           'proof_inputs': report['proof_inputs'],
           'receipt': s.meta(s.HERE/'verified.json'),
           'independent_review': str(review.relative_to(ROOT)),
           'whole_normal_family_claimed': False, 'whole_second_claimed': False,
           'empty_board_claimed': False, 'new_kernel_checked_Lean_instance': False}
target = s.HERE/'release001.json'
with target.open('xb') as stream:
    stream.write(s.encoded(release))
print(json.dumps({'release': str(target.relative_to(ROOT)), **s.meta(target),
                  'payload_files': len(paths), 'proof_inputs': len(report['proof_inputs'])}))
