"""Freshly replay the complete midpoint source and compare its committed receipt."""
if not __debug__:
    raise RuntimeError("Assertions required")
import difflib
import os
from pathlib import Path
import subprocess
import sys
import tempfile

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[1]

def main():
    expected_path = HERE/"complete/verified.json"
    assert expected_path.is_file() and not expected_path.is_symlink()
    expected = expected_path.read_bytes()
    env = dict(os.environ)
    env.update(PYTHONDONTWRITEBYTECODE="1",PYTHONNOUSERSITE="1",PYTHONHASHSEED="0")
    env.pop("PYTHONOPTIMIZE",None)
    with tempfile.TemporaryDirectory(prefix="shared33-midpoint-ci-",dir=ROOT) as folder:
        actual_path = Path(folder)/"verified.json"
        assert not actual_path.exists()
        subprocess.run([sys.executable,"-B","-u",str(HERE/"verify.py"),
                        "--root",str(HERE/"complete"),"--report",str(actual_path)],
                       cwd=ROOT,env=env,check=True,timeout=2700)
        actual = actual_path.read_bytes()
        if actual != expected:
            sys.stderr.writelines(difflib.unified_diff(
                expected.decode().splitlines(keepends=True),
                actual.decode().splitlines(keepends=True),
                fromfile="committed complete midpoint receipt",
                tofile="fresh complete midpoint replay"))
            raise SystemExit("Deterministic midpoint receipt differs")
    print("All 246905 midpoint positions freshly replayed; receipt identical.",flush=True)

if __name__ == "__main__":
    main()
