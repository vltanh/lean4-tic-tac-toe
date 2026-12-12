#!/usr/bin/env python3
"""Wait for the completed child receipt, then run the unchanged strict outer gate."""
from pathlib import Path
import hashlib
import json
import subprocess
import sys
import time

ROOT = Path(__file__).resolve().parents[3]
CASE = ROOT / 'exploration/recovered_second_frontier001/b30'
OUTER = CASE / 'root_opening30'
CHILD = CASE / 'root_early0/controller_proof/verified.json'


def check_code():
    report = json.loads((OUTER / 'conditional_geometry.json').read_text())
    for name, pin in report['proof_inputs'].items():
        raw = (ROOT / name).read_bytes()
        assert {'bytes': len(raw), 'sha256': hashlib.sha256(raw).hexdigest()} == pin


assert __debug__
check_code()
assert not (OUTER / 'verified.json').exists()
started = time.monotonic()
print(json.dumps({'phase': 'waiting_for_complete_early0', 'source': str(CHILD)}), flush=True)
while not CHILD.exists():
    assert time.monotonic() - started < 14400, 'Completed early0 child did not arrive'
    time.sleep(20)
check_code()
# The verifier authenticates the complete child contract and every transitive
# input; the supervisor does not substitute for that proof check.
subprocess.run([sys.executable, '-B', '-u', str(OUTER / 'verify.py')],
               cwd=ROOT, check=True, timeout=7200)
