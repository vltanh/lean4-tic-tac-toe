"""Replay the full second gate and compare any already-published receipt."""
from pathlib import Path
import subprocess
import sys
import tempfile

ROOT=Path(__file__).resolve().parents[3]
BASE=ROOT/'exploration/recovered_third_1_91_120/opening_lifts'
expected=BASE/'second_verified.json'
saved=expected.read_bytes() if expected.is_file() else None
with tempfile.TemporaryDirectory(prefix='second-recovery-',dir=ROOT) as folder:
    output=Path(folder)/'second_verified.json'
    subprocess.run([sys.executable,'-B','-u',str(BASE/'second_verify.py'),
                    '--output',str(output)],cwd=ROOT,check=True)
    fresh=output.read_bytes()
    if saved is not None:
        assert expected.read_bytes()==saved
        assert fresh==saved,'Full second-position receipt changed.'
    else:
        assert not expected.exists()
        expected.write_bytes(fresh)
print('Complete second-position replay passed; deterministic receipt preserved.',flush=True)
